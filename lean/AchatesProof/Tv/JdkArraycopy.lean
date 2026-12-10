import AchatesProof.Tv.JdkFill
import AchatesProof.Jdk

/-! IR-spec 7.2: arraycopy snapshots both operands at their actual heap
identities, then replaces only the destination. The identities may coincide.
Range failures remain inside the sealed model operation. -/
namespace Sem.Tv
open Ir

def jdkArraycopyPack {α : Type} (s : St) (dst : Nat) (elem : Ty)
    (wrap : JArray α → Arr) (op : JResult (JArrayRef α)) : JResult (Out (St × Option Val)) := do
  let result ← op
  match result with
  | none => return .stuck
  | some xs => return .fine ({s with heap := s.heap.set dst (.arr elem (wrap xs))},none)

theorem jdkArraycopy_pack {α : Type} (s : St) (src dst : Nat) (sp dp len : JInt)
    (elem : Ty) (pick : Arr → Option (JArray α)) (wrap : JArray α → Arr) (a b : JArray α)
    (source : arrayArg s (some src) elem pick = some (some src,some a))
    (dest : arrayArg s (some dst) elem pick = some (some dst,some b)) :
    jdkArraycopy s (some src) (some dst) sp dp len elem pick wrap =
      jdkArraycopyPack s dst elem wrap (Jdk.System.arraycopy (some a) sp (some b) dp len) := by
  simp only [jdkArraycopy,source,dest,jdkArraycopyPack]
  cases Jdk.System.arraycopy (some a) sp (some b) dp len with
  | div => rfl
  | throw exn => rfl
  | ok result => cases result <;> rfl

theorem jdkArraycopy_nonnull {α : Type} (a b : JArray α) (sp dp len : JInt) :
    Jdk.System.arraycopy (some a) sp (some b) dp len ≠ .ok none := by
  by_cases h : sp.toNat ≤ a.val.length ∧ dp.toNat ≤ b.val.length ∧
      len.toNat ≤ a.val.length - sp.toNat ∧ len.toNat ≤ b.val.length - dp.toNat
  · simp [Jdk.System.arraycopy_def,h]
  · simp [Jdk.System.arraycopy_def,h]

theorem jdk_arraycopy_run_I (doc : Doc) (s : St) (rawSrc rawDst : Val)
    (modelSrc modelDst : JArrayRef JInt) (src dst : Nat) (srcElem dstElem : Ty)
    (a b : Arr) (xs ys : JArray JInt) (sp dp len : JInt)
    (source : ArrayFacts doc s.heap rawSrc modelSrc src srcElem a xs)
    (dest : ArrayFacts doc s.heap rawDst modelDst dst dstElem b ys)
    (srcTag : srcElem = .I) (dstTag : dstElem = .I) :
    runJdk s "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"
      [rawSrc,.int sp,rawDst,.int dp,.int len] =
      jdkArraycopyPack s dst .I Arr.i (Jdk.System.arraycopy (some xs) sp (some ys) dp len) := by
  have srcStorage := array_storage_I doc s.heap rawSrc modelSrc src srcElem a xs source srcTag
  have dstStorage := array_storage_I doc s.heap rawDst modelDst dst dstElem b ys dest dstTag
  subst srcElem
  subst dstElem
  subst a
  subst b
  rw [source.raw,dest.raw,jdk_array_row_arraycopy]
  simp only [arraycopy,Option.or,bind,Bind.bind,Option.bind,pure,Pure.pure,source.stored]
  apply jdkArraycopy_pack
  · simp only [arrayArg,source.stored,Arr.typeOk]; rfl
  · simp only [arrayArg,dest.stored,Arr.typeOk]; rfl

theorem jdk_arraycopy_run_J (doc : Doc) (s : St) (rawSrc rawDst : Val)
    (modelSrc modelDst : JArrayRef JLong) (src dst : Nat) (srcElem dstElem : Ty)
    (a b : Arr) (xs ys : JArray JLong) (sp dp len : JInt)
    (source : ArrayFacts doc s.heap rawSrc modelSrc src srcElem a xs)
    (dest : ArrayFacts doc s.heap rawDst modelDst dst dstElem b ys)
    (srcTag : srcElem = .J) (dstTag : dstElem = .J) :
    runJdk s "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"
      [rawSrc,.int sp,rawDst,.int dp,.int len] =
      jdkArraycopyPack s dst .J Arr.j (Jdk.System.arraycopy (some xs) sp (some ys) dp len) := by
  have srcStorage := array_storage_J doc s.heap rawSrc modelSrc src srcElem a xs source srcTag
  have dstStorage := array_storage_J doc s.heap rawDst modelDst dst dstElem b ys dest dstTag
  subst srcElem
  subst dstElem
  subst a
  subst b
  rw [source.raw,dest.raw,jdk_array_row_arraycopy]
  simp only [arraycopy,Option.or,bind,Bind.bind,Option.bind,pure,Pure.pure,source.stored]
  apply jdkArraycopy_pack
  · simp only [arrayArg,source.stored,Arr.typeOk]; rfl
  · simp only [arrayArg,dest.stored,Arr.typeOk]; rfl

theorem jdk_arraycopy_run_Z (doc : Doc) (s : St) (rawSrc rawDst : Val)
    (modelSrc modelDst : JArrayRef Bool) (src dst : Nat) (srcElem dstElem : Ty)
    (a b : Arr) (xs ys : JArray Bool) (sp dp len : JInt)
    (source : ArrayFacts doc s.heap rawSrc modelSrc src srcElem a xs)
    (dest : ArrayFacts doc s.heap rawDst modelDst dst dstElem b ys)
    (srcTag : srcElem = .Z) (dstTag : dstElem = .Z) :
    runJdk s "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"
      [rawSrc,.int sp,rawDst,.int dp,.int len] =
      jdkArraycopyPack s dst .Z Arr.z (Jdk.System.arraycopy (some xs) sp (some ys) dp len) := by
  have srcStorage := array_storage_Z doc s.heap rawSrc modelSrc src srcElem a xs source srcTag
  have dstStorage := array_storage_Z doc s.heap rawDst modelDst dst dstElem b ys dest dstTag
  subst srcElem
  subst dstElem
  subst a
  subst b
  rw [source.raw,dest.raw,jdk_array_row_arraycopy]
  simp only [arraycopy,Option.or,bind,Bind.bind,Option.bind,pure,Pure.pure,source.stored]
  apply jdkArraycopy_pack
  · simp only [arrayArg,source.stored,Arr.typeOk]; rfl
  · simp only [arrayArg,dest.stored,Arr.typeOk]; rfl

theorem jdk_arraycopy_run_B (doc : Doc) (s : St) (rawSrc rawDst : Val)
    (modelSrc modelDst : JArrayRef JByte) (src dst : Nat) (srcElem dstElem : Ty)
    (a b : Arr) (xs ys : JArray JByte) (sp dp len : JInt)
    (source : ArrayFacts doc s.heap rawSrc modelSrc src srcElem a xs)
    (dest : ArrayFacts doc s.heap rawDst modelDst dst dstElem b ys)
    (srcTag : srcElem = .B) (dstTag : dstElem = .B) :
    runJdk s "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"
      [rawSrc,.int sp,rawDst,.int dp,.int len] =
      jdkArraycopyPack s dst .B Arr.b (Jdk.System.arraycopy (some xs) sp (some ys) dp len) := by
  have srcStorage := array_storage_B doc s.heap rawSrc modelSrc src srcElem a xs source srcTag
  have dstStorage := array_storage_B doc s.heap rawDst modelDst dst dstElem b ys dest dstTag
  subst srcElem
  subst dstElem
  subst a
  subst b
  rw [source.raw,dest.raw,jdk_array_row_arraycopy]
  simp only [arraycopy,Option.or,bind,Bind.bind,Option.bind,pure,Pure.pure,source.stored]
  apply jdkArraycopy_pack
  · simp only [arrayArg,source.stored,Arr.typeOk]; rfl
  · simp only [arrayArg,dest.stored,Arr.typeOk]; rfl

theorem jdk_arraycopy_run_S (doc : Doc) (s : St) (rawSrc rawDst : Val)
    (modelSrc modelDst : JArrayRef JShort) (src dst : Nat) (srcElem dstElem : Ty)
    (a b : Arr) (xs ys : JArray JShort) (sp dp len : JInt)
    (source : ArrayFacts doc s.heap rawSrc modelSrc src srcElem a xs)
    (dest : ArrayFacts doc s.heap rawDst modelDst dst dstElem b ys)
    (srcTag : srcElem = .S) (dstTag : dstElem = .S) :
    runJdk s "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"
      [rawSrc,.int sp,rawDst,.int dp,.int len] =
      jdkArraycopyPack s dst .S Arr.s (Jdk.System.arraycopy (some xs) sp (some ys) dp len) := by
  have srcStorage := array_storage_S doc s.heap rawSrc modelSrc src srcElem a xs source srcTag
  have dstStorage := array_storage_S doc s.heap rawDst modelDst dst dstElem b ys dest dstTag
  subst srcElem
  subst dstElem
  subst a
  subst b
  rw [source.raw,dest.raw,jdk_array_row_arraycopy]
  simp only [arraycopy,Option.or,bind,Bind.bind,Option.bind,pure,Pure.pure,source.stored]
  apply jdkArraycopy_pack
  · simp only [arrayArg,source.stored,Arr.typeOk]; rfl
  · simp only [arrayArg,dest.stored,Arr.typeOk]; rfl

theorem jdk_arraycopy_run_C (doc : Doc) (s : St) (rawSrc rawDst : Val)
    (modelSrc modelDst : JArrayRef JChar) (src dst : Nat) (srcElem dstElem : Ty)
    (a b : Arr) (xs ys : JArray JChar) (sp dp len : JInt)
    (source : ArrayFacts doc s.heap rawSrc modelSrc src srcElem a xs)
    (dest : ArrayFacts doc s.heap rawDst modelDst dst dstElem b ys)
    (srcTag : srcElem = .C) (dstTag : dstElem = .C) :
    runJdk s "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"
      [rawSrc,.int sp,rawDst,.int dp,.int len] =
      jdkArraycopyPack s dst .C Arr.c (Jdk.System.arraycopy (some xs) sp (some ys) dp len) := by
  have srcStorage := array_storage_C doc s.heap rawSrc modelSrc src srcElem a xs source srcTag
  have dstStorage := array_storage_C doc s.heap rawDst modelDst dst dstElem b ys dest dstTag
  subst srcElem
  subst dstElem
  subst a
  subst b
  rw [source.raw,dest.raw,jdk_array_row_arraycopy]
  simp only [arraycopy,Option.or,bind,Bind.bind,Option.bind,pure,Pure.pure,source.stored]
  apply jdkArraycopy_pack
  · simp only [arrayArg,source.stored,Arr.typeOk]; rfl
  · simp only [arrayArg,dest.stored,Arr.typeOk]; rfl

def jdkArraycopyNext {α R : Type} (s : St) (dst : Nat) (elem : Ty) (wrap : JArray α → Arr)
    (k : St → Compl → JResult (Out R)) (result : JArrayRef α) : JResult (Out R) :=
  match result with
  | none => .ok .stuck
  | some xs => k {s with heap := s.heap.set dst (.arr elem (wrap xs))} .normal

theorem jdk_arraycopy_execution {α R : Type} (doc : Doc) (calls : WithCalls.Calls) (m : Method)
    (s : St) (stmt : Stmt) (target : String) (args : List Ir.Expr) (values : List Val)
    (dst : Nat) (elem : Ty) (wrap : JArray α → Arr) (op : JResult (JArrayRef α))
    (k : St → Compl → JResult (Out R))
    (node : callNode stmt = some (none,target,args)) (evaluated : evalArgs doc s args = some values)
    (absent : findMethod doc target = none) (row : runJdk s target values = jdkArraycopyPack s dst elem wrap op) :
    after (WithCalls.runStmt doc calls m s stmt) k = op >>= jdkArraycopyNext s dst elem wrap k := by
  rw [WithCalls.runStmt_eq]
  simp only [node,evaluated,absent,row]
  cases op with
  | div => rfl
  | throw exn => rfl
  | ok result => cases result <;> rfl

namespace Reference

theorem jdk_arraycopy_forward {α A B : Type} (doc : Doc) (calls : WithCalls.Calls) (m : Method)
    (s : St) (stmt : Stmt) (target : String) (args : List Ir.Expr) (values : List Val)
    (dst : Nat) (elem : Ty) (wrap : JArray α → Arr) (op : JResult (JArrayRef α))
    (k : St → Compl → JResult (Out A)) (next : JArrayRef α → JResult B) (rel : Out A → B → Prop)
    (node : callNode stmt = some (none,target,args)) (evaluated : evalArgs doc s args = some values)
    (absent : findMethod doc target = none) (row : runJdk s target values = jdkArraycopyPack s dst elem wrap op)
    (nonnull : op ≠ .ok none)
    (hk : ∀ xs, op = .ok (some xs) → Simulates .forward rel
      (jdkArraycopyNext s dst elem wrap k (some xs)) (next (some xs))) :
    Simulates .forward rel (after (WithCalls.runStmt doc calls m s stmt) k) (op >>= next) := by
  rw [jdk_arraycopy_execution doc calls m s stmt target args values dst elem wrap op k node evaluated absent row]
  cases h : op with
  | div => exact converges_div _ _
  | throw exn => exact converges_throw _ exn
  | ok result =>
    cases result with
    | none => exact False.elim (nonnull h)
    | some xs => exact hk xs h

theorem jdk_arraycopy_backward {α A B : Type} (doc : Doc) (calls : WithCalls.Calls) (m : Method)
    (s : St) (stmt : Stmt) (target : String) (args : List Ir.Expr) (values : List Val)
    (dst : Nat) (elem : Ty) (wrap : JArray α → Arr) (op : JResult (JArrayRef α))
    (k : St → Compl → JResult (Out A)) (next : JArrayRef α → JResult B) (rel : Out A → B → Prop)
    (node : callNode stmt = some (none,target,args)) (evaluated : evalArgs doc s args = some values)
    (absent : findMethod doc target = none) (row : runJdk s target values = jdkArraycopyPack s dst elem wrap op)
    (nonnull : op ≠ .ok none)
    (hk : ∀ xs, op = .ok (some xs) → Simulates .backward rel
      (jdkArraycopyNext s dst elem wrap k (some xs)) (next (some xs))) :
    Simulates .backward rel (after (WithCalls.runStmt doc calls m s stmt) k) (op >>= next) := by
  rw [jdk_arraycopy_execution doc calls m s stmt target args values dst elem wrap op k node evaluated absent row]
  cases h : op with
  | div => exact converges_div _ _
  | throw exn => exact converges_throw _ exn
  | ok result =>
    cases result with
    | none => exact False.elim (nonnull h)
    | some xs => exact hk xs h

end Reference
end Sem.Tv
