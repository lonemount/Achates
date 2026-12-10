-- Positive controls: zero parameters for two other templates, and a normal binder.
import AchatesProof
import ProofRegression.Models.ReviewR3
achates_theorem exnFree zeroFree where
  (pre := True) (model := _root_.ReviewR3.zeroArgs) := by exact ⟨_, rfl⟩
achates_witness exnFree zeroFree
achates_theorem funCorrect zeroCorrect where
  (pre := True) (model := _root_.ReviewR3.zeroArgs)
  spec := (7#32) := by rfl
achates_witness funCorrect zeroCorrect
achates_theorem exnFree named (x : JInt) where
  (pre := fun (_ : JInt) => True) (model := _root_.ReviewR3.identity) := by
  exact ⟨_, rfl⟩
achates_witness exnFree named 0#32
