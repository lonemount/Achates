import AchatesProof
import ProofRegression.Models.java.tricky.AlgoGcdIter.Funs
-- Put this in ProofRegression.lean, imported by a child module.
-- No input can witness this precondition. The statement check must refuse it.
-- The model is the suite's generated AlgoGcdIter (the template's model-module rule wants a model under
-- ProofRegression.Models, and scripts/proof-models.sh --check wants a generated one there).
achates_theorem exnFree rootVacuous (a : JInt) (b : JInt) where
  (pre := fun (_ _ : JInt) => False) (model := _root_.tricky.AlgoGcdIter.gcdEuclid) := by
  contradiction
