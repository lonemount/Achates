import AchatesProof.Tv.MethodInduction

/-! Node rules with an abstract recursive method entry. Each direction still
consumes one node; continuations remain separate proof obligations. These are
used inside the outer semantic method induction, not as assumed equalities. -/
namespace Sem.Tv.WithCalls
open Ir Lean.Order

theorem tv_stmts_nil (doc : Doc) (calls : Calls) (m : Method) (s : St) :
    runStmts doc calls m s [] = .ok (.fine (s,.normal)) := by
  rw [runStmts_eq]

theorem tv_stmts_cons (doc : Doc) (calls : Calls) (m : Method) (s : St) (stmt : Stmt) (rest : List Stmt) :
    runStmts doc calls m s (stmt :: rest) = (do
      let out ← runStmt doc calls m s stmt
      match out with
      | .stuck => return .stuck
      | .fine (after,.normal) => runStmts doc calls m after rest
      | .fine other => return .fine other) := by
  rw [runStmts_eq]
  rfl

noncomputable def exec {R : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St) (body : List Stmt)
    (k : St → Compl → JResult (Out R)) : JResult (Out R) :=
  after (runStmts doc calls m s body) k

noncomputable def next {R : Type} (doc : Doc) (calls : Calls) (m : Method) (rest : List Stmt)
    (k : St → Compl → JResult (Out R)) (s : St) : Compl → JResult (Out R)
  | .normal => exec doc calls m s rest k
  | c => k s c

theorem exec_nil {R : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St)
    (k : St → Compl → JResult (Out R)) : exec doc calls m s [] k = k s .normal := by
  rw [exec, tv_stmts_nil, after_ok]

theorem exec_cons {R : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St)
    (stmt : Stmt) (rest : List Stmt) (k : St → Compl → JResult (Out R)) :
    exec doc calls m s (stmt :: rest) k = after (runStmt doc calls m s stmt) (next doc calls m rest k) := by
  rw [exec, tv_stmts_cons, after_bind]
  cases runStmt doc calls m s stmt with
  | div => rfl
  | throw e => rfl
  | ok out =>
    cases out with
    | stuck => rfl
    | fine v => cases v with | mk s c => cases c <;> rfl

theorem assign_eq (doc : Doc) (calls : Calls) (m : Method) (s : St) (name : String)
    (e : Ir.Expr) (narrow : Bool) (value : Val)
    (hn : callNode (.assign name e narrow) = none)
    (he : evalAssign doc s e = some (s, value)) :
    runStmt doc calls m s (.assign name e narrow) = .ok (.fine (s.bind name value, .normal)) := by
  rw [runStmt_eq, hn]
  simp only [he]

theorem check_int_eq (doc : Doc) (calls : Calls) (m : Method) (s : St) (e : Ir.Expr) (d : JInt)
    (he : evalE doc s e = some (.int d)) :
    runStmt doc calls m s (.checkDivisor e) = (do
      Java.checkDivisor d
      return .fine (s, .normal)) := by
  rw [runStmt_eq]; simp only [callNode, he]

theorem check_long_eq (doc : Doc) (calls : Calls) (m : Method) (s : St) (e : Ir.Expr) (d : JLong)
    (he : evalE doc s e = some (.long d)) :
    runStmt doc calls m s (.checkDivisor e) = (do
      Java.checkDivisor d
      return .fine (s, .normal)) := by
  rw [runStmt_eq]; simp only [callNode, he]

theorem return_eq (doc : Doc) (calls : Calls) (m : Method) (s : St) (e : Ir.Expr) (v : Val)
    (he : evalE doc s e = some v) :
    runStmt doc calls m s (.ret (some e)) = .ok (.fine (s, .ret (some v))) := by
  rw [runStmt_eq]; simp only [callNode, he]

theorem return_void_eq (doc : Doc) (calls : Calls) (m : Method) (s : St) :
    runStmt doc calls m s (.ret none) = .ok (.fine (s, .ret none)) := by
  rw [runStmt_eq]; rfl

theorem throw_eq (doc : Doc) (calls : Calls) (m : Method) (s : St) (cls : String) (exn : JExn)
    (he : exnOf doc cls = some exn) : runStmt doc calls m s (.throw cls) = .throw exn := by
  rw [runStmt_eq]; simp only [callNode, he]

theorem if_eq (doc : Doc) (calls : Calls) (m : Method) (s : St) (c : Cond)
    (yes no : List Stmt) (b : Bool) (hc : evalC doc s c = some b) :
    runStmt doc calls m s (.ite c yes no) =
      if b then runStmts doc calls m s yes else runStmts doc calls m s no := by
  rw [runStmt_eq]; simp only [callNode, hc]
  cases b <;> rfl

theorem switch_eq (doc : Doc) (calls : Calls) (m : Method) (s : St) (e : Ir.Expr)
    (cs : List (List String × List Stmt)) (default body : List Stmt) (v : JInt)
    (he : evalE doc s e = some (.int v)) (hc : selectCase v default cs = some body) :
    runStmt doc calls m s (.switch e cs default) = runStmts doc calls m s body := by
  rw [runStmt_eq]; simp only [callNode, he, hc]

theorem block_eq {R : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St)
    (id : Nat) (body : List Stmt) (k : St → Compl → JResult (Out R)) :
    after (runStmt doc calls m s (.block id body)) k = exec doc calls m s body (blockNext id k) := by
  rw [runStmt_eq]
  simp only [callNode, after_bind, exec]
  cases runStmts doc calls m s body with
  | div => rfl
  | throw e => rfl
  | ok out =>
    cases out with
    | stuck => rfl
    | fine v => cases v with | mk s c => cases c <;> rfl

theorem break_eq (doc : Doc) (calls : Calls) (m : Method) (s : St) (target : Nat) :
    runStmt doc calls m s (.brk target) = .ok (.fine (s, .brk target)) := by
  rw [runStmt_eq]; rfl

noncomputable def casesExec {R : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St) (v : JInt)
    (cs : List (List String × List Stmt)) (default : List Stmt)
    (k : St → Compl → JResult (Out R)) : JResult (Out R) :=
  match selectCase v default cs with
  | none => .ok .stuck
  | some body => exec doc calls m s body k

theorem switch_start {R : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St) (e : Ir.Expr)
    (cs : List (List String × List Stmt)) (default : List Stmt) (v : JInt)
    (k : St → Compl → JResult (Out R)) (he : evalE doc s e = some (.int v)) :
    after (runStmt doc calls m s (.switch e cs default)) k = casesExec doc calls m s v cs default k := by
  rw [runStmt_eq]
  simp only [callNode, he, casesExec]
  cases selectCase v default cs <;> rfl

theorem cases_nil {R : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St) (v : JInt)
    (default : List Stmt) (k : St → Compl → JResult (Out R)) :
    casesExec doc calls m s v [] default k = exec doc calls m s default k := rfl

theorem cases_cons {R : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St) (v : JInt)
    (keys : List String) (body : List Stmt) (cs : List (List String × List Stmt))
    (default : List Stmt) (k : St → Compl → JResult (Out R)) (ks : List JInt)
    (hk : caseKeys keys = some ks) :
    casesExec doc calls m s v ((keys,body)::cs) default k =
      if keyTest v ks then exec doc calls m s body k else casesExec doc calls m s v cs default k := by
  unfold casesExec
  simp only [selectCase, caseKeys] at hk ⊢
  rw [hk]
  change (match (if ks.contains v then some body else selectCase v default cs) with
    | none => JResult.ok Out.stuck | some b => exec doc calls m s b k) = _
  rw [contains_keyTest]
  cases keyTest v ks <;> rfl

theorem continue_eq (doc : Doc) (calls : Calls) (m : Method) (s : St) (target : Nat) :
    runStmt doc calls m s (.cont target) = .ok (.fine (s, .cont target)) := by
  rw [runStmt_eq]; rfl

theorem loop_eq (doc : Doc) (calls : Calls) (m : Method) (s : St) (id : Nat) (body : List Stmt) :
    runStmt doc calls m s (.loop id body) = runLoop doc calls m s id body := by
  rw [runStmt_eq]; rfl

noncomputable def loopNext {R : Type} (doc : Doc) (calls : Calls) (m : Method) (id : Nat) (body : List Stmt)
    (k : St → Compl → JResult (Out R)) (s : St) : Compl → JResult (Out R)
  | .normal => after (runLoop doc calls m s id body) k
  | .cont target => if target == id then after (runLoop doc calls m s id body) k else k s (.cont target)
  | .brk target => k s (if target == id then .normal else .brk target)
  | c => k s c

theorem loop_unfold {R : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St) (id : Nat)
    (body : List Stmt) (k : St → Compl → JResult (Out R)) :
    after (runLoop doc calls m s id body) k = exec doc calls m s body (loopNext doc calls m id body k) := by
  rw [runLoop_eq, after_bind, exec]
  cases runStmts doc calls m s body with
  | div => rfl
  | throw e => rfl
  | ok out =>
    cases out with
    | stuck => rfl
    | fine pair =>
      obtain ⟨s,c⟩ := pair
      cases c <;> simp only [after_ok, loopNext]
      case cont target =>
        simp only [JResult.ok_bind]
        split <;> rfl
      all_goals rfl

theorem outlined_eq (doc : Doc) (calls : Calls) (m : Method) (s : St) (id : Nat) (outline : Outline)
    (h : m.outlines.find? (fun o => o.id == id) = some outline) :
    runStmt doc calls m s (.outlined id) = runStmts doc calls m s outline.body := by
  rw [runStmt_eq]; simp only [callNode, h]

theorem lifted_call_eq (doc : Doc) (calls : Calls) (m callee : Method) (s entry : St) (stmt : Stmt)
    (destination : Option String) (target : String) (args : List Ir.Expr) (vs : List Val)
    (hn : callNode stmt = some (destination,target,args))
    (ha : evalArgs doc s args = some vs)
    (hm : findMethod doc target = some (.lifted callee))
    (he : callEntry doc s callee vs = some entry) :
    runStmt doc calls m s stmt = (do
      let out ← calls entry callee
      match out with
      | .stuck => return .stuck
      | .fine (heap,statics,v) => return finishCall s {s with heap,statics} destination v) := by
  rw [runStmt_eq]; simp only [hn, ha, hm, he]
  rfl

theorem method_exec (doc : Doc) (calls : Calls) (m : Method) (s : St) :
    method doc calls s m = exec doc calls m s m.body (finish doc m) := by
  rw [method, exec]
  cases runStmts doc calls m s m.body with
  | div => rfl
  | throw e => rfl
  | ok out => cases out with
    | stuck => rfl
    | fine v => cases v with | mk s c => cases c <;> rfl

noncomputable def loopStep (doc : Doc) (calls : Calls)
    (recLoop : Method → St → Nat → List Stmt → JResult (Out (St × Compl)))
    (m : Method) (s : St) (id : Nat) (body : List Stmt) : JResult (Out (St × Compl)) := do
  let out ← runStmts doc calls m s body
  match out with
  | .fine (s,.normal) => recLoop m s id body
  | .fine (s,.cont target) =>
    if target == id then recLoop m s id body else return .fine (s,.cont target)
  | .fine (s,.brk target) => return .fine (s,if target == id then .normal else .brk target)
  | other => return other

theorem loopStep_mono (doc : Doc) (calls : Calls) : monotone (loopStep doc calls) := by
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
private theorem fix_third {A B C : Type} [CCPO A] [CCPO B] [CCPO C]
    (f : (A ×' B ×' C) → (A ×' B ×' C)) (hf : monotone f) :
    (fix f hf).2.2 = fix
      (fun c => (f ⟨(fix f hf).1,(fix f hf).2.1,c⟩).2.2)
      (by intro a b h; exact (hf ⟨(fix f hf).1,(fix f hf).2.1,a⟩
        ⟨(fix f hf).1,(fix f hf).2.1,b⟩ ⟨PartialOrder.rel_refl,PartialOrder.rel_refl,h⟩).2.2) := by
  apply fix_projection f hf (fun a => a.2.2) (fun a c => ⟨a.1,a.2.1,c⟩)
  · intro a b h; exact h.2.2
  · intro a b c h; exact ⟨PartialOrder.rel_refl,PartialOrder.rel_refl,h⟩
  · intros; rfl
  · intros; rfl
  · intro a b h; exact ⟨h.1,h.2.1,PartialOrder.rel_refl⟩

theorem runLoop_fix (doc : Doc) (calls : Calls) :
    runLoop doc calls = fix (loopStep doc calls) (loopStep_mono doc calls) := by
  unfold loopStep
  delta runLoop runStmts internals internalFix
  exact fix_third _ _

theorem loop_induct (doc : Doc) (calls : Calls)
    (motive : (Method → St → Nat → List Stmt → JResult (Out (St × Compl))) → Prop)
    (adm : admissible motive)
    (step : ∀ recLoop, motive recLoop → motive (loopStep doc calls recLoop)) : motive (runLoop doc calls) := by
  rw [runLoop_fix]
  exact fix_induct (loopStep_mono doc calls) motive adm step


theorem loopStep_exec {R : Type} (doc : Doc) (calls : Calls)
    (recLoop : Method → St → Nat → List Stmt → JResult (Out (St × Compl)))
    (m : Method) (s : St) (id : Nat) (body : List Stmt)
    (k : St → Compl → JResult (Out R)) :
    after (loopStep doc calls recLoop m s id body) k =
      exec doc calls m s body (loopNextWith (fun s => recLoop m s id body) id k) := by
  rw [loopStep, after_bind, exec]
  cases runStmts doc calls m s body with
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


namespace Convergence
open Sem.Tv.Convergence

theorem assign_forward {R : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St)
    (names : Locals) (name : String) (e : Ir.Expr) (narrow : Bool) (v : Val)
    (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (hs : Sim doc s names) (hn : callNode (.assign name e narrow) = none)
    (he : evalAssign doc s e = some (s, v))
    (hk : Sim doc (s.bind name v) ((name, v) :: names) →
      Simulates .forward (k (s.bind name v) .normal) model) :
    Simulates .forward (after (runStmt doc calls m s (.assign name e narrow)) k)
      model := by
  rw [assign_eq doc calls m s name e narrow v hn he, after_ok]
  exact hk (sim_assign doc s names hs name v)

theorem check_int_forward {R : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St)
    (e : Ir.Expr) (v : JInt) (k : St → Compl → JResult (Out R))
    (model : Unit → JResult (Out R)) (he : evalE doc s e = some (.int v))
    (hk : Java.checkDivisor v = .ok () → Simulates .forward (k s .normal) (model ())) :
    Simulates .forward (after (runStmt doc calls m s (.checkDivisor e)) k)
      (Java.checkDivisor v >>= model) := by
  rw [check_int_eq doc calls m s e v he, after_bind]
  cases hc : Java.checkDivisor v with
  | div => exact refl _ _
  | throw exn => exact refl _ _
  | ok u => cases u; exact hk hc

theorem check_long_forward {R : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St)
    (e : Ir.Expr) (v : JLong) (k : St → Compl → JResult (Out R))
    (model : Unit → JResult (Out R)) (he : evalE doc s e = some (.long v))
    (hk : Java.checkDivisor v = .ok () → Simulates .forward (k s .normal) (model ())) :
    Simulates .forward (after (runStmt doc calls m s (.checkDivisor e)) k)
      (Java.checkDivisor v >>= model) := by
  rw [check_long_eq doc calls m s e v he, after_bind]
  cases hc : Java.checkDivisor v with
  | div => exact refl _ _
  | throw exn => exact refl _ _
  | ok u => cases u; exact hk hc

theorem return_forward {R : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St)
    (e : Ir.Expr) (v : Val) (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (he : evalE doc s e = some v)
    (hk : Simulates .forward (k s (.ret (some v))) model) :
    Simulates .forward (after (runStmt doc calls m s (.ret (some e))) k) model := by
  rw [return_eq doc calls m s e v he, after_ok]; exact hk

theorem return_void_forward {R : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St)
    (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (hk : Simulates .forward (k s (.ret none)) model) :
    Simulates .forward (after (runStmt doc calls m s (.ret none)) k) model := by
  rw [return_void_eq, after_ok]; exact hk

theorem throw_forward {R : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St)
    (cls : String) (exn : JExn) (k : St → Compl → JResult (Out R))
    (he : exnOf doc cls = some exn) :
    Simulates .forward (after (runStmt doc calls m s (.throw cls)) k) (.throw exn) := by
  rw [throw_eq doc calls m s cls exn he, after_throw]; exact refl _ _

theorem if_forward {R : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St) (c : Cond)
    (yes no : List Stmt) (b : Bool) (k : St → Compl → JResult (Out R))
    (modelYes modelNo : JResult (Out R)) (hc : evalC doc s c = some b)
    (hy : b = true → Simulates .forward (exec doc calls m s yes k) modelYes)
    (hn : b = false → Simulates .forward (exec doc calls m s no k) modelNo) :
    Simulates .forward (after (runStmt doc calls m s (.ite c yes no)) k)
      (if b then modelYes else modelNo) := by
  rw [if_eq doc calls m s c yes no b hc]
  cases hb : b
  · exact hn hb
  · exact hy hb

theorem switch_forward {R : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St) (e : Ir.Expr)
    (cs : List (List String × List Stmt)) (default body : List Stmt) (v : JInt)
    (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (he : evalE doc s e = some (.int v)) (hc : selectCase v default cs = some body)
    (hk : Simulates .forward (exec doc calls m s body k) model) :
    Simulates .forward (after (runStmt doc calls m s (.switch e cs default)) k) model := by
  rw [switch_eq doc calls m s e cs default body v he hc]; exact hk

theorem block_forward {R : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St)
    (id : Nat) (body : List Stmt) (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (hk : Simulates .forward (exec doc calls m s body (blockNext id k)) model) :
    Simulates .forward (after (runStmt doc calls m s (.block id body)) k) model := by
  rw [block_eq]; exact hk

theorem break_forward {R : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St) (target : Nat)
    (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (hk : Simulates .forward (k s (.brk target)) model) :
    Simulates .forward (after (runStmt doc calls m s (.brk target)) k) model := by
  rw [break_eq, after_ok]; exact hk

theorem cases_forward {R : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St) (v : JInt)
    (keys : List String) (body : List Stmt) (cs : List (List String × List Stmt))
    (default : List Stmt) (k : St → Compl → JResult (Out R)) (ks : List JInt)
    (yes no : JResult (Out R)) (hk : caseKeys keys = some ks)
    (hy : keyTest v ks = true → Simulates .forward (exec doc calls m s body k) yes)
    (hn : keyTest v ks = false → Simulates .forward (casesExec doc calls m s v cs default k) no) :
    Simulates .forward (casesExec doc calls m s v ((keys,body)::cs) default k)
      (if keyTest v ks then yes else no) := by
  rw [cases_cons doc calls m s v keys body cs default k ks hk]
  cases h : keyTest v ks
  · exact hn h
  · exact hy h

theorem continue_forward {R : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St) (target : Nat)
    (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (hk : Simulates .forward (k s (.cont target)) model) :
    Simulates .forward (after (runStmt doc calls m s (.cont target)) k) model := by
  rw [continue_eq, after_ok]; exact hk

theorem loop_forward {R : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St) (id : Nat)
    (body : List Stmt) (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (h : Simulates .forward (after (runLoop doc calls m s id body) k) model) :
    Simulates .forward (after (runStmt doc calls m s (.loop id body)) k) model := by
  rw [loop_eq]; exact h

theorem outlined_forward {R : Type} (doc : Doc) (calls : Calls) (m : Method) (s : St) (id : Nat)
    (outline : Outline) (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (h : m.outlines.find? (fun o => o.id == id) = some outline)
    (hk : Simulates .forward (exec doc calls m s outline.body k) model) :
    Simulates .forward (after (runStmt doc calls m s (.outlined id)) k) model := by
  rw [outlined_eq doc calls m s id outline h]; exact hk

theorem call_execution {R : Type} (doc : Doc) (calls : Calls) (m callee : Method) (s entry : St)
    (stmt : Stmt) (destination : Option String) (target : String) (args : List Ir.Expr)
    (vs : List Val) (k : St → Compl → JResult (Out R))
    (hn : callNode stmt = some (destination,target,args)) (ha : evalArgs doc s args = some vs)
    (hm : findMethod doc target = some (.lifted callee)) (he : callEntry doc s callee vs = some entry) :
    after (runStmt doc calls m s stmt) k = calls entry callee >>= callTransfer s destination k := by
  rw [lifted_call_eq doc calls m callee s entry stmt destination target args vs hn ha hm he, after_bind]
  congr 1
  funext out
  cases out with
  | stuck => rfl
  | fine p => obtain ⟨h,st,v⟩ := p; rfl

theorem call_forward {A R : Type} (doc : Doc) (calls : Calls) (m callee : Method) (s entry : St)
    (stmt : Stmt) (destination : Option String) (target : String) (args : List Ir.Expr)
    (vs : List Val) (encode : A → Option Val) (calleeModel : JResult A)
    (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (hn : callNode stmt = some (destination,target,args)) (ha : evalArgs doc s args = some vs)
    (hm : findMethod doc target = some (.lifted callee)) (he : callEntry doc s callee vs = some entry)
    (hc : Simulates .forward (calls entry callee) (pack encode s.heap s.statics calleeModel))
    (hk : Simulates .forward (calleeModel >>= callNext encode s destination k) model) :
    Simulates .forward (after (runStmt doc calls m s stmt) k) model := by
  rw [call_execution doc calls m callee s entry stmt destination target args vs k hn ha hm he]
  have h := converges_bind Eq Eq _ _ (callTransfer s destination k) (callTransfer s destination k)
    hc (fun a b hab => by cases hab; exact converges_refl _)
  rw [callTransfer_pack] at h
  exact converges_trans _ _ _ h hk

end Convergence
end Sem.Tv.WithCalls
