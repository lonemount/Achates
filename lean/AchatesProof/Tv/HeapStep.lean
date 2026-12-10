import AchatesProof.Tv.Array
import AchatesProof.Tv.WithCalls

/-! Heap-node equations and directional rules. Each rule exposes just the
current node and leaves the continuation as a separate proof obligation.
The post-state is explicit: allocations and stores do not preserve the
entry heap, and the new local must be related in that post-state. -/
namespace Sem.Tv
open Ir

theorem assign_effect_eq (doc : Doc) (m : Method) (s after : St) (name : String)
    (e : Ir.Expr) (narrow : Bool) (value : Val)
    (hn : callNode (.assign name e narrow) = none)
    (he : evalAssign doc s e = some (after, value)) :
    runStmt doc m s (.assign name e narrow) = .ok (.fine (after.bind name value, .normal)) := by
  rw [runStmt.eq_def, hn]
  simp only [he]

theorem store_eq (doc : Doc) (m : Method) (s after : St) (p : Place)
    (e : Ir.Expr) (v : Val) (he : evalE doc s e = some v)
    (hp : storePlace doc s p v = some after) :
    runStmt doc m s (.store p e) = .ok (.fine (after, .normal)) := by
  rw [runStmt.eq_def]
  simp only [callNode, he]
  change (match storePlace doc s p v with
    | none => JResult.ok (Out.stuck : Out (St × Compl))
    | some state => .ok (.fine (state, .normal))) = _
  rw [hp]

theorem nonnull_eq (doc : Doc) (m : Method) (s : St) (name : String) (r : Option Nat)
    (hr : lookup s.locals name = some (.ref r)) :
    runStmt doc m s (.checkNonnull (.local name)) = (do
      Java.checkNonnull r
      return .fine (s, .normal)) := by
  rw [runStmt.eq_def]
  simp only [callNode, hr]

theorem index_eq (doc : Doc) (m : Method) (s : St) (p : Place) (e : Ir.Expr)
    (n : Nat) (elem : Ty) (a : Arr) (i : JInt)
    (ha : arrayAt s p = some (n, elem, a)) (hi : evalE doc s e = some (.int i)) :
    runStmt doc m s (.checkIndex p e) = (do
      a.checkIndex i
      return .fine (s, .normal)) := by
  rw [runStmt.eq_def]
  simp only [callNode, ha, hi]

theorem newsize_eq (doc : Doc) (m : Method) (s : St) (e : Ir.Expr) (n : JInt)
    (he : evalE doc s e = some (.int n)) :
    runStmt doc m s (.checkNewsize e) = (do
      Java.checkNewsize n
      return .fine (s, .normal)) := by
  rw [runStmt.eq_def]
  simp only [callNode, he]

theorem expr_isnull (doc : Doc) (s : St) (e : Ir.Expr) (r : Option Nat)
    (he : evalE doc s e = some (.ref r)) :
    evalC doc s (.nullcmp "isnull" e) = some (Java.isnull r) := by
  simp only [evalC, he]
  rfl

theorem expr_notnull (doc : Doc) (s : St) (e : Ir.Expr) (r : Option Nat)
    (he : evalE doc s e = some (.ref r)) :
    evalC doc s (.nullcmp "notnull" e) = some (Java.notnull r) := by
  simp only [evalC, he]
  rfl

namespace WithCalls

theorem assign_effect_eq (doc : Doc) (calls : Calls) (m : Method) (s after : St) (name : String)
    (e : Ir.Expr) (narrow : Bool) (value : Val)
    (hn : callNode (.assign name e narrow) = none)
    (he : evalAssign doc s e = some (after, value)) :
    runStmt doc calls m s (.assign name e narrow) = .ok (.fine (after.bind name value, .normal)) := by
  rw [runStmt_eq, hn]
  simp only [he]

theorem store_eq (doc : Doc) (calls : Calls) (m : Method) (s after : St) (p : Place)
    (e : Ir.Expr) (v : Val) (he : evalE doc s e = some v)
    (hp : storePlace doc s p v = some after) :
    runStmt doc calls m s (.store p e) = .ok (.fine (after, .normal)) := by
  rw [runStmt_eq]
  simp only [callNode, he]
  change (match storePlace doc s p v with
    | none => JResult.ok (Out.stuck : Out (St × Compl))
    | some state => .ok (.fine (state, .normal))) = _
  rw [hp]

theorem nonnull_eq (doc : Doc) (calls : Calls) (m : Method) (s : St) (name : String) (r : Option Nat)
    (hr : lookup s.locals name = some (.ref r)) :
    runStmt doc calls m s (.checkNonnull (.local name)) = (do
      Java.checkNonnull r
      return .fine (s, .normal)) := by
  rw [runStmt_eq]
  simp only [callNode, hr]

theorem index_eq (doc : Doc) (calls : Calls) (m : Method) (s : St) (p : Place) (e : Ir.Expr)
    (n : Nat) (elem : Ty) (a : Arr) (i : JInt)
    (ha : arrayAt s p = some (n, elem, a)) (hi : evalE doc s e = some (.int i)) :
    runStmt doc calls m s (.checkIndex p e) = (do
      a.checkIndex i
      return .fine (s, .normal)) := by
  rw [runStmt_eq]
  simp only [callNode, ha, hi]

theorem newsize_eq (doc : Doc) (calls : Calls) (m : Method) (s : St) (e : Ir.Expr) (n : JInt)
    (he : evalE doc s e = some (.int n)) :
    runStmt doc calls m s (.checkNewsize e) = (do
      Java.checkNewsize n
      return .fine (s, .normal)) := by
  rw [runStmt_eq]
  simp only [callNode, he]

theorem divisor_int_eq (doc : Doc) (calls : Calls) (m : Method) (s : St) (e : Ir.Expr) (d : JInt)
    (he : evalE doc s e = some (.int d)) :
    runStmt doc calls m s (.checkDivisor e) = (do
      Java.checkDivisor d
      return .fine (s, .normal)) := by
  rw [runStmt_eq]
  simp only [callNode, he]

theorem divisor_long_eq (doc : Doc) (calls : Calls) (m : Method) (s : St) (e : Ir.Expr) (d : JLong)
    (he : evalE doc s e = some (.long d)) :
    runStmt doc calls m s (.checkDivisor e) = (do
      Java.checkDivisor d
      return .fine (s, .normal)) := by
  rw [runStmt_eq]
  simp only [callNode, he]

end WithCalls

namespace Convergence

/-- A checked primitive has the same exception/divergence and no state effect
on success. The continuation is required only on its successful branch. -/
theorem checked_step {R : Type} (d : Direction)
    (run : JResult (Out (St × Compl))) (s : St) (op : JResult Unit)
    (k : St → Compl → JResult (Out R)) (model : Unit → JResult (Out R))
    (he : run = (do op; return .fine (s, .normal)))
    (hk : op = .ok () → Simulates d (k s .normal) (model ())) :
    Simulates d (after run k) (op >>= model) := by
  rw [he, after_bind]
  cases ho : op with
  | div => exact refl _ _
  | throw exn => exact refl _ _
  | ok u => cases u; exact hk ho

theorem store_forward {R : Type} (doc : Doc) (m : Method) (s after : St)
    (p : Place) (e : Ir.Expr) (v : Val)
    (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (he : evalE doc s e = some v) (hp : storePlace doc s p v = some after)
    (hk : Simulates .forward (k after .normal) model) :
    Simulates .forward (Sem.Tv.after (runStmt doc m s (.store p e)) k) model := by
  rw [store_eq doc m s after p e v he hp, after_ok]
  exact hk

theorem store_backward {R : Type} (doc : Doc) (m : Method) (s after : St)
    (p : Place) (e : Ir.Expr) (v : Val)
    (k : St → Compl → JResult (Out R)) (model : JResult (Out R))
    (he : evalE doc s e = some v) (hp : storePlace doc s p v = some after)
    (hk : Simulates .backward (k after .normal) model) :
    Simulates .backward (Sem.Tv.after (runStmt doc m s (.store p e)) k) model := by
  rw [store_eq doc m s after p e v he hp, after_ok]
  exact hk

end Convergence
end Sem.Tv
