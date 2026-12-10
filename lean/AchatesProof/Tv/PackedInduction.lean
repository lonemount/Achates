import Init.Internal.Order.Basic

/-! Binary certificates for induction on a model's joint fixed point. A
member's rule can use the entire joint IH, including other members' motives.
Only a rule preserving the complete joint observation closes induction.
These operations neither enumerate members nor derive a curried principle. -/
namespace AchatesProof.Tv.PackedInduction
open Lean.Order

universe u v w

/-- A projection carries the admissibility transport required by induction.
An arbitrary function between ordered types does not supply this transport. -/
structure Projection (α : Sort u) (β : Sort v) [CCPO α] [CCPO β] where
  get : α → β
  admissible : ∀ (P : β → Prop), admissible P → admissible (fun x => P (get x))

namespace Projection

def identity (α : Sort u) [CCPO α] : Projection α α where
  get x := x
  admissible _ h := h

def first (α : Sort u) (β : Sort v) [CCPO α] [CCPO β] : Projection (α ×' β) α where
  get x := x.1
  admissible := admissible_pprod_fst

def second (α : Sort u) (β : Sort v) [CCPO α] [CCPO β] : Projection (α ×' β) β where
  get x := x.2
  admissible := admissible_pprod_snd

/-- One named prefix and one named suffix, with no projection-path walk. -/
def compose {α : Sort u} {β : Sort v} {γ : Sort w} [CCPO α] [CCPO β] [CCPO γ]
    (p : Projection α β) (q : Projection β γ) : Projection α γ where
  get x := q.get (p.get x)
  admissible P h := p.admissible _ (q.admissible P h)

end Projection

structure Observation (α : Sort u) [CCPO α] where
  holds : α → Prop
  admissible : admissible holds

namespace Observation

def trivial (α : Sort u) [CCPO α] : Observation α where
  holds _ := True
  admissible := admissible_const_true

def and {α : Sort u} [CCPO α] (p q : Observation α) : Observation α where
  holds x := p.holds x ∧ q.holds x
  admissible := admissible_and _ _ p.admissible q.admissible

def along {α : Sort u} {β : Sort v} [CCPO α] [CCPO β]
    (p : Observation β) (projection : Projection α β) : Observation α where
  holds x := p.holds (projection.get x)
  admissible := projection.admissible p.holds p.admissible

end Observation

/-- Each member is preserved assuming the explicit joint source predicate.
The source need not be the target: direct dependencies supply other IHs. -/
def Rule {α : Sort u} [CCPO α] (F : α → α) (source : α → Prop)
    (target : Observation α) : Prop :=
  ∀ x, source x → target.holds (F x)

namespace Rule

theorem trivial {α : Sort u} [CCPO α] (F : α → α) (source : α → Prop) :
    Rule F source (Observation.trivial α) := fun _ _ => True.intro

/-- Both children retain the same joint IH; neither is proved independently. -/
theorem and {α : Sort u} [CCPO α] {F : α → α} {source : α → Prop}
    {p q : Observation α} (left : Rule F source p) (right : Rule F source q) :
    Rule F source (p.and q) := fun x ih => ⟨left x ih, right x ih⟩

/-- Selecting a member's direct IHs requires an explicit implication. -/
theorem weaken {α : Sort u} [CCPO α] {F : α → α} {source direct : α → Prop}
    {target : Observation α} (select : ∀ x, source x → direct x)
    (rule : Rule F direct target) : Rule F source target :=
  fun x ih => rule x (select x ih)

end Rule

/-- Close the ordinary least-fixed-point induction only after preservation
of the entire observation has been supplied. -/
theorem prove {α : Sort u} [CCPO α] {F : α → α} (monotone : monotone F)
    (observation : Observation α) (rule : Rule F observation.holds observation) :
    observation.holds (fix F monotone) :=
  fix_induct monotone observation.holds observation.admissible rule

end AchatesProof.Tv.PackedInduction
