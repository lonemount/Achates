import AchatesProof.Tv.CallBoundary

/-! Reference calls relate successful heaps to model rows, never to a heap
packed with the caller's pre-call state. Recursive calls use the current
method approximant and a directional hypothesis from the outer induction. -/
namespace Sem.Tv.Reference
open Ir

theorem resultRel_success {F : Type} [Fn F] (doc : Doc) (id : String)
    (writes : List Nat) (e : Entry) (m : Method) (hm : method doc id = some m)
    (heap : Heap) (statics : Statics) (value : Option Val) (model : Fn.Result F)
    (related : ResultRel (F := F) doc id writes e (.fine (heap,statics,value)) model) :
    keepsReads doc id e (.ok (.fine (heap,statics,value))) ∧
      ∃ cs, components m writes e value = some cs ∧ AbsRes.agrees doc heap cs model ∧
        Fn.unchangedAt (F := F) doc m e heap writes 0 ∧
        shape doc m e heap statics (if isCtor m then e.args[0]? else value) := by
  obtain ⟨actual,cs,ha,hcs,habs,hu,hs⟩ := related.1
  have eq : actual = m := Option.some.inj (ha.symm.trans hm)
  subst actual
  exact ⟨related.2,cs,hcs,habs,hu,hs⟩

/-- Transfer exactly one call node. The continuation receives the actual
post-heap and the original-entry component relation, including write-backs,
constructor rows, shape, and both preservation clauses. -/
theorem call_forward {F A B : Type} [Fn F] (doc : Doc) (calls : WithCalls.Calls)
    (m callee : Method) (s entry : St)
    (stmt : Stmt) (destination : Option String) (target : String) (args : List Ir.Expr)
    (vs : List Val) (writes : List Nat) (calleeModel : JResult (Fn.Result F))
    (k : St → Compl → JResult (Out A)) (next : Fn.Result F → JResult B) (rel : Out A → B → Prop)
    (hn : callNode stmt = some (destination,target,args)) (ha : evalArgs doc s args = some vs)
    (hm : findMethod doc target = some (.lifted callee)) (he : callEntry doc s callee vs = some entry)
    (hc : Simulates .forward (ResultRel (F := F) doc target writes (callInput entry)) (calls entry callee) calleeModel)
    (hk : ∀ heap statics value model,
      ResultRel (F := F) doc target writes (callInput entry) (.fine (heap,statics,value)) model →
      Simulates .forward rel (Sem.Tv.after
        (.ok (finishCall s {s with heap,statics} destination value)) k) (next model)) :
    Simulates .forward rel (Sem.Tv.after (WithCalls.runStmt doc calls m s stmt) k)
      (calleeModel >>= next) := by
  rw [WithCalls.Convergence.call_execution doc calls m callee s entry stmt destination target args vs k hn ha hm he]
  apply bind_forward (ResultRel (F := F) doc target writes (callInput entry)) rel _ _ _ _ hc
  intro out model related
  cases out with
  | stuck => exact False.elim (resultRel_stuck doc target writes (callInput entry) model related)
  | fine triple => obtain ⟨heap,statics,value⟩ := triple; exact hk heap statics value model related

theorem call_backward {F A B : Type} [Fn F] (doc : Doc) (calls : WithCalls.Calls)
    (m callee : Method) (s entry : St)
    (stmt : Stmt) (destination : Option String) (target : String) (args : List Ir.Expr)
    (vs : List Val) (writes : List Nat) (calleeModel : JResult (Fn.Result F))
    (k : St → Compl → JResult (Out A)) (next : Fn.Result F → JResult B) (rel : Out A → B → Prop)
    (hn : callNode stmt = some (destination,target,args)) (ha : evalArgs doc s args = some vs)
    (hm : findMethod doc target = some (.lifted callee)) (he : callEntry doc s callee vs = some entry)
    (hc : Simulates .backward (ResultRel (F := F) doc target writes (callInput entry)) (calls entry callee) calleeModel)
    (hk : ∀ heap statics value model,
      ResultRel (F := F) doc target writes (callInput entry) (.fine (heap,statics,value)) model →
      Simulates .backward rel (Sem.Tv.after
        (.ok (finishCall s {s with heap,statics} destination value)) k) (next model)) :
    Simulates .backward rel (Sem.Tv.after (WithCalls.runStmt doc calls m s stmt) k)
      (calleeModel >>= next) := by
  rw [WithCalls.Convergence.call_execution doc calls m callee s entry stmt destination target args vs k hn ha hm he]
  apply bind_backward (ResultRel (F := F) doc target writes (callInput entry)) rel _ _ _ _ hc
  intro out model related
  cases out with
  | stuck => exact False.elim (resultRel_stuck doc target writes (callInput entry) model related)
  | fine triple => obtain ⟨heap,statics,value⟩ := triple; exact hk heap statics value model related

/-- The frame-aware form additionally retains the successful callee
execution equation. It is obtained from convergence, never assumed from the
successful model result. The original call rules remain available. -/
theorem call_frame_forward {F A B : Type} [Fn F] (doc : Doc) (calls : WithCalls.Calls)
    (m callee : Method) (s entry : St)
    (stmt : Stmt) (destination : Option String) (target : String) (args : List Ir.Expr)
    (vs : List Val) (writes : List Nat) (calleeModel : JResult (Fn.Result F))
    (k : St → Compl → JResult (Out A)) (next : Fn.Result F → JResult B) (rel : Out A → B → Prop)
    (hn : callNode stmt = some (destination,target,args)) (ha : evalArgs doc s args = some vs)
    (hm : findMethod doc target = some (.lifted callee)) (he : callEntry doc s callee vs = some entry)
    (hc : Simulates .forward (ResultRel (F := F) doc target writes (callInput entry)) (calls entry callee) calleeModel)
    (hk : ∀ heap statics value model,
      calls entry callee = .ok (.fine (heap,statics,value)) →
      ResultRel (F := F) doc target writes (callInput entry) (.fine (heap,statics,value)) model →
      Simulates .forward rel (Sem.Tv.after
        (.ok (finishCall s {s with heap,statics} destination value)) k) (next model)) :
    Simulates .forward rel (Sem.Tv.after (WithCalls.runStmt doc calls m s stmt) k)
      (calleeModel >>= next) := by
  rw [WithCalls.Convergence.call_execution doc calls m callee s entry stmt destination target args vs k hn ha hm he]
  apply bind_forward
    (fun out model => ResultRel (F := F) doc target writes (callInput entry) out model ∧
      calls entry callee = .ok out) rel _ _ _ _
    (remember_success_forward _ _ _ hc)
  intro out model related
  cases out with
  | stuck => exact False.elim (resultRel_stuck doc target writes (callInput entry) model related.1)
  | fine triple => obtain ⟨heap,statics,value⟩ := triple; exact hk heap statics value model related.2 related.1

theorem call_frame_backward {F A B : Type} [Fn F] (doc : Doc) (calls : WithCalls.Calls)
    (m callee : Method) (s entry : St)
    (stmt : Stmt) (destination : Option String) (target : String) (args : List Ir.Expr)
    (vs : List Val) (writes : List Nat) (calleeModel : JResult (Fn.Result F))
    (k : St → Compl → JResult (Out A)) (next : Fn.Result F → JResult B) (rel : Out A → B → Prop)
    (hn : callNode stmt = some (destination,target,args)) (ha : evalArgs doc s args = some vs)
    (hm : findMethod doc target = some (.lifted callee)) (he : callEntry doc s callee vs = some entry)
    (hc : Simulates .backward (ResultRel (F := F) doc target writes (callInput entry)) (calls entry callee) calleeModel)
    (hk : ∀ heap statics value model,
      calls entry callee = .ok (.fine (heap,statics,value)) →
      ResultRel (F := F) doc target writes (callInput entry) (.fine (heap,statics,value)) model →
      Simulates .backward rel (Sem.Tv.after
        (.ok (finishCall s {s with heap,statics} destination value)) k) (next model)) :
    Simulates .backward rel (Sem.Tv.after (WithCalls.runStmt doc calls m s stmt) k)
      (calleeModel >>= next) := by
  rw [WithCalls.Convergence.call_execution doc calls m callee s entry stmt destination target args vs k hn ha hm he]
  apply bind_backward
    (fun out model => ResultRel (F := F) doc target writes (callInput entry) out model ∧
      calls entry callee = .ok out) rel _ _ _ _
    (remember_success_backward _ _ _ hc)
  intro out model related
  cases out with
  | stuck => exact False.elim (resultRel_stuck doc target writes (callInput entry) model related.1)
  | fine triple => obtain ⟨heap,statics,value⟩ := triple; exact hk heap statics value model related.2 related.1

end Sem.Tv.Reference
