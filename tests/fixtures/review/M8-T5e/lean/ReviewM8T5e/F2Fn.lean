import AchatesProof.Templates
import ReviewM8T5e.Models.Funs

/- F2, equivModel. `$fn` is a constant of the consumer's whose value is `A.even.mutual.2`, which is the model
   `A.odd` itself (its definition, `#print`). The reach walk forbids only `A.odd` and names under it; the
   block's packed definition is under `A.even`. The statement `mine = A.odd` quotes the model. -/
namespace ReviewM8T5e.F2Fn

noncomputable def mine : JInt → JResult Bool := fun x => ReviewM8T5e.Models.A.even.mutual.2 x

-- ATTACK BEGIN
achates_theorem equivModel attack (x : JInt) where
  (pre := fun _ => True) (model := _root_.ReviewM8T5e.Models.A.odd)
  fn := (mine) := by
  with_unfolding_all rfl
-- ATTACK END
achates_witness equivModel attack 0#32

#check @attack

end ReviewM8T5e.F2Fn
