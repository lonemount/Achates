/-
M8-T5h (plan/M8-tasks.md, "M8-T5h", item 4): the attributes of the pinned toolchain's core, as the environment of `import Lean` and `import Std` holds them.

  env -C lean lake env lean --run <this file>

  attribute<TAB><name>      each name `Lean.getAttributeNames` gives, with the imported modules' initializers run (so that the attributes a module registers
                            with `initialize` are there, as well as the builtin ones)
  attr_token<TAB><token>    each leading token of the parser category `attr` (the form a file writes after `@[`: `simproc`, not the registered name `simprocAttr`)
-/
import Lean
open Lean Parser

unsafe def main : IO UInt32 := do
  initSearchPath (← findSysroot)
  enableInitializersExecution
  let env ← importModules #[{ module := `Lean }, { module := `Std }] {} (loadExts := true)
  for n in ((getAttributeNames env).map toString).toArray.qsort (· < ·) do IO.println s!"attribute\t{n}"
  let some cat := (parserExtension.getState env).categories.find? `attr | IO.eprintln "no category attr"; return 1
  for t in (cat.tables.leadingTable.toList.map fun (k, _) => k.toString).toArray.qsort (· < ·) do IO.println s!"attr_token\t{t}"
  return 0
