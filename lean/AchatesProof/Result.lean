import AchatesExec

/-!
# Lemmas about `JResult`

What proofs about emitted models and their loops need from `JResult` (`AchatesExec.Java.Result`):
the reduction of `bind` on each constructor, the inversion of a bind that returned, and the
admissibility of the statements that fixpoint induction (`partial_fixpoint`'s
`<f>.fixpoint_induct`) is used for. The admissibility lemmas are from `Spikes/D2.lean`.

`AchatesExec` holds definitions only (PLAN D7), so these live here.
-/

universe u

namespace JResult

open Lean.Order

variable {α β : Type u}

@[simp] theorem ok_bind (a : α) (f : α → JResult β) : (ok a >>= f) = f a := rfl

@[simp] theorem throw_bind (e : JExn) (f : α → JResult β) :
    ((throw e : JResult α) >>= f) = throw e := rfl

@[simp] theorem div_bind (f : α → JResult β) : ((div : JResult α) >>= f) = div := rfl

/-- Inversion of a successful bind, the basic step of a proof about a model. -/
@[simp] theorem bind_eq_ok_iff (x : JResult α) (f : α → JResult β) (b : β) :
    (x >>= f) = ok b ↔ ∃ a, x = ok a ∧ f a = ok b := by
  cases x <;> simp [bind]

/-- Inversion of a bind that threw. -/
@[simp] theorem bind_eq_throw_iff (x : JResult α) (f : α → JResult β) (e : JExn) :
    (x >>= f) = throw e ↔ x = throw e ∨ ∃ a, x = ok a ∧ f a = throw e := by
  cases x <;> simp [bind]

/-- `x = y → P` is admissible for any result `y` other than `div`. This is what fixpoint
induction needs for statements of the form "if the loop returns `y`, then …". -/
theorem admissible_eq (P : Prop) (y : JResult α) (hy : y ≠ div) :
    admissible (fun (x : JResult α) => x = y → P) := by
  change admissible fun x : FlatOrder (JResult.div : JResult α) => x = .mk _ y → P
  apply admissible_flatOrder
  intro h
  exact absurd h.symm hy

theorem admissible_eq_ok (P : Prop) (y : α) :
    admissible (fun (x : JResult α) => x = ok y → P) :=
  admissible_eq P _ (by intro h; cases h)

theorem admissible_eq_throw (P : Prop) (e : JExn) :
    admissible (fun (x : JResult α) => x = throw e → P) :=
  admissible_eq P _ (by intro h; cases h)

/-- `x = div` is admissible: the bottom is in the set. -/
theorem admissible_eq_div : admissible (fun (x : JResult α) => x = div) := by
  change admissible fun x : FlatOrder (JResult.div : JResult α) => x = .mk _ div
  apply admissible_flatOrder
  rfl

end JResult
