import AchatesProof.Templates
import ReviewM8T1b.Models.ShadowDef

/-! M8-T1b review, F1 (b): the same re-resolution, where the name in the current namespace is an
ordinary `def`. `achates_witness exnFree _root_.rv1b_d 3#32` names the root theorem and its
precondition holds at `3#32`, so the witness must be accepted and tagged `rv1b_d`. The model,
`ReviewM8T1b.D.model`, is in the imported model module `ReviewM8T1b.Models.ShadowDef`, a generated
module of this one's (under `ReviewM8T1b.Models`, `ReviewM8T1b` the first component of this module's name). -/

achates_theorem exnFree rv1b_d (a : JInt) where
  (pre := fun a => a = 3#32) (model := _root_.ReviewM8T1b.D.model) := ⟨a, rfl⟩

namespace ReviewM8T1b.D

def rv1b_d : Nat := 0

achates_witness exnFree _root_.rv1b_d 3#32

end ReviewM8T1b.D
