import Lean
import AchatesProof.Compare
import AchatesProof.Runtime
import AchatesProof.Fixpoint
import AchatesProof.Result
import AchatesProof.Bridge

/-! Prints the statement of every theorem of the `AchatesProof` modules imported above, one per line, sorted. Run against two
copies of `lean/` (`lake env lean --run dump_statements.lean`) and compare the outputs: a change of a proof is no change here. The auxiliary `_simp_<n>_<m>` lemmas that `simp` makes are left out: their numbers
depend on the proofs. -/

open Lean Meta

#eval show MetaM Unit from do
  let env ← getEnv
  let mut out : Array String := #[]
  for (n, ci) in env.constants.fold (init := #[]) (fun acc n ci => acc.push (n, ci)) do
    if (`AchatesProof).isPrefixOf n && !n.toString.contains "_simp_" then
      match ci with
      | .thmInfo _ => out := out.push s!"{n} : {← ppExpr ci.type}"
      | _ => pure ()
  for l in out.qsort (· < ·) do IO.println l
