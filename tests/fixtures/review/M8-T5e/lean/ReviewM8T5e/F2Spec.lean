import AchatesProof.Templates
import ReviewM8T5e.Models.Funs

/- F2, funCorrect. `$spec` reads the model's `.ok` value through the block's packed definition
   (`A.even.mutual.2` is `A.odd`): the proof needs nothing about the method. -/
namespace ReviewM8T5e.F2Spec

noncomputable def okVal : JResult Bool → Bool | .ok v => v | _ => false

-- ATTACK BEGIN
achates_theorem funCorrect attack (x : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.ReviewM8T5e.Models.A.odd)
  spec := (fun x => okVal (ReviewM8T5e.Models.A.even.mutual.2 x)) := by
  have h : ReviewM8T5e.Models.A.even.mutual.2 x = ReviewM8T5e.Models.A.odd x := by with_unfolding_all rfl
  subst hpre
  rw [h, ReviewM8T5e.Models.A.odd.eq_1]
  rfl
-- ATTACK END
achates_witness funCorrect attack 0#32

#check @attack

end ReviewM8T5e.F2Spec
