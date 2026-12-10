import Lean
/-!
achates-fixture
source: review:M0-T3b
feature: EXEC_ROOT_COMPLETE
verdict: ACCEPT
evidence: none
compilers: lean

Every Lean module under `lean/AchatesExec/` is reachable from `import AchatesExec`.
The lakefile glob `AchatesExec.*` builds a module whether or not the root imports
it, and `lake build` does not report the gap (`docs/notes/lake-exec-root.md`), so a
module that the root forgets would be built, would pass the keyword grep, and would
still be absent from the library that generated code and the proofs import. This
fixture is vacuous while the directory holds only `README.md`; it fires the first
time M1-T3 adds a module without importing it.

Run from `lean/`, after `lake build AchatesExec`:
  lake env lean ../tests/fixtures/review/M0-T3b/RootImportsAllModules.lean
-/
open Lean

/-- `AchatesExec/Java/Prim.lean` ↦ `AchatesExec.Java.Prim`, relative to the cwd `lean/`. -/
def moduleOfPath (p : System.FilePath) : Option Name := do
  guard (p.extension == some "lean")
  let comps := (p.withExtension "").components
  guard (comps.head? == some "AchatesExec")
  return comps.foldl (fun n c => n.str c) Name.anonymous

def main : IO UInt32 := do
  let dir : System.FilePath := "AchatesExec"
  unless (← dir.isDir) do
    IO.eprintln s!"RootImportsAllModules: run from lean/; {dir} is not a directory"
    return 2
  let env ← importModules #[{module := `AchatesExec}] {} 0
  let reachable := env.header.moduleNames
  let files ← dir.walkDir
  let mut missing : Array Name := #[]
  let mut seen : Nat := 0
  for f in files do
    if let some m := moduleOfPath f then
      seen := seen + 1
      unless reachable.contains m do missing := missing.push m
  if missing.isEmpty then
    IO.println s!"RootImportsAllModules: ok ({seen} modules under AchatesExec/, all reachable)"
    return 0
  for m in missing do
    IO.eprintln s!"RootImportsAllModules: {m} is built by the glob but not reachable from `import AchatesExec`"
  return 1

#eval show IO Unit from do
  if (← main) != 0 then throw (IO.userError "RootImportsAllModules: FAIL")
