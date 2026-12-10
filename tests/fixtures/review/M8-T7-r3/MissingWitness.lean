-- Negative control: an internal-looking name must still need a witness.
import AchatesProof
import ProofRegression.Models.ReviewR3
achates_theorem exnFree _vacuous (x : JInt) where
  (pre := fun (_ : JInt) => False) (model := _root_.ReviewR3.identity) := by
  exact False.elim hpre
