import Lean

/-!
M12-T7j review helper (no fixture): the number of `Lean.Elab.Term.elabAsElim` entries of each named
module, read as the statement listing's preflight reads them (an import with `loadExts := false`,
then the module's own entry table). One line `<module>\t<count>` per module; no input code runs.
-/

open Lean

unsafe def main (args : List String) : IO UInt32 := do
  if args.isEmpty then
    IO.eprintln "usage: tags <module>..."
    return 2
  initSearchPath (← findSysroot)
  let wanted := args.map String.toName
  let env ← importModules (wanted.toArray.map fun module => { module := module : Import }) {} (loadExts := false)
  for h : i in [:env.header.moduleNames.size] do
    let module := env.header.moduleNames[i]
    unless wanted.contains module do continue
    let mut count := 0
    for (extension, values) in env.header.moduleData[i]!.entries do
      if extension == `Lean.Elab.Term.elabAsElim then count := count + values.size
    IO.println s!"{module}\t{count}"
  return 0
