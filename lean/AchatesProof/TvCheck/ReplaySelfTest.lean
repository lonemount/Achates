import AchatesProof.TvCheck.Stages

/-! M12-T9's adversarial inputs are built only under build/. The checks below
exercise the same entry point and replay helpers as validation. Imports of
self-test products are used solely for the explicit decode/import control. -/
namespace AchatesProof.TvCheck
open Lean
deriving instance BEq for QuotKind, QuotVal, InductiveVal, ConstantInfo

private def testRequire (ok : Bool) (detail : String) : IO Unit :=
  unless ok do refuse "<self-test>" "self-test.replay" detail

private def command (root : System.FilePath) (cmd : String) (args : Array String) : IO Unit := do
  let out ← runProcess cmd args (some root)
  testRequire (out.exitCode == 0) s!"{cmd}: {out.stdout}\n{out.stderr}"

private def copyTree (root source target : System.FilePath) : IO Unit := do
  IO.FS.createDirAll target
  command root "cp" #["-a", (source / ".").toString, target.toString]

private def edit (path : System.FilePath) (f : String → String) : IO Unit := do
  IO.FS.writeFile path (f (← IO.FS.readFile path))

private def compile (root sourceDir outputDir : System.FilePath) (mod : Name) (source : String)
    (paths : List System.FilePath) : IO Unit := do
  let file := modToFilePath sourceDir mod (toString `lean)
  let output := modToFilePath outputDir mod "olean"
  IO.FS.createDirAll file.parent.get!
  IO.FS.createDirAll output.parent.get!
  IO.FS.writeFile file source
  let out ← IO.Process.output {
      cmd := (← IO.appPath).toString
      args := #["-R", sourceDir.toString, "-o", output.toString, file.toString]
      cwd := some (root / (toString `lean))
      env := #[("LEAN_PATH", some (System.SearchPath.toString paths))]
    }
  let log := System.FilePath.mk (output.toString ++ ".compile.log")
  IO.FS.writeFile log (out.stdout ++ out.stderr)
  testRequire (out.exitCode == 0) s!"compile {mod}: exit {out.exitCode}; see {log}"

private def runPackage (root pkg manifest ir : System.FilePath) : IO IO.Process.Output :=
  runProcess (root / "scripts/lake.sh").toString
    #["--root", root.toString, "env", (toString `lean), "--run",
      (root / "lean/AchatesProof/TvCheck/Main.lean").toString,
      "--package", pkg.toString, "--manifest", manifest.toString, "--ir", ir.toString] (some root)

private def runSuite (root dir : System.FilePath) (names : Array String) : IO IO.Process.Output :=
  runProcess (root / "scripts/lake.sh").toString
    (#["--root", root.toString, "env", (toString `lean), "--run",
      (root / "lean/AchatesProof/TvCheck/Main.lean").toString,
      "--replay-dir", dir.toString, "--replay-modules"] ++ names) (some root)

private def has (text part : String) : Bool := (text.splitOn part).length > 1

private def refused (out : IO.Process.Output) (name : String) : IO Unit := do
  let text := out.stdout ++ out.stderr
  testRequire (out.exitCode == 1 && has text "\tkernel\t" && has text name) s!"expected kernel {name}: {text}"
  testRequire (!(out.stdout.splitOn "\n").any (·.startsWith "ok\t") &&
    !(out.stderr.splitOn "\n").any (·.startsWith "ok\t")) s!"refusal wrote ok: {text}"

private def directRefusal (name : String) (action : IO Unit) : IO Unit := do
  let mut rejected := false
  try action
  catch e =>
    let text ← exceptionLine e
    rejected := has text "\tkernel\t" && has text name
  testRequire rejected s!"direct plant accepted or wrong refusal: {name}"

private def badProof : String :=
  "by\n  run_tac do (← Lean.Elab.Tactic.getMainGoal).assign (Lean.mkConst ``True.intro)"

private def forgeSource (rootImport : String) : String :=
  s!"import {rootImport}\nopen Lean\n" ++
  "inductive Fake where\n | c0 (n : Nat) (d : UInt64)\n | c1 (n : Nat) (d : UInt64)\n | c2 (n : Nat) (d : UInt64)\n | c3 (u : Level) (d : UInt64)\n" ++
  "unsafe def mkTyImpl (u : Level) : Expr :=\n  let honest : UInt64 := (Expr.sort u).data\n  unsafeCast (Fake.c3 u (honest &&& ~~~((1 : UInt64) <<< 43)))\n" ++
  "@[implemented_by mkTyImpl] opaque mkTy (u : Level) : Expr\n" ++
  "run_cmd Lean.Elab.Command.liftCoreM <| Lean.addDecl (.defnDecl { name := `tvcheck.Plant.U, levelParams := [`u], type := mkTy (.succ (.param `u)), value := .sort (.param `u), hints := .abbrev, safety := .safe })\n" ++
  "def tvcheck.Plant.W.{u} : Type u := tvcheck.Plant.U.{0}\n"

private def bytesWord (bytes : ByteArray) (off : Nat) : Nat := Id.run do
  let mut result := 0
  for i in [:8] do result := result + bytes[off+i]!.toNat * 2^(8*i)
  return result

private def setWord (bytes : ByteArray) (off n : Nat) : ByteArray := Id.run do
  let mut result := bytes
  for i in [:8] do result := result.set! (off+i) ((n / 2^(8*i)) % 256).toUInt8
  return result

/-- Every decoded field is already compared with its constructor's value.
This extra control compares the complete constants with the pinned import. -/
private def equalsImport (entries : List System.FilePath) (mod : Name) (path : System.FilePath) : IO Unit := do
  let .ok decoded := OLean.readModule (← IO.FS.readBinFile path) true
    | testRequire false s!"comparison decode {mod}"
  searchPathRef.set entries
  let imported ← importModules #[{ module := mod }] {} (loadExts := false)
  let some idx := imported.getModuleIdx? mod | testRequire false s!"comparison import {mod}"
  let original := imported.header.moduleData[idx.toNat]!.constants
  testRequire (decoded.constants.size == original.size &&
    (decoded.constants.zip original).all (fun (a,b) => a == b)) s!"decode/import differ {mod}"

/-- These controls import whole environments. Keep them in bounded-lifetime
processes, as package checks already are, rather than retaining environments
across the self-test's plant loop. This changes no comparison or replay rule. -/
def replayTestControl (root pkg : System.FilePath) (control : String) : IO Unit := do
  let sl ← replayPaths root
  let lib := sl.checkout
  let build := fun pkg => pkg / ".lake/build/lib/lean"
  match control with
  | "compare" =>
    for mod in [`Funs, `Tv] do
      equalsImport (sl.entries ++ [build pkg]) mod (modToFilePath (build pkg) mod "olean")
    for mod in [`AchatesExec.Sem.Tv, `AchatesExec.Sem.Words] do
      equalsImport sl.entries mod (modToFilePath lib mod "olean")
  | "duplicate" =>
    let (r, _) ← replayPackage (← layout root pkg)
    testRequire (r.dropped == 1) "did not check and drop exactly one duplicate"
  | "N" =>
    let (r, input) ← replayPackage (← layout root pkg)
    let q : ConstantInfo := .quotInfo { name := `tvcheck.Plant.q, levelParams := [], type := mkConst ``False, kind := .type }
    directRefusal "tvcheck.Plant.q" (replayPrecheck (input.constants.insert q.name q))
    let other : ConstantInfo := .inductInfo { name := `tvcheck.Plant.other, levelParams := [], type := mkSort .zero, numParams := 0, numIndices := 0, all := [`tvcheck.Plant.other], ctors := [], numNested := 0, isRec := false, isUnsafe := false, isReflexive := false }
    let selfless : ConstantInfo := .inductInfo { other.inductiveVal! with name := `tvcheck.Plant.selfless }
    directRefusal "tvcheck.Plant.selfless" (replayPrecheck (input.constants.insert other.name other |>.insert selfless.name selfless))
    let extra : ConstantInfo := .defnInfo { name := `tvcheck.Plant.unadded, levelParams := [], type := mkConst ``Nat, value := mkNatLit 0, hints := .abbrev, safety := .safe }
    directRefusal "tvcheck.Plant.unadded" (do let _ ← replayPostcheck (input.constants.insert extra.name extra) r.env)
    directRefusal "Funs" (checkHeaderNames sl #[`Funs] (r.env.header.moduleNames.push `Funs))
    IO.println "self-test plants quot, selfless, unadded: kernel"
  | _ => testRequire false "unknown self-test control"

private def controlWorker (root work pkg : System.FilePath) (control : String) : IO Unit := do
  let file := work / s!"control-{control}.lean"
  IO.FS.writeFile file ("import AchatesProof.TvCheck.ReplaySelfTest\n" ++
    "def main : IO Unit := AchatesProof.TvCheck.replayTestControl " ++
    root.toString.quote ++ " " ++ pkg.toString.quote ++ " " ++ control.quote ++ "\n")
  let out ← runProcess (root / "scripts/lake.sh").toString
    #["--root", root.toString, "env", (toString `lean), "-R", root.toString, "--run", file.toString] (some root)
  let log := work / s!"control-{control}.log"
  IO.FS.writeFile log (out.stdout ++ out.stderr)
  testRequire (out.exitCode == 0) s!"control {control}: exit {out.exitCode}; see {log}"

private def fieldsSource : String :=
  "import Lean\nopen Lean\nrun_cmd Lean.Elab.Command.liftCoreM do\n" ++
  "  let sub : Substring.Raw := ⟨\"abc\", ⟨0⟩, ⟨3⟩⟩\n" ++
  "  let sy := Syntax.node (.synthetic ⟨0⟩ ⟨3⟩ true) `node #[.atom .none \"β\", .ident (.original sub ⟨0⟩ sub ⟨3⟩) sub `x [.namespace `A, .decl `B [\"field\"]], .missing]\n" ++
  "  let ints : List Int := [0, -1, 2147483647, -2147483648, 2147483648, -2147483649, 2^80, -(2^80)]\n" ++
  "  let fields : KVMap := { entries := [(`s, .ofString \"β\"), (`b, .ofBool true), (`n, .ofName `A), (`nat, .ofNat (2^80)), (`sy, .ofSyntax sy)] ++ ints.map (fun n => (`i, .ofInt n)) }\n" ++
  "  Lean.addDecl (.defnDecl { name := `suiteFields, levelParams := [], type := mkConst ``Nat, value := .mdata fields (mkNatLit 0), hints := .abbrev, safety := .safe })\n"

/-- A checkout build root and an ambient search entry are not evidence of
ownership. No file here is imported: empty files suffice for path selection. -/
private def fileOwnershipTest (work : System.FilePath) : IO Unit := do
  let dir := work / "file-ownership"
  let paths : ReplayPaths := { toolchain := dir / "toolchain", checkout := dir / "checkout" }
  let pkg := dir / "package"
  let extra := dir / "extra"
  let decoy := dir / "decoy"
  for entry in [paths.toolchain, paths.checkout, pkg, extra, decoy] do
    IO.FS.createDirAll entry
  for (entry, mods) in [
      (paths.toolchain, #[`Init]),
      (paths.checkout, #[`AchatesProof.Allowed]),
      (pkg, #[`Own, `ProofRegression.Shadow, `AchatesProof.Allowed, `AchatesProof.Missing, `Init]),
      (extra, #[`Own, `AchatesProof.Allowed, `Init]),
      (decoy, #[`Own, `AchatesProof.Allowed, `AchatesProof.Missing, `ProofRegression.Shadow, `Init])] do
    for mod in mods do
      let file := modToFilePath entry mod "olean"
      IO.FS.createDirAll file.parent.get!
      IO.FS.writeFile file ""
  let c : ReplayConfig := {
      paths, packageEntry := pkg, packageModules := #[`Own],
      libraryModules := #[`AchatesProof.Allowed, `AchatesProof.Missing] }
  let saved ← searchPathRef.get
  try
    -- Same package, first without and then with the precise triggering root.
    for occupied in [false, true] do
      if occupied then
        IO.FS.createDirAll (paths.checkout / "ProofRegression")
        IO.FS.createDirAll (paths.checkout / "Own")
        IO.FS.writeFile (paths.checkout / "Own.olean") ""
        IO.FS.writeFile (paths.checkout / "AchatesProof/Compare.olean") ""
      for ambient in [pkg :: decoy :: paths.entries, (extra :: decoy :: paths.entries).reverse] do
        searchPathRef.set ambient
        let own ← c.resolveModule `Own
        testRequire (own.entry == pkg) "incidental checkout root changed the package's file"
        for mod in [`ProofRegression.Shadow, `AchatesProof.Allowed, `Init] do
          directRefusal s!"{mod}: not the package's file" do
            let _ ← ({ c with packageModules := c.packageModules.push mod } : ReplayConfig).resolveModule mod
        directRefusal "AchatesProof.Compare: not a module of the library" do
          let _ ← c.resolveModule `AchatesProof.Compare
        directRefusal "AchatesProof.Missing: no module file" do
          let _ ← c.resolveModule `AchatesProof.Missing
        let library ← c.resolveModule `AchatesProof.Allowed
        testRequire (library.entry == paths.checkout) "library came from an ambient entry"
        let suite := { c with suite := true, replayDir := some extra }
        let own ← suite.resolveModule `Own
        let library ← suite.resolveModule `AchatesProof.Allowed
        let system ← suite.resolveModule `Init
        testRequire (own.entry == extra && library.entry == paths.checkout && system.entry == paths.toolchain)
          "suite file ownership changed with build state or search path"
        directRefusal "Init: not the checkout's file" (do let _ ← closure suite #[`Init])
  finally searchPathRef.set saved
  IO.println "self-test replay file ownership: ok (fresh/built roots, reordered/extra search entries)"

/-- Called by the program's --self-test after its existing validation plants. -/
def replaySelfTest (root work ir manifest : System.FilePath) : IO Unit := do
  fileOwnershipTest work
  let honest := work / "replay-honest"
  command root (root / "bin/achates").toString
    #[(toString `lean), "--lean-dir", (root / (toString `lean)).toString,
      "--manifest", manifest.toString, "--out", honest.toString, ir.toString]
  command root (root / "scripts/lake.sh").toString
    #["--root", root.toString, "-C", honest.toString, "build", "Types", "Consts", "Funs", "Ir", "Tv"]
  let honestOut ← runPackage root honest manifest ir
  testRequire (honestOut.exitCode == 0 && has honestOut.stdout "ok\ttvcheck.Plant#value(I)I") s!"replay honest: {honestOut.stdout}\n{honestOut.stderr}"
  let sl ← replayPaths root
  let lib := sl.checkout
  let build := fun pkg => pkg / ".lake/build/lib/lean"
  controlWorker root work honest "compare"
  IO.println "self-test replay decode/import: ok (honest package and two library modules)"
  let originalFuns ← IO.FS.readFile (honest / "Funs.lean")
  let originalTv ← IO.FS.readFile (honest / "Tv.lean")
  let kernelTv := originalTv.replace "theorem " "set_option debug.skipKernelTC true in\ntheorem "
    |>.replace "by\n  achates_tv" badProof
  let plants := #["kernel", "kernel-dep", "library", "forge", "olean", "bytes-a", "bytes-b", "bytes-c", "escape", "shadow", "beyond", "dup-a", "dup-b", "dup-c-first", "dup-c-second", "dup-d", "newline"]
  for plant in plants do
    let pkg := work / plant
    copyTree root honest pkg
    let output := build pkg
    let paths := [output, lib]
    let mut expected := "tvcheck.Plant.value.tv"
    let mut accept := false
    match plant with
    | "kernel" | "kernel-dep" | "olean" | "library" =>
      let funs := originalFuns.replace ".ok 0#32" ".ok 1#32"
      if plant == "kernel-dep" then
        compile root pkg output `Funs ("import AchatesProof\n" ++ funs ++ s!"\nset_option debug.skipKernelTC true in\ntheorem cheat : False := {badProof}\n") paths
        compile root pkg output `Tv (originalTv.replace "by\n  achates_tv" "cheat.elim") paths
        expected := "cheat"
      else
        compile root pkg output `Funs funs paths
        if plant == "library" then
          command root "cp" #["-a", (lib / "AchatesExec.olean").toString, output.toString]
          copyTree root (lib / "AchatesExec") (output / "AchatesExec")
          let source ← IO.FS.readFile (root / "lean/AchatesExec/Sem/Tv.lean")
          let source := (source.splitOn "\n  sigOk doc")[0]! ++ "\n  True\n\nend Sem\n"
          compile root (work / "library-source") output `AchatesExec.Sem.Tv source paths
          compile root pkg output `Tv (originalTv.replace "by\n  achates_tv" "True.intro") paths
        else if plant == "kernel" then compile root pkg output `Tv kernelTv paths
        -- olean keeps honest source, with changed function bytes only.
      if plant == "olean" then IO.FS.writeFile (pkg / "Funs.lean") originalFuns
    | "forge" =>
      compile root pkg output `Funs ("import AchatesProof\n" ++ originalFuns ++ (forgeSource "AchatesProof").replace "import AchatesProof\n" "") paths
      expected := "tvcheck.Plant.W"
    | "bytes-a" | "bytes-b" | "bytes-c" =>
      let file := output / "Tv.olean"
      let bytes ← IO.FS.readBinFile file
      let bytes := if plant == "bytes-a" then
          setWord bytes (bytesWord bytes 88 - bytesWord bytes 80 + 8) (bytesWord bytes 88)
        else if plant == "bytes-b" then bytes.extract 0 (bytes.size-8)
        else bytes.set! 40 (if bytes[40]! == 48 then 49 else 48)
      IO.FS.writeBinFile file bytes
      expected := "Tv"
    | "escape" =>
      compile root (work / "escape-forge") output `Forge (forgeSource "AchatesProof") paths
      let imp := "import Lean.«" ++ (output / "Forge").toString ++ "»\n"
      compile root pkg output `Tv (imp ++ originalTv) paths
      expected := "Tv: import Lean"
    | "shadow" =>
      compile root pkg output `ProofRegression.Shadow "import Lean\ndef shadow := 0\n" paths
      compile root pkg output `Tv ("import ProofRegression.Shadow\n" ++ originalTv) paths
      expected := "ProofRegression.Shadow: not the package's file"
    | "beyond" =>
      -- This module is deliberately outside AchatesProof's import closure.
      -- A fresh check-only build therefore need not have its product yet.
      command root (root / "scripts/lake.sh").toString
        #["--root", root.toString, "-C", (root / (toString `lean)).toString,
          "build", "AchatesProof.Compare"]
      compile root pkg output `Tv ("import AchatesProof.Compare\n" ++ originalTv) paths
      expected := "AchatesProof.Compare: not a module of the library"
    | "dup-a" | "dup-b" | "dup-c-first" | "dup-c-second" | "dup-d" =>
      let (name, first, second) := if plant == "dup-d" then
          ("dupD", "def tvcheck.Plant.dupD : Nat := 0", "def tvcheck.Plant.dupD : Nat := 1")
        else if plant == "dup-a" then
          ("dupT", "theorem tvcheck.Plant.dupT : True := trivial", "theorem tvcheck.Plant.dupT : True := trivial")
        else if plant == "dup-b" then
          ("dupV", "theorem tvcheck.Plant.dupV : True := trivial", "theorem tvcheck.Plant.dupV : True := True.intro")
        else
          ("dupF", "theorem tvcheck.Plant.dupF : 1 = 1 := rfl", s!"set_option debug.skipKernelTC true in\ntheorem tvcheck.Plant.dupF : 1 = 1 := {badProof}")
      let (first, second) := if plant == "dup-c-first" then (second, first) else (first, second)
      compile root pkg output `DupA ("import Lean\n" ++ first ++ "\n") paths
      compile root pkg output `DupB ("import Lean\n" ++ second ++ "\n") paths
      expected := "tvcheck.Plant." ++ name
      accept := plant == "dup-a" || plant == "dup-b"
      if accept then controlWorker root work pkg "duplicate"
    | "newline" =>
      let name := "tvcheck.Plant.«bad\n\tok\ttvcheck.Plant#value(I)I»"
      compile root pkg output `Funs ("import AchatesProof\n" ++ originalFuns ++ s!"\nset_option debug.skipKernelTC true in\ntheorem {name} : False := {badProof}\n") paths
      expected := "bad??ok?tvcheck.Plant#value(I)I"
    | _ => testRequire false plant
    let out ← runPackage root pkg manifest ir
    if accept then testRequire (out.exitCode == 0) s!"{plant}: {out.stdout}\n{out.stderr}"
    else refused out expected
    IO.println s!"self-test plant {plant}: {if accept then "accepted, duplicate checked and dropped" else "kernel"}"
  controlWorker root work honest "N"
  IO.println "self-test plants quot, selfless, unadded, N4: kernel"
  let sets := work / "suite"
  IO.FS.createDirAll sets
  compile root sets sets `Honest "import Lean\ntheorem suiteHonest : True := trivial\n" []
  compile root sets sets `Fields fieldsSource []
  compile root sets sets `Kernel (s!"import Lean\nset_option debug.skipKernelTC true in\ntheorem suiteKernel : False := {badProof}\n") []
  compile root sets sets `Forge (forgeSource "Lean") []
  let out ← runSuite root sets #["Honest", "Fields"]
  testRequire (out.exitCode == 0 && has out.stdout ", with --replay-dir") s!"honest suite: {out.stdout}\n{out.stderr}"
  for (mod, detail) in [("Kernel", "suiteKernel"), ("Forge", "Expr.data")] do
    let out ← runSuite root sets #[mod]
    testRequire (out.exitCode == 1 && has out.stderr "replay: refused kernel:" && has out.stderr detail) s!"suite {mod}: {out.stdout}\n{out.stderr}"
  let out ← runSuite root (root / "lean/.lake") #["Honest"]
  testRequire (out.exitCode == 1 && has out.stderr "overlapping entries") s!"overlap: {out.stderr}"
  -- ModuleData.constNames is pointer field 1. Swap two actual name entries.
  compile root sets sets `Names "import Lean\ntheorem namesA : True := trivial\ntheorem namesB : True := trivial\n" []
  let file := sets / "Names.olean"
  let bytes ← IO.FS.readBinFile file
  let rootOffset := bytesWord bytes 88 - bytesWord bytes 80
  let names := bytesWord bytes (rootOffset+16) - bytesWord bytes 80
  let a := bytesWord bytes (names+24)
  let b := bytesWord bytes (names+32)
  IO.FS.writeBinFile file (setWord (setWord bytes (names+24) b) (names+32) a)
  let out ← runSuite root sets #["Names"]
  testRequire (out.exitCode == 1 && has out.stderr "constNames") s!"names: {out.stderr}"
  IO.println "self-test suite honest, kernel, forge, overlap, names: ok"
  IO.println s!"tv-check replay self-test: ok ({plants.size} package variants, N-level plants and suite sets)"

end AchatesProof.TvCheck
