import AchatesProof.Result
import Lean

universe u
namespace AchatesProof

/-- `Spec x P Q`: `x` terminates, and either returns a value satisfying `P` or throws an
exception satisfying `Q`. -/
def Spec {α : Type u} (x : JResult α) (P : α → Prop) (Q : JExn → Prop := fun _ => False) : Prop :=
  match x with
  | .ok a => P a
  | .throw e => Q e
  | .div => False

namespace Spec

variable {α β : Type u} {x : JResult α} {P : α → Prop} {Q : JExn → Prop}

/-- Bind: a spec of the first step, and a spec of the rest for every result it allows.  The
exceptions the first step allows must be ones the whole computation allows. -/
theorem bind {f : α → JResult β} {P' : α → Prop} {Q' : JExn → Prop} {R : β → Prop}
    (hx : Spec x P' Q') (hf : ∀ a, P' a → Spec (f a) R Q) (hq : ∀ e, Q' e → Q e) :
    Spec (x >>= f) R Q := by
  cases x with
  | ok a => exact hf a hx
  | throw e => exact hq e hx
  | div => exact hx.elim

/-- Consequence: the last step of a computation, or any step, with a weaker conclusion. -/
theorem mono {P' : α → Prop} {Q' : JExn → Prop}
    (hx : Spec x P' Q') (hp : ∀ a, P' a → P a) (hq : ∀ e, Q' e → Q e) : Spec x P Q := by
  cases x with
  | ok a => exact hp a hx
  | throw e => exact hq e hx
  | div => exact hx.elim

/-- The end of a computation: the result satisfies the postcondition. -/
theorem pure (a : α) (h : P a) : Spec (Pure.pure a : JResult α) P Q := h

/-- The end of a computation by `throw`: the exception satisfies the exception clause. -/
theorem throw' (e : JExn) (h : Q e) : Spec (JResult.throw e : JResult α) P Q := h

theorem ite {c : Prop} [Decidable c] {t e : JResult α}
    (ht : c → Spec t P Q) (he : ¬c → Spec e P Q) : Spec (if c then t else e) P Q := by
  by_cases h : c
  · simp only [h, ↓reduceIte]; exact ht h
  · simp only [h, ↓reduceIte]; exact he h

theorem dite {c : Prop} [Decidable c] {t : c → JResult α} {e : ¬c → JResult α}
    (ht : ∀ h, Spec (t h) P Q) (he : ∀ h, Spec (e h) P Q) : Spec (if h : c then t h else e h) P Q := by
  by_cases h : c
  · simp only [h, ↓reduceDIte]; exact ht h
  · simp only [h, ↓reduceDIte]; exact he h

end Spec


namespace Spec
variable {α β : Type u} {P : β → Prop} {Q : JExn → Prop}
theorem pure_bind (a : α) (f : α → JResult β) (h : Spec (f a) P Q) :
    Spec (JResult.ok a >>= f) P Q := h

/-- Exact outcomes; divergence cannot satisfy a total specification. -/
theorem iff {α : Type u} (x : JResult α) (P : α → Prop) (Q : JExn → Prop) :
    Spec x P Q ↔ (∃ a, x = .ok a ∧ P a) ∨ (∃ e, x = .throw e ∧ Q e) := by
  cases x <;> simp [Spec]

theorem exact {α : Type u} (x : JResult α) (h : x ≠ .div) :
    Spec x (fun a => x = .ok a) (fun e => x = .throw e) := by
  cases x <;> simp_all [Spec]
end Spec
end AchatesProof
