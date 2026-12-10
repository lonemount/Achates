import AchatesProof.Tv.Loop

/-! Convergence versions of the node rules. Recursive induction hypotheses
must remain one-way implications: the bottom approximant is allowed even
when the other computation terminates. These rules expose one semantic node
and leave every continuation as a separate, goal-directed obligation. -/
namespace Sem.Tv.Convergence
open Ir Lean.Order

def Simulates {R : Type} (direction : Direction) (sem model : JResult (Out R)) : Prop :=
  match direction with
  | .forward => Converges Eq sem model
  | .backward => Converges Eq model sem

theorem refl {R : Type} (d : Direction) (a : JResult (Out R)) : Simulates d a a := by
  cases d <;> exact converges_refl a

theorem of_eq {R : Type} (d : Direction) (a b : JResult (Out R))
    (h : a = b) : Simulates d a b := by
  subst b; exact refl d a

theorem antisymm {R : Type} (a b : JResult (Out R))
    (hf : Simulates .forward a b) (hb : Simulates .backward a b) : a = b :=
  converges_antisymm a b hf hb

/-- Retain the typed boundary's equality interface after the two independent
walks. A single convergence direction is deliberately insufficient here. -/
theorem corresponds {R : Type} (a b : JResult (Out R))
    (hf : Simulates .forward a b) (hb : Simulates .backward a b) :
    Corresponds .forward a b ∧ Corresponds .backward a b := by
  have h := antisymm a b hf hb
  exact ⟨h,h.symm⟩

/-- Assignment, forward: retain the new binding in `Sim` for the continuation. -/
theorem assign_forward {R : Type} (doc : Doc) (m : Method) (s : St)
    (names : Locals) (name : String) (e : Ir.Expr) (narrow : Bool) (v : Val)
    (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (hs : Sim doc s names) (hn : callNode (.assign name e narrow) = none)
    (he : evalAssign doc s e = some (s, v))
    (hk : Sim doc (s.bind name v) ((name, v) :: names) →
      Simulates .forward (k (s.bind name v) .normal) model) :
    Simulates .forward (after (runStmt doc m s (.assign name e narrow)) k)
      model := by
  rw [assign_eq doc m s name e narrow v hn he, after_ok]
  exact hk (sim_assign doc s names hs name v)

theorem check_int_forward {R : Type} (doc : Doc) (m : Method) (s : St)
    (e : Ir.Expr) (v : JInt) (k : St → Compl → JResult (Out R))
    (model : Unit → JResult (Out R)) (he : evalE doc s e = some (.int v))
    (hk : Java.checkDivisor v = .ok () → Simulates .forward (k s .normal) (model ())) :
    Simulates .forward (after (runStmt doc m s (.checkDivisor e)) k)
      (Java.checkDivisor v >>= model) := by
  rw [check_int_eq doc m s e v he, after_bind]
  cases hc : Java.checkDivisor v with
  | div => exact refl _ _
  | throw exn => exact refl _ _
  | ok u => cases u; exact hk hc

theorem check_long_forward {R : Type} (doc : Doc) (m : Method) (s : St)
    (e : Ir.Expr) (v : JLong) (k : St → Compl → JResult (Out R))
    (model : Unit → JResult (Out R)) (he : evalE doc s e = some (.long v))
    (hk : Java.checkDivisor v = .ok () → Simulates .forward (k s .normal) (model ())) :
    Simulates .forward (after (runStmt doc m s (.checkDivisor e)) k)
      (Java.checkDivisor v >>= model) := by
  rw [check_long_eq doc m s e v he, after_bind]
  cases hc : Java.checkDivisor v with
  | div => exact refl _ _
  | throw exn => exact refl _ _
  | ok u => cases u; exact hk hc

theorem return_forward {R : Type} (doc : Doc) (m : Method) (s : St)
    (e : Ir.Expr) (v : Val) (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (he : evalE doc s e = some v)
    (hk : Simulates .forward (k s (.ret (some v))) model) :
    Simulates .forward (after (runStmt doc m s (.ret (some e))) k) model := by
  rw [return_eq doc m s e v he, after_ok]; exact hk

theorem return_void_forward {R : Type} (doc : Doc) (m : Method) (s : St)
    (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (hk : Simulates .forward (k s (.ret none)) model) :
    Simulates .forward (after (runStmt doc m s (.ret none)) k) model := by
  rw [return_void_eq, after_ok]; exact hk

theorem throw_forward {R : Type} (doc : Doc) (m : Method) (s : St)
    (cls : String) (exn : JExn) (k : St → Compl → JResult (Out R))
    (he : exnOf doc cls = some exn) :
    Simulates .forward (after (runStmt doc m s (.throw cls)) k) (.throw exn) := by
  rw [throw_eq doc m s cls exn he, after_throw]; exact refl _ _

theorem if_forward {R : Type} (doc : Doc) (m : Method) (s : St) (c : Cond)
    (yes no : List Stmt) (b : Bool) (k : St → Compl → JResult (Out R))
    (modelYes modelNo : JResult (Out R)) (hc : evalC doc s c = some b)
    (hy : b = true → Simulates .forward (exec doc m s yes k) modelYes)
    (hn : b = false → Simulates .forward (exec doc m s no k) modelNo) :
    Simulates .forward (after (runStmt doc m s (.ite c yes no)) k)
      (if b then modelYes else modelNo) := by
  rw [if_eq doc m s c yes no b hc]
  cases hb : b
  · exact hn hb
  · exact hy hb

theorem switch_forward {R : Type} (doc : Doc) (m : Method) (s : St) (e : Ir.Expr)
    (cs : List (List String × List Stmt)) (default body : List Stmt) (v : JInt)
    (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (he : evalE doc s e = some (.int v)) (hc : selectCase v default cs = some body)
    (hk : Simulates .forward (exec doc m s body k) model) :
    Simulates .forward (after (runStmt doc m s (.switch e cs default)) k) model := by
  rw [switch_eq doc m s e cs default body v he hc]; exact hk

theorem block_forward {R : Type} (doc : Doc) (m : Method) (s : St)
    (id : Nat) (body : List Stmt) (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (hk : Simulates .forward (exec doc m s body (blockNext id k)) model) :
    Simulates .forward (after (runStmt doc m s (.block id body)) k) model := by
  rw [block_eq]; exact hk

theorem break_forward {R : Type} (doc : Doc) (m : Method) (s : St) (target : Nat)
    (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (hk : Simulates .forward (k s (.brk target)) model) :
    Simulates .forward (after (runStmt doc m s (.brk target)) k) model := by
  rw [break_eq, after_ok]; exact hk

/-- Assignment, backward: retain the new binding in `Sim` for the continuation. -/
theorem assign_backward {R : Type} (doc : Doc) (m : Method) (s : St)
    (names : Locals) (name : String) (e : Ir.Expr) (narrow : Bool) (v : Val)
    (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (hs : Sim doc s names) (hn : callNode (.assign name e narrow) = none)
    (he : evalAssign doc s e = some (s, v))
    (hk : Sim doc (s.bind name v) ((name, v) :: names) →
      Simulates .backward (k (s.bind name v) .normal) model) :
    Simulates .backward (after (runStmt doc m s (.assign name e narrow)) k)
      model := by
  rw [assign_eq doc m s name e narrow v hn he, after_ok]
  exact hk (sim_assign doc s names hs name v)

theorem check_int_backward {R : Type} (doc : Doc) (m : Method) (s : St)
    (e : Ir.Expr) (v : JInt) (k : St → Compl → JResult (Out R))
    (model : Unit → JResult (Out R)) (he : evalE doc s e = some (.int v))
    (hk : Java.checkDivisor v = .ok () → Simulates .backward (k s .normal) (model ())) :
    Simulates .backward (after (runStmt doc m s (.checkDivisor e)) k)
      (Java.checkDivisor v >>= model) := by
  rw [check_int_eq doc m s e v he, after_bind]
  cases hc : Java.checkDivisor v with
  | div => exact refl _ _
  | throw exn => exact refl _ _
  | ok u => cases u; exact hk hc

theorem check_long_backward {R : Type} (doc : Doc) (m : Method) (s : St)
    (e : Ir.Expr) (v : JLong) (k : St → Compl → JResult (Out R))
    (model : Unit → JResult (Out R)) (he : evalE doc s e = some (.long v))
    (hk : Java.checkDivisor v = .ok () → Simulates .backward (k s .normal) (model ())) :
    Simulates .backward (after (runStmt doc m s (.checkDivisor e)) k)
      (Java.checkDivisor v >>= model) := by
  rw [check_long_eq doc m s e v he, after_bind]
  cases hc : Java.checkDivisor v with
  | div => exact refl _ _
  | throw exn => exact refl _ _
  | ok u => cases u; exact hk hc

theorem return_backward {R : Type} (doc : Doc) (m : Method) (s : St)
    (e : Ir.Expr) (v : Val) (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (he : evalE doc s e = some v)
    (hk : Simulates .backward (k s (.ret (some v))) model) :
    Simulates .backward (after (runStmt doc m s (.ret (some e))) k) model := by
  rw [return_eq doc m s e v he, after_ok]; exact hk

theorem return_void_backward {R : Type} (doc : Doc) (m : Method) (s : St)
    (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (hk : Simulates .backward (k s (.ret none)) model) :
    Simulates .backward (after (runStmt doc m s (.ret none)) k) model := by
  rw [return_void_eq, after_ok]; exact hk

theorem throw_backward {R : Type} (doc : Doc) (m : Method) (s : St)
    (cls : String) (exn : JExn) (k : St → Compl → JResult (Out R))
    (he : exnOf doc cls = some exn) :
    Simulates .backward (after (runStmt doc m s (.throw cls)) k) (.throw exn) := by
  rw [throw_eq doc m s cls exn he, after_throw]; exact refl _ _

theorem if_backward {R : Type} (doc : Doc) (m : Method) (s : St) (c : Cond)
    (yes no : List Stmt) (b : Bool) (k : St → Compl → JResult (Out R))
    (modelYes modelNo : JResult (Out R)) (hc : evalC doc s c = some b)
    (hy : b = true → Simulates .backward (exec doc m s yes k) modelYes)
    (hn : b = false → Simulates .backward (exec doc m s no k) modelNo) :
    Simulates .backward (after (runStmt doc m s (.ite c yes no)) k)
      (if b then modelYes else modelNo) := by
  rw [if_eq doc m s c yes no b hc]
  cases hb : b
  · exact hn hb
  · exact hy hb

theorem switch_backward {R : Type} (doc : Doc) (m : Method) (s : St) (e : Ir.Expr)
    (cs : List (List String × List Stmt)) (default body : List Stmt) (v : JInt)
    (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (he : evalE doc s e = some (.int v)) (hc : selectCase v default cs = some body)
    (hk : Simulates .backward (exec doc m s body k) model) :
    Simulates .backward (after (runStmt doc m s (.switch e cs default)) k) model := by
  rw [switch_eq doc m s e cs default body v he hc]; exact hk

theorem block_backward {R : Type} (doc : Doc) (m : Method) (s : St)
    (id : Nat) (body : List Stmt) (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (hk : Simulates .backward (exec doc m s body (blockNext id k)) model) :
    Simulates .backward (after (runStmt doc m s (.block id body)) k) model := by
  rw [block_eq]; exact hk

theorem break_backward {R : Type} (doc : Doc) (m : Method) (s : St) (target : Nat)
    (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (hk : Simulates .backward (k s (.brk target)) model) :
    Simulates .backward (after (runStmt doc m s (.brk target)) k) model := by
  rw [break_eq, after_ok]; exact hk


theorem cases_forward {R : Type} (doc : Doc) (m : Method) (s : St) (v : JInt)
    (keys : List String) (body : List Stmt) (cs : List (List String × List Stmt))
    (default : List Stmt) (k : St → Compl → JResult (Out R)) (ks : List JInt)
    (yes no : JResult (Out R)) (hk : caseKeys keys = some ks)
    (hy : keyTest v ks = true → Simulates .forward (exec doc m s body k) yes)
    (hn : keyTest v ks = false → Simulates .forward (casesExec doc m s v cs default k) no) :
    Simulates .forward (casesExec doc m s v ((keys,body)::cs) default k)
      (if keyTest v ks then yes else no) := by
  rw [cases_cons doc m s v keys body cs default k ks hk]
  cases h : keyTest v ks
  · exact hn h
  · exact hy h

/-- One ordered switch test, backward; the case body and remaining tests
are separate proof obligations, just as the emitted `if` chain is. -/
theorem cases_backward {R : Type} (doc : Doc) (m : Method) (s : St) (v : JInt)
    (keys : List String) (body : List Stmt) (cs : List (List String × List Stmt))
    (default : List Stmt) (k : St → Compl → JResult (Out R)) (ks : List JInt)
    (yes no : JResult (Out R)) (hk : caseKeys keys = some ks)
    (hy : keyTest v ks = true → Simulates .backward (exec doc m s body k) yes)
    (hn : keyTest v ks = false → Simulates .backward (casesExec doc m s v cs default k) no) :
    Simulates .backward (casesExec doc m s v ((keys,body)::cs) default k)
      (if keyTest v ks then yes else no) := by
  rw [cases_cons doc m s v keys body cs default k ks hk]
  cases h : keyTest v ks
  · exact hn h
  · exact hy h


/-- A successful division is bound once, under an abstract result name. -/
theorem bind_known_forward {A B : Type} (encode : B → Option Val) (heap : Heap) (statics : Statics)
    (sem : RunResult) (op : JResult A) (f : A → JResult B)
    (ho : ∃ a, op = .ok a)
    (hk : ∀ a, op = .ok a → Simulates .forward sem (pack encode heap statics (f a))) :
    Simulates .forward sem (pack encode heap statics (op >>= f)) := by
  obtain ⟨a, ha⟩ := ho
  simpa only [ha, JResult.ok_bind] using hk a ha

theorem bind_known_backward {A B : Type} (encode : B → Option Val) (heap : Heap) (statics : Statics)
    (sem : RunResult) (op : JResult A) (f : A → JResult B)
    (ho : ∃ a, op = .ok a)
    (hk : ∀ a, op = .ok a → Simulates .backward sem (pack encode heap statics (f a))) :
    Simulates .backward sem (pack encode heap statics (op >>= f)) := by
  obtain ⟨a, ha⟩ := ho
  simpa only [ha, JResult.ok_bind] using hk a ha

/-- Change only the model side by a local equation such as `pack_bind`. -/
theorem model_eq {R : Type} (d : Direction) (sem a b : JResult (Out R))
    (h : a = b) (hp : Simulates d sem b) : Simulates d sem a := by
  cases d <;> subst a <;> exact hp

/-- Change only the semantic side by a single node or array equation. -/
theorem sem_eq {R : Type} (d : Direction) (a b model : JResult (Out R))
    (h : a = b) (hp : Simulates d b model) : Simulates d a model := by
  cases d <;> subst a <;> exact hp

/-- Repeating a pure division binds its already established result, without
expanding either occurrence or equating independent argument values. -/
theorem bind_repeat_forward {A B : Type} (encode : B → Option Val) (heap : Heap) (statics : Statics)
    (sem : RunResult) (op : JResult A) (f : A → JResult B) (a : A)
    (ho : op = .ok a) (hk : Simulates .forward sem (pack encode heap statics (f a))) :
    Simulates .forward sem (pack encode heap statics (op >>= f)) := by
  simpa only [ho, JResult.ok_bind] using hk

theorem bind_repeat_backward {A B : Type} (encode : B → Option Val) (heap : Heap) (statics : Statics)
    (sem : RunResult) (op : JResult A) (f : A → JResult B) (a : A)
    (ho : op = .ok a) (hk : Simulates .backward sem (pack encode heap statics (f a))) :
    Simulates .backward sem (pack encode heap statics (op >>= f)) := by
  simpa only [ho, JResult.ok_bind] using hk


theorem continue_forward {R : Type} (doc : Doc) (m : Method) (s : St) (target : Nat)
    (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (hk : Simulates .forward (k s (.cont target)) model) :
    Simulates .forward (after (runStmt doc m s (.cont target)) k) model := by
  rw [continue_eq, after_ok]; exact hk

theorem continue_backward {R : Type} (doc : Doc) (m : Method) (s : St) (target : Nat)
    (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (hk : Simulates .backward (k s (.cont target)) model) :
    Simulates .backward (after (runStmt doc m s (.cont target)) k) model := by
  rw [continue_eq, after_ok]; exact hk


theorem loop_forward {R : Type} (doc : Doc) (m : Method) (s : St) (id : Nat)
    (body : List Stmt) (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (h : Simulates .forward (after (runLoop doc m s id body) k) model) :
    Simulates .forward (after (runStmt doc m s (.loop id body)) k) model := by
  rw [loop_eq]; exact h

theorem loop_backward {R : Type} (doc : Doc) (m : Method) (s : St) (id : Nat)
    (body : List Stmt) (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (h : Simulates .backward (after (runLoop doc m s id body) k) model) :
    Simulates .backward (after (runStmt doc m s (.loop id body)) k) model := by
  rw [loop_eq]; exact h


theorem outlined_forward {R : Type} (doc : Doc) (m : Method) (s : St) (id : Nat)
    (outline : Outline) (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (h : m.outlines.find? (fun o => o.id == id) = some outline)
    (hk : Simulates .forward (exec doc m s outline.body k) model) :
    Simulates .forward (after (runStmt doc m s (.outlined id)) k) model := by
  rw [outlined_eq doc m s id outline h]; exact hk

theorem outlined_backward {R : Type} (doc : Doc) (m : Method) (s : St) (id : Nat)
    (outline : Outline) (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (h : m.outlines.find? (fun o => o.id == id) = some outline)
    (hk : Simulates .backward (exec doc m s outline.body k) model) :
    Simulates .backward (after (runStmt doc m s (.outlined id)) k) model := by
  rw [outlined_eq doc m s id outline h]; exact hk


/-- Finish one lifted call in the caller's locals. The callee's result carries
its heap and statics; a scalar convergence premise below preserves both. -/
def callTransfer {R : Type} (s : St) (destination : Option String)
    (k : St → Compl → JResult (Out R)) : Out (Heap × Statics × Option Val) → JResult (Out R)
  | .stuck => .ok .stuck
  | .fine (heap,statics,v) => after (.ok (finishCall s {s with heap,statics} destination v)) k

theorem call_execution {R : Type} (doc : Doc) (m callee : Method) (s entry : St)
    (stmt : Stmt) (destination : Option String) (target : String) (args : List Ir.Expr)
    (vs : List Val) (k : St → Compl → JResult (Out R))
    (hn : callNode stmt = some (destination,target,args)) (ha : evalArgs doc s args = some vs)
    (hm : findMethod doc target = some (.lifted callee)) (he : callEntry doc s callee vs = some entry) :
    after (runStmt doc m s stmt) k = runMethod doc entry callee >>= callTransfer s destination k := by
  rw [lifted_call_eq doc m callee s entry stmt destination target args vs hn ha hm he, after_bind]
  congr 1
  funext out
  cases out with
  | stuck => rfl
  | fine p => obtain ⟨h,st,v⟩ := p; rfl

theorem callTransfer_pack {A R : Type} (s : St) (destination : Option String)
    (k : St → Compl → JResult (Out R)) (encode : A → Option Val) (model : JResult A) :
    (pack encode s.heap s.statics model >>= callTransfer s destination k) =
      model >>= callNext encode s destination k := by
  cases model <;> rfl

/-- A recursive call needs only the forward convergence motive, including the
scalar heap clause, rather than a completed equality theorem for its callee. -/
theorem call_forward {A R : Type} (doc : Doc) (m callee : Method) (s entry : St)
    (stmt : Stmt) (destination : Option String) (target : String) (args : List Ir.Expr)
    (vs : List Val) (encode : A → Option Val) (calleeModel : JResult A)
    (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (hn : callNode stmt = some (destination,target,args)) (ha : evalArgs doc s args = some vs)
    (hm : findMethod doc target = some (.lifted callee)) (he : callEntry doc s callee vs = some entry)
    (hc : Simulates .forward (runMethod doc entry callee) (pack encode s.heap s.statics calleeModel))
    (hk : Simulates .forward (calleeModel >>= callNext encode s destination k) model) :
    Simulates .forward (after (runStmt doc m s stmt) k) model := by
  rw [call_execution doc m callee s entry stmt destination target args vs k hn ha hm he]
  have h := converges_bind Eq Eq _ _ (callTransfer s destination k) (callTransfer s destination k)
    hc (fun a b hab => by cases hab; exact converges_refl _)
  rw [callTransfer_pack] at h
  exact converges_trans _ _ _ h hk

/-- Backward call simulation uses the model block's recursive motive. -/
theorem call_backward {A R : Type} (doc : Doc) (m callee : Method) (s entry : St)
    (stmt : Stmt) (destination : Option String) (target : String) (args : List Ir.Expr)
    (vs : List Val) (encode : A → Option Val) (calleeModel : JResult A)
    (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (hn : callNode stmt = some (destination,target,args)) (ha : evalArgs doc s args = some vs)
    (hm : findMethod doc target = some (.lifted callee)) (he : callEntry doc s callee vs = some entry)
    (hc : Simulates .backward (runMethod doc entry callee) (pack encode s.heap s.statics calleeModel))
    (hk : Simulates .backward (calleeModel >>= callNext encode s destination k) model) :
    Simulates .backward (after (runStmt doc m s stmt) k) model := by
  rw [call_execution doc m callee s entry stmt destination target args vs k hn ha hm he]
  have h := converges_bind Eq Eq _ _ (callTransfer s destination k) (callTransfer s destination k)
    hc (fun a b hab => by cases hab; exact converges_refl _)
  rw [callTransfer_pack] at h
  exact converges_trans _ _ _ hk h

/-- The two computations bind the same callee result. The continuation is
proved under an arbitrary result, without assuming that the callee returns. -/
theorem bind_forward {A R : Type} (input : JResult A)
    (sem model : A → JResult (Out R))
    (step : ∀ a, Simulates .forward (sem a) (model a)) :
    Simulates .forward (input >>= sem) (input >>= model) :=
  converges_bind Eq Eq input input sem model (converges_refl input)
    (fun a b h => by cases h; exact step a)

theorem bind_backward {A R : Type} (input : JResult A)
    (sem model : A → JResult (Out R))
    (step : ∀ a, Simulates .backward (sem a) (model a)) :
    Simulates .backward (input >>= sem) (input >>= model) :=
  converges_bind Eq Eq input input model sem (converges_refl input)
    (fun a b h => by cases h; exact step a)

theorem of_corresponds {R : Type} (d : Direction) (sem model : JResult (Out R))
    (h : Corresponds .forward sem model ∧ Corresponds .backward sem model) :
    Simulates d sem model := by
  cases d
  · exact of_eq _ _ _ h.1
  · exact of_eq _ _ _ h.1

/-- Argument evaluation is certified one expression at a time, in source order. -/
theorem args_nil (doc : Doc) (s : St) : evalArgs doc s [] = some [] := rfl

theorem args_cons (doc : Doc) (s : St) (e : Ir.Expr) (es : List Ir.Expr)
    (v : Val) (vs : List Val) (head : evalE doc s e = some v)
    (tail : evalArgs doc s es = some vs) : evalArgs doc s (e :: es) = some (v :: vs) := by
  simp only [evalArgs, head, tail]
  rfl

end Sem.Tv.Convergence
