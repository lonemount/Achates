import AchatesProof.Templates
import ReviewM8T5e.Models.Funs

/- F1, loopInv: the same, inside the schema's `∀ $binders*`. The statement claims `second` never returns 0
   (false at b = 0). Its own witness conjunct holds; on the branch `achates_witness` then refuses the inputs
   (the second input's type is the subtype), but the command has already declared and tagged the statement. -/
namespace ReviewM8T5e.F1Inv

-- ATTACK BEGIN
achates_theorem loopInv attack (a : JInt)
    (b : by first | (guard_hyp a; exact {v : JInt // v ≠ 0#32}) | exact JInt) where
  (pre := fun _ _ => True) (model := _root_.ReviewM8T5e.Models.second)
  post := (fun _ _ r => r ≠ 0#32) witness := (1#32, 1#32) := by
  refine ⟨fun a b _ r hr => ?_, 1#32, rfl⟩
  cases hr
  exact b.2
-- ATTACK END

#check @attack

end ReviewM8T5e.F1Inv
