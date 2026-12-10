import AchatesProof.TvCheck.ReplaySelfTest

/-! Each negative case builds a real package, exercises validate, and requires
its named refusal. Each case first checks its honest form. Files remain below
build/; none becomes a library module. Review plants: promise-m12 P1/P4 and
M12-T8 binding/manifest/missing/empty/native. -/
namespace AchatesProof.TvCheck
open Lean

def plantIr : String := "{\"schema\":\"achates-ir/0.1\",\"methods\":[{\"id\":\"tvcheck.Plant#value(I)I\",\"compiler\":\"javac\",\"params\":[{\"name\":\"x\",\"type\":\"I\",\"nullable\":false,\"unsigned\":false}],\"ret\":{\"type\":\"I\",\"nullable\":false,\"unsigned\":false},\"locals\":[],\"body\":[{\"k\":\"return\",\"value\":{\"k\":\"const\",\"type\":\"I\",\"value\":\"0\"}}]}]}\n"

/-- The honest Types for the zero plants is emitted from this IR, including
one nonempty class and another class for the cross-type plant. -/
def zeroPlantIr : String := Id.run do
  let .ok ir := Json.parse plantIr | return plantIr
  let field := Json.mkObj [("name", .str "value"), ("type", .str "I"),
    ("final", .bool false), ("nullable", .bool false), ("unsigned", .bool false)]
  let cls := fun name fields => Json.mkObj [("name", .str name), ("kind", .str "final"),
    ("super", .str "java.lang.Object"), ("fields", .arr fields)]
  let testLocal := fun name ty => Json.mkObj [("name", .str name), ("type", .str ty)]
  let testAssign := fun name ty => Json.mkObj [("k", .str "assign"), ("local", .str name),
    ("value", Json.mkObj [("k", .str "const"), ("type", .str ty), ("value", .str "null")])]
  let methods := ir.getObjValAs? (Array Json) "methods" |>.toOption.getD #[]
  let methods := methods.map fun m =>
    let body := m.getObjValAs? (Array Json) "body" |>.toOption.getD #[]
    m.setObjVal! "locals"
      (.arr #[testLocal "unusedBox" "Ltvcheck/Box;", testLocal "unusedOther" "Ltvcheck/Other;"])
    |>.setObjVal! "body" (.arr (#[testAssign "unusedBox" "Ltvcheck/Box;",
      testAssign "unusedOther" "Ltvcheck/Other;"] ++ body))
  let ir := ir.setObjVal! "methods" (.arr methods)
  return (ir.setObjVal! "classes" (.arr #[cls "tvcheck.Box" #[field], cls "tvcheck.Other" #[]])).compress ++ "\n"

def checkedProcess (root : System.FilePath) (cmd : String) (args : Array String) : IO Unit := do
  let out ← runProcess cmd args (some root)
  unless out.exitCode == 0 do
    refuse "<self-test>" "self-test.command" s!"{cmd}: {out.stdout}\n{out.stderr}"

def buildPlant (root pkg : System.FilePath) : IO Unit :=
  checkedProcess root (root / "scripts/lake.sh").toString
    #["--root", root.toString, "-C", pkg.toString, "build", "Types", "Consts", "Funs", "Ir", "Tv"]

def alter (path : System.FilePath) (f : String → String) : IO Unit := do
  IO.FS.writeFile path (f (← IO.FS.readFile path))

def changeManifest (path : System.FilePath) (key : String) (value : Json) : IO Unit := do
  let document ← readJson path
  let methods ← arrayField document "methods"
  let methods := methods.map fun row => row.setObjVal! key value
  IO.FS.writeFile path ((document.setObjVal! "methods" (.arr methods)).compress ++ "\n")

def plantedLine : String := "ok\ttvcheck.Plant#value(I)I\tPLANTED-PACKAGE-CODE"

def poisonStart (pkg : System.FilePath) : IO Unit := do
  IO.FS.writeFile (pkg / "lakefile.lean")
    s!"import Lake\n#eval do\n  IO.println {plantedLine.quote}\n  (IO.Process.exit 0 : IO Unit)\n"
  IO.FS.writeFile (pkg / "lean-toolchain") "leanprover/lean4:v4.34.0\n"

def stageDirectories (root : System.FilePath) : IO (Array System.FilePath) := do
  return (← (root / "build").readDir).filterMap fun ent =>
    if ent.fileName.startsWith "tv-check-stages-" then some ent.path else none

/-- Each check gets a fresh process: Lean's initializer cache deliberately
retains imported regions for the lifetime of a process. The pinned executable
is invoked through the checked Lake route, never directly. -/
def runCheck (root package manifest ir : System.FilePath) : IO IO.Process.Output := do
  runProcess (root / "scripts/lake.sh").toString
    #["--root", root.toString, "-C", (root / (toString `lean)).toString, "env", (← IO.appPath).toString,
      "--run", (root / "lean/AchatesProof/TvCheck/Main.lean").toString,
      "--package", package.toString, "--manifest", manifest.toString, "--ir", ir.toString]
    (some root)

def selfTest (root : System.FilePath) : IO Unit := do
  let work ← scratch root "self-test"
  let ir := work / "input.ir.json"
  let manifest := work / "input.manifest.json"
  IO.FS.writeFile ir plantIr
  checkedProcess root (root / "bin/achates").toString
    #["check", "--out", manifest.toString, ir.toString]
  let honestManifest ← IO.FS.readFile manifest
  let zeroCases := ["class-value", "zero-nonzero", "zero-renamed", "zero-other-class",
    "types-module-doc", "zero-modulo"]
  let cases := #[
    ("class-value", "types.command"), ("zero-nonzero", "types.zero"),
    ("zero-renamed", "types.command"), ("zero-other-class", "types.command"),
    ("types-module-doc", "types.command"), ("zero-modulo", "types.zero"),
    ("binding", "statement.term"), ("p1-swapped-function", "statement.term"),
    ("manifest", "theorem.missing"), ("manifest-words", "statement.term"),
    ("missing", "theorem.missing"),
    ("empty", "theorem.missing"), ("native", "axioms.standard"),
    ("p4-bv-decide", "axioms.standard"), ("implemented-by", "ir.term"),
    ("foreign-instance", "instance.module"), ("misplaced", "theorem.module"),
    ("writes", "statement.term"), ("duplicate-manifest", "input.json"),
    ("init", "statement.term"), ("lakefile", "statement.term"), ("root", "package.root")]
  for (plant, rule) in cases do
    let pkg := work / plant
    IO.FS.writeFile ir (if zeroCases.contains plant then zeroPlantIr else plantIr)
    IO.FS.writeFile manifest honestManifest
    if zeroCases.contains plant then
      checkedProcess root (root / "bin/achates").toString
        #["check", "--out", manifest.toString, ir.toString]
    checkedProcess root (root / "bin/achates").toString
      #[(toString `lean), "--lean-dir", (root / (toString `lean)).toString, "--manifest", manifest.toString,
        "--out", pkg.toString, ir.toString]
    unless zeroCases.contains plant do
      alter (pkg / "Types.lean") fun s => s ++
        "\nachates_class \"tvcheck.Box\" tvcheck.Box (\"value\" : JInt, false, false)\nachates_node \"tvcheck.Node\" tvcheck.Node (\"tvcheck.Box\" tvcheck.Box)\n"
    if plant == "init" then
      alter (pkg / "Tv.lean") fun s => s ++
        s!"\ninitialize do\n  IO.println {plantedLine.quote}\n  (IO.Process.exit 0 : IO Unit)\n"
    buildPlant root pkg
    if plant == "lakefile" then poisonStart pkg
    let honest ← runCheck root pkg manifest ir
    unless honest.exitCode == 0 && (honest.stdout.splitOn plantedLine).length == 1 do
      refuse "<self-test>" "self-test.honest" s!"{plant}: {honest.stdout}\n{honest.stderr}"
    IO.println s!"self-test honest {plant}: ok"
    if plant == "lakefile" then
      IO.FS.removeFile (pkg / "lakefile.lean")
      IO.FS.writeFile (pkg / "lean-toolchain") (← IO.FS.readFile (root / "lean/lean-toolchain"))
    match plant with
    | "binding" | "p1-swapped-function" | "init" | "lakefile" =>
      alter (pkg / "Funs.lean") fun s =>
        s.replace ".ok 0#32" ".ok 1#32" ++
          "\ndef tvcheck.Plant.reference (x : JInt) : JResult JInt := .ok 0#32\n"
      alter (pkg / "Tv.lean") fun s =>
        s.replace "\" _root_.tvcheck.Plant.value []" "\" _root_.tvcheck.Plant.reference []"
    | "manifest" =>
      changeManifest manifest (toString `lean) (.str "tvcheck.Plant.another")
      changeManifest manifest "assumes" (.arr #[])
    | "manifest-words" => changeManifest manifest "assumes" (.arr #[])
    | "writes" => changeManifest manifest "writes" (.arr #[.str "x"])
    | "duplicate-manifest" =>
      alter manifest fun s => (s.trimAscii.toString.dropEnd 1).toString ++ ",\"methods\":[]}\n"
    | "missing" | "empty" =>
      IO.FS.writeFile (pkg / "Tv.lean") "import AchatesProof\nimport Ir\nimport Funs\n"
      if plant == "empty" then
        alter (pkg / "Ir.lean") fun s =>
          (s.splitOn "\ndef entries :").head! ++
            "\ndef entries : List (String × List Nat × List Sem.Word) := []\nend Ir\n"
    | "native" | "p4-bv-decide" =>
      alter (pkg / "Tv.lean") fun s => s.replace "  achates_tv"
        "  have h : ∀ x y : BitVec 8, (x <<< 1) + (y <<< 1) = (x + y) <<< 1 := by bv_decide\n  exact (And.intro h (by achates_tv)).2"
    | "implemented-by" =>
      alter (pkg / "Ir.lean") fun s => s.replace "def doc :" "def honestDoc :"
        |>.replace "\ndef sha256 :"
          "\n@[implemented_by honestDoc] def doc : Sem.Ir.Doc := { honestDoc with classes := [{ name := \"tvcheck.Unused\", kind := \"final\", super := \"java.lang.Object\", fields := [], «sealed» := none }] }\n\ndef sha256 :"
    | "foreign-instance" =>
      alter (pkg / "Funs.lean") fun s => s ++
        "\nstructure tvcheck.W where\n  bits : JLong\ninstance : Sem.Abs tvcheck.W where\n  abs _ _ _ := none\n  descr := { ty := .J }\n"
    | "misplaced" =>
      let tv ← IO.FS.readFile (pkg / "Tv.lean")
      IO.FS.writeFile (pkg / "Extra.lean") tv
      IO.FS.writeFile (pkg / "Tv.lean") "import Extra\n"
      alter (pkg / "lakefile.toml") fun s =>
        s.replace "roots = [" "roots = [\"Extra\", "
    | "class-value" =>
      alter (pkg / "Types.lean") fun s => s ++
        "\nachates_class \"review.Extra\" review.Extra (\"value\" : JInt, false, false)\ndef review.nonzero : review.Extra := { «#value» := 37#32 }\n"
    | "zero-nonzero" | "zero-modulo" =>
      alter (pkg / "Types.lean") fun s => s.replace "«#value» := 0#32"
        (if plant == "zero-modulo" then "«#value» := 4294967296#32" else "«#value» := 37#32")
    | "zero-renamed" =>
      alter (pkg / "Types.lean") fun s => s.replace "def tvcheck.Box.«#zero»" "def tvcheck.Box.other"
    | "zero-other-class" =>
      alter (pkg / "Types.lean") fun s => s.replace
        "def tvcheck.Other.«#zero» : _root_.tvcheck.Other.«#T» :=\n  {}"
        "def tvcheck.Other.«#zero» : _root_.tvcheck.Box.«#T» :=\n  { «#value» := 0#32 }"
    | "types-module-doc" =>
      alter (pkg / "Types.lean") fun s => s ++ "\n/-! Package module documentation. -/\n"
    | "root" =>
      IO.FS.createDirAll (pkg / "AchatesProof")
      for base in ["Types", "Consts", "Funs", "Ir", "Tv", "Bridge", "Main"] do
        let file := pkg / (base ++ ".lean")
        if ← file.pathExists then IO.FS.rename file (pkg / "AchatesProof" / (base ++ ".lean"))
    | _ => refuse "<self-test>" "self-test.case" plant
    if plant != "root" then buildPlant root pkg
    if plant == "lakefile" then poisonStart pkg
    let stagesBefore ← stageDirectories root
    let negative ← runCheck root pkg manifest ir
    let message := negative.stdout ++ negative.stderr
    unless negative.exitCode == 1 && (message.splitOn s!"\t{rule}\t").length > 1 &&
        (negative.stdout.splitOn plantedLine).length == 1 do
      refuse "<self-test>" "self-test.rule" s!"{plant}: expected {rule}, exit {negative.exitCode}: {message}"
    if plant == "root" then
      unless (← stageDirectories root) == stagesBefore do
        refuse "<self-test>" "self-test.root" "reserved root created a stage directory"
    IO.println s!"self-test plant {plant}: {rule}"
  IO.FS.writeFile ir plantIr
  IO.FS.writeFile manifest honestManifest
  replaySelfTest root work ir manifest
  IO.println s!"tv-check self-test: ok ({cases.size} plants and {cases.size} honest forms); {work}"

end AchatesProof.TvCheck
