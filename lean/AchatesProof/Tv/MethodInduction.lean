import AchatesProof.Tv.LoopInduction
import Lean

/-! Separate method recursion from statement and loop recursion, preserving
leastness on both sides. These rules use the interpreter's simultaneous fixed
point; an unfolding equation alone would also admit spurious terminating runs. -/
namespace Sem.Tv
open Ir Lean.Order

private theorem prefix_bound {A : Type} [CCPO A] (f : A → A) (hf : monotone f)
    (x : A) (hx : f x ⊑ x) : fix f hf ⊑ x := by
  apply fix_induct hf (fun a => a ⊑ x)
  · intro c hc h
    exact csup_le hc h
  · intro a ha
    exact PartialOrder.rel_trans (hf a x ha) hx

/-- Complete the internal interpreter while keeping the method entry abstract. -/
noncomputable def internalFix {A B : Type} [CCPO A] [CCPO B]
    (f : (A ×' B) → (A ×' B)) (hf : monotone f) (b : B) : A :=
  fix (fun a => (f ⟨a,b⟩).1)
    (fun a a' h => (hf ⟨a,b⟩ ⟨a',b⟩ ⟨h,PartialOrder.rel_refl⟩).1)

theorem internalFix_eq {A B : Type} [CCPO A] [CCPO B]
    (f : (A ×' B) → (A ×' B)) (hf : monotone f) (b : B) :
    internalFix f hf b = (f ⟨internalFix f hf b,b⟩).1 :=
  fix_eq _

theorem internalFix_mono {A B : Type} [CCPO A] [CCPO B]
    (f : (A ×' B) → (A ×' B)) (hf : monotone f) : monotone (internalFix f hf) := by
  intro b b' h
  apply prefix_bound _ _ (internalFix f hf b')
  have hb := (hf ⟨internalFix f hf b',b⟩ ⟨internalFix f hf b',b'⟩
    ⟨PartialOrder.rel_refl,h⟩).1
  exact PartialOrder.rel_trans hb (PartialOrder.rel_of_eq (internalFix_eq f hf b').symm)

/-- The outer step executes a method with the completed internal interpreter
for the current recursive-method approximant. -/
noncomputable def methodStep {A B : Type} [CCPO A] [CCPO B]
    (f : (A ×' B) → (A ×' B)) (hf : monotone f) (b : B) : B :=
  (f ⟨internalFix f hf b,b⟩).2

theorem methodStep_mono {A B : Type} [CCPO A] [CCPO B]
    (f : (A ×' B) → (A ×' B)) (hf : monotone f) : monotone (methodStep f hf) := by
  intro b b' h
  exact (hf _ _ ⟨internalFix_mono f hf b b' h,h⟩).2

/-- Bekić decomposition of the whole least fixed point. The order arguments
prove leastness of both nested fixed points, including mutual divergence. -/
theorem fix_methods {A B : Type} [CCPO A] [CCPO B]
    (f : (A ×' B) → (A ×' B)) (hf : monotone f) :
    fix f hf =
      let methods := fix (methodStep f hf) (methodStep_mono f hf)
      ⟨internalFix f hf methods,methods⟩ := by
  let z := fix f hf
  let methods := fix (methodStep f hf) (methodStep_mono f hf)
  let x : A ×' B := ⟨internalFix f hf methods,methods⟩
  have he : f x = x := by
    apply PProd.ext
    · exact (internalFix_eq f hf methods).symm
    · exact (fix_eq (methodStep_mono f hf)).symm
  have hz : z ⊑ x := prefix_bound f hf x (PartialOrder.rel_of_eq he)
  have ha : internalFix f hf z.2 ⊑ z.1 := by
    apply prefix_bound _ _ z.1
    exact PartialOrder.rel_of_eq (congrArg PProd.fst (fix_eq hf).symm)
  have hb : methodStep f hf z.2 ⊑ z.2 := by
    have h := (hf ⟨internalFix f hf z.2,z.2⟩ z ⟨ha,PartialOrder.rel_refl⟩).2
    exact PartialOrder.rel_trans h (PartialOrder.rel_of_eq (congrArg PProd.snd (fix_eq hf).symm))
  have hm : methods ⊑ z.2 := prefix_bound _ _ z.2 hb
  apply PartialOrder.rel_antisymm hz
  exact ⟨PartialOrder.rel_trans (internalFix_mono f hf methods z.2 hm) ha,hm⟩

/-- Forward method induction over the whole semantic block. The internal
arrays, statements and loops use the current method approximant, rather than
silently calling the completed method interpreter. -/
theorem methods_induct {A B : Type} [CCPO A] [CCPO B]
    (f : (A ×' B) → (A ×' B)) (hf : monotone f)
    (motive : B → Prop) (adm : admissible motive)
    (step : ∀ methods, motive methods → motive (methodStep f hf methods)) :
    motive (fix f hf).2 := by
  rw [fix_methods]
  exact fix_induct (methodStep_mono f hf) motive adm step

/-- Reassociate the three internal interpreter entries and the method entry.
The mapping and its inverse preserve the pointwise order exactly. -/
def groupStep {A B C D : Type}
    (f : (A ×' B ×' C ×' D) → (A ×' B ×' C ×' D))
    (x : (A ×' B ×' C) ×' D) : (A ×' B ×' C) ×' D :=
  let out := f ⟨x.1.1,x.1.2.1,x.1.2.2,x.2⟩
  ⟨⟨out.1,out.2.1,out.2.2.1⟩,out.2.2.2⟩

theorem groupStep_mono {A B C D : Type} [CCPO A] [CCPO B] [CCPO C] [CCPO D]
    (f : (A ×' B ×' C ×' D) → (A ×' B ×' C ×' D)) (hf : monotone f) :
    monotone (groupStep f) := by
  intro a b h
  have out := hf ⟨a.1.1,a.1.2.1,a.1.2.2,a.2⟩ ⟨b.1.1,b.1.2.1,b.1.2.2,b.2⟩
    ⟨h.1.1,h.1.2.1,h.1.2.2,h.2⟩
  exact ⟨⟨out.1,out.2.1,out.2.2.1⟩,out.2.2.2⟩

theorem fix_fourth {A B C D : Type} [CCPO A] [CCPO B] [CCPO C] [CCPO D]
    (f : (A ×' B ×' C ×' D) → (A ×' B ×' C ×' D)) (hf : monotone f) :
    (fix f hf).2.2.2 =
      fix (methodStep (groupStep f) (groupStep_mono f hf))
        (methodStep_mono (groupStep f) (groupStep_mono f hf)) := by
  let get := fun (x : A ×' B ×' C ×' D) => (⟨⟨x.1,x.2.1,x.2.2.1⟩,x.2.2.2⟩ : (A ×' B ×' C) ×' D)
  let put := fun (_ : A ×' B ×' C ×' D) (x : (A ×' B ×' C) ×' D) =>
    (⟨x.1.1,x.1.2.1,x.1.2.2,x.2⟩ : A ×' B ×' C ×' D)
  have hget : monotone get := by
    intro a b h
    exact ⟨⟨h.1,h.2.1,h.2.2.1⟩,h.2.2.2⟩
  have hput : ∀ a, monotone (put a) := by
    intro a b c h
    exact ⟨h.1.1,h.1.2.1,h.1.2.2,h.2⟩
  have he := fix_projection f hf get put hget hput
    (by intros; rfl) (by intros; rfl)
    (by intros; exact PartialOrder.rel_refl)
  have hg : get (fix f hf) = fix (groupStep f) (groupStep_mono f hf) := he
  have hm := congrArg PProd.snd (fix_methods (groupStep f) (groupStep_mono f hf))
  exact (congrArg PProd.snd hg).trans hm

/-- The four entries of the executable interpreter's simultaneous block. -/
abbrev Interpreter :=
  (Method → St → List Stmt → JResult (Out (St × Compl))) ×'
  (Method → St → Stmt → JResult (Out (St × Compl))) ×'
  (Method → St → Nat → List Stmt → JResult (Out (St × Compl))) ×'
  (St → Method → JResult (Out (Heap × Statics × Option Val)))

/-- Read the pinned elaborator's operator and monotonicity proof. Both aliases
are checked below against the actual executable interpreter by definitional
equality; a changed compiler representation is rejected here. -/
private def interpreterOperator (proof : Bool) : Lean.Elab.Term.TermElabM Lean.Expr := do
  let .defnInfo info ← Lean.getConstInfo ``Sem.runStmts.mutual
    | Lean.throwError "interpreter mutual block is not a definition"
  let .lam name type body binder := info.value
    | Lean.throwError "interpreter mutual block has no document parameter"
  unless body.isAppOfArity ``Lean.Order.fix 4 do
    Lean.throwError "interpreter mutual block is not one least fixed point"
  return .lam name type body.getAppArgs[if proof then 3 else 2]! binder

open Lean Elab Term in
elab "interpreter_operator%" : term => interpreterOperator false
open Lean Elab Term in
elab "interpreter_monotone%" : term => interpreterOperator true

noncomputable def interpreterStep : Doc → Interpreter → Interpreter := interpreter_operator%

theorem interpreterStep_mono : ∀ doc, monotone (interpreterStep doc) := interpreter_monotone%

theorem interpreter_fix (doc : Doc) :
    runStmts.mutual doc = fix (interpreterStep doc) (interpreterStep_mono doc) := rfl

end Sem.Tv

namespace Sem.Tv.WithCalls
open Ir Lean.Order

abbrev Calls := St → Method → JResult (Out (Heap × Statics × Option Val))

/- The internal entries are projections of the original semantic operator.
No copy of the executable semantics is used to define them. -/
@[irreducible] noncomputable def internals (doc : Doc) (calls : Calls) :=
  internalFix (groupStep (interpreterStep doc))
    (groupStep_mono _ (interpreterStep_mono doc)) calls

noncomputable def runStmts (doc : Doc) (calls : Calls) := (internals doc calls).1
noncomputable def runStmt (doc : Doc) (calls : Calls) := (internals doc calls).2.1
noncomputable def runLoop (doc : Doc) (calls : Calls) := (internals doc calls).2.2

theorem runStmts_eq (doc : Doc) (calls : Calls) (m : Method) (s : St) (body : List Stmt) :
      runStmts doc calls m s body =

    match body with
    | [] => .ok (.fine (s, .normal))
    | stmt :: rest => do
      let out ← runStmt doc calls m s stmt
      match out with
      | .stuck => return .stuck
      | .fine (s, .normal) => runStmts doc calls m s rest
      | .fine other => return .fine other := by
  delta runStmts runStmt runLoop internals
  exact congrArg (fun x => x.1 m s body)
    (internalFix_eq (groupStep (interpreterStep doc)) (groupStep_mono _ (interpreterStep_mono doc)) calls)

theorem runStmt_eq (doc : Doc) (calls : Calls) (m : Method) (s : St) (stmt : Stmt) :
      runStmt doc calls m s stmt =

    match callNode stmt with
    -- cites: 3.3 call: "Evaluate the `args`, left to right"
    -- IR §7.2: a refused record cannot be bypassed by a runtime model.
    | some (destination, target, args) =>
      match evalArgs doc s args with
      | none => .ok .stuck
      | some vs =>
        match findMethod doc target with
        | some (.refused _ _) => .ok .stuck
        | some (.lifted callee) =>
          match callEntry doc s callee vs with
          | none => .ok .stuck
          | some entry => do
            let out ← calls entry callee
            match out with
            | .stuck => return .stuck
            | .fine (heap, statics, v) =>
              return finishCall s { s with heap, statics } destination v
        | none => do
          let out ← runJdk s target vs
          match out with
          | .stuck => return .stuck
          | .fine (after, v) => return finishCall s after destination v
    | none =>
      match stmt with
      -- cites: 3.3 assign: "Evaluate `value`, then set"
      -- cites: 3.3 narrow: "An `assign` can have"
      -- cites: 4.1 narrow: "A `narrow: true` assignment denotes the same object"
      | .assign name e _ =>
        match evalAssign doc s e with
        | none => .ok .stuck
        | some (s, v) => .ok (.fine (s.bind name v, .normal))
      -- cites: 3.3 store: "Evaluate `value` and"
      | .store p e =>
        match evalE doc s e >>= storePlace doc s p with
        | none => .ok .stuck
        | some s => .ok (.fine (s, .normal))
      -- cites: 3.3 check.divisor: "Evaluate `divisor`. If it"
      | .checkDivisor e =>
        match evalE doc s e with
        | some (.int d) => do
          let _ ← Java.checkDivisor d
          return .fine (s, .normal)
        | some (.long d) => do
          let _ ← Java.checkDivisor d
          return .fine (s, .normal)
        | _ => .ok .stuck
      -- cites: 3.3 check.nonnull: "Evaluate `place`. If it"
      | .checkNonnull (.local n) =>
        match lookup s.locals n with
        | some (.ref r) => do
          let _ ← Java.checkNonnull r
          return .fine (s, .normal)
        | _ => .ok .stuck
      -- cites: 3.3 check.index: "Evaluate `array` and `index`"
      | .checkIndex p e =>
        match arrayAt s p, evalE doc s e with
        | some (_, _, a), some (.int i) => do
          let _ ← a.checkIndex i
          return .fine (s, .normal)
        | _, _ => .ok .stuck
      -- cites: 3.3 check.newsize: "Evaluate `length`. If it"
      | .checkNewsize e =>
        match evalE doc s e with
        | some (.int n) => do
          let _ ← Java.checkNewsize n
          return .fine (s, .normal)
        | _ => .ok .stuck
      -- cites: 3.3 return: "Evaluate `value`, if there"
      | .ret none => .ok (.fine (s, .ret none))
      | .ret (some e) =>
        match evalE doc s e with
        | none => .ok .stuck
        | some v => .ok (.fine (s, .ret (some v)))
      -- cites: 3.3 throw: "The method ends by throwing"
      | .throw cls =>
        match exnOf doc cls with
        | none => .ok .stuck
        | some exn => .throw exn
      -- cites: 3.3 if: "Evaluate `cond`. Run `then`"
      | .ite c yes no =>
        match evalC doc s c with
        | none => .ok .stuck
        | some b => runStmts doc calls m s (if b then yes else no)
      -- cites: 3.3 switch: "Evaluate `selector`. Run the"
      | .switch e cs default =>
        match evalE doc s e with
        | some (.int v) =>
          match selectCase v default cs with
          | none => .ok .stuck
          | some body => runStmts doc calls m s body
        | _ => .ok .stuck
      -- cites: 3.3 loop: "Run `body`, and again"
      | .loop id body => runLoop doc calls m s id body
      -- cites: 3.3 block: "Run `body`. A `break`"
      | .block id body => do
        let out ← runStmts doc calls m s body
        match out with
        | .fine (s, .brk t) => return .fine (s, if t == id then .normal else .brk t)
        | other => return other
      -- cites: 3.3 break: "Leave every statement up"
      | .brk t => .ok (.fine (s, .brk t))
      -- cites: 3.3 continue: "Leave every statement up"
      | .cont t => .ok (.fine (s, .cont t))
      -- cites: 3.3 outlined: "Run the `body` of"
      | .outlined id =>
        match m.outlines.find? (fun o => o.id == id) with
        | none => .ok .stuck
        | some outline => runStmts doc calls m s outline.body
      | _ => .ok .stuck := by
  delta runStmts runStmt runLoop internals
  exact congrArg (fun x => x.2.1 m s stmt)
    (internalFix_eq (groupStep (interpreterStep doc)) (groupStep_mono _ (interpreterStep_mono doc)) calls)

theorem runLoop_eq (doc : Doc) (calls : Calls) (m : Method) (s : St) (id : Nat) (body : List Stmt) :
      runLoop doc calls m s id body =
 do
    let out ← runStmts doc calls m s body
    match out with
    | .fine (s, .normal) => runLoop doc calls m s id body
    | .fine (s, .cont target) =>
      if target == id then runLoop doc calls m s id body else return .fine (s, .cont target)
    | .fine (s, .brk target) =>
      return .fine (s, if target == id then .normal else .brk target)
    | other => return other := by
  delta runStmts runStmt runLoop internals
  exact congrArg (fun x => x.2.2 m s id body)
    (internalFix_eq (groupStep (interpreterStep doc)) (groupStep_mono _ (interpreterStep_mono doc)) calls)

noncomputable def method (doc : Doc) (calls : Calls) (s : St) (m : Method) :
    JResult (Out (Heap × Statics × Option Val)) := do
  let out ← runStmts doc calls m s m.body
  match out with
  | .fine (s,.ret v) =>
    if returnOk doc s m v then return .fine (s.heap,s.statics,v) else return .stuck
  | _ => return .stuck


/-- The outer step is definitionally the executable block's regrouped step.
The projected internal entries therefore cannot silently change its
meaning; this theorem compares the complete step, including unsupported nodes. -/
theorem method_step (doc : Doc) :
    method doc = methodStep (groupStep (interpreterStep doc))
      (groupStep_mono _ (interpreterStep_mono doc)) := by
  delta method runStmts internals
  rfl

theorem method_mono (doc : Doc) : monotone (method doc) := by
  rw [method_step]
  exact methodStep_mono (groupStep (interpreterStep doc)) (groupStep_mono _ (interpreterStep_mono doc))

private theorem fix_congr {A : Type} [CCPO A] (f g : A → A)
    (hf : monotone f) (hg : monotone g) (h : f = g) : fix f hf = fix g hg := by
  cases h
  rfl

/-- The actual method interpreter is the least fixed point of the outer
method step, whose loops and statement arrays use the same approximant. -/
theorem runMethod_fix (doc : Doc) :
    Sem.runMethod doc = fix (method doc) (method_mono doc) := by
  delta Sem.runMethod
  change (Sem.runStmts.mutual doc).2.2.2 = _
  rw [interpreter_fix]
  exact (fix_fourth (interpreterStep doc) (interpreterStep_mono doc)).trans
    (fix_congr _ _ _ _ (method_step doc).symm)

theorem method_induct (doc : Doc) (motive : Calls → Prop) (adm : admissible motive)
    (step : ∀ calls, motive calls → motive (method doc calls)) :
    motive (Sem.runMethod doc) := by
  rw [runMethod_fix]
  exact fix_induct (method_mono doc) motive adm step

end Sem.Tv.WithCalls
