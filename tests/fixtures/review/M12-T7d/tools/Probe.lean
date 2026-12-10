import AchatesExec
import AchatesProof.TvCheck.Stages
/-! Driver: every file named in the list T7D_LIST (one path per line) goes through the branch's
`elaborateSource … true` (the admission of a `Types` module and its zero check) in the frontend
environment that stage 1 of the validation uses (the same two imports). One line per file. -/
open Lean AchatesProof.TvCheck

def judgeTypes (env : Environment) (path : System.FilePath) : IO String := do
  try
    let out ← elaborateSource env `Types path (← IO.FS.readFile path) true
    -- a zero definition: `<C>.«#zero»` of type `<C>.«#T»` (the projection of a field named `zero` has the same last name)
    let zeros := out.checked.get.constants.foldStage2 (fun count n ci =>
      match n, ci with
      | .str c "#zero", .defnInfo d => if Expr.equal d.type (mkConst (.str c "#T")) then count + 1 else count
      | _, _ => count) 0
    let all := out.checked.get.constants.foldStage2 (fun count _ _ => count + 1) 0
    return s!"admitted\t{zeros}\t{all}"
  catch e =>
    let parts := e.toString.splitOn "\t"
    return s!"{parts.getD 0 "?"}\t{parts.getD 2 "?"}\t{((parts.drop 3).headD "").take 160 |>.replace "\n" " "}"

#eval show Lean.Elab.Command.CommandElabM Unit from do
  let env ← getEnv
  let some list ← IO.getEnv "T7D_LIST" | throwError "T7D_LIST is not set"
  let mut n := 0
  for line in (← IO.FS.readFile list).splitOn "\n" do
    if line != "" then
      IO.println s!"{line}\t{← judgeTypes env line}"
      n := n + 1
  IO.println s!"probe: {n} files"
