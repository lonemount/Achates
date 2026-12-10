import AchatesProof
import ProofRegression.Models.ReviewNames.Funs
achates_theorem funCorrect loop1_identity (x : JInt) where
  (pre := fun _ => True) (model := _root_.Names.loop1)
  spec := (fun x => x) := by rfl
