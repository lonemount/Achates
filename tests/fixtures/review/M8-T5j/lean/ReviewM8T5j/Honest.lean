import AchatesProof.Templates
import ReviewM8T5j.Models.Funs

/-! M8-T5j review: honest statements and witnesses, written by the commands, at zero, one and two parameters and for the
four templates (M8-T5:docs/promise/proof-templates.md at 32ad3a4be, sections 1 and 2). The binder names are names the
schemas' notation also uses (`Exists`, `Eq`, `And`, `JResult`) and a keyword (`«end»`): the binder text is now rebuilt from
the recorded `Name` (M8-T5j), and each `#check` holds that the arguments still mean the binders and `r` the schema's own.
Each command runs `verify` on its own output; `Import.lean` runs it again on the imported records. Builds with no message. -/

namespace ReviewM8T5j.Honest
open ReviewM8T5j.Models

def sevenC : JResult JInt := .ok 7#32
def mine2 (a b : JInt) : JResult JInt := .ok (a + b)

achates_theorem exnFree e1 (Exists : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.ReviewM8T5j.Models.h) := ⟨Exists, rfl⟩
achates_witness exnFree e1 0#32

achates_theorem funCorrect f2 (Eq : JInt) («end» : JInt) where
  (pre := fun _ _ => True) (model := _root_.ReviewM8T5j.Models.k) spec := (fun a b => a + b) := rfl
achates_witness funCorrect f2 1#32, 2#32

achates_theorem loopInv l1 (JResult : JInt) where
  (pre := fun _ => True) (model := _root_.ReviewM8T5j.Models.h) post := (fun x r => r = x) witness := (1#32) := by
  refine ⟨fun a _ r hr => ?_, 1#32, rfl⟩
  cases hr; rfl
achates_witness loopInv l1 1#32

achates_theorem equivModel q2 (And : JInt) (b : JInt) where
  (pre := fun _ _ => True) (model := _root_.ReviewM8T5j.Models.k) fn := (mine2) := rfl
achates_witness equivModel q2 0#32, 0#32

achates_theorem equivModel q0 where
  (pre := True) (model := _root_.ReviewM8T5j.Models.seven) fn := (sevenC) := rfl
achates_witness equivModel q0

achates_theorem loopInv l0 where
  (pre := True) (model := _root_.ReviewM8T5j.Models.seven) post := (fun r => r = 7#32) witness := () := by
  exact ⟨fun _ r hr => (JResult.ok.inj hr).symm, 7#32, rfl⟩
achates_witness loopInv l0

/-- info: ReviewM8T5j.Honest.e1 (Exists : JInt) (hpre : Exists = 0#32) : ∃ r, h Exists = JResult.ok r -/
#guard_msgs in
#check e1

/-- info: ReviewM8T5j.Honest.f2 (Eq «end» : JInt) (hpre : True) : k Eq «end» = JResult.ok (Eq + «end») -/
#guard_msgs in
#check f2

/--
info: ReviewM8T5j.Honest.l1 :
  (∀ (JResult : JInt), True → ∀ (r : JInt), h JResult = _root_.JResult.ok r → r = JResult) ∧ ∃ r, h 1#32 = JResult.ok r
-/
#guard_msgs in
#check l1

/-- info: ReviewM8T5j.Honest.q2 (And b : JInt) (hpre : True) : mine2 And b = k And b -/
#guard_msgs in
#check q2

end ReviewM8T5j.Honest
