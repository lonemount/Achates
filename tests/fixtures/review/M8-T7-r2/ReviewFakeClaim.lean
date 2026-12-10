import ProofRegression.ReviewFakeModel
set_option achates.modelModules "ProofRegression"
namespace ReviewFakeClaim
achates_theorem funCorrect identity_correct (x : JInt) where
  (pre := fun _ => True) (model := _root_.reviewFake)
  spec := (fun x => x) := by rfl
achates_witness funCorrect identity_correct 0#32
end ReviewFakeClaim
