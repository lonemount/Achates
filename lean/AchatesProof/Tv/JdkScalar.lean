import AchatesProof.Tv.WithCalls
import AchatesProof.Tv.Relation

/-! IR-spec 7.2's scalar row names and exact call-node equation.
Each call checks the actual runJdk equation at its actual operands. -/
namespace Sem.Tv
open Ir

def scalarJdk (target : String) : Bool :=
  ["java.lang.Math#abs(I)I",
   "java.lang.Math#min(II)I",
   "java.lang.Math#max(II)I",
   "java.lang.Math#abs(J)J",
   "java.lang.Math#min(JJ)J",
   "java.lang.Math#max(JJ)J",
   "java.lang.Integer#numberOfLeadingZeros(I)I",
   "java.lang.Integer#numberOfTrailingZeros(I)I",
   "java.lang.Integer#bitCount(I)I",
   "java.lang.Integer#rotateLeft(II)I",
   "java.lang.Integer#rotateRight(II)I",
   "java.lang.Integer#divideUnsigned(II)I",
   "java.lang.Integer#remainderUnsigned(II)I",
   "java.lang.Integer#compareUnsigned(II)I",
   "java.lang.Long#numberOfLeadingZeros(J)I",
   "java.lang.Long#numberOfTrailingZeros(J)I",
   "java.lang.Long#bitCount(J)I",
   "java.lang.Long#rotateLeft(JI)J",
   "java.lang.Long#rotateRight(JI)J",
   "java.lang.Long#divideUnsigned(JJ)J",
   "java.lang.Long#remainderUnsigned(JJ)J",
   "java.lang.Long#compareUnsigned(JJ)I",
   "java.lang.Integer#toUnsignedLong(I)J",
   "kotlin.UInt#constructor-impl(I)I",
   "kotlin.ULong#constructor-impl(J)J",
   "kotlin.UByte#constructor-impl(B)B",
   "kotlin.UShort#constructor-impl(S)S",
   "kotlin.jvm.internal.Intrinsics#compare(II)I",
   "kotlin.UnsignedKt#uintCompare(II)I",
   "kotlin.UnsignedKt#ulongCompare(JJ)I"].contains target

def jdkScalarPack {A : Type} (encode : A → Option Val) (state : St)
    (model : JResult A) : JResult (Out (St × Option Val)) := do
  let value ← model
  return .fine (state,encode value)

/-- One call node, with an absent method record (a refused record may never
fall through to a library model) and its exact evaluated arguments. -/
theorem jdk_call_execution {A R : Type} (doc : Doc) (calls : WithCalls.Calls)
    (method : Method) (state : St) (stmt : Stmt) (destination : Option String)
    (target : String) (args : List Ir.Expr) (values : List Val)
    (encode : A → Option Val) (op : JResult A) (k : St → Compl → JResult (Out R))
    (node : callNode stmt = some (destination,target,args))
    (evaluated : evalArgs doc state args = some values) (absent : findMethod doc target = none)
    (row : runJdk state target values = jdkScalarPack encode state op) :
    after (WithCalls.runStmt doc calls method state stmt) k = op >>= callNext encode state destination k := by
  rw [WithCalls.runStmt_eq]
  simp only [node,evaluated,absent]
  rw [row]
  cases op <;> rfl

theorem jdk_model_bind {A : Type} (op : JResult A) : op = op >>= JResult.ok := by
  cases op <;> rfl

namespace Reference

theorem jdk_scalar_forward {A B C : Type} (doc : Doc) (calls : WithCalls.Calls)
    (m : Method) (s : St) (stmt : Stmt) (destination : Option String)
    (target : String) (args : List Ir.Expr) (vs : List Val)
    (encode : A → Option Val) (op : JResult A)
    (k : St → Compl → JResult (Out B)) (next : A → JResult C) (rel : Out B → C → Prop)
    (hn : callNode stmt = some (destination,target,args)) (ha : evalArgs doc s args = some vs)
    (absent : findMethod doc target = none)
    (row : runJdk s target vs = jdkScalarPack encode s op)
    (hk : ∀ a, Simulates .forward rel (callNext encode s destination k a) (next a)) :
    Simulates .forward rel (after (WithCalls.runStmt doc calls m s stmt) k) (op >>= next) := by
  rw [jdk_call_execution doc calls m s stmt destination target args vs encode op k hn ha absent row]
  exact converges_bind Eq rel op op _ _ (converges_refl op)
    (fun a b h => by cases h; exact hk a)

theorem jdk_scalar_backward {A B C : Type} (doc : Doc) (calls : WithCalls.Calls)
    (m : Method) (s : St) (stmt : Stmt) (destination : Option String)
    (target : String) (args : List Ir.Expr) (vs : List Val)
    (encode : A → Option Val) (op : JResult A)
    (k : St → Compl → JResult (Out B)) (next : A → JResult C) (rel : Out B → C → Prop)
    (hn : callNode stmt = some (destination,target,args)) (ha : evalArgs doc s args = some vs)
    (absent : findMethod doc target = none)
    (row : runJdk s target vs = jdkScalarPack encode s op)
    (hk : ∀ a, Simulates .backward rel (callNext encode s destination k a) (next a)) :
    Simulates .backward rel (after (WithCalls.runStmt doc calls m s stmt) k) (op >>= next) := by
  rw [jdk_call_execution doc calls m s stmt destination target args vs encode op k hn ha absent row]
  exact converges_bind Eq (fun b a => rel a b) op op _ _ (converges_refl op)
    (fun a b h => by cases h; exact hk a)

end Reference
end Sem.Tv
