import AchatesProof.Tv.CallRelation

/-! Heap simulations at method and loop boundaries. The semantic induction
varies the semantic entry; the model induction varies the model block. Neither
direction assumes equality with a result packed in the entry heap. Points may
include raw identities, tree values, entry facts and local forest invariants. -/
namespace Sem.Tv.Reference
open Ir Lean.Order

theorem forward_admissible {A B : Type} (rel : A → B → Prop) (model : JResult B) :
    admissible (fun sem => Simulates .forward rel sem model) :=
  converges_admissible rel model

theorem backward_admissible {A B : Type} (rel : A → B → Prop) (sem : JResult A) :
    admissible (fun model => Simulates .backward rel sem model) :=
  converges_admissible (fun b a => rel a b) sem

/-- A loop's semantic approximant is observed through its caller's fixed
continuation. The relation may include the final heap and preservation facts. -/
theorem after_forward_admissible {A B : Type} (rel : Out A → B → Prop)
    (k : St → Compl → JResult (Out A)) (model : JResult B) :
    admissible (fun sem => Simulates .forward rel (after sem k) model) := by
  apply admissible_flatOrder
  exact converges_div rel model

/-- Backward helper motives may observe the model's region tuple through a
fixed continuation, without identifying that tuple with a semantic state. -/
theorem bind_backward_admissible {A B C : Type} (rel : A → C → Prop)
    (sem : JResult A) (next : B → JResult C) :
    admissible (fun model => Simulates .backward rel sem (model >>= next)) := by
  apply admissible_flatOrder
  exact converges_div (fun c a => rel a c) sem

/-- All method points share the actual interpreter's method induction. Each
callee hypothesis uses the current method approximant, including inside the
completed statement/loop interpreter. Result types may differ between points. -/
theorem methods_forward {P : Type} {R : P → Type} (doc : Doc)
    (method : P → Method) (state : P → St) (valid : P → Prop)
    (rel : (p : P) → Out (Heap × Statics × Option Val) → R p → Prop)
    (model : (p : P) → JResult (R p))
    (step : ∀ calls : WithCalls.Calls,
      (∀ p, valid p → Simulates .forward (rel p) (calls (state p) (method p)) (model p)) →
      ∀ p, valid p → Simulates .forward (rel p)
        (WithCalls.exec doc calls (method p) (state p) (method p).body (finish doc (method p)))
        (model p)) :
    ∀ p, valid p → Simulates .forward (rel p) (runMethod doc (state p) (method p)) (model p) := by
  apply WithCalls.method_induct doc
    (fun calls => ∀ p, valid p → Simulates .forward (rel p) (calls (state p) (method p)) (model p))
  · apply admissible_pi; intro p
    apply admissible_pi; intro _
    apply admissible_apply (fun (_ : St) (f : Method → RunResult) =>
      Simulates .forward (rel p) (f (method p)) (model p)) (state p)
    exact admissible_apply (fun (_ : Method) (sem : RunResult) =>
      Simulates .forward (rel p) sem (model p)) (method p) (forward_admissible (rel p) (model p))
  · intro calls ih p hp
    rw [WithCalls.method_exec]
    exact step calls ih p hp

/-- Backward induction is on the model's least fixed point. An arbitrary
unfolding solution cannot be supplied in place of that fixed point. A point
can carry the method arguments, entry heap and all local invariant witnesses. -/
theorem models_backward {M P : Type} [CCPO M] {A B : P → Type}
    (operator : M → M) (mono : monotone operator)
    (observe : (p : P) → M → JResult (B p))
    (observe_admissible : ∀ p (predicate : JResult (B p) → Prop),
      admissible predicate → admissible (fun model => predicate (observe p model)))
    (valid : P → Prop) (rel : (p : P) → A p → B p → Prop)
    (sem : (p : P) → JResult (A p))
    (step : ∀ model,
      (∀ p, valid p → Simulates .backward (rel p) (sem p) (observe p model)) →
      ∀ p, valid p → Simulates .backward (rel p) (sem p) (observe p (operator model))) :
    ∀ p, valid p → Simulates .backward (rel p) (sem p) (observe p (fix operator mono)) := by
  apply fix_induct mono
    (fun model => ∀ p, valid p → Simulates .backward (rel p) (sem p) (observe p model))
  · exact admissible_pi _ fun p => admissible_pi _ fun _ =>
      observe_admissible p _ (backward_admissible (rel p) (sem p))
  · exact step

/-- Loops retain the current recursive-method entry. Only their own repeat
edge varies in this induction; the body and the enclosing continuation remain
fixed. `valid` includes the forest/identity relation at every repeat point. -/
theorem loops_forward {P : Type} {A B : P → Type} (doc : Doc) (calls : WithCalls.Calls)
    (method : P → Method) (state : P → St) (id : P → Nat) (body : P → List Stmt)
    (valid : P → Prop) (rel : (p : P) → Out (A p) → B p → Prop)
    (next : (p : P) → St → Compl → JResult (Out (A p))) (model : (p : P) → JResult (B p))
    (step : ∀ recur : Method → St → Nat → List Stmt → JResult (Out (St × Compl)),
      (∀ p, valid p → Simulates .forward (rel p)
        (after (recur (method p) (state p) (id p) (body p)) (next p)) (model p)) →
      ∀ p, valid p → Simulates .forward (rel p)
        (WithCalls.exec doc calls (method p) (state p) (body p)
          (loopNextWith (fun s => recur (method p) s (id p) (body p)) (id p) (next p))) (model p)) :
    ∀ p, valid p → Simulates .forward (rel p)
      (after (WithCalls.runLoop doc calls (method p) (state p) (id p) (body p)) (next p)) (model p) := by
  apply WithCalls.loop_induct doc calls
    (fun recur => ∀ p, valid p → Simulates .forward (rel p)
      (after (recur (method p) (state p) (id p) (body p)) (next p)) (model p))
  · apply admissible_pi; intro p
    apply admissible_pi; intro _
    apply admissible_apply (fun (_ : Method) (f : St → Nat → List Stmt → JResult (Out (St × Compl))) =>
      Simulates .forward (rel p) (after (f (state p) (id p) (body p)) (next p)) (model p)) (method p)
    apply admissible_apply (fun (_ : St) (f : Nat → List Stmt → JResult (Out (St × Compl))) =>
      Simulates .forward (rel p) (after (f (id p) (body p)) (next p)) (model p)) (state p)
    apply admissible_apply (fun (_ : Nat) (f : List Stmt → JResult (Out (St × Compl))) =>
      Simulates .forward (rel p) (after (f (body p)) (next p)) (model p)) (id p)
    exact admissible_apply (fun (_ : List Stmt) (sem : JResult (Out (St × Compl))) =>
      Simulates .forward (rel p) (after sem (next p)) (model p)) (body p)
      (after_forward_admissible (rel p) (next p) (model p))
  · intro recur ih p hp
    rw [WithCalls.loopStep_exec]
    exact step recur ih p hp

/-- The public boundary still requires preservation even when model decoding
is undefined. A directional simulation conditional on decoding cannot replace
that unconditional obligation. -/
theorem tv_of_simulations {F : Type} [Fn F] (doc : Doc) (id : String) (fn : F)
    (writes : List Nat) (ws : List Word)
    (signature : sigOk doc id writes ws (sigOfFn F) = true)
    (total : ∀ e, A doc id ws e → ctorEntry doc id e → Heap.typed doc e.heap →
      argsTyped doc id e → ∃ r, Fn.apply fn doc id e = some r)
    (preserve : ∀ e, A doc id ws e → ctorEntry doc id e → Heap.typed doc e.heap →
      keepsReads doc id e (run doc id e.args e.heap e.statics))
    (forward : ∀ e, A doc id ws e → ctorEntry doc id e → Heap.typed doc e.heap →
      ∀ result, Fn.apply fn doc id e = some result →
      Simulates .forward (ResultRel (F := F) doc id writes e) (run doc id e.args e.heap e.statics) result)
    (backward : ∀ e, A doc id ws e → ctorEntry doc id e → Heap.typed doc e.heap →
      ∀ result, Fn.apply fn doc id e = some result →
      Simulates .backward (ResultRel (F := F) doc id writes e) (run doc id e.args e.heap e.statics) result) :
    tv doc id fn writes ws := by
  refine ⟨signature,fun e ha hc ht hargs => ⟨preserve e ha hc ht,total e ha hc ht hargs,?_⟩⟩
  intro result application
  exact agree_of_simulations doc id writes e _ result
    (forward e ha hc ht result application) (backward e ha hc ht result application)

end Sem.Tv.Reference
