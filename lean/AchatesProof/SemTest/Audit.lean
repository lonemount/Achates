import AchatesProof.FixpointCheck
import AchatesExec.Sem.Tv

/-! The interpreter uses the same div-bottom fixed point as emitted models. -/
#assert_all_jresult_fixpoints_in AchatesExec.Sem.Run

#print axioms Sem.run
#print axioms Sem.tv

open Lean Elab Command in
run_cmd do
  for name in [``Sem.run, ``Sem.tv] do
    let axioms ← liftCoreM (collectAxioms name)
    for ax in axioms do
      unless [``propext, ``Classical.choice, ``Quot.sound].contains ax do
        throwError "{name}: unexpected axiom {ax}"
    logInfo m!"{name}: standard axioms only"
