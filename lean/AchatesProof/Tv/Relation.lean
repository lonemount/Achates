import AchatesProof.Tv.HeapStep
import AchatesProof.Tv.Forest

/-! Reference models return trees, while the interpreter returns heap
identities. Equality of packed scalar results is therefore not their boundary
relation. Keep the existing two independent convergence directions, with a
relation on successful values that excludes stuck and retains preservation. -/
namespace Sem.Tv.Reference
open Ir

def Simulates {A B : Type} (direction : Direction) (rel : A → B → Prop)
    (sem : JResult A) (model : JResult B) : Prop :=
  match direction with
  | .forward => Converges rel sem model
  | .backward => Converges (fun b a => rel a b) model sem

/-- This is only the successful-result boundary. Preservation when the model
application is undefined is still a separate obligation of `Sem.tv`. -/
def ResultRel {F : Type} [Fn F] (doc : Doc) (id : String) (writes : List Nat)
    (entry : Entry) (out : Out (Heap × Statics × Option Val)) (model : Fn.Result F) : Prop :=
  Agree (F := F) doc id writes entry (.ok out) (.ok model) ∧
    keepsReads doc id entry (.ok out)

theorem resultRel_stuck {F : Type} [Fn F] (doc : Doc) (id : String)
    (writes : List Nat) (e : Entry) (r : Fn.Result F) :
    ¬ ResultRel (F := F) doc id writes e .stuck r := fun h => h.1

/-- A successful continuation may use the equation of the actual semantic
execution, for example to apply its independently proved frame theorem. -/
theorem remember_success_forward {A B : Type} (rel : A → B → Prop)
    (sem : JResult A) (model : JResult B) (proof : Simulates .forward rel sem model) :
    Simulates .forward (fun a b => rel a b ∧ sem = .ok a) sem model := by
  refine ⟨?_,proof.2⟩
  intro a ha
  obtain ⟨b,hb,related⟩ := proof.1 a ha
  exact ⟨b,hb,related,ha⟩

theorem remember_success_backward {A B : Type} (rel : A → B → Prop)
    (sem : JResult A) (model : JResult B) (proof : Simulates .backward rel sem model) :
    Simulates .backward (fun a b => rel a b ∧ sem = .ok a) sem model := by
  refine ⟨?_,proof.2⟩
  intro b hb
  obtain ⟨a,ha,related⟩ := proof.1 b hb
  exact ⟨a,ha,related,ha⟩

/-- Both implications are essential: the forward one alone permits the
semantic bottom even when the model returns. No termination measure occurs. -/
theorem agree_of_simulations {F : Type} [Fn F] (doc : Doc) (id : String)
    (writes : List Nat) (e : Entry) (sem : RunResult) (model : JResult (Fn.Result F))
    (hf : Simulates .forward (ResultRel (F := F) doc id writes e) sem model)
    (hb : Simulates .backward (ResultRel (F := F) doc id writes e) sem model) :
    Agree (F := F) doc id writes e sem model := by
  cases sem with
  | ok out =>
    obtain ⟨r,hr,hrel⟩ := hf.1 out rfl
    rw [hr]
    exact hrel.1
  | throw exn =>
    have he := hf.2 exn rfl
    rw [he]
    exact rfl
  | div =>
    cases model with
    | div => trivial
    | ok r => obtain ⟨out,hout,_⟩ := hb.1 r rfl; cases hout
    | throw exn => have he := hb.2 exn rfl; cases he

theorem bind_forward {A B C D : Type} (input : A → B → Prop) (output : C → D → Prop)
    (sem : JResult A) (model : JResult B) (f : A → JResult C) (g : B → JResult D)
    (hi : Simulates .forward input sem model)
    (hk : ∀ a b, input a b → Simulates .forward output (f a) (g b)) :
    Simulates .forward output (sem >>= f) (model >>= g) :=
  converges_bind input output sem model f g hi hk

theorem bind_backward {A B C D : Type} (input : A → B → Prop) (output : C → D → Prop)
    (sem : JResult A) (model : JResult B) (f : A → JResult C) (g : B → JResult D)
    (hi : Simulates .backward input sem model)
    (hk : ∀ a b, input a b → Simulates .backward output (f a) (g b)) :
    Simulates .backward output (sem >>= f) (model >>= g) :=
  converges_bind (fun b a => input a b) (fun d c => output c d)
    model sem g f hi (fun b a hab => hk a b hab)

/-- Effectful assignment changes the raw heap; the path rule supplies the
new root abstractions to the continuation. Only this node is unfolded. -/
theorem assign_forward {A B : Type} (doc : Doc) (m : Method) (s after : St)
    (name : String) (e : Ir.Expr) (narrow : Bool) (v : Val)
    (k : St → Compl → JResult (Out A)) (model : JResult B) (rel : Out A → B → Prop)
    (hc : callNode (.assign name e narrow) = none)
    (he : evalAssign doc s e = some (after,v))
    (hk : Simulates .forward rel (k (after.bind name v) .normal) model) :
    Simulates .forward rel (Sem.Tv.after (runStmt doc m s (.assign name e narrow)) k) model := by
  rw [assign_effect_eq doc m s after name e narrow v hc he, after_ok]
  exact hk

theorem assign_backward {A B : Type} (doc : Doc) (m : Method) (s after : St)
    (name : String) (e : Ir.Expr) (narrow : Bool) (v : Val)
    (k : St → Compl → JResult (Out A)) (model : JResult B) (rel : Out A → B → Prop)
    (hc : callNode (.assign name e narrow) = none)
    (he : evalAssign doc s e = some (after,v))
    (hk : Simulates .backward rel (k (after.bind name v) .normal) model) :
    Simulates .backward rel (Sem.Tv.after (runStmt doc m s (.assign name e narrow)) k) model := by
  rw [assign_effect_eq doc m s after name e narrow v hc he, after_ok]
  exact hk

theorem store_forward {A B : Type} (doc : Doc) (m : Method) (s after : St)
    (place : Place) (rhs : Ir.Expr) (v : Val)
    (k : St → Compl → JResult (Out A)) (model : JResult B) (rel : Out A → B → Prop)
    (hv : evalE doc s rhs = some v) (hs : storePlace doc s place v = some after)
    (hk : Simulates .forward rel (k after .normal) model) :
    Simulates .forward rel (Sem.Tv.after (runStmt doc m s (.store place rhs)) k) model := by
  rw [store_eq doc m s after place rhs v hv hs, after_ok]
  exact hk

theorem store_backward {A B : Type} (doc : Doc) (m : Method) (s after : St)
    (place : Place) (rhs : Ir.Expr) (v : Val)
    (k : St → Compl → JResult (Out A)) (model : JResult B) (rel : Out A → B → Prop)
    (hv : evalE doc s rhs = some v) (hs : storePlace doc s place v = some after)
    (hk : Simulates .backward rel (k after .normal) model) :
    Simulates .backward rel (Sem.Tv.after (runStmt doc m s (.store place rhs)) k) model := by
  rw [store_eq doc m s after place rhs v hv hs, after_ok]
  exact hk

theorem checked_forward {A B : Type} (run : JResult (Out (St × Compl)))
    (s : St) (op : JResult Unit) (k : St → Compl → JResult (Out A))
    (model : Unit → JResult B) (rel : Out A → B → Prop)
    (he : run = (do op; return .fine (s,.normal)))
    (hk : op = .ok () → Simulates .forward rel (k s .normal) (model ())) :
    Simulates .forward rel (after run k) (op >>= model) := by
  rw [he,after_bind]
  cases ho : op with
  | div => exact converges_div _ _
  | throw exn => exact converges_throw _ _
  | ok u => cases u; exact hk ho

theorem checked_backward {A B : Type} (run : JResult (Out (St × Compl)))
    (s : St) (op : JResult Unit) (k : St → Compl → JResult (Out A))
    (model : Unit → JResult B) (rel : Out A → B → Prop)
    (he : run = (do op; return .fine (s,.normal)))
    (hk : op = .ok () → Simulates .backward rel (k s .normal) (model ())) :
    Simulates .backward rel (after run k) (op >>= model) := by
  rw [he,after_bind]
  cases ho : op with
  | div => exact converges_div _ _
  | throw exn => exact converges_throw _ _
  | ok u => cases u; exact hk ho

end Sem.Tv.Reference
