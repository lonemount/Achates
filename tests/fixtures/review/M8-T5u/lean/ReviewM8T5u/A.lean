import AchatesProof.Templates
import ReviewM8T5u.Models.M

/-! M8-T5u review: the statement module. Every statement has the precondition `True`, so any of them could be witnessed;
which ones are is the point. Names in comments: `<TAB>` and `<LF>` stand for the bytes in the source. -/
namespace ReviewM8T5u.A

-- A pair in this module.
achates_theorem exnFree s (x : JInt) where
  (pre := fun _ => True) (model := _root_.ReviewM8T5u.Models.h) := by exact ⟨x, rfl⟩
achates_witness exnFree s 0#32

-- Twins by unescaped text: «x.y» (one component) is witnessed, x.y (two components) is not. Both print `ReviewM8T5u.A.x.y`
-- by `Name.toString (escape := false)`.
achates_theorem exnFree «x.y» (x : JInt) where
  (pre := fun _ => True) (model := _root_.ReviewM8T5u.Models.h) := by exact ⟨x, rfl⟩
achates_witness exnFree «x.y» 0#32
namespace x
achates_theorem exnFree y (x : JInt) where
  (pre := fun _ => True) (model := _root_.ReviewM8T5u.Models.h) := by exact ⟨x, rfl⟩
end x

-- Twins by the old listing's blanking (`oneLine`: a tab or a line break is a blank): «p q» is witnessed, «p<TAB>q» and
-- «p<LF>q» are not.
achates_theorem exnFree «p q» (x : JInt) where
  (pre := fun _ => True) (model := _root_.ReviewM8T5u.Models.h) := by exact ⟨x, rfl⟩
achates_witness exnFree «p q» 0#32
achates_theorem exnFree «p	q» (x : JInt) where
  (pre := fun _ => True) (model := _root_.ReviewM8T5u.Models.h) := by exact ⟨x, rfl⟩
achates_theorem exnFree «p
q» (x : JInt) where
  (pre := fun _ => True) (model := _root_.ReviewM8T5u.Models.h) := by exact ⟨x, rfl⟩

-- Witnessed only in other modules (ReviewM8T5u.B, ReviewM8T5u.A.Sub).
achates_theorem exnFree onlyB (x : JInt) where
  (pre := fun _ => True) (model := _root_.ReviewM8T5u.Models.h) := by exact ⟨x, rfl⟩

private def hidden : Nat := 1

end ReviewM8T5u.A
