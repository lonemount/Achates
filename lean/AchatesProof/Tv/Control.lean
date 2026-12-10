import AchatesProof.Tv.Preserve

/-! The control nodes of stage 2. Each rule exposes one node and leaves its
body or callee as a separate obligation. No rule unfolds a model or changes the
semantics' fixed point. -/
namespace Sem.Tv
open Ir

theorem continue_eq (doc : Doc) (m : Method) (s : St) (target : Nat) :
    runStmt doc m s (.cont target) = .ok (.fine (s, .cont target)) := by
  rw [runStmt.eq_def]; rfl

theorem continue_forward {R : Type} (doc : Doc) (m : Method) (s : St) (target : Nat)
    (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (hk : Corresponds .forward (k s (.cont target)) model) :
    Corresponds .forward (after (runStmt doc m s (.cont target)) k) model := by
  rw [continue_eq, after_ok]; exact hk

theorem continue_backward {R : Type} (doc : Doc) (m : Method) (s : St) (target : Nat)
    (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (hk : Corresponds .backward (k s (.cont target)) model) :
    Corresponds .backward (after (runStmt doc m s (.cont target)) k) model := by
  rw [continue_eq, after_ok]; exact hk

theorem loop_eq (doc : Doc) (m : Method) (s : St) (id : Nat) (body : List Stmt) :
    runStmt doc m s (.loop id body) = runLoop doc m s id body := by
  rw [runStmt.eq_def]; rfl

theorem loop_forward {R : Type} (doc : Doc) (m : Method) (s : St) (id : Nat)
    (body : List Stmt) (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (h : Corresponds .forward (after (runLoop doc m s id body) k) model) :
    Corresponds .forward (after (runStmt doc m s (.loop id body)) k) model := by
  rw [loop_eq]; exact h

theorem loop_backward {R : Type} (doc : Doc) (m : Method) (s : St) (id : Nat)
    (body : List Stmt) (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (h : Corresponds .backward (after (runLoop doc m s id body) k) model) :
    Corresponds .backward (after (runStmt doc m s (.loop id body)) k) model := by
  rw [loop_eq]; exact h

/-- A loop repeats on normal completion and its own continue. An outer
continue is passed to the enclosing continuation; only its own break is consumed. -/
def loopNext {R : Type} (doc : Doc) (m : Method) (id : Nat) (body : List Stmt)
    (k : St → Compl → JResult (Out R)) (s : St) : Compl → JResult (Out R)
  | .normal => after (runLoop doc m s id body) k
  | .cont target => if target == id then after (runLoop doc m s id body) k else k s (.cont target)
  | .brk target => k s (if target == id then .normal else .brk target)
  | c => k s c

theorem loop_unfold {R : Type} (doc : Doc) (m : Method) (s : St) (id : Nat)
    (body : List Stmt) (k : St → Compl → JResult (Out R)) :
    after (runLoop doc m s id body) k = exec doc m s body (loopNext doc m id body k) := by
  rw [runLoop.eq_def, after_bind, exec]
  cases runStmts doc m s body with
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

theorem outlined_eq (doc : Doc) (m : Method) (s : St) (id : Nat) (outline : Outline)
    (h : m.outlines.find? (fun o => o.id == id) = some outline) :
    runStmt doc m s (.outlined id) = runStmts doc m s outline.body := by
  rw [runStmt.eq_def]; simp only [callNode, h]

theorem outlined_forward {R : Type} (doc : Doc) (m : Method) (s : St) (id : Nat)
    (outline : Outline) (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (h : m.outlines.find? (fun o => o.id == id) = some outline)
    (hk : Corresponds .forward (exec doc m s outline.body k) model) :
    Corresponds .forward (after (runStmt doc m s (.outlined id)) k) model := by
  rw [outlined_eq doc m s id outline h]; exact hk

theorem outlined_backward {R : Type} (doc : Doc) (m : Method) (s : St) (id : Nat)
    (outline : Outline) (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (h : m.outlines.find? (fun o => o.id == id) = some outline)
    (hk : Corresponds .backward (exec doc m s outline.body k) model) :
    Corresponds .backward (after (runStmt doc m s (.outlined id)) k) model := by
  rw [outlined_eq doc m s id outline h]; exact hk

/-- `callNode` covers both a discarded result and a whole-assignment call.
The lookup and argument binding are explicit premises, including narrowing. -/
theorem lifted_call_eq (doc : Doc) (m callee : Method) (s entry : St) (stmt : Stmt)
    (destination : Option String) (target : String) (args : List Ir.Expr) (vs : List Val)
    (hn : callNode stmt = some (destination,target,args))
    (ha : evalArgs doc s args = some vs)
    (hm : findMethod doc target = some (.lifted callee))
    (he : callEntry doc s callee vs = some entry) :
    runStmt doc m s stmt = (do
      let out ← runMethod doc entry callee
      match out with
      | .stuck => return .stuck
      | .fine (heap,statics,v) => return finishCall s {s with heap,statics} destination v) := by
  rw [runStmt.eq_def]; simp only [hn, ha, hm, he]
  rfl

def callNext {A R : Type} (encode : A → Option Val) (s : St)
    (destination : Option String) (k : St → Compl → JResult (Out R)) (a : A) : JResult (Out R) :=
  after (.ok (finishCall s s destination (encode a))) k

theorem call_forward {A R : Type} (doc : Doc) (m callee : Method) (s entry : St)
    (stmt : Stmt) (destination : Option String) (target : String) (args : List Ir.Expr)
    (vs : List Val) (encode : A → Option Val) (calleeModel : JResult A)
    (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (hn : callNode stmt = some (destination,target,args)) (ha : evalArgs doc s args = some vs)
    (hm : findMethod doc target = some (.lifted callee)) (he : callEntry doc s callee vs = some entry)
    (hc : runMethod doc entry callee = pack encode s.heap s.statics calleeModel)
    (hk : Corresponds .forward (calleeModel >>= callNext encode s destination k) model) :
    Corresponds .forward (after (runStmt doc m s stmt) k) model := by
  rw [lifted_call_eq doc m callee s entry stmt destination target args vs hn ha hm he, hc]
  change _ = model
  change _ = model at hk
  rw [← hk]
  cases calleeModel <;> rfl

theorem call_backward {A R : Type} (doc : Doc) (m callee : Method) (s entry : St)
    (stmt : Stmt) (destination : Option String) (target : String) (args : List Ir.Expr)
    (vs : List Val) (encode : A → Option Val) (calleeModel : JResult A)
    (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (hn : callNode stmt = some (destination,target,args)) (ha : evalArgs doc s args = some vs)
    (hm : findMethod doc target = some (.lifted callee)) (he : callEntry doc s callee vs = some entry)
    (hc : pack encode s.heap s.statics calleeModel = runMethod doc entry callee)
    (hk : Corresponds .backward (calleeModel >>= callNext encode s destination k) model) :
    Corresponds .backward (after (runStmt doc m s stmt) k) model := by
  exact (call_forward doc m callee s entry stmt destination target args vs encode calleeModel k model
    hn ha hm he hc.symm hk.symm).symm

theorem preserves_continue (doc : Doc) (m : Method) (target : Nat) (s : St) :
    Preserves s (runStmt doc m s (.cont target)) := by
  rw [continue_eq]
  intro after completion h
  cases h
  exact ⟨rfl,rfl⟩

theorem preserves_outlined (doc : Doc) (m : Method) (id : Nat) (outline : Outline)
    (h : m.outlines.find? (fun o => o.id == id) = some outline)
    (hb : ∀ s, Preserves s (runStmts doc m s outline.body)) (s : St) :
    Preserves s (runStmt doc m s (.outlined id)) := by
  rw [outlined_eq doc m s id outline h]; exact hb s

end Sem.Tv
