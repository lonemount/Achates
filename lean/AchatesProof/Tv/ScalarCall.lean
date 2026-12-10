import AchatesProof.Tv.CallRelation

/-! A checked scalar callee can be used inside a caller with heap roots.
The callee certificate includes both convergence directions and preserves
the actual call heap and statics. No heap equality is inferred from its
scalar signature. The caller's remaining proof is a separate obligation. -/
namespace Sem.Tv.Reference
open Ir

theorem scalar_call_forward {A B C : Type} (doc : Doc) (calls : WithCalls.Calls)
    (m callee : Method) (s entry : St) (stmt : Stmt) (destination : Option String)
    (target : String) (args : List Ir.Expr) (vs : List Val)
    (encode : A → Option Val) (op : JResult A)
    (k : St → Compl → JResult (Out B)) (next : A → JResult C) (rel : Out B → C → Prop)
    (hn : callNode stmt = some (destination,target,args)) (ha : evalArgs doc s args = some vs)
    (hm : findMethod doc target = some (.lifted callee)) (he : callEntry doc s callee vs = some entry)
    (hc : calls entry callee = pack encode s.heap s.statics op)
    (hk : ∀ a, Simulates .forward rel (callNext encode s destination k a) (next a)) :
    Simulates .forward rel (after (WithCalls.runStmt doc calls m s stmt) k) (op >>= next) := by
  rw [WithCalls.Convergence.call_execution doc calls m callee s entry stmt destination target args vs k hn ha hm he,
    hc, Convergence.callTransfer_pack]
  exact converges_bind Eq rel op op _ _ (converges_refl op)
    (fun a b h => by cases h; exact hk a)

theorem scalar_call_backward {A B C : Type} (doc : Doc) (calls : WithCalls.Calls)
    (m callee : Method) (s entry : St) (stmt : Stmt) (destination : Option String)
    (target : String) (args : List Ir.Expr) (vs : List Val)
    (encode : A → Option Val) (op : JResult A)
    (k : St → Compl → JResult (Out B)) (next : A → JResult C) (rel : Out B → C → Prop)
    (hn : callNode stmt = some (destination,target,args)) (ha : evalArgs doc s args = some vs)
    (hm : findMethod doc target = some (.lifted callee)) (he : callEntry doc s callee vs = some entry)
    (hc : calls entry callee = pack encode s.heap s.statics op)
    (hk : ∀ a, Simulates .backward rel (callNext encode s destination k a) (next a)) :
    Simulates .backward rel (after (WithCalls.runStmt doc calls m s stmt) k) (op >>= next) := by
  rw [WithCalls.Convergence.call_execution doc calls m callee s entry stmt destination target args vs k hn ha hm he,
    hc, Convergence.callTransfer_pack]
  exact converges_bind Eq (fun b a => rel a b) op op _ _ (converges_refl op)
    (fun a b h => by cases h; exact hk a)

/-- A transparent scalar callee may already reduce to a known result in the
model. Its universal body certificate still checks the call before this
rule passes its actual return value to the caller. -/
theorem known_call_forward {A B : Type} (doc : Doc) (calls : WithCalls.Calls)
    (m callee : Method) (s entry : St) (stmt : Stmt) (destination : Option String)
    (target : String) (args : List Ir.Expr) (vs : List Val) (value : Option Val)
    (k : St → Compl → JResult (Out A)) (model : JResult B) (rel : Out A → B → Prop)
    (hn : callNode stmt = some (destination,target,args)) (ha : evalArgs doc s args = some vs)
    (hm : findMethod doc target = some (.lifted callee)) (he : callEntry doc s callee vs = some entry)
    (hc : calls entry callee = .ok (.fine (s.heap,s.statics,value)))
    (hk : Simulates .forward rel (after (.ok (finishCall s s destination value)) k) model) :
    Simulates .forward rel (after (WithCalls.runStmt doc calls m s stmt) k) model := by
  rw [WithCalls.Convergence.call_execution doc calls m callee s entry stmt destination target args vs k hn ha hm he, hc]
  exact hk

theorem known_call_backward {A B : Type} (doc : Doc) (calls : WithCalls.Calls)
    (m callee : Method) (s entry : St) (stmt : Stmt) (destination : Option String)
    (target : String) (args : List Ir.Expr) (vs : List Val) (value : Option Val)
    (k : St → Compl → JResult (Out A)) (model : JResult B) (rel : Out A → B → Prop)
    (hn : callNode stmt = some (destination,target,args)) (ha : evalArgs doc s args = some vs)
    (hm : findMethod doc target = some (.lifted callee)) (he : callEntry doc s callee vs = some entry)
    (hc : calls entry callee = .ok (.fine (s.heap,s.statics,value)))
    (hk : Simulates .backward rel (after (.ok (finishCall s s destination value)) k) model) :
    Simulates .backward rel (after (WithCalls.runStmt doc calls m s stmt) k) model := by
  rw [WithCalls.Convergence.call_execution doc calls m callee s entry stmt destination target args vs k hn ha hm he, hc]
  exact hk

end Sem.Tv.Reference
