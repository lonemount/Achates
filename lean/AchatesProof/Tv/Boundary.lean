import AchatesProof.Tv.Step

namespace Sem.Tv
open Ir

/-- A scalar model result, embedded in the semantics without changing the heap. -/
def pack {A : Type} (encode : A → Option Val) (heap : Heap) (statics : Statics)
    (model : JResult A) : RunResult := do
  let a ← model
  return .fine (heap, statics, encode a)

/-- The method boundary; the continuation for a top-level statement array. -/
def finish (doc : Doc) (m : Method) (s : St) : Compl → RunResult
  | .ret v => if returnOk doc s m v then .ok (.fine (s.heap, s.statics, v)) else .ok .stuck
  | _ => .ok .stuck

theorem method_exec (doc : Doc) (m : Method) (s : St) :
    runMethod doc s m = exec doc m s m.body (finish doc m) := by
  rw [tv_method, exec]
  cases runStmts doc m s m.body with
  | div => rfl
  | throw e => rfl
  | ok out => cases out with
    | stuck => rfl
    | fine v => cases v with | mk s c => cases c <;> rfl

theorem pack_bind {A B : Type} (encode : B → Option Val) (heap : Heap) (statics : Statics)
    (a : JResult A) (f : A → JResult B) :
    pack encode heap statics (a >>= f) = (a >>= fun x => pack encode heap statics (f x)) := by
  cases a <;> rfl

theorem pack_if {A : Type} (encode : A → Option Val) (heap : Heap) (statics : Statics)
    (b : Bool) (yes no : JResult A) :
    pack encode heap statics (if b then yes else no) =
      if b then pack encode heap statics yes else pack encode heap statics no := by
  cases b <;> rfl

/-- A plain scalar assignment has no hidden state effect and is not a call. -/
def scalarAssignment : Ir.Expr → Bool
  | .const _ _ | .load (.local _) | .unop _ _ | .binop _ _ _ | .conv _ _ => true
  | _ => false

theorem scalar_assign (doc : Doc) (s : St) (e : Ir.Expr) (v : Val)
    (h : scalarAssignment e = true) (he : evalE doc s e = some v) :
    evalAssign doc s e = some (s, v) := by
  cases e <;> simp only [scalarAssignment, Bool.false_eq_true] at h
  all_goals try contradiction
  case load p =>
    cases p <;> simp only [Bool.false_eq_true] at h
    all_goals try contradiction
    case «local» name =>
      change lookup s.locals name = some v at he
      change (do return (s, ← lookup s.locals name)) = some (s,v)
      rw [he]; rfl
  all_goals simp only [evalAssign, he]; rfl

theorem scalar_not_call (e : Ir.Expr) (name : String) (narrow : Bool)
    (h : scalarAssignment e = true) : callNode (.assign name e narrow) = none := by
  cases e <;> simp_all only [scalarAssignment, Bool.false_eq_true, callNode]

/-- A successful division is bound once, under an abstract result name. -/
theorem bind_known_forward {A B : Type} (encode : B → Option Val) (heap : Heap) (statics : Statics)
    (sem : RunResult) (op : JResult A) (f : A → JResult B)
    (ho : ∃ a, op = .ok a)
    (hk : ∀ a, op = .ok a → Corresponds .forward sem (pack encode heap statics (f a))) :
    Corresponds .forward sem (pack encode heap statics (op >>= f)) := by
  obtain ⟨a, ha⟩ := ho
  simpa only [ha, JResult.ok_bind] using hk a ha

theorem bind_known_backward {A B : Type} (encode : B → Option Val) (heap : Heap) (statics : Statics)
    (sem : RunResult) (op : JResult A) (f : A → JResult B)
    (ho : ∃ a, op = .ok a)
    (hk : ∀ a, op = .ok a → Corresponds .backward sem (pack encode heap statics (f a))) :
    Corresponds .backward sem (pack encode heap statics (op >>= f)) := by
  obtain ⟨a, ha⟩ := ho
  simpa only [ha, JResult.ok_bind] using hk a ha

/-- Change only the model side by a local equation such as `pack_bind`. -/
theorem model_eq {R : Type} (d : Direction) (sem a b : JResult (Out R))
    (h : a = b) (hp : Corresponds d sem b) : Corresponds d sem a := by
  cases d <;> subst a <;> exact hp

/-- Change only the semantic side by a single node or array equation. -/
theorem sem_eq {R : Type} (d : Direction) (a b model : JResult (Out R))
    (h : a = b) (hp : Corresponds d b model) : Corresponds d a model := by
  cases d <;> subst a <;> exact hp

/-- Repeating a pure division binds its already established result, without
expanding either occurrence or equating independent argument values. -/
theorem bind_repeat_forward {A B : Type} (encode : B → Option Val) (heap : Heap) (statics : Statics)
    (sem : RunResult) (op : JResult A) (f : A → JResult B) (a : A)
    (ho : op = .ok a) (hk : Corresponds .forward sem (pack encode heap statics (f a))) :
    Corresponds .forward sem (pack encode heap statics (op >>= f)) := by
  simpa only [ho, JResult.ok_bind] using hk

theorem bind_repeat_backward {A B : Type} (encode : B → Option Val) (heap : Heap) (statics : Statics)
    (sem : RunResult) (op : JResult A) (f : A → JResult B) (a : A)
    (ho : op = .ok a) (hk : Corresponds .backward sem (pack encode heap statics (f a))) :
    Corresponds .backward sem (pack encode heap statics (op >>= f)) := by
  simpa only [ho, JResult.ok_bind] using hk

end Sem.Tv
