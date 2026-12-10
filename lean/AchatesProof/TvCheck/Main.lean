import AchatesProof.TvCheck.SelfTest

/-! Run with scripts/lake.sh in the checkout environment; see
docs/notes/m12-t7b.md for the complete command line. -/
open AchatesProof.TvCheck

open Lean Elab Term in
elab "tvCheckCheckout%" : term => do
  let file ← IO.FS.realPath (← getFileName)
  let some dir := file.parent >>= System.FilePath.parent >>= System.FilePath.parent
      >>= System.FilePath.parent
    | throwError "TvCheck source has no checkout parent"
  return toExpr dir.toString

def main (args : List String) : IO UInt32 := do
  let root := System.FilePath.mk tvCheckCheckout%
  try
    match args with
    | ["--self-test"] => selfTest root
    | ["--check-types", dir] => checkGoldenTypes root dir
    | "--replay-modules" :: names =>
      if names.isEmpty || names.any (·.startsWith "--") then return 2
      replayModules root (names.map fun s => (s.splitOn ".").foldl Lean.Name.str Lean.Name.anonymous).toArray
    | "--replay-dir" :: dir :: "--replay-modules" :: names =>
      if names.isEmpty || names.any (·.startsWith "--") then return 2
      replayModules root (names.map fun s => (s.splitOn ".").foldl Lean.Name.str Lean.Name.anonymous).toArray (some dir)
    | ["--package", package, "--manifest", manifest, "--ir", ir] =>
      validate root package manifest ir
    | _ =>
      IO.eprintln "usage: TvCheck/Main.lean --package DIR --manifest FILE --ir FILE | [--replay-dir DIR] --replay-modules M1 [M2 …] | --self-test | --check-types DIR"
      return 2
    return 0
  catch e =>
    IO.eprintln (← exceptionLine e)
    return 1
