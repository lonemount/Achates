import Lean
/-! Reviewer tool (M12-T7h): writes hand-made `.olean` files with the toolchain's own `saveModuleData`, so that a
package or a build state of this set needs neither the CLI nor a Lake build. A helper: it judges nothing.
Usage: Mk.lean (<out.olean> <imports, comma separated, or -> <kind> <constant name>)...   one file for each four words

  thm       one theorem `<name> : True := True.intro`
  bad       one theorem `<name> : False := True.intro`: ill-typed, and no kernel ever saw it
  none      no constant
  garbage   bytes that are no module file (a file that must never be read) -/
open Lean

def name (s : String) : Name := (s.splitOn ".").foldl Name.str Name.anonymous

def write (out imports kind const : String) : IO Bool := do
  if let some dir := (System.FilePath.mk out).parent then IO.FS.createDirAll dir
  let imports := if imports == "-" then #[] else (imports.splitOn ",").toArray.map fun m => ({ module := name m } : Import)
  let save (cs : Array ConstantInfo) : IO Unit :=
    saveModuleData out `Mk { isModule := false, imports, constNames := cs.map (·.name), constants := cs, extraConstNames := #[], entries := #[] }
  let thm (type : Name) : ConstantInfo :=
    .thmInfo { name := name const, levelParams := [], type := mkConst type, value := mkConst ``True.intro, all := [name const] }
  match kind with
  | "thm" => save #[thm ``True]
  | "bad" => save #[thm ``False]
  | "none" => save #[]
  | "garbage" => IO.FS.writeFile out "M12-T7h: not a module file; a run that reads it is a finding\n"
  | _ => return false
  return true

def main (args : List String) : IO UInt32 := do
  let mut rest := args
  while !rest.isEmpty do
    let out :: imports :: kind :: const :: more := rest
      | do IO.eprintln "usage: Mk.lean (<out.olean> <imports|-> <kind> <constant>)..."; return 2
    unless ← write out imports kind const do
      IO.eprintln s!"Mk.lean: unknown kind {kind}"; return 2
    rest := more
  return 0
