-- Reviewer witness for M12-T9 finding F1 (NOT an achates-fixture: a tool run by run.sh).
-- Runs the pinned toolchain's own `Lean.Kernel.Environment.replay` — the code
-- the M12-T9 design calls — with base L = `AchatesProof` (the design's library
-- environment) and package P = `ForgeP`, replaying every constant of P whose
-- name L lacks (the design's set N) onto L. Prints whether the replay accepts
-- the forged safe declaration `ForgeP.U`. On the branch's toolchain it ACCEPTS,
-- which is the finding: the replay cannot catch build-time metadata forgery.
import Lean
import Lean.Replay
open Lean

unsafe def main : IO UInt32 := do
  initSearchPath (← findSysroot)
  enableInitializersExecution
  let base ← importModules #[{ module := `AchatesProof }] {} (loadExts := false)
  let pkg  ← importModules #[{ module := `ForgeP }] {} (loadExts := false)
  let n : Std.HashMap Name ConstantInfo :=
    pkg.constants.map₁.fold (fun acc k ci => if base.contains k then acc else acc.insert k ci) {}
  unless n.contains `ForgeP.U do
    IO.println "FORGE-ABSENT"; return 2
  try
    let _ ← base.toKernelEnv.replay n
    IO.println "REPLAY-ACCEPTED"; return 0
  catch e =>
    IO.println s!"REPLAY-REFUSED {(toString e).replace "\n" " " |>.take 160}"; return 1
