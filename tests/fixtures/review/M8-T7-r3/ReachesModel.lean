-- Negative control: pre may not obtain its value from the model.
import AchatesProof
import ProofRegression.Models.ReviewR3
achates_theorem exnFree reaches (x : JInt) where
  (pre := fun (x : JInt) => ReviewR3.identity x = .ok x)
  (model := _root_.ReviewR3.identity) := by exact ⟨x, hpre⟩
