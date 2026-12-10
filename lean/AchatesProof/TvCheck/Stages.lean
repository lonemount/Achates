import AchatesProof.TvCheck.Check

/-! The frontend loads the library's extensions in its own header import.
Stage files, configuration and results live in a fresh check-owned directory.
Only admitted Types source and the fresh CLI writer output enter that build;
no code of the checked package is imported with extensions or executed. -/
namespace AchatesProof.TvCheck
open Lean

def readRequest (work : System.FilePath) : IO (Layout × System.FilePath × System.FilePath) := do
  let request ← readJson (work / "request.json")
  let l ← layout (← stringField request "root") (← stringField request "package")
  return (l, ← stringField request "manifest", ← stringField request "ir")

/-- A refusal is also recorded in the result, so stage 0 can report its named
rule. Frontend stdout/stderr are diagnostic logs, never verdict input. -/
def stageResult (work : System.FilePath) (stage : String) (action : IO String) : IO Unit := do
  let path := work / (stage ++ ".result")
  try
    IO.FS.writeFile path (← action)
  catch e =>
    IO.FS.writeFile path ((← exceptionLine e) ++ "\n")
    throw e

def moduleSource (work : System.FilePath) (mod : Name) (source : String) : IO Unit := do
  let path := work / (mod.toString.replace "." "/" ++ ".lean")
  IO.FS.createDirAll path.parent.get!
  IO.FS.writeFile path source

/-- Stage 1 sees the library alone. Package imports in Types are parsed and
checked against this environment, never loaded. -/
def stageOne (library : Environment) (work : String) : IO Unit := do
  let work := System.FilePath.mk work
  stageResult work "stage1" do
    let (l, _, _) ← readRequest work
    for name in [l.mod `Types, l.mod `Ir] do admitModuleName library name
    let source ← IO.FS.readFile (l.package / "Types.lean")
    let _ ← elaborateSource library (l.mod `Types) (l.package / "Types.lean") source true
    moduleSource work (l.mod `Types) source
    let source ← IO.FS.readFile (work / "writer.source")
    let expected ← elaborateSource library (l.mod `Ir) (work / "writer.source") source false
    unless (expected.checked.get.find? (l.mod `Ir ++ `doc)).any (fun ci =>
        (ci matches .defnInfo _) && Expr.equal ci.type (mkConst ``Sem.Ir.Doc)) do
      refuse "<package>" "ir.writer" "writer output has no Ir.doc definition"
    moduleSource work (l.mod `Ir) source
    return "tv-check-stage1: ok\n"

/-- Stage 2's header imports the trusted reconstruction and writer module.
All synthesis uses this frontend environment, never the package environment. -/
def stageTwo (trusted : Environment) (work : String) : IO Unit := do
  let work := System.FilePath.mk work
  stageResult work "stage2" do
    let (l, manifest, ir) ← readRequest work
    let mj ← readJson manifest
    checkDigest mj ir
    let methods ← readMethods mj (← readJson ir)
    validateTerms l trusted methods

def writeBuild (l : Layout) (work : System.FilePath) : IO Unit := do
  let names := #[l.mod `Types, l.mod `Ir]
  IO.FS.writeFile (work / "lakefile.toml")
    ("name = \"tv_check_reconstruction\"\nleanOptions = { autoImplicit = false, compiler.reuse = false }\n\n" ++
     "[[require]]\nname = \"Achates\"\npath = " ++ (Json.str (l.root / (toString `lean)).toString).compress ++
     "\n\n[[lean_lib]]\nname = \"ValidatedInputs\"\nroots = " ++
     (Json.arr (names.map fun n => Json.str n.toString)).compress ++ "\n")
  IO.FS.writeFile (work / "lean-toolchain") (← IO.FS.readFile (l.root / "lean/lean-toolchain"))
  let start ← IO.monoMsNow
  let out ← runProcess (l.root / "scripts/lake.sh").toString
    (#["--root", l.root.toString, "-C", work.toString, "build"] ++ names.map Name.toString)
    (some l.root)
  IO.FS.writeFile (work / "build.log") (out.stdout ++ out.stderr)
  IO.FS.writeFile (work / "build.millis") s!"{(← IO.monoMsNow) - start}\n"
  unless out.exitCode == 0 do
    refuse "<package>" "stage.build" s!"exit {out.exitCode}; see {work / "build.log"}"

/-- IO.appPath is the pinned executable already running the check. No package
Lake configuration, toolchain selection or search path enters a stage start. -/
def runStage (l : Layout) (work : System.FilePath) (second : Bool) : IO String := do
  let stage := if second then "stage2" else "stage1"
  let imports := if second then s!"import {l.mod `Types}\nimport {l.mod `Ir}\n" else ""
  let fn := if second then "stageTwo" else "stageOne"
  let source := "import AchatesExec\nimport AchatesProof.TvCheck.Stages\n" ++ imports ++
    "#eval show Lean.Elab.Command.CommandElabM Unit from do\n" ++
    s!"  AchatesProof.TvCheck.{fn} (← Lean.getEnv) {work.toString.quote}\n"
  let file := work / (stage ++ ".lean")
  IO.FS.writeFile file source
  let libraryPath := l.root / "lean/.lake/build/lib/lean"
  -- Suite models also have products in libraryPath. W must precede those
  -- products, so a header can load only the reconstruction at these names.
  let paths := if second then [work / ".lake/build/lib/lean", libraryPath] else [libraryPath]
  let start ← IO.monoMsNow
  let out ← IO.Process.output {
    cmd := (← IO.appPath).toString, args := #[file.toString], cwd := some (l.root / (toString `lean)),
    env := #[("LEAN_PATH", some (System.SearchPath.toString paths))] }
  let log := work / (stage ++ ".log")
  IO.FS.writeFile log (out.stdout ++ out.stderr)
  IO.FS.writeFile (work / (stage ++ ".millis")) s!"{(← IO.monoMsNow) - start}\n"
  let resultFile := work / (stage ++ ".result")
  let result ← if ← resultFile.pathExists then IO.FS.readFile resultFile else pure ""
  if out.exitCode != 0 || (result.splitOn "refused\t").length > 1 then
    for line in result.splitOn "\n" do
      if line.startsWith "refused\t" then IO.eprintln line
    refuse "<package>" (stage ++ ".run") s!"exit {out.exitCode}; see {log}"
  return result

def checkSummary (methods : Array Method) (result : String) : IO Unit := do
  let lines := result.splitOn "\n"
  let validated := lines.filter (·.startsWith "ok\t")
  let uncovered := lines.filter (·.startsWith "uncovered\t")
  let summary := s!"tv-check: {methods.size} accepted, {validated.length} validated, {uncovered.length} uncovered\n"
  unless validated.length + uncovered.length == methods.size && result.endsWith summary do
    refuse "<package>" "stage2.result" "missing or inconsistent summary"

def validate (root package manifest ir : System.FilePath) : IO Unit := do
  let manifest ← IO.FS.realPath manifest
  let ir ← IO.FS.realPath ir
  let mj ← readJson manifest
  checkDigest mj ir
  let methods ← readMethods mj (← readJson ir)
  let l ← layout root package
  -- Refuse a reserved root before creating the stage directory.
  let work ← scratch root "stages"
  IO.FS.writeFile (work / "request.json") ((Json.mkObj [
    ("root", .str root.toString), ("package", .str l.package.toString),
    ("manifest", .str manifest.toString), ("ir", .str ir.toString)]).compress ++ "\n")
  let out ← runProcess (root / "bin/achates").toString
    #["validate-ir", "--lean-term", ir.toString] (some root)
  unless out.exitCode == 0 do refuse "<package>" "ir.writer" out.stderr
  let ns := (l.mod `Ir).toString
  IO.FS.writeFile (work / "writer.source")
    (out.stdout.replace "namespace Ir\n" s!"namespace {ns}\n" |>.replace "end Ir\n" s!"end {ns}\n")
  unless (← runStage l work false) == "tv-check-stage1: ok\n" do
    refuse "<package>" "stage1.result" s!"missing summary; see {work / "stage1.log"}"
  writeBuild l work
  let result ← runStage l work true
  checkSummary methods result
  IO.print result

/-- Run the Types corpus through the production reconstruction in a frontend
whose header imports only the checkout library. No golden module is imported. -/
def checkGoldenTypes (root dir : System.FilePath) : IO Unit := do
  let dir ← IO.FS.realPath dir
  let work ← scratch root "types"
  let file := work / "check.lean"
  IO.FS.writeFile file ("import AchatesExec\nimport AchatesProof.TvCheck.Source\n" ++
    "#eval show Lean.Elab.Command.CommandElabM Unit from do\n" ++
    s!"  let (files, zeros) ← AchatesProof.TvCheck.checkTypesDirectory (← Lean.getEnv) {dir.toString.quote}\n" ++
    "  if files == 0 then throwError \"no Types.lean files\"\n" ++
    "  IO.println s!\"tv-check types: {files} files, {zeros} zero values admitted\"\n")
  let out ← runProcess (root / "scripts/lake.sh").toString
    #["--root", root.toString, "-C", (root / (toString `lean)).toString, "env",
      (← IO.appPath).toString, file.toString] (some root)
  IO.print out.stdout
  IO.eprint out.stderr
  unless out.exitCode == 0 do
    refuse "<types>" "types.corpus" s!"exit {out.exitCode}; {file}"

end AchatesProof.TvCheck
