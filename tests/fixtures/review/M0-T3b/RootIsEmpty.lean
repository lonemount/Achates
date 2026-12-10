import Lean
/-!
achates-fixture
source: review:M0-T3b
feature: EXEC_ROOT_EMPTY
verdict: ACCEPT
evidence: none
compilers: lean

The `AchatesExec` root adds nothing to the trusted base (PLAN §1 rule 4, §13;
`plan/M0-tasks.md` M0-T3b): the built module declares no constant, imports nothing
but `Init` and modules under `AchatesExec/` (the docstring says each module is
imported there; nothing else, so no Mathlib, Aeneas, `Std` or `Lean` enters the
runtime through the root), and records nothing in the environment beyond what a
blank module records plus its module docstring.

Run from `lean/`, after `lake build AchatesExec`:
  lake env lean ../tests/fixtures/review/M0-T3b/RootIsEmpty.lean
Exit status is nonzero on a violation. The extension allow-list below matches the
pinned toolchain (D0, `versions.toml`); a toolchain bump may add a default entry,
which is a reason to re-read this list, never to drop a check.
-/
open Lean

/-- Environment extensions that every module, even a blank one, records an entry in
(checked on Lean v4.34.1 by building an empty file), plus the module-docstring
extension, which the root's `/-! ... -/` block fills. -/
def allowedExtSuffixes : List String :=
  ["moduleDocExt", "modPkgExt", "deprecatedModuleExt", "symbolFrequency", "sineQueNon"]

def main : IO UInt32 := do
  let env ← importModules #[{module := `AchatesExec}] {} 0
  let hdr := env.header
  let mut problems : Array String := #[]
  let mut found := false
  for m in hdr.moduleNames, d in hdr.moduleData do
    if m == `AchatesExec then
      found := true
      if d.constNames.size != 0 then
        problems := problems.push s!"root declares {d.constNames.size} constants: {d.constNames}"
      if d.extraConstNames.size != 0 then
        problems := problems.push s!"root has {d.extraConstNames.size} extra constants: {d.extraConstNames}"
      for i in d.imports do
        if i.module != `Init && i.module.getRoot != `AchatesExec then
          problems := problems.push s!"root imports {i.module}, which is neither Init nor a module under AchatesExec/"
      for (extName, es) in d.entries do
        if es.size > 0 && !(allowedExtSuffixes.any (fun s => extName.toString.endsWith s)) then
          problems := problems.push s!"root records {es.size} entries in extension {extName}"
  if !found then problems := problems.push "module AchatesExec not found after import"
  if problems.isEmpty then
    IO.println "RootIsEmpty: ok"
    return 0
  for p in problems do IO.eprintln s!"RootIsEmpty: {p}"
  return 1

#eval show IO Unit from do
  if (← main) != 0 then throw (IO.userError "RootIsEmpty: FAIL")
