import AchatesProof
import AchatesProof.Tv.Tests
import AchatesProof.Tv.Method
import Lean
open Lean Elab Command
run_cmd do
  let env ← getEnv
  let names := env.constants.fold (init := #[]) fun ns n _ =>
    let u := ((privateToUserName? n).getD n).toString
    if u == "Sem.Tv.scalarAssignment.match_1.eq_1" ||
        u == "Sem.instAbsJInt.match_1.eq_1" || u == "Sem.runStmt.match_29.eq_1" then
      ns.push n else ns
  for n in names do
    let mod := (env.getModuleIdxFor? n).map fun i => env.header.moduleNames[i.toNat]!
    logInfo m!"{n}\t{mod}"
