import AchatesProof.Tv.Control

/-! Two least fixed points, with no termination measure. The relation used in
an induction speaks only about returning and throwing computations. In
particular an equation between the two loop bodies alone is insufficient to
prove the result: both least-fixed-point inductions are required. -/
namespace Sem.Tv
open Lean.Order

/-- Partial simulation. A semantic stuck value can be excluded by choosing a
relation that is false on it. Heap preservation belongs in `rel` on successful
results, so the same induction also supplies the call's preservation clause. -/
def Converges {A B : Type} (rel : A → B → Prop) (left : JResult A) (right : JResult B) : Prop :=
  (∀ a, left = .ok a → ∃ b, right = .ok b ∧ rel a b) ∧
  (∀ e, left = .throw e → right = .throw e)

theorem converges_refl {A : Type} (a : JResult A) : Converges Eq a a := by
  exact ⟨fun v h => ⟨v,h,rfl⟩,fun _ h => h⟩

theorem converges_div {A B : Type} (rel : A → B → Prop) (b : JResult B) :
    Converges rel .div b := by
  constructor <;> intro v h <;> cases h

theorem converges_ok {A B : Type} (rel : A → B → Prop) (a : A) (b : B)
    (h : rel a b) : Converges rel (.ok a) (.ok b) := by
  constructor
  · intro v hv; cases hv; exact ⟨b,rfl,h⟩
  · intro e he; cases he

theorem converges_throw {A B : Type} (rel : A → B → Prop) (e : JExn) :
    Converges rel (.throw e) (.throw e) := by
  constructor
  · intro a h; cases h
  · intro ex h; cases h; rfl

theorem converges_bind {A B C D : Type} (input : A → B → Prop) (output : C → D → Prop)
    (left : JResult A) (right : JResult B) (f : A → JResult C) (g : B → JResult D)
    (h : Converges input left right)
    (step : ∀ a b, input a b → Converges output (f a) (g b)) :
    Converges output (left >>= f) (right >>= g) := by
  constructor
  · intro c hc
    obtain ⟨a,ha,hc⟩ := (JResult.bind_eq_ok_iff _ _ _).mp hc
    obtain ⟨b,hb,hab⟩ := h.1 a ha
    obtain ⟨d,hd,hcd⟩ := (step a b hab).1 c hc
    exact ⟨d,by rw [hb,JResult.ok_bind,hd],hcd⟩
  · intro e he
    rcases (JResult.bind_eq_throw_iff _ _ _).mp he with he | ⟨a,ha,he⟩
    · rw [h.2 e he,JResult.throw_bind]
    · obtain ⟨b,hb,hab⟩ := h.1 a ha
      rw [hb,JResult.ok_bind]
      exact (step a b hab).2 e he

/-- Compose partial simulations without making a claim about divergence. -/
theorem converges_trans {A : Type} (a b c : JResult A)
    (hab : Converges Eq a b) (hbc : Converges Eq b c) : Converges Eq a c := by
  constructor
  · intro x hx
    obtain ⟨y,hy,hxy⟩ := hab.1 x hx
    obtain ⟨z,hz,hyz⟩ := hbc.1 y hy
    exact ⟨z,hz,hxy.trans hyz⟩
  · intro e he
    exact hbc.2 e (hab.2 e he)

/-- Bottom makes no convergence claim, so the property is admissible even
when `right` diverges and when `rel` contains heap or local-state invariants. -/
theorem converges_admissible {A B : Type} (rel : A → B → Prop) (right : JResult B) :
    admissible (fun left => Converges rel left right) := by
  apply admissible_and
  · exact admissible_pi _ fun a => JResult.admissible_eq_ok _ a
  · exact admissible_pi _ fun e => JResult.admissible_eq_throw _ e

/-- Reverse the *direction of computation*, rather than exchanging the two
arguments of a single induction. Both results being `div` is then covered. -/
theorem converges_antisymm {A : Type} (left right : JResult A)
    (forward : Converges Eq left right) (backward : Converges Eq right left) :
    left = right := by
  cases left with
  | ok a =>
    obtain ⟨b,hb,hab⟩ := forward.1 a rfl
    cases hab; exact hb.symm
  | throw e => exact (forward.2 e rfl).symm
  | div =>
    cases right with
    | div => rfl
    | ok b => obtain ⟨a,ha,_⟩ := backward.1 b rfl; cases ha
    | throw e => have h := backward.2 e rfl; cases h

/-- The forward loop induction. This is also usable for the semantics'
mutual block: `S` may be its product of interpreter functions, and `rel` the
conjunction of the four program-point motives. -/
theorem fixpoint_forward {S M : Type} [CCPO S] [CCPO M]
    (semStep : S → S) (modelStep : M → M)
    (semMono : monotone semStep) (modelMono : monotone modelStep)
    (rel : S → M → Prop)
    (adm : admissible (fun s => rel s (fix modelStep modelMono)))
    (step : ∀ s, rel s (fix modelStep modelMono) →
      rel (semStep s) (modelStep (fix modelStep modelMono))) :
    rel (fix semStep semMono) (fix modelStep modelMono) := by
  apply fix_induct semMono (fun s => rel s (fix modelStep modelMono)) adm
  intro s hs
  have h := step s hs
  rw [← fix_eq modelMono] at h
  exact h

/-- The backward loop induction runs over the model's own fixed point. The
semantic fixed point is unfolded by its equation, with no induction on it. -/
theorem fixpoint_backward {S M : Type} [CCPO S] [CCPO M]
    (semStep : S → S) (modelStep : M → M)
    (semMono : monotone semStep) (modelMono : monotone modelStep)
    (rel : S → M → Prop)
    (adm : admissible (fun m => rel (fix semStep semMono) m))
    (step : ∀ m, rel (fix semStep semMono) m →
      rel (semStep (fix semStep semMono)) (modelStep m)) :
    rel (fix semStep semMono) (fix modelStep modelMono) := by
  apply fix_induct modelMono (fun m => rel (fix semStep semMono) m) adm
  intro m hm
  have h := step m hm
  rw [← fix_eq semMono] at h
  exact h

/-- Program-point relation between two families of computations. It relates
states at the two sides without imposing an equality of their representations. -/
def AtPoints {S M A : Type} (sim : S → M → Prop) (sem : S → JResult A)
    (model : M → JResult A) : Prop :=
  ∀ s m, sim s m → Converges Eq (sem s) (model m)

theorem atPoints_admissible {S M A : Type} (sim : S → M → Prop) (model : M → JResult A) :
    admissible (fun sem => AtPoints sim sem model) := by
  exact admissible_pi_apply _ fun _ => admissible_pi _ fun _ =>
    admissible_pi _ fun _ => converges_admissible Eq _

/-- The two-fixpoint loop rule. The forward step uses the semantics' induction
hypothesis with the real model; the backward step uses the model's induction
hypothesis with the real semantics. Both successful values and thrown classes
are compared. Antisymmetry includes divergence on both sides. -/
theorem two_fixpoints {S M A : Type} (sim : S → M → Prop)
    (semStep : (S → JResult A) → S → JResult A)
    (modelStep : (M → JResult A) → M → JResult A)
    (semMono : monotone semStep) (modelMono : monotone modelStep)
    (forward : ∀ f, AtPoints sim f (fix modelStep modelMono) →
      AtPoints sim (semStep f) (modelStep (fix modelStep modelMono)))
    (backward : ∀ g, AtPoints (fun m s => sim s m) g (fix semStep semMono) →
      AtPoints (fun m s => sim s m) (modelStep g) (semStep (fix semStep semMono))) :
    ∀ s m, sim s m → fix semStep semMono s = fix modelStep modelMono m := by
  have hf := fixpoint_forward semStep modelStep semMono modelMono (AtPoints sim)
    (atPoints_admissible sim _) forward
  have hb := fixpoint_backward semStep modelStep semMono modelMono
    (fun f g => AtPoints (fun m s => sim s m) g f)
    (atPoints_admissible (fun m s => sim s m) _) backward
  intro s m h
  exact converges_antisymm _ _ (hf s m h) (hb m s h)

end Sem.Tv
