-- F3: a distinct binder name not reserved by the package. Expected: builds.
import AchatesProof
import ProofRegression.Models.ReviewR3
achates_theorem exnFree named (achatesInput : JInt) where
  (pre := fun (_ : JInt) => True) (model := _root_.ReviewR3.identity) := by
  exact ⟨_, rfl⟩
achates_witness exnFree named 0#32
