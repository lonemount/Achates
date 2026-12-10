import AchatesProof.Tv.Convergence

/-! A loop induction rule derived from the whole interpreter's least fixed
point. Its body is the completed semantics; its repeat edge is the induction
approximant. Recursive callees still need the enclosing block's hypothesis.
This projection never infers leastness from an unfolding equation alone. -/
namespace Sem.Tv
open Ir Lean.Order

private theorem fixed_le {A : Type} [CCPO A] (f : A → A) (hf : monotone f)
    (x : A) (hx : f x ⊑ x) : fix f hf ⊑ x := by
  apply fix_induct hf (fun a => a ⊑ x)
  · intro c hc h
    exact csup_le hc h
  · intro a ha
    exact PartialOrder.rel_trans (hf a x ha) hx

/-- A component of a simultaneous least fixed point is itself least when the
other components are fixed at their final values. The upper-bound argument
uses the whole block's leastness, not just its unfolding equation. -/
theorem fix_projection {A B : Type} [CCPO A] [CCPO B]
    (f : A → A) (hf : monotone f) (get : A → B) (put : A → B → A)
    (get_mono : monotone get) (put_mono : ∀ a, monotone (put a))
    (get_put : ∀ a b, get (put a b) = b) (put_get : ∀ a, put a (get a) = a)
    (fill : ∀ a x, a ⊑ x → a ⊑ put x (get a)) :
    get (fix f hf) = fix (fun b => get (f (put (fix f hf) b)))
      (fun a b h => get_mono _ _ (hf _ _ (put_mono _ a b h))) := by
  let x := fix f hf
  let g := fun b => get (f (put x b))
  have hg : monotone g := fun a b h => get_mono _ _ (hf _ _ (put_mono _ a b h))
  let y := fix g hg
  have hy : y ⊑ get x := by
    apply fixed_le g hg (get x)
    have he : g (get x) = get x := by
      simp only [g,put_get]
      exact congrArg get (fix_eq hf).symm
    exact PartialOrder.rel_of_eq he
  have hz : put x y ⊑ x := by
    have h := put_mono x y (get x) hy
    simpa only [put_get] using h
  have hfx : f (put x y) ⊑ x := by
    have h := hf (put x y) x hz
    simpa only [x, ← fix_eq hf] using h
  have hget : get (f (put x y)) = y := (fix_eq hg).symm
  have hpre : f (put x y) ⊑ put x y := by
    simpa only [hget] using fill (f (put x y)) x hfx
  have hx : x ⊑ put x y := fixed_le f hf (put x y) hpre
  apply PartialOrder.rel_antisymm
  · simpa only [get_put] using get_mono x (put x y) hx
  · exact hy

private theorem fix_third {A B C D : Type} [CCPO A] [CCPO B] [CCPO C] [CCPO D]
    (f : (A ×' B ×' C ×' D) → (A ×' B ×' C ×' D)) (hf : monotone f) :
    (fix f hf).2.2.1 = fix
      (fun c => (f ⟨(fix f hf).1,(fix f hf).2.1,c,(fix f hf).2.2.2⟩).2.2.1)
      (by
        intro a b h
        exact (hf ⟨(fix f hf).1,(fix f hf).2.1,a,(fix f hf).2.2.2⟩
          ⟨(fix f hf).1,(fix f hf).2.1,b,(fix f hf).2.2.2⟩
          ⟨PartialOrder.rel_refl,PartialOrder.rel_refl,h,PartialOrder.rel_refl⟩).2.2.1) := by
  apply fix_projection f hf (fun a => a.2.2.1) (fun a c => ⟨a.1,a.2.1,c,a.2.2.2⟩)
  · intro a b h; exact h.2.2.1
  · intro a b c h
    exact ⟨PartialOrder.rel_refl,PartialOrder.rel_refl,h,PartialOrder.rel_refl⟩
  · intros; rfl
  · intros; rfl
  · intro a b h
    exact ⟨h.1,h.2.1,PartialOrder.rel_refl,h.2.2.2⟩

/-- One loop step with the body evaluated by the completed interpreter and
only the repeat edge abstracted. No bound on the number of iterations. -/
def loopStep (doc : Doc)
    (recLoop : Method → St → Nat → List Stmt → JResult (Out (St × Compl)))
    (m : Method) (s : St) (id : Nat) (body : List Stmt) : JResult (Out (St × Compl)) := do
  let out ← runStmts doc m s body
  match out with
  | .fine (s,.normal) => recLoop m s id body
  | .fine (s,.cont target) =>
    if target == id then recLoop m s id body else return .fine (s,.cont target)
  | .fine (s,.brk target) => return .fine (s,if target == id then .normal else .brk target)
  | other => return other

theorem loopStep_mono (doc : Doc) : monotone (loopStep doc) := by
  intro a b h m s id body
  apply MonoBind.bind_mono_right
  intro out
  cases out with
  | stuck => exact PartialOrder.rel_refl
  | fine p =>
    obtain ⟨s,c⟩ := p
    cases c with
    | normal => exact h m s id body
    | cont target =>
      by_cases ht : (target == id) = true
      · simpa only [ht,ite_true] using h m s id body
      · simp only [ht]; exact PartialOrder.rel_refl
    | brk target => exact PartialOrder.rel_refl
    | ret value => exact PartialOrder.rel_refl

/-- Extract the loop component of the interpreter's simultaneous least fixed
point. All other components remain the actual semantics. -/
theorem runLoop_fix (doc : Doc) : runLoop doc = fix (loopStep doc) (loopStep_mono doc) := by
  unfold loopStep
  delta runLoop runStmts runStmts.mutual
  exact fix_third _ _

theorem loop_induct (doc : Doc)
    (motive : (Method → St → Nat → List Stmt → JResult (Out (St × Compl))) → Prop)
    (adm : admissible motive)
    (step : ∀ recLoop, motive recLoop → motive (loopStep doc recLoop)) : motive (runLoop doc) := by
  rw [runLoop_fix]
  exact fix_induct (loopStep_mono doc) motive adm step

/-- A loop continuation whose repeat edge is the induction approximant. -/
def loopNextWith {R : Type} (recur : St → JResult (Out (St × Compl))) (id : Nat)
    (k : St → Compl → JResult (Out R)) (s : St) : Compl → JResult (Out R)
  | .normal => after (recur s) k
  | .cont target => if target == id then after (recur s) k else k s (.cont target)
  | .brk target => k s (if target == id then .normal else .brk target)
  | c => k s c

theorem loopStep_exec {R : Type} (doc : Doc)
    (recLoop : Method → St → Nat → List Stmt → JResult (Out (St × Compl)))
    (m : Method) (s : St) (id : Nat) (body : List Stmt)
    (k : St → Compl → JResult (Out R)) :
    after (loopStep doc recLoop m s id body) k =
      exec doc m s body (loopNextWith (fun s => recLoop m s id body) id k) := by
  rw [loopStep, after_bind, exec]
  cases runStmts doc m s body with
  | div => rfl
  | throw e => rfl
  | ok out =>
    cases out with
    | stuck => rfl
    | fine pair =>
      obtain ⟨s,c⟩ := pair
      cases c <;> simp only [after_ok, loopNextWith]
      case cont target =>
        simp only [JResult.ok_bind]
        split <;> rfl
      all_goals rfl

/-- The forward motive may include the enclosing continuation. Bottom still
makes no convergence claim, so no termination fact is required. -/
theorem after_converges_admissible {R : Type} (k : St → Compl → JResult (Out R))
    (model : JResult (Out R)) :
    admissible (fun run => Converges Eq (after run k) model) := by
  apply admissible_flatOrder
  exact converges_div Eq model

/-- Admissibility of a model result followed by its caller's continuation.
The continuation may decode arbitrary region tuples and exit tags. -/
theorem bind_pack_converges_admissible {A B : Type}
    (encode : B → Option Val) (heap : Heap) (statics : Statics)
    (next : A → JResult B) (sem : JResult (Out (Heap × Statics × Option Val))) :
    admissible (fun run => Converges Eq (pack encode heap statics (run >>= next)) sem) := by
  apply admissible_flatOrder
  exact converges_div Eq sem

theorem model_bind_if {A B : Type} (p : Prop) [Decidable p]
    (yes no : JResult A) (next : A → JResult B) :
    ((if p then yes else no) >>= next) =
      (if p then yes >>= next else no >>= next) := by
  split <;> rfl

/-- The emitter's nullable argument selector preserves the actual value,
including when the value is an opaque earlier call result. -/
theorem model_nullable_selector {A : Type} (value : Option A) :
    (if Java.isnull value then JResult.ok none else .ok value) = JResult.ok value := by
  cases value <;> simp only [Java.isnull_def] <;> rfl

theorem model_nullable_selector_notnull {A : Type} (value : Option A) :
    (if Java.notnull value then JResult.ok value else .ok none) = JResult.ok value := by
  cases value <;> simp only [Java.notnull_def] <;> rfl

theorem model_bind_assoc {A B C : Type} (a : JResult A)
    (f : A → JResult B) (g : B → JResult C) :
    ((a >>= f) >>= g) = (a >>= fun x => f x >>= g) := by
  cases a <;> rfl

end Sem.Tv
