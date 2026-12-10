import AchatesProof.Templates
import AchatesProof.Models.Funs

namespace AchatesProof.TemplateChecks

open Models renaming h → model

def consumer (a : JInt) : JResult JInt := .ok a
def specification (a : JInt) : JInt := a
abbrev precondition (a : JInt) : Prop := a = 0#32

achates_theorem exnFree identity_exn (a : JInt) where
  (pre := precondition) (model := _root_.AchatesProof.Models.h) := by
  exact ⟨a, rfl⟩
achates_witness exnFree identity_exn 0#32

achates_theorem funCorrect identity_correct (a : JInt) where
  (pre := precondition) (model := _root_.AchatesProof.Models.h)
  spec := (specification) := by
  rfl
achates_witness funCorrect identity_correct 0#32

achates_theorem equivModel identity_equiv (a : JInt) where
  (pre := precondition) (model := _root_.AchatesProof.Models.h)
  fn := (consumer) := by
  rfl
achates_witness equivModel identity_equiv 0#32

achates_theorem loopInv identity_inv (a : JInt) where
  (pre := precondition) (model := _root_.AchatesProof.Models.h)
  post := (fun _ r => r = 0#32) witness := (0#32) := by
  constructor
  · intro a ha r hr
    cases hr
    exact ha
  · exact ⟨0#32, rfl⟩
achates_witness loopInv identity_inv 0#32

/- Zero parameters use the same schema, with no spurious Unit argument. -/
achates_theorem exnFree zero_exn where
  (pre := True) (model := _root_.AchatesProof.Models.zero) := by
  exact ⟨0#32, rfl⟩
achates_witness exnFree zero_exn

achates_theorem exnFree r_parameter (x : JInt) where
  (pre := precondition) (model := _root_.AchatesProof.Models.h) := by
  exact ⟨x, rfl⟩
achates_witness exnFree r_parameter 0#32
example : ∀ r, precondition r → ∃ value, model r = JResult.ok value := r_parameter

achates_theorem loopInv r_invariant (x : JInt) where
  (pre := precondition) (model := _root_.AchatesProof.Models.h)
  post := (fun x value => value = x) witness := (0#32) := by
  constructor
  · intro r _ value hv
    cases hv
    rfl
  · exact ⟨0#32, rfl⟩
achates_witness loopInv r_invariant 0#32
example : (∀ r, precondition r → ∀ value, model r = JResult.ok value → value = r) ∧
    (∃ value, model 0#32 = JResult.ok value) := r_invariant

example : ∀ a, precondition a → ∃ r, model a = JResult.ok r := identity_exn
example : ∀ a, precondition a → model a = JResult.ok (specification a) := identity_correct
example : ∀ a, precondition a → consumer a = model a := identity_equiv
example : (∀ a, precondition a → ∀ r, model a = JResult.ok r → r = 0#32) ∧
    (∃ r, model 0#32 = JResult.ok r) := identity_inv

/-- error: model rule: model must be named from _root_ -/
#guard_msgs in
achates_theorem exnFree unrooted (a : JInt) where
  (pre := precondition) (model := model) := by exact ⟨a, rfl⟩

/-- error: Tactic `decide` proved that the proposition
  precondition 1#32
is false -/
#guard_msgs in
achates_witness exnFree identity_exn 1#32

/-- error: witness template differs from theorem template -/
#guard_msgs in
achates_witness exnFree identity_correct 0#32

/-- error: witness must supply exactly the model parameters -/
#guard_msgs in
achates_witness exnFree identity_exn

/-- error: too many witness inputs -/
#guard_msgs in
achates_witness exnFree identity_exn 0#32, 0#32

/-- error: loopInv witness differs from statement witness -/
#guard_msgs in
achates_witness loopInv identity_inv 1#32

section
variable (x : JInt)
/-- error: hole closed/typed rule: Unknown identifier `x` -/
#guard_msgs in
achates_witness exnFree identity_exn x
end

/-- error: unknown Achates template or schema fingerprint -/
#guard_msgs in
@[achates_template "exnFree" "wrong" AchatesProof.Models.h] theorem wrong_hash : True := True.intro

/-- error: binders names rule: distinct names, not r or hpre -/
#guard_msgs in
achates_theorem exnFree duplicate (a : JInt) (a : JInt) where
  (pre := fun _ _ => True) (model := _root_.AchatesProof.Models.k) := by
  exact ⟨a, rfl⟩

end AchatesProof.TemplateChecks
