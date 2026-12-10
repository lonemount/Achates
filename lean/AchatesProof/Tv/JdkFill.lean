import AchatesProof.Tv.JdkArrayRows
import AchatesProof.Tv.StoreView
import AchatesProof.Tv.JdkScalar

/-! Whole-array fills at their actual runtime identities. Exact row equations
supply the call effect; the ordinary scalar-array update laws retain views,
tags, typing and the forest. No bound is needed for a whole-array fill. -/
namespace Sem.Tv
open Ir

theorem arrayArg_local_identity (doc : Doc) (s : St) (name : String) (raw : Val)
    (n : Nat) (elem : Ty) (a : Arr) (base : arrayAt s (.local name) = some (n,elem,a))
    (read : evalE doc s (.load (.local name)) = some raw) : raw = .ref (some n) := by
  obtain ⟨key,eq,looked,_⟩ := arrayAt_inv s (.local name) n elem a base
  cases eq
  exact Option.some.inj (read.symm.trans looked)

def jdkFilled {α : Type} (xs : JArray α) (value : α) : JArray α :=
  ⟨List.replicate xs.val.length value,by simpa using xs.property⟩

theorem jdkFilled_length {α : Type} (xs : JArray α) (value : α) :
    (jdkFilled xs value).val.length = xs.val.length := by
  simp only [jdkFilled,List.length_replicate]

theorem jdk_fill_i_ok (xs : JArray JInt) (v : JInt) :
    Jdk.Arrays.fill_i (some xs) v = .ok (some (jdkFilled xs v)) := by
  rw [Jdk.Arrays.fill_i_def]; rfl

theorem jdk_fill_run_I (doc : Doc) (s : St) (raw : Val) (model : JArrayRef JInt)
    (n : Nat) (elem : Ty) (a : Arr) (xs after : JArray JInt) (value : JInt)
    (view : ArrayFacts doc s.heap raw model n elem a xs) (tag : elem = .I)
    (written : Jdk.Arrays.fill_i (some xs) value = .ok (some after)) :
    runJdk s "java.util.Arrays#fill([II)V" [raw,.int value] =
      .ok (.fine ({s with heap := s.heap.set n (.arr .I (.i after))},none)) := by
  have storage := array_storage_I doc s.heap raw model n elem a xs view tag
  subst elem
  subst a
  rw [view.raw]
  change jdkFill s (some n) .I (fun | .i a => some a | _ => none) Arr.i value Jdk.Arrays.fill_i = _
  have read : arrayArg s (some n) .I (fun | .i a => some a | _ => none) = some (some n,some xs) := by
    simp only [arrayArg,view.stored,Arr.typeOk]
    rfl
  simp only [jdkFill,read,written]
  rfl

theorem jdk_fill_j_ok (xs : JArray JLong) (v : JLong) :
    Jdk.Arrays.fill_j (some xs) v = .ok (some (jdkFilled xs v)) := by
  rw [Jdk.Arrays.fill_j_def]; rfl

theorem jdk_fill_run_J (doc : Doc) (s : St) (raw : Val) (model : JArrayRef JLong)
    (n : Nat) (elem : Ty) (a : Arr) (xs after : JArray JLong) (value : JLong)
    (view : ArrayFacts doc s.heap raw model n elem a xs) (tag : elem = .J)
    (written : Jdk.Arrays.fill_j (some xs) value = .ok (some after)) :
    runJdk s "java.util.Arrays#fill([JJ)V" [raw,.long value] =
      .ok (.fine ({s with heap := s.heap.set n (.arr .J (.j after))},none)) := by
  have storage := array_storage_J doc s.heap raw model n elem a xs view tag
  subst elem
  subst a
  rw [view.raw]
  change jdkFill s (some n) .J (fun | .j a => some a | _ => none) Arr.j value Jdk.Arrays.fill_j = _
  have read : arrayArg s (some n) .J (fun | .j a => some a | _ => none) = some (some n,some xs) := by
    simp only [arrayArg,view.stored,Arr.typeOk]
    rfl
  simp only [jdkFill,read,written]
  rfl

theorem jdk_fill_z_ok (xs : JArray Bool) (v : Bool) :
    Jdk.Arrays.fill_z (some xs) v = .ok (some (jdkFilled xs v)) := by
  rw [Jdk.Arrays.fill_z_def]; rfl

theorem jdk_fill_run_Z (doc : Doc) (s : St) (raw : Val) (model : JArrayRef Bool)
    (n : Nat) (elem : Ty) (a : Arr) (xs after : JArray Bool) (value : JInt)
    (view : ArrayFacts doc s.heap raw model n elem a xs) (tag : elem = .Z)
    (written : Jdk.Arrays.fill_z (some xs) (Java.toBool value) = .ok (some after)) :
    runJdk s "java.util.Arrays#fill([ZZ)V" [raw,.int value] =
      .ok (.fine ({s with heap := s.heap.set n (.arr .Z (.z after))},none)) := by
  have storage := array_storage_Z doc s.heap raw model n elem a xs view tag
  subst elem
  subst a
  rw [view.raw]
  change jdkFill s (some n) .Z (fun | .z a => some a | _ => none) Arr.z (Java.toBool value) Jdk.Arrays.fill_z = _
  have read : arrayArg s (some n) .Z (fun | .z a => some a | _ => none) = some (some n,some xs) := by
    simp only [arrayArg,view.stored,Arr.typeOk]
    rfl
  simp only [jdkFill,read,written]
  rfl

theorem jdk_fill_b_ok (xs : JArray JByte) (v : JByte) :
    Jdk.Arrays.fill_b (some xs) v = .ok (some (jdkFilled xs v)) := by
  rw [Jdk.Arrays.fill_b_def]; rfl

theorem jdk_fill_run_B (doc : Doc) (s : St) (raw : Val) (model : JArrayRef JByte)
    (n : Nat) (elem : Ty) (a : Arr) (xs after : JArray JByte) (value : JInt)
    (view : ArrayFacts doc s.heap raw model n elem a xs) (tag : elem = .B)
    (written : Jdk.Arrays.fill_b (some xs) (Java.toByte value) = .ok (some after)) :
    runJdk s "java.util.Arrays#fill([BB)V" [raw,.int value] =
      .ok (.fine ({s with heap := s.heap.set n (.arr .B (.b after))},none)) := by
  have storage := array_storage_B doc s.heap raw model n elem a xs view tag
  subst elem
  subst a
  rw [view.raw]
  change jdkFill s (some n) .B (fun | .b a => some a | _ => none) Arr.b (Java.toByte value) Jdk.Arrays.fill_b = _
  have read : arrayArg s (some n) .B (fun | .b a => some a | _ => none) = some (some n,some xs) := by
    simp only [arrayArg,view.stored,Arr.typeOk]
    rfl
  simp only [jdkFill,read,written]
  rfl

theorem jdk_fill_s_ok (xs : JArray JShort) (v : JShort) :
    Jdk.Arrays.fill_s (some xs) v = .ok (some (jdkFilled xs v)) := by
  rw [Jdk.Arrays.fill_s_def]; rfl

theorem jdk_fill_run_S (doc : Doc) (s : St) (raw : Val) (model : JArrayRef JShort)
    (n : Nat) (elem : Ty) (a : Arr) (xs after : JArray JShort) (value : JInt)
    (view : ArrayFacts doc s.heap raw model n elem a xs) (tag : elem = .S)
    (written : Jdk.Arrays.fill_s (some xs) (Java.toShort value) = .ok (some after)) :
    runJdk s "java.util.Arrays#fill([SS)V" [raw,.int value] =
      .ok (.fine ({s with heap := s.heap.set n (.arr .S (.s after))},none)) := by
  have storage := array_storage_S doc s.heap raw model n elem a xs view tag
  subst elem
  subst a
  rw [view.raw]
  change jdkFill s (some n) .S (fun | .s a => some a | _ => none) Arr.s (Java.toShort value) Jdk.Arrays.fill_s = _
  have read : arrayArg s (some n) .S (fun | .s a => some a | _ => none) = some (some n,some xs) := by
    simp only [arrayArg,view.stored,Arr.typeOk]
    rfl
  simp only [jdkFill,read,written]
  rfl

theorem jdk_fill_c_ok (xs : JArray JChar) (v : JChar) :
    Jdk.Arrays.fill_c (some xs) v = .ok (some (jdkFilled xs v)) := by
  rw [Jdk.Arrays.fill_c_def]; rfl

theorem jdk_fill_run_C (doc : Doc) (s : St) (raw : Val) (model : JArrayRef JChar)
    (n : Nat) (elem : Ty) (a : Arr) (xs after : JArray JChar) (value : JInt)
    (view : ArrayFacts doc s.heap raw model n elem a xs) (tag : elem = .C)
    (written : Jdk.Arrays.fill_c (some xs) (Java.toChar value) = .ok (some after)) :
    runJdk s "java.util.Arrays#fill([CC)V" [raw,.int value] =
      .ok (.fine ({s with heap := s.heap.set n (.arr .C (.c after))},none)) := by
  have storage := array_storage_C doc s.heap raw model n elem a xs view tag
  subst elem
  subst a
  rw [view.raw]
  change jdkFill s (some n) .C (fun | .c a => some a | _ => none) Arr.c (Java.toChar value) Jdk.Arrays.fill_c = _
  have read : arrayArg s (some n) .C (fun | .c a => some a | _ => none) = some (some n,some xs) := by
    simp only [arrayArg,view.stored,Arr.typeOk]
    rfl
  simp only [jdkFill,read,written]
  rfl

theorem jdk_write_execution (doc : Doc) (calls : WithCalls.Calls) (m : Method)
    (s post : St) (stmt : Stmt) (target : String) (args : List Ir.Expr) (values : List Val)
    (hn : callNode stmt = some (none,target,args)) (ha : evalArgs doc s args = some values)
    (absent : findMethod doc target = none)
    (row : runJdk s target values = .ok (.fine (post,none))) (hl : post.locals = s.locals) :
    WithCalls.runStmt doc calls m s stmt = .ok (.fine (post,.normal)) := by
  rw [WithCalls.runStmt_eq]
  simp only [hn,ha,absent,row]
  cases s
  cases post
  cases hl
  rfl

namespace Reference

theorem jdk_write_forward {A B : Type} (doc : Doc) (calls : WithCalls.Calls) (m : Method)
    (s post : St) (stmt : Stmt) (target : String) (args : List Ir.Expr) (values : List Val)
    (k : St → Compl → JResult (Out A)) (model : JResult B) (rel : Out A → B → Prop)
    (hn : callNode stmt = some (none,target,args)) (ha : evalArgs doc s args = some values)
    (absent : findMethod doc target = none) (row : runJdk s target values = .ok (.fine (post,none))) (hl : post.locals = s.locals)
    (hk : Simulates .forward rel (k post .normal) model) :
    Simulates .forward rel (after (WithCalls.runStmt doc calls m s stmt) k) model := by
  rw [jdk_write_execution doc calls m s post stmt target args values hn ha absent row hl,after_ok]
  exact hk

theorem jdk_write_backward {A B : Type} (doc : Doc) (calls : WithCalls.Calls) (m : Method)
    (s post : St) (stmt : Stmt) (target : String) (args : List Ir.Expr) (values : List Val)
    (k : St → Compl → JResult (Out A)) (model : JResult B) (rel : Out A → B → Prop)
    (hn : callNode stmt = some (none,target,args)) (ha : evalArgs doc s args = some values)
    (absent : findMethod doc target = none) (row : runJdk s target values = .ok (.fine (post,none))) (hl : post.locals = s.locals)
    (hk : Simulates .backward rel (k post .normal) model) :
    Simulates .backward rel (after (WithCalls.runStmt doc calls m s stmt) k) model := by
  rw [jdk_write_execution doc calls m s post stmt target args values hn ha absent row hl,after_ok]
  exact hk

end Reference
end Sem.Tv
