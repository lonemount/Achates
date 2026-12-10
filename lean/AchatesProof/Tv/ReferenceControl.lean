import AchatesProof.Tv.ReferenceInduction

/-! One-node relational rules inside the semantic method induction. These
rules expose only the current node; heaps and model values remain different
carriers. The caller supplies forest/path updates to the continuation. -/
namespace Sem.Tv.WithCalls.Reference
open Ir
open Sem.Tv.Reference

theorem nil_forward {A B : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St)
    (k : St → Compl → JResult (Out A)) (model : JResult B) (rel : Out A → B → Prop)
    (hk : Simulates .forward rel (k s .normal) model) :
    Simulates .forward rel (exec doc calls m s [] k) model := by
  rw [exec_nil]; exact hk

theorem nil_backward {A B : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St)
    (k : St → Compl → JResult (Out A)) (model : JResult B) (rel : Out A → B → Prop)
    (hk : Simulates .backward rel (k s .normal) model) :
    Simulates .backward rel (exec doc calls m s [] k) model := by
  rw [exec_nil]; exact hk

theorem cons_forward {A B : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St)
    (stmt : Stmt) (rest : List Stmt) (k : St → Compl → JResult (Out A)) (model : JResult B) (rel : Out A → B → Prop)
    (hk : Simulates .forward rel (after (runStmt doc calls m s stmt) (next doc calls m rest k)) model) :
    Simulates .forward rel (exec doc calls m s (stmt :: rest) k) model := by
  rw [exec_cons]; exact hk

theorem cons_backward {A B : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St)
    (stmt : Stmt) (rest : List Stmt) (k : St → Compl → JResult (Out A)) (model : JResult B) (rel : Out A → B → Prop)
    (hk : Simulates .backward rel (after (runStmt doc calls m s stmt) (next doc calls m rest k)) model) :
    Simulates .backward rel (exec doc calls m s (stmt :: rest) k) model := by
  rw [exec_cons]; exact hk

/-- Reuse a checked primitive's exact successful equation. A repeated check
needs no fresh success hypothesis in the caller's remaining proof. -/
theorem check_known_forward {A B : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St)
    (stmt : Stmt) (op : JResult Unit) (k : St → Compl → JResult (Out A))
    (model : Unit → JResult B) (rel : Out A → B → Prop)
    (he : runStmt doc calls m s stmt = (do op; return .fine (s,.normal)))
    (known : op = .ok ())
    (hk : Simulates .forward rel (k s .normal) (model ())) :
    Simulates .forward rel (after (runStmt doc calls m s stmt) k) (op >>= model) :=
  by
    rw [he,known,after_bind]
    exact hk

/-- Reuse a checked primitive's exact successful equation. A repeated check
needs no fresh success hypothesis in the caller's remaining proof. -/
theorem check_known_backward {A B : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St)
    (stmt : Stmt) (op : JResult Unit) (k : St → Compl → JResult (Out A))
    (model : Unit → JResult B) (rel : Out A → B → Prop)
    (he : runStmt doc calls m s stmt = (do op; return .fine (s,.normal)))
    (known : op = .ok ())
    (hk : Simulates .backward rel (k s .normal) (model ())) :
    Simulates .backward rel (after (runStmt doc calls m s stmt) k) (op >>= model) :=
  by
    rw [he,known,after_bind]
    exact hk

theorem assign_forward {A B : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St) (post : St)
    (name : String) (e : Ir.Expr) (narrow : Bool) (v : Val)
    (k : St → Compl → JResult (Out A)) (model : JResult B) (rel : Out A → B → Prop)
    (hc : callNode (.assign name e narrow) = none) (he : evalAssign doc s e = some (post,v))
    (hk : Simulates .forward rel (k (post.bind name v) .normal) model) :
    Simulates .forward rel (after (runStmt doc calls m s (.assign name e narrow)) k) model := by
  rw [assign_effect_eq doc calls m s post name e narrow v hc he,after_ok]; exact hk

theorem assign_backward {A B : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St) (post : St)
    (name : String) (e : Ir.Expr) (narrow : Bool) (v : Val)
    (k : St → Compl → JResult (Out A)) (model : JResult B) (rel : Out A → B → Prop)
    (hc : callNode (.assign name e narrow) = none) (he : evalAssign doc s e = some (post,v))
    (hk : Simulates .backward rel (k (post.bind name v) .normal) model) :
    Simulates .backward rel (after (runStmt doc calls m s (.assign name e narrow)) k) model := by
  rw [assign_effect_eq doc calls m s post name e narrow v hc he,after_ok]; exact hk

theorem store_forward {A B : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St) (post : St)
    (place : Place) (rhs : Ir.Expr) (v : Val)
    (k : St → Compl → JResult (Out A)) (model : JResult B) (rel : Out A → B → Prop)
    (hv : evalE doc s rhs = some v) (hs : storePlace doc s place v = some post)
    (hk : Simulates .forward rel (k post .normal) model) :
    Simulates .forward rel (after (runStmt doc calls m s (.store place rhs)) k) model := by
  rw [store_eq doc calls m s post place rhs v hv hs,after_ok]; exact hk

theorem store_backward {A B : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St) (post : St)
    (place : Place) (rhs : Ir.Expr) (v : Val)
    (k : St → Compl → JResult (Out A)) (model : JResult B) (rel : Out A → B → Prop)
    (hv : evalE doc s rhs = some v) (hs : storePlace doc s place v = some post)
    (hk : Simulates .backward rel (k post .normal) model) :
    Simulates .backward rel (after (runStmt doc calls m s (.store place rhs)) k) model := by
  rw [store_eq doc calls m s post place rhs v hv hs,after_ok]; exact hk

theorem return_forward {A B : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St) (e : Ir.Expr) (v : Val)
    (k : St → Compl → JResult (Out A)) (model : JResult B) (rel : Out A → B → Prop)
    (he : evalE doc s e = some v)
    (hk : Simulates .forward rel (k s (.ret (some v))) model) :
    Simulates .forward rel (after (runStmt doc calls m s (.ret (some e))) k) model := by
  rw [return_eq doc calls m s e v he,after_ok]; exact hk

theorem return_backward {A B : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St) (e : Ir.Expr) (v : Val)
    (k : St → Compl → JResult (Out A)) (model : JResult B) (rel : Out A → B → Prop)
    (he : evalE doc s e = some v)
    (hk : Simulates .backward rel (k s (.ret (some v))) model) :
    Simulates .backward rel (after (runStmt doc calls m s (.ret (some e))) k) model := by
  rw [return_eq doc calls m s e v he,after_ok]; exact hk

theorem return_void_forward {A B : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St)
    (k : St → Compl → JResult (Out A)) (model : JResult B) (rel : Out A → B → Prop)
    (hk : Simulates .forward rel (k s (.ret none)) model) :
    Simulates .forward rel (after (runStmt doc calls m s (.ret none)) k) model := by
  rw [return_void_eq,after_ok]; exact hk

theorem return_void_backward {A B : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St)
    (k : St → Compl → JResult (Out A)) (model : JResult B) (rel : Out A → B → Prop)
    (hk : Simulates .backward rel (k s (.ret none)) model) :
    Simulates .backward rel (after (runStmt doc calls m s (.ret none)) k) model := by
  rw [return_void_eq,after_ok]; exact hk

theorem throw_forward {A B : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St) (cls : String) (exn : JExn)
    (k : St → Compl → JResult (Out A)) (rel : Out A → B → Prop)
    (he : exnOf doc cls = some exn) :
    Simulates .forward rel (after (runStmt doc calls m s (.throw cls)) k) (.throw exn) := by
  rw [throw_eq doc calls m s cls exn he,after_throw]; exact converges_throw _ _

theorem throw_backward {A B : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St) (cls : String) (exn : JExn)
    (k : St → Compl → JResult (Out A)) (rel : Out A → B → Prop)
    (he : exnOf doc cls = some exn) :
    Simulates .backward rel (after (runStmt doc calls m s (.throw cls)) k) (.throw exn) := by
  rw [throw_eq doc calls m s cls exn he,after_throw]; exact converges_throw _ _

theorem if_forward {A B : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St)
    (cond : Cond) (yes no : List Stmt) (b : Bool)
    (k : St → Compl → JResult (Out A)) (left right : JResult B) (rel : Out A → B → Prop)
    (hc : evalC doc s cond = some b)
    (hy : b = true → Simulates .forward rel (exec doc calls m s yes k) left)
    (hn : b = false → Simulates .forward rel (exec doc calls m s no k) right) :
    Simulates .forward rel (after (runStmt doc calls m s (.ite cond yes no)) k) (if b then left else right) := by
  rw [if_eq doc calls m s cond yes no b hc]
  cases hb : b
  · exact hn hb
  · exact hy hb

theorem if_backward {A B : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St)
    (cond : Cond) (yes no : List Stmt) (b : Bool)
    (k : St → Compl → JResult (Out A)) (left right : JResult B) (rel : Out A → B → Prop)
    (hc : evalC doc s cond = some b)
    (hy : b = true → Simulates .backward rel (exec doc calls m s yes k) left)
    (hn : b = false → Simulates .backward rel (exec doc calls m s no k) right) :
    Simulates .backward rel (after (runStmt doc calls m s (.ite cond yes no)) k) (if b then left else right) := by
  rw [if_eq doc calls m s cond yes no b hc]
  cases hb : b
  · exact hn hb
  · exact hy hb

theorem block_forward {A B : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St) (id : Nat) (body : List Stmt)
    (k : St → Compl → JResult (Out A)) (model : JResult B) (rel : Out A → B → Prop)
    (hk : Simulates .forward rel (exec doc calls m s body (blockNext id k)) model) :
    Simulates .forward rel (after (runStmt doc calls m s (.block id body)) k) model := by
  rw [block_eq]; exact hk

theorem block_backward {A B : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St) (id : Nat) (body : List Stmt)
    (k : St → Compl → JResult (Out A)) (model : JResult B) (rel : Out A → B → Prop)
    (hk : Simulates .backward rel (exec doc calls m s body (blockNext id k)) model) :
    Simulates .backward rel (after (runStmt doc calls m s (.block id body)) k) model := by
  rw [block_eq]; exact hk

theorem break_forward {A B : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St) (id : Nat)
    (k : St → Compl → JResult (Out A)) (model : JResult B) (rel : Out A → B → Prop)
    (hk : Simulates .forward rel (k s (.brk id)) model) :
    Simulates .forward rel (after (runStmt doc calls m s (.brk id)) k) model := by
  rw [break_eq,after_ok]; exact hk

theorem break_backward {A B : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St) (id : Nat)
    (k : St → Compl → JResult (Out A)) (model : JResult B) (rel : Out A → B → Prop)
    (hk : Simulates .backward rel (k s (.brk id)) model) :
    Simulates .backward rel (after (runStmt doc calls m s (.brk id)) k) model := by
  rw [break_eq,after_ok]; exact hk

theorem continue_forward {A B : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St) (id : Nat)
    (k : St → Compl → JResult (Out A)) (model : JResult B) (rel : Out A → B → Prop)
    (hk : Simulates .forward rel (k s (.cont id)) model) :
    Simulates .forward rel (after (runStmt doc calls m s (.cont id)) k) model := by
  rw [continue_eq,after_ok]; exact hk

theorem continue_backward {A B : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St) (id : Nat)
    (k : St → Compl → JResult (Out A)) (model : JResult B) (rel : Out A → B → Prop)
    (hk : Simulates .backward rel (k s (.cont id)) model) :
    Simulates .backward rel (after (runStmt doc calls m s (.cont id)) k) model := by
  rw [continue_eq,after_ok]; exact hk

theorem loop_forward {A B : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St) (id : Nat) (body : List Stmt)
    (k : St → Compl → JResult (Out A)) (model : JResult B) (rel : Out A → B → Prop)
    (hk : Simulates .forward rel (after (runLoop doc calls m s id body) k) model) :
    Simulates .forward rel (after (runStmt doc calls m s (.loop id body)) k) model := by
  rw [loop_eq]; exact hk

theorem loop_backward {A B : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St) (id : Nat) (body : List Stmt)
    (k : St → Compl → JResult (Out A)) (model : JResult B) (rel : Out A → B → Prop)
    (hk : Simulates .backward rel (after (runLoop doc calls m s id body) k) model) :
    Simulates .backward rel (after (runStmt doc calls m s (.loop id body)) k) model := by
  rw [loop_eq]; exact hk

theorem outlined_forward {A B : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St) (id : Nat) (outline : Outline)
    (k : St → Compl → JResult (Out A)) (model : JResult B) (rel : Out A → B → Prop)
    (ho : m.outlines.find? (fun o => o.id == id) = some outline)
    (hk : Simulates .forward rel (exec doc calls m s outline.body k) model) :
    Simulates .forward rel (after (runStmt doc calls m s (.outlined id)) k) model := by
  rw [outlined_eq doc calls m s id outline ho]; exact hk

theorem outlined_backward {A B : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St) (id : Nat) (outline : Outline)
    (k : St → Compl → JResult (Out A)) (model : JResult B) (rel : Out A → B → Prop)
    (ho : m.outlines.find? (fun o => o.id == id) = some outline)
    (hk : Simulates .backward rel (exec doc calls m s outline.body k) model) :
    Simulates .backward rel (after (runStmt doc calls m s (.outlined id)) k) model := by
  rw [outlined_eq doc calls m s id outline ho]; exact hk

theorem cases_nil_forward {A B : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St) (v : JInt) (default : List Stmt)
    (k : St → Compl → JResult (Out A)) (model : JResult B) (rel : Out A → B → Prop)
    (hk : Simulates .forward rel (exec doc calls m s default k) model) :
    Simulates .forward rel (casesExec doc calls m s v [] default k) model := by
  rw [cases_nil]; exact hk

theorem cases_nil_backward {A B : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St) (v : JInt) (default : List Stmt)
    (k : St → Compl → JResult (Out A)) (model : JResult B) (rel : Out A → B → Prop)
    (hk : Simulates .backward rel (exec doc calls m s default k) model) :
    Simulates .backward rel (casesExec doc calls m s v [] default k) model := by
  rw [cases_nil]; exact hk

theorem cases_forward {A B : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St) (v : JInt)
    (keys : List String) (body : List Stmt) (cs : List (List String × List Stmt))
    (default : List Stmt) (ks : List JInt) (k : St → Compl → JResult (Out A))
    (left right : JResult B) (rel : Out A → B → Prop)
    (hk : caseKeys keys = some ks)
    (hy : keyTest v ks = true → Simulates .forward rel (exec doc calls m s body k) left)
    (hn : keyTest v ks = false → Simulates .forward rel (casesExec doc calls m s v cs default k) right) :
    Simulates .forward rel (casesExec doc calls m s v ((keys,body)::cs) default k) (if keyTest v ks then left else right) := by
  rw [cases_cons doc calls m s v keys body cs default k ks hk]
  cases h : keyTest v ks
  · exact hn h
  · exact hy h

theorem cases_backward {A B : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St) (v : JInt)
    (keys : List String) (body : List Stmt) (cs : List (List String × List Stmt))
    (default : List Stmt) (ks : List JInt) (k : St → Compl → JResult (Out A))
    (left right : JResult B) (rel : Out A → B → Prop)
    (hk : caseKeys keys = some ks)
    (hy : keyTest v ks = true → Simulates .backward rel (exec doc calls m s body k) left)
    (hn : keyTest v ks = false → Simulates .backward rel (casesExec doc calls m s v cs default k) right) :
    Simulates .backward rel (casesExec doc calls m s v ((keys,body)::cs) default k) (if keyTest v ks then left else right) := by
  rw [cases_cons doc calls m s v keys body cs default k ks hk]
  cases h : keyTest v ks
  · exact hn h
  · exact hy h

theorem switch_forward {A B : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St) (expr : Ir.Expr) (v : JInt)
    (cs : List (List String × List Stmt)) (default : List Stmt)
    (k : St → Compl → JResult (Out A)) (model : JResult B) (rel : Out A → B → Prop)
    (he : evalE doc s expr = some (.int v))
    (hk : Simulates .forward rel (casesExec doc calls m s v cs default k) model) :
    Simulates .forward rel (after (runStmt doc calls m s (.switch expr cs default)) k) model := by
  rw [switch_start doc calls m s expr cs default v k he]; exact hk

theorem switch_backward {A B : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St) (expr : Ir.Expr) (v : JInt)
    (cs : List (List String × List Stmt)) (default : List Stmt)
    (k : St → Compl → JResult (Out A)) (model : JResult B) (rel : Out A → B → Prop)
    (he : evalE doc s expr = some (.int v))
    (hk : Simulates .backward rel (casesExec doc calls m s v cs default k) model) :
    Simulates .backward rel (after (runStmt doc calls m s (.switch expr cs default)) k) model := by
  rw [switch_start doc calls m s expr cs default v k he]; exact hk

/-- A model operation known to succeed binds its value for the rest of the
model: a checked division's quotient. -/
theorem bind_known {A B C : Type} (d : Direction) (rel : A → C → Prop) (sem : JResult A)
    (op : JResult B) (f : B → JResult C) (ho : ∃ b, op = .ok b)
    (hk : ∀ b, op = .ok b → Simulates d rel sem (f b)) : Simulates d rel sem (op >>= f) := by
  obtain ⟨b,hb⟩ := ho
  rw [hb]
  exact hk b hb

end Sem.Tv.WithCalls.Reference
