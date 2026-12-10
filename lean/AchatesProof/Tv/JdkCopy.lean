import AchatesProof.Tv.JdkFill
import AchatesProof.Tv.ObjectStep

/-! IR-spec 7.2: a successful copy allocates one fresh primitive leaf.
The size failure stays inside the sealed JDK operation; no identity follows
from equality of the source and copied values. -/
namespace Sem.Tv
open Ir

def jdkCopyPack {α : Type} (s : St) (elem : Ty) (wrap : JArray α → Arr)
    (op : JResult (JArrayRef α)) : JResult (Out (St × Option Val)) := do
  let result ← op
  match result with
  | none => return .stuck
  | some xs => return .fine ({s with heap := allocationHeap s.heap (.arr elem (wrap xs))},
      some (.ref (some s.heap.next)))

theorem jdkCopyOf_pack {α : Type} (doc : Doc) (s : St) (r : Option Nat) (elem : Ty)
    (pick : Arr → Option (JArray α)) (wrap : JArray α → Arr) (xs : JArray α) (len : JInt)
    (op : JArrayRef α → JInt → JResult (JArrayRef α))
    (read : arrayArg s r elem pick = some (r,some xs)) (typed : s.heap.typed doc) :
    jdkCopyOf s r elem pick wrap len op = jdkCopyPack s elem wrap (op (some xs) len) := by
  simp only [jdkCopyOf,read,jdkCopyPack]
  cases op (some xs) len with
  | div => rfl
  | throw exn => rfl
  | ok result =>
    cases result with
    | none => rfl
    | some out =>
      change (match s.heap.alloc (.arr elem (wrap out)) with
        | none => .ok .stuck
        | some (h,id) => .ok (.fine ({s with heap := h},some (.ref (some id))))) =
          jdkCopyPack s elem wrap (.ok (some out))
      rw [typed_alloc_success doc s.heap (.arr elem (wrap out)) typed]
      rfl

theorem jdkCopyOf_nonnull {α : Type} (xs : JArray α) (len : JInt) (zero : α) :
    JArray.jdkCopyOf (some xs) len zero ≠ .ok none := by
  by_cases h : len.toNat ≤ 2147483647 <;> simp [JArray.jdkCopyOf,h]

/-- Leaf freshness is stated against the original entry, through the current
heap's domain certificate, rather than just against the current roots. -/
theorem HeapState.leaf_fresh {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h h' : Heap} {st : Statics} {roots : List LiveRoot}
    (state : HeapState doc id entry receiver h st roots) (obj : Obj) (root : Nat)
    (allocation : h.alloc obj = some (h',root)) (leaf : LeafObject obj) :
    ∀ n, reach h' (.ref (some root)) n → entry.heap.get n = none := by
  intro n reached
  have same := leaf_reach h' root n obj (heap_alloc_get h h' obj root allocation) leaf reached
  subst n
  cases old : entry.heap.get root with
  | none => rfl
  | some prior =>
    obtain ⟨_,stored,_⟩ := state.domain root prior old
    rw [heap_alloc_fresh h h' obj root allocation] at stored
    cases stored

theorem HeapState.leaf_readSafe {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h h' : Heap} {st : Statics} {roots : List LiveRoot}
    (state : HeapState doc id entry receiver h st roots) (obj : Obj) (root : Nat)
    (allocation : h.alloc obj = some (h',root)) (leaf : LeafObject obj) :
    ReadSafe doc id entry h' (.ref (some root)) :=
  readSafe_fresh doc id entry h' _ (state.leaf_fresh obj root allocation leaf) state.entrySlotsLocated

theorem HeapState.leaf_resultOrigin {doc : Doc} {m : Method} {entry : Entry}
    {receiver : Option Nat} {h h' : Heap} {st : Statics} {roots : List LiveRoot}
    (state : HeapState doc m.id entry receiver h st roots) (obj : Obj) (root : Nat)
    (allocation : h.alloc obj = some (h',root)) (leaf : LeafObject obj) (args : OriginalArgsLocated m entry) :
    ResultOrigin doc m entry h' (.ref (some root)) :=
  resultOrigin_fresh doc m entry h' _ (fun n hn => state.leaf_fresh obj root allocation leaf n hn.1)
    args state.entrySlotsLocated

theorem HeapState.alloc_scalar {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h h' : Heap} {st : Statics} {roots : List LiveRoot}
    (state : HeapState doc id entry receiver h st roots) (elem : Ty) (a : Arr) (root : Nat)
    (allocated : h.alloc (.arr elem a) = some (h',root))
    (scalar : ScalarArray a) (typed : a.typeOk elem = true) :
    HeapState doc id entry receiver h' st (⟨.ref (some root),false,false⟩ :: roots) :=
  state.alloc_leaf _ root _ allocated (scalarArray_objectTyped doc h' elem a scalar typed)
    rfl (scalarArray_leaf elem a scalar)
    (allocated_array_ready doc h' root elem a (heap_alloc_get h h' _ root allocated) scalar)

theorem jdk_copy_run_I (doc : Doc) (s : St) (raw : Val) (model : JArrayRef JInt)
    (n : Nat) (elem : Ty) (a : Arr) (xs : JArray JInt) (len : JInt)
    (view : ArrayFacts doc s.heap raw model n elem a xs) (tag : elem = .I) (typed : s.heap.typed doc) :
    runJdk s "java.util.Arrays#copyOf([II)[I" [raw,.int len] =
      jdkCopyPack s .I Arr.i (Jdk.Arrays.copyOf_i (some xs) len) := by
  have storage := array_storage_I doc s.heap raw model n elem a xs view tag
  subst elem
  subst a
  rw [view.raw]
  change jdkCopyOf s (some n) .I (fun | .i a => some a | _ => none) Arr.i len Jdk.Arrays.copyOf_i = _
  apply jdkCopyOf_pack doc s (some n) .I _ Arr.i xs len Jdk.Arrays.copyOf_i _ typed
  simp only [arrayArg,view.stored,Arr.typeOk]
  rfl

theorem jdk_copy_nonnull_I (xs : JArray JInt) (len : JInt) :
    Jdk.Arrays.copyOf_i (some xs) len ≠ .ok none := by
  rw [Jdk.Arrays.copyOf_i_def]
  exact jdkCopyOf_nonnull xs len _

theorem jdk_copy_run_J (doc : Doc) (s : St) (raw : Val) (model : JArrayRef JLong)
    (n : Nat) (elem : Ty) (a : Arr) (xs : JArray JLong) (len : JInt)
    (view : ArrayFacts doc s.heap raw model n elem a xs) (tag : elem = .J) (typed : s.heap.typed doc) :
    runJdk s "java.util.Arrays#copyOf([JI)[J" [raw,.int len] =
      jdkCopyPack s .J Arr.j (Jdk.Arrays.copyOf_j (some xs) len) := by
  have storage := array_storage_J doc s.heap raw model n elem a xs view tag
  subst elem
  subst a
  rw [view.raw]
  change jdkCopyOf s (some n) .J (fun | .j a => some a | _ => none) Arr.j len Jdk.Arrays.copyOf_j = _
  apply jdkCopyOf_pack doc s (some n) .J _ Arr.j xs len Jdk.Arrays.copyOf_j _ typed
  simp only [arrayArg,view.stored,Arr.typeOk]
  rfl

theorem jdk_copy_nonnull_J (xs : JArray JLong) (len : JInt) :
    Jdk.Arrays.copyOf_j (some xs) len ≠ .ok none := by
  rw [Jdk.Arrays.copyOf_j_def]
  exact jdkCopyOf_nonnull xs len _

theorem jdk_copy_run_Z (doc : Doc) (s : St) (raw : Val) (model : JArrayRef Bool)
    (n : Nat) (elem : Ty) (a : Arr) (xs : JArray Bool) (len : JInt)
    (view : ArrayFacts doc s.heap raw model n elem a xs) (tag : elem = .Z) (typed : s.heap.typed doc) :
    runJdk s "java.util.Arrays#copyOf([ZI)[Z" [raw,.int len] =
      jdkCopyPack s .Z Arr.z (Jdk.Arrays.copyOf_z (some xs) len) := by
  have storage := array_storage_Z doc s.heap raw model n elem a xs view tag
  subst elem
  subst a
  rw [view.raw]
  change jdkCopyOf s (some n) .Z (fun | .z a => some a | _ => none) Arr.z len Jdk.Arrays.copyOf_z = _
  apply jdkCopyOf_pack doc s (some n) .Z _ Arr.z xs len Jdk.Arrays.copyOf_z _ typed
  simp only [arrayArg,view.stored,Arr.typeOk]
  rfl

theorem jdk_copy_nonnull_Z (xs : JArray Bool) (len : JInt) :
    Jdk.Arrays.copyOf_z (some xs) len ≠ .ok none := by
  rw [Jdk.Arrays.copyOf_z_def]
  exact jdkCopyOf_nonnull xs len _

theorem jdk_copy_run_B (doc : Doc) (s : St) (raw : Val) (model : JArrayRef JByte)
    (n : Nat) (elem : Ty) (a : Arr) (xs : JArray JByte) (len : JInt)
    (view : ArrayFacts doc s.heap raw model n elem a xs) (tag : elem = .B) (typed : s.heap.typed doc) :
    runJdk s "java.util.Arrays#copyOf([BI)[B" [raw,.int len] =
      jdkCopyPack s .B Arr.b (Jdk.Arrays.copyOf_b (some xs) len) := by
  have storage := array_storage_B doc s.heap raw model n elem a xs view tag
  subst elem
  subst a
  rw [view.raw]
  change jdkCopyOf s (some n) .B (fun | .b a => some a | _ => none) Arr.b len Jdk.Arrays.copyOf_b = _
  apply jdkCopyOf_pack doc s (some n) .B _ Arr.b xs len Jdk.Arrays.copyOf_b _ typed
  simp only [arrayArg,view.stored,Arr.typeOk]
  rfl

theorem jdk_copy_nonnull_B (xs : JArray JByte) (len : JInt) :
    Jdk.Arrays.copyOf_b (some xs) len ≠ .ok none := by
  rw [Jdk.Arrays.copyOf_b_def]
  exact jdkCopyOf_nonnull xs len _

theorem jdk_copy_run_S (doc : Doc) (s : St) (raw : Val) (model : JArrayRef JShort)
    (n : Nat) (elem : Ty) (a : Arr) (xs : JArray JShort) (len : JInt)
    (view : ArrayFacts doc s.heap raw model n elem a xs) (tag : elem = .S) (typed : s.heap.typed doc) :
    runJdk s "java.util.Arrays#copyOf([SI)[S" [raw,.int len] =
      jdkCopyPack s .S Arr.s (Jdk.Arrays.copyOf_s (some xs) len) := by
  have storage := array_storage_S doc s.heap raw model n elem a xs view tag
  subst elem
  subst a
  rw [view.raw]
  change jdkCopyOf s (some n) .S (fun | .s a => some a | _ => none) Arr.s len Jdk.Arrays.copyOf_s = _
  apply jdkCopyOf_pack doc s (some n) .S _ Arr.s xs len Jdk.Arrays.copyOf_s _ typed
  simp only [arrayArg,view.stored,Arr.typeOk]
  rfl

theorem jdk_copy_nonnull_S (xs : JArray JShort) (len : JInt) :
    Jdk.Arrays.copyOf_s (some xs) len ≠ .ok none := by
  rw [Jdk.Arrays.copyOf_s_def]
  exact jdkCopyOf_nonnull xs len _

theorem jdk_copy_run_C (doc : Doc) (s : St) (raw : Val) (model : JArrayRef JChar)
    (n : Nat) (elem : Ty) (a : Arr) (xs : JArray JChar) (len : JInt)
    (view : ArrayFacts doc s.heap raw model n elem a xs) (tag : elem = .C) (typed : s.heap.typed doc) :
    runJdk s "java.util.Arrays#copyOf([CI)[C" [raw,.int len] =
      jdkCopyPack s .C Arr.c (Jdk.Arrays.copyOf_c (some xs) len) := by
  have storage := array_storage_C doc s.heap raw model n elem a xs view tag
  subst elem
  subst a
  rw [view.raw]
  change jdkCopyOf s (some n) .C (fun | .c a => some a | _ => none) Arr.c len Jdk.Arrays.copyOf_c = _
  apply jdkCopyOf_pack doc s (some n) .C _ Arr.c xs len Jdk.Arrays.copyOf_c _ typed
  simp only [arrayArg,view.stored,Arr.typeOk]
  rfl

theorem jdk_copy_nonnull_C (xs : JArray JChar) (len : JInt) :
    Jdk.Arrays.copyOf_c (some xs) len ≠ .ok none := by
  rw [Jdk.Arrays.copyOf_c_def]
  exact jdkCopyOf_nonnull xs len _

/-- Calls may discard the result, but still allocate and preserve that heap
for the next statement. finishCall also checks an actual assignment. -/
def jdkCopyNext {α R : Type} (s : St) (elem : Ty) (wrap : JArray α → Arr)
    (destination : Option String) (k : St → Compl → JResult (Out R))
    (result : JArrayRef α) : JResult (Out R) :=
  match result with
  | none => .ok .stuck
  | some xs => after (.ok (finishCall s
      {s with heap := allocationHeap s.heap (.arr elem (wrap xs))}
      destination (some (.ref (some s.heap.next))))) k

theorem jdk_copy_execution {α R : Type} (doc : Doc) (calls : WithCalls.Calls) (m : Method)
    (s : St) (stmt : Stmt) (destination : Option String) (target : String) (args : List Ir.Expr) (values : List Val)
    (elem : Ty) (wrap : JArray α → Arr) (op : JResult (JArrayRef α)) (k : St → Compl → JResult (Out R))
    (node : callNode stmt = some (destination,target,args)) (evaluated : evalArgs doc s args = some values)
    (absent : findMethod doc target = none) (row : runJdk s target values = jdkCopyPack s elem wrap op) :
    after (WithCalls.runStmt doc calls m s stmt) k = op >>= jdkCopyNext s elem wrap destination k := by
  rw [WithCalls.runStmt_eq]
  simp only [node,evaluated,absent,row]
  cases op with
  | div => rfl
  | throw exn => rfl
  | ok result => cases result <;> rfl

namespace Reference

theorem jdk_copy_forward {α A B : Type} (doc : Doc) (calls : WithCalls.Calls) (m : Method)
    (s : St) (stmt : Stmt) (destination : Option String) (target : String) (args : List Ir.Expr) (values : List Val)
    (elem : Ty) (wrap : JArray α → Arr) (op : JResult (JArrayRef α))
    (k : St → Compl → JResult (Out A)) (next : JArrayRef α → JResult B) (rel : Out A → B → Prop)
    (node : callNode stmt = some (destination,target,args)) (evaluated : evalArgs doc s args = some values)
    (absent : findMethod doc target = none) (row : runJdk s target values = jdkCopyPack s elem wrap op)
    (nonnull : op ≠ .ok none)
    (hk : ∀ xs, op = .ok (some xs) → Simulates .forward rel
      (jdkCopyNext s elem wrap destination k (some xs)) (next (some xs))) :
    Simulates .forward rel (after (WithCalls.runStmt doc calls m s stmt) k) (op >>= next) := by
  rw [jdk_copy_execution doc calls m s stmt destination target args values elem wrap op k
    node evaluated absent row]
  cases h : op with
  | div => exact converges_div _ _
  | throw exn => exact converges_throw _ exn
  | ok result =>
    cases result with
    | none => exact False.elim (nonnull h)
    | some xs => exact hk xs h

theorem jdk_copy_backward {α A B : Type} (doc : Doc) (calls : WithCalls.Calls) (m : Method)
    (s : St) (stmt : Stmt) (destination : Option String) (target : String) (args : List Ir.Expr) (values : List Val)
    (elem : Ty) (wrap : JArray α → Arr) (op : JResult (JArrayRef α))
    (k : St → Compl → JResult (Out A)) (next : JArrayRef α → JResult B) (rel : Out A → B → Prop)
    (node : callNode stmt = some (destination,target,args)) (evaluated : evalArgs doc s args = some values)
    (absent : findMethod doc target = none) (row : runJdk s target values = jdkCopyPack s elem wrap op)
    (nonnull : op ≠ .ok none)
    (hk : ∀ xs, op = .ok (some xs) → Simulates .backward rel
      (jdkCopyNext s elem wrap destination k (some xs)) (next (some xs))) :
    Simulates .backward rel (after (WithCalls.runStmt doc calls m s stmt) k) (op >>= next) := by
  rw [jdk_copy_execution doc calls m s stmt destination target args values elem wrap op k
    node evaluated absent row]
  cases h : op with
  | div => exact converges_div _ _
  | throw exn => exact converges_throw _ exn
  | ok result =>
    cases result with
    | none => exact False.elim (nonnull h)
    | some xs => exact hk xs h

end Reference
end Sem.Tv
