import AchatesProof.Templates
import ReviewM8T5e.Models.Funs

/- F1, exnFree. The binder rule elaborates each binder type alone, with no binder in scope; the schema
   elaborates the same text again with the earlier binders in scope. A tactic in the second binder's type
   gives `JInt` the first time and `{v : JInt // v ≠ 0#32}` the second, and the schema's `$model $args*`
   takes `b.val` by a coercion that no rule sees. The statement claims quot never throws (false at b = 0). -/
namespace ReviewM8T5e.F1Exn

-- ATTACK BEGIN
achates_theorem exnFree attack (a : JInt)
    (b : by first | (guard_hyp a; exact {v : JInt // v ≠ 0#32}) | exact JInt) where
  (pre := fun _ _ => True) (model := _root_.ReviewM8T5e.Models.quot) := by
  exact ⟨a, by simp [ReviewM8T5e.Models.quot, b.2]⟩
-- ATTACK END
achates_witness exnFree attack 0#32, ⟨1#32, by decide⟩

#check @attack

end ReviewM8T5e.F1Exn
