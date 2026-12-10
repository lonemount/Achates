import AchatesProof.Templates
import ReviewM8T5e.Models.Funs

/- Controls: honest statements over the same models, which the command must keep accepting (a repair that
   refused every two-binder statement, every function of a block or every loopInv would pass the attacks
   for the wrong reason); and the schema instances the attacks were tagged with, shown false. -/
namespace ReviewM8T5e.Controls
open ReviewM8T5e.Models

-- Two plain binders, the honest pre of quot.
achates_theorem exnFree quotOk (a : JInt) (b : JInt) where
  (pre := fun _ b => b ≠ 0#32) (model := _root_.ReviewM8T5e.Models.quot) := by
  exact ⟨a, by simp [ReviewM8T5e.Models.quot, hpre]⟩
achates_witness exnFree quotOk 0#32, 1#32

-- loopInv with two plain binders.
achates_theorem loopInv secondInv (a : JInt) (b : JInt) where
  (pre := fun _ b => b ≠ 0#32) (model := _root_.ReviewM8T5e.Models.second)
  post := (fun _ _ r => r ≠ 0#32) witness := (1#32, 1#32) := by
  refine ⟨fun a b hb r hr => ?_, 1#32, rfl⟩
  cases hr
  exact hb
achates_witness loopInv secondInv 1#32, 1#32

-- A function of a block that is not its first: a model.
achates_theorem exnFree oddOk (x : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.ReviewM8T5e.Models.A.odd) := by
  subst hpre
  exact ⟨false, by rw [ReviewM8T5e.Models.A.odd.eq_1]; rfl⟩
achates_witness exnFree oddOk 0#32

def oddAtZero (_ : JInt) : JResult Bool := .ok false

achates_theorem equivModel oddEquiv (x : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.ReviewM8T5e.Models.A.odd)
  fn := (oddAtZero) := by
  subst hpre
  rw [ReviewM8T5e.Models.A.odd.eq_1]
  rfl
achates_witness equivModel oddEquiv 0#32

achates_theorem funCorrect oddCorrect (x : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.ReviewM8T5e.Models.A.odd)
  spec := (fun _ => false) := by
  subst hpre
  rw [ReviewM8T5e.Models.A.odd.eq_1]
  rfl
achates_witness funCorrect oddCorrect 0#32

-- The instances the attacks claim (the schemas with their holes), each false.
-- F1Exn, F3Exn: exnFree of quot under `fun _ _ => True`.
example : ¬ (∀ (a b : JInt), (fun _ _ => True) a b → ∃ r, quot a b = JResult.ok r) := by
  intro h
  obtain ⟨r, hr⟩ := h 0#32 0#32 trivial
  simp [quot] at hr
-- F1Inv: loopInv of second, post `r ≠ 0`, under `fun _ _ => True`.
example : ¬ ((∀ (a b : JInt), (fun _ _ => True) a b → ∀ (r : JInt), second a b = JResult.ok r →
    (fun _ _ r => r ≠ 0#32) a b r) ∧ ∃ r, second 1#32 1#32 = JResult.ok r) := by
  intro ⟨h, _⟩
  exact h 0#32 0#32 trivial 0#32 rfl rfl
-- F3Inv: loopInv of second, post `False`.
example : ¬ ((∀ (a b : JInt), (fun _ _ => True) a b → ∀ (r : JInt), second a b = JResult.ok r →
    (fun _ _ _ => False) a b r) ∧ ∃ r, second 1#32 1#32 = JResult.ok r) := by
  intro ⟨h, _⟩
  exact h 1#32 1#32 trivial 1#32 rfl
-- F2Fn, F2Spec: the packed definition's second component is the model itself.
example : ∀ x, A.even.mutual.2 x = A.odd x := fun _ => by with_unfolding_all rfl

end ReviewM8T5e.Controls
