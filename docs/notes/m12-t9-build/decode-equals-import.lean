import AchatesProof.TvCheck.ReplaySelfTest
open AchatesProof.TvCheck
open Lean
partial def files (dir : System.FilePath) : IO (Array System.FilePath) := do
  let mut r := #[]
  for e in ← dir.readDir do
    if ← e.path.isDir then r := r ++ (← files e.path)
    else if e.path.extension == some "olean" then r := r.push e.path
  return r
 def main (args : List String) : IO UInt32 := do
  let mut count := 0
  for arg in args do
    let path := System.FilePath.mk arg
    let paths ← if ← path.isDir then files path else pure #[path]
    for file in paths do
      match OLean.readModule (← IO.FS.readBinFile file) true with
      | .error e => IO.eprintln s!"FAIL {file}: {e}"; return 1
      | .ok m =>
        let (original, _) ← Lean.readModuleData file
        unless m.constants == original.constants && m.imports == original.imports do
          IO.eprintln s!"FAIL {file}: decode/import mismatch"
          return 1
        count := count + m.constants.size
        IO.println s!"OK {file}: {m.constants.size}"
  IO.println s!"decode: {count} constants"
  return 0
