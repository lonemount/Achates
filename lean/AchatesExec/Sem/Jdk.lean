import AchatesExec.Sem.Eval
import AchatesExec.Jdk.Arrays
import AchatesExec.Jdk.Math
import AchatesExec.Jdk.Integer
import AchatesExec.Jdk.Long
import AchatesExec.Jdk.System
import AchatesExec.Jdk.Kotlin

namespace Sem

/-- A descriptor-specialized primitive-array argument, keeping its heap identity. -/
def arrayArg {α : Type} (s : St) (r : Option Nat) (elem : Ty) (pick : Arr → Option (JArray α)) :
    Option (Option Nat × JArrayRef α) := do
  match r with
  | none => some (none, none)
  | some id =>
    let .arr actual a ← s.heap.get id | none
    if actual != elem || !a.typeOk elem then none else do
      let a ← pick a
      return (some id, some a)

/-- IR §7.2 whole-array fill: update the existing identity, preserving all aliases. -/
def jdkFill {α : Type} (s : St) (r : Option Nat) (elem : Ty)
    (pick : Arr → Option (JArray α)) (wrap : JArray α → Arr)
    (value : α) (model : JArrayRef α → α → JResult (JArrayRef α)) :
    JResult (Out (St × Option Val)) :=
  match arrayArg s r elem pick with
  | none => .ok .stuck
  | some (id, a) => do
    let out ← model a value
    match id, out with
    | some id, some a => return .fine ({ s with heap := s.heap.set id (.arr elem (wrap a)) }, none)
    | _, _ => return .stuck

/-- IR §7.2 copyOf: the result is a fresh heap identity, even for a zero-length copy. -/
def jdkCopyOf {α : Type} (s : St) (r : Option Nat) (elem : Ty)
    (pick : Arr → Option (JArray α)) (wrap : JArray α → Arr)
    (n : JInt) (model : JArrayRef α → JInt → JResult (JArrayRef α)) :
    JResult (Out (St × Option Val)) :=
  match arrayArg s r elem pick with
  | none => .ok .stuck
  | some (_, a) => do
    let out ← model a n
    match out with
    | none => return .stuck
    | some a =>
      match s.heap.alloc (.arr elem (wrap a)) with
      | none => return .stuck
      | some (h, id) => return .fine ({ s with heap := h }, some (.ref (some id)))

/-- IR §7.2 arraycopy: the runtime snapshots the source before updating the destination.
The same identity may be both source and destination. -/
def jdkArraycopy {α : Type} (s : St) (src dst : Option Nat) (sp dp len : JInt) (elem : Ty)
    (pick : Arr → Option (JArray α)) (wrap : JArray α → Arr) :
    JResult (Out (St × Option Val)) :=
  match arrayArg s src elem pick, arrayArg s dst elem pick with
  | some (_, a), some (id, b) => do
    let out ← Jdk.System.arraycopy a sp b dp len
    match id, out with
    | some id, some a => return .fine ({ s with heap := s.heap.set id (.arr elem (wrap a)) }, none)
    | _, _ => return .stuck
  | _, _ => .ok .stuck

/-- IR §7.2: the Object descriptor is adapted to one primitive element type. -/
def arraycopy (s : St) (src dst : Option Nat) (sp dp len : JInt) : JResult (Out (St × Option Val)) :=
  let tag := do
    let id ← src.or dst
    let .arr t _ ← s.heap.get id | none
    return t
  match tag with
  | some .I => jdkArraycopy s src dst sp dp len .I (fun | .i a => some a | _ => none) Arr.i
  | some .J => jdkArraycopy s src dst sp dp len .J (fun | .j a => some a | _ => none) Arr.j
  | some .Z => jdkArraycopy s src dst sp dp len .Z (fun | .z a => some a | _ => none) Arr.z
  | some .B => jdkArraycopy s src dst sp dp len .B (fun | .b a => some a | _ => none) Arr.b
  | some .S => jdkArraycopy s src dst sp dp len .S (fun | .s a => some a | _ => none) Arr.s
  | some .C => jdkArraycopy s src dst sp dp len .C (fun | .c a => some a | _ => none) Arr.c
  | _ => if src.isNone && dst.isNone then
      jdkArraycopy s src dst sp dp len .I (fun | .i a => some a | _ => none) Arr.i
    else .ok .stuck

/-- IR §7.2's exact admitted table. A method record has precedence at the caller;
unknown targets, blocked range-fill rows and wrong value kinds are stuck.
Every successful scalar row leaves heap, slots and locals unchanged.
cites: 7.2 java/lang/Math.abs(I)I: "Use the existing `call` statement"
cites: 7.2 java/lang/Math.min(II)I: "Use the existing `call` statement"
cites: 7.2 java/lang/Math.max(II)I: "Use the existing `call` statement"
cites: 7.2 java/lang/Math.abs(J)J: "Use the existing `call` statement"
cites: 7.2 java/lang/Math.min(JJ)J: "Use the existing `call` statement"
cites: 7.2 java/lang/Math.max(JJ)J: "Use the existing `call` statement"
cites: 7.2 java/lang/Integer.numberOfLeadingZeros(I)I: "Use the existing `call` statement"
cites: 7.2 java/lang/Integer.numberOfTrailingZeros(I)I: "Use the existing `call` statement"
cites: 7.2 java/lang/Integer.bitCount(I)I: "Use the existing `call` statement"
cites: 7.2 java/lang/Integer.rotateLeft(II)I: "Use the existing `call` statement"
cites: 7.2 java/lang/Integer.rotateRight(II)I: "Use the existing `call` statement"
cites: 7.2 java/lang/Integer.divideUnsigned(II)I: "Use the existing `call` statement"
cites: 7.2 java/lang/Integer.remainderUnsigned(II)I: "Use the existing `call` statement"
cites: 7.2 java/lang/Integer.compareUnsigned(II)I: "Use the existing `call` statement"
cites: 7.2 java/lang/Long.numberOfLeadingZeros(J)I: "Use the existing `call` statement"
cites: 7.2 java/lang/Long.numberOfTrailingZeros(J)I: "Use the existing `call` statement"
cites: 7.2 java/lang/Long.bitCount(J)I: "Use the existing `call` statement"
cites: 7.2 java/lang/Long.rotateLeft(JI)J: "Use the existing `call` statement"
cites: 7.2 java/lang/Long.rotateRight(JI)J: "Use the existing `call` statement"
cites: 7.2 java/lang/Long.divideUnsigned(JJ)J: "Use the existing `call` statement"
cites: 7.2 java/lang/Long.remainderUnsigned(JJ)J: "Use the existing `call` statement"
cites: 7.2 java/lang/Long.compareUnsigned(JJ)I: "Use the existing `call` statement"
cites: 7.2 java/lang/Integer.toUnsignedLong(I)J: "Use the existing `call` statement"
cites: 7.2 kotlin/UInt.constructor-impl(I)I: "Use the existing `call` statement"
cites: 7.2 kotlin/ULong.constructor-impl(J)J: "Use the existing `call` statement"
cites: 7.2 kotlin/UByte.constructor-impl(B)B: "Use the existing `call` statement"
cites: 7.2 kotlin/UShort.constructor-impl(S)S: "Use the existing `call` statement"
cites: 7.2 kotlin/jvm/internal/Intrinsics.compare(II)I: "Use the existing `call` statement"
cites: 7.2 kotlin/UnsignedKt.uintCompare(II)I: "Use the existing `call` statement"
cites: 7.2 kotlin/UnsignedKt.ulongCompare(JJ)I: "Use the existing `call` statement"
cites: 7.2 java/util/Arrays.fill([II)V: "Evaluate and stabilize all arguments"
cites: 7.2 java/util/Arrays.copyOf([II)[I: "Evaluate and stabilize all arguments"
cites: 7.2 java/util/Arrays.fill([JJ)V: "Evaluate and stabilize all arguments"
cites: 7.2 java/util/Arrays.copyOf([JI)[J: "Evaluate and stabilize all arguments"
cites: 7.2 java/util/Arrays.fill([ZZ)V: "Evaluate and stabilize all arguments"
cites: 7.2 java/util/Arrays.copyOf([ZI)[Z: "Evaluate and stabilize all arguments"
cites: 7.2 java/util/Arrays.fill([BB)V: "Evaluate and stabilize all arguments"
cites: 7.2 java/util/Arrays.copyOf([BI)[B: "Evaluate and stabilize all arguments"
cites: 7.2 java/util/Arrays.fill([SS)V: "Evaluate and stabilize all arguments"
cites: 7.2 java/util/Arrays.copyOf([SI)[S: "Evaluate and stabilize all arguments"
cites: 7.2 java/util/Arrays.fill([CC)V: "Evaluate and stabilize all arguments"
cites: 7.2 java/util/Arrays.copyOf([CI)[C: "Evaluate and stabilize all arguments"
cites: 7.2 java/lang/System.arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V: "The sole descriptor adaptation"

cites: 4 java/lang/Integer.divideUnsigned(II)I: "Throws `java.lang.ArithmeticException` when `u_32(y)"
cites: 4 java/lang/Integer.remainderUnsigned(II)I: "Throws `java.lang.ArithmeticException` when `u_32(y)"
cites: 4 java/lang/Integer.compareUnsigned(II)I: "Returns the 32-bit −1,"
cites: 4 java/lang/Integer.toUnsignedLong(I)J: "Returns `u_32(x)` at width"
cites: 4 java/lang/Long.divideUnsigned(JJ)J: "Throws `java.lang.ArithmeticException` when `u_64(y)"
cites: 4 java/lang/Long.remainderUnsigned(JJ)J: "Throws `java.lang.ArithmeticException` when `u_64(y)"
cites: 4 java/lang/Long.compareUnsigned(JJ)I: "Returns the 32-bit −1,"
cites: 4 kotlin/UInt.constructor-impl(I)I: "Returns its argument's 32"
cites: 4 kotlin/ULong.constructor-impl(J)J: "Returns its argument's 64"
cites: 4 kotlin/UByte.constructor-impl(B)B: "Returns its in-range byte"
cites: 4 kotlin/UShort.constructor-impl(S)S: "Returns its in-range short"
cites: 4 kotlin/jvm/internal/Intrinsics.compare(II)I: "Returns the 32-bit −1,"
cites: 4 kotlin/UnsignedKt.uintCompare(II)I: "Returns the 32-bit −1,"
cites: 4 kotlin/UnsignedKt.ulongCompare(JJ)I: "Returns the 32-bit −1,"
-/
def runJdk (s : St) (target : String) (args : List Val) : JResult (Out (St × Option Val)) :=
  match target, args with
  -- cites: 7.2 java/lang/Math.abs(I)I: "Use the existing `call` statement"
  | "java.lang.Math#abs(I)I", [.int a0] => do
    let v ← Jdk.Math.abs_i a0
    return .fine (s, some (.int v))
  -- cites: 7.2 java/lang/Math.min(II)I: "Use the existing `call` statement"
  | "java.lang.Math#min(II)I", [.int a0, .int a1] => do
    let v ← Jdk.Math.min_i a0 a1
    return .fine (s, some (.int v))
  -- cites: 7.2 java/lang/Math.max(II)I: "Use the existing `call` statement"
  | "java.lang.Math#max(II)I", [.int a0, .int a1] => do
    let v ← Jdk.Math.max_i a0 a1
    return .fine (s, some (.int v))
  -- cites: 7.2 java/lang/Math.abs(J)J: "Use the existing `call` statement"
  | "java.lang.Math#abs(J)J", [.long a0] => do
    let v ← Jdk.Math.abs_j a0
    return .fine (s, some (.long v))
  -- cites: 7.2 java/lang/Math.min(JJ)J: "Use the existing `call` statement"
  | "java.lang.Math#min(JJ)J", [.long a0, .long a1] => do
    let v ← Jdk.Math.min_j a0 a1
    return .fine (s, some (.long v))
  -- cites: 7.2 java/lang/Math.max(JJ)J: "Use the existing `call` statement"
  | "java.lang.Math#max(JJ)J", [.long a0, .long a1] => do
    let v ← Jdk.Math.max_j a0 a1
    return .fine (s, some (.long v))
  -- cites: 7.2 java/lang/Integer.numberOfLeadingZeros(I)I: "Use the existing `call` statement"
  | "java.lang.Integer#numberOfLeadingZeros(I)I", [.int a0] => do
    let v ← Jdk.Integer.numberOfLeadingZeros a0
    return .fine (s, some (.int v))
  -- cites: 7.2 java/lang/Integer.numberOfTrailingZeros(I)I: "Use the existing `call` statement"
  | "java.lang.Integer#numberOfTrailingZeros(I)I", [.int a0] => do
    let v ← Jdk.Integer.numberOfTrailingZeros a0
    return .fine (s, some (.int v))
  -- cites: 7.2 java/lang/Integer.bitCount(I)I: "Use the existing `call` statement"
  | "java.lang.Integer#bitCount(I)I", [.int a0] => do
    let v ← Jdk.Integer.bitCount a0
    return .fine (s, some (.int v))
  -- cites: 7.2 java/lang/Integer.rotateLeft(II)I: "Use the existing `call` statement"
  | "java.lang.Integer#rotateLeft(II)I", [.int a0, .int a1] => do
    let v ← Jdk.Integer.rotateLeft a0 a1
    return .fine (s, some (.int v))
  -- cites: 7.2 java/lang/Integer.rotateRight(II)I: "Use the existing `call` statement"
  | "java.lang.Integer#rotateRight(II)I", [.int a0, .int a1] => do
    let v ← Jdk.Integer.rotateRight a0 a1
    return .fine (s, some (.int v))
  -- cites: 7.2 java/lang/Integer.divideUnsigned(II)I: "Use the existing `call` statement"
  | "java.lang.Integer#divideUnsigned(II)I", [.int a0, .int a1] => do
    let v ← Jdk.Integer.divideUnsigned a0 a1
    return .fine (s, some (.int v))
  -- cites: 7.2 java/lang/Integer.remainderUnsigned(II)I: "Use the existing `call` statement"
  | "java.lang.Integer#remainderUnsigned(II)I", [.int a0, .int a1] => do
    let v ← Jdk.Integer.remainderUnsigned a0 a1
    return .fine (s, some (.int v))
  -- cites: 7.2 java/lang/Integer.compareUnsigned(II)I: "Use the existing `call` statement"
  | "java.lang.Integer#compareUnsigned(II)I", [.int a0, .int a1] => do
    let v ← Jdk.Integer.compareUnsigned a0 a1
    return .fine (s, some (.int v))
  -- cites: 7.2 java/lang/Long.numberOfLeadingZeros(J)I: "Use the existing `call` statement"
  | "java.lang.Long#numberOfLeadingZeros(J)I", [.long a0] => do
    let v ← Jdk.Long.numberOfLeadingZeros a0
    return .fine (s, some (.int v))
  -- cites: 7.2 java/lang/Long.numberOfTrailingZeros(J)I: "Use the existing `call` statement"
  | "java.lang.Long#numberOfTrailingZeros(J)I", [.long a0] => do
    let v ← Jdk.Long.numberOfTrailingZeros a0
    return .fine (s, some (.int v))
  -- cites: 7.2 java/lang/Long.bitCount(J)I: "Use the existing `call` statement"
  | "java.lang.Long#bitCount(J)I", [.long a0] => do
    let v ← Jdk.Long.bitCount a0
    return .fine (s, some (.int v))
  -- cites: 7.2 java/lang/Long.rotateLeft(JI)J: "Use the existing `call` statement"
  | "java.lang.Long#rotateLeft(JI)J", [.long a0, .int a1] => do
    let v ← Jdk.Long.rotateLeft a0 a1
    return .fine (s, some (.long v))
  -- cites: 7.2 java/lang/Long.rotateRight(JI)J: "Use the existing `call` statement"
  | "java.lang.Long#rotateRight(JI)J", [.long a0, .int a1] => do
    let v ← Jdk.Long.rotateRight a0 a1
    return .fine (s, some (.long v))
  -- cites: 7.2 java/lang/Long.divideUnsigned(JJ)J: "Use the existing `call` statement"
  | "java.lang.Long#divideUnsigned(JJ)J", [.long a0, .long a1] => do
    let v ← Jdk.Long.divideUnsigned a0 a1
    return .fine (s, some (.long v))
  -- cites: 7.2 java/lang/Long.remainderUnsigned(JJ)J: "Use the existing `call` statement"
  | "java.lang.Long#remainderUnsigned(JJ)J", [.long a0, .long a1] => do
    let v ← Jdk.Long.remainderUnsigned a0 a1
    return .fine (s, some (.long v))
  -- cites: 7.2 java/lang/Long.compareUnsigned(JJ)I: "Use the existing `call` statement"
  | "java.lang.Long#compareUnsigned(JJ)I", [.long a0, .long a1] => do
    let v ← Jdk.Long.compareUnsigned a0 a1
    return .fine (s, some (.int v))
  -- cites: 7.2 java/lang/Integer.toUnsignedLong(I)J: "Use the existing `call` statement"
  | "java.lang.Integer#toUnsignedLong(I)J", [.int a0] => do
    let v ← Jdk.Integer.toUnsignedLong a0
    return .fine (s, some (.long v))
  -- cites: 7.2 kotlin/UInt.constructor-impl(I)I: "Use the existing `call` statement"
  | "kotlin.UInt#constructor-impl(I)I", [.int a0] => do
    let v ← Jdk.Kotlin.uintConstructor a0
    return .fine (s, some (.int v))
  -- cites: 7.2 kotlin/ULong.constructor-impl(J)J: "Use the existing `call` statement"
  | "kotlin.ULong#constructor-impl(J)J", [.long a0] => do
    let v ← Jdk.Kotlin.ulongConstructor a0
    return .fine (s, some (.long v))
  -- cites: 7.2 kotlin/UByte.constructor-impl(B)B: "Use the existing `call` statement"
  | "kotlin.UByte#constructor-impl(B)B", [.int a0] => do
    let v ← Jdk.Kotlin.ubyteConstructor (Java.toByte a0)
    return .fine (s, some (.byte v))
  -- cites: 7.2 kotlin/UShort.constructor-impl(S)S: "Use the existing `call` statement"
  | "kotlin.UShort#constructor-impl(S)S", [.int a0] => do
    let v ← Jdk.Kotlin.ushortConstructor (Java.toShort a0)
    return .fine (s, some (.short v))
  -- cites: 7.2 kotlin/jvm/internal/Intrinsics.compare(II)I: "Use the existing `call` statement"
  | "kotlin.jvm.internal.Intrinsics#compare(II)I", [.int a0, .int a1] => do
    let v ← Jdk.Kotlin.compare_i a0 a1
    return .fine (s, some (.int v))
  -- cites: 7.2 kotlin/UnsignedKt.uintCompare(II)I: "Use the existing `call` statement"
  | "kotlin.UnsignedKt#uintCompare(II)I", [.int a0, .int a1] => do
    let v ← Jdk.Kotlin.uintCompare a0 a1
    return .fine (s, some (.int v))
  -- cites: 7.2 kotlin/UnsignedKt.ulongCompare(JJ)I: "Use the existing `call` statement"
  | "kotlin.UnsignedKt#ulongCompare(JJ)I", [.long a0, .long a1] => do
    let v ← Jdk.Kotlin.ulongCompare a0 a1
    return .fine (s, some (.int v))
  -- cites: 7.2 java/util/Arrays.fill([II)V: "Evaluate and stabilize all arguments"
  | "java.util.Arrays#fill([II)V", [.ref r, .int v] =>
    jdkFill s r .I (fun | .i a => some a | _ => none) Arr.i v Jdk.Arrays.fill_i
  -- cites: 7.2 java/util/Arrays.copyOf([II)[I: "Evaluate and stabilize all arguments"
  | "java.util.Arrays#copyOf([II)[I", [.ref r, .int n] =>
    jdkCopyOf s r .I (fun | .i a => some a | _ => none) Arr.i n Jdk.Arrays.copyOf_i
  -- cites: 7.2 java/util/Arrays.fill([JJ)V: "Evaluate and stabilize all arguments"
  | "java.util.Arrays#fill([JJ)V", [.ref r, .long v] =>
    jdkFill s r .J (fun | .j a => some a | _ => none) Arr.j v Jdk.Arrays.fill_j
  -- cites: 7.2 java/util/Arrays.copyOf([JI)[J: "Evaluate and stabilize all arguments"
  | "java.util.Arrays#copyOf([JI)[J", [.ref r, .int n] =>
    jdkCopyOf s r .J (fun | .j a => some a | _ => none) Arr.j n Jdk.Arrays.copyOf_j
  -- cites: 7.2 java/util/Arrays.fill([ZZ)V: "Evaluate and stabilize all arguments"
  | "java.util.Arrays#fill([ZZ)V", [.ref r, .int v] =>
    jdkFill s r .Z (fun | .z a => some a | _ => none) Arr.z (Java.toBool v) Jdk.Arrays.fill_z
  -- cites: 7.2 java/util/Arrays.copyOf([ZI)[Z: "Evaluate and stabilize all arguments"
  | "java.util.Arrays#copyOf([ZI)[Z", [.ref r, .int n] =>
    jdkCopyOf s r .Z (fun | .z a => some a | _ => none) Arr.z n Jdk.Arrays.copyOf_z
  -- cites: 7.2 java/util/Arrays.fill([BB)V: "Evaluate and stabilize all arguments"
  | "java.util.Arrays#fill([BB)V", [.ref r, .int v] =>
    jdkFill s r .B (fun | .b a => some a | _ => none) Arr.b (Java.toByte v) Jdk.Arrays.fill_b
  -- cites: 7.2 java/util/Arrays.copyOf([BI)[B: "Evaluate and stabilize all arguments"
  | "java.util.Arrays#copyOf([BI)[B", [.ref r, .int n] =>
    jdkCopyOf s r .B (fun | .b a => some a | _ => none) Arr.b n Jdk.Arrays.copyOf_b
  -- cites: 7.2 java/util/Arrays.fill([SS)V: "Evaluate and stabilize all arguments"
  | "java.util.Arrays#fill([SS)V", [.ref r, .int v] =>
    jdkFill s r .S (fun | .s a => some a | _ => none) Arr.s (Java.toShort v) Jdk.Arrays.fill_s
  -- cites: 7.2 java/util/Arrays.copyOf([SI)[S: "Evaluate and stabilize all arguments"
  | "java.util.Arrays#copyOf([SI)[S", [.ref r, .int n] =>
    jdkCopyOf s r .S (fun | .s a => some a | _ => none) Arr.s n Jdk.Arrays.copyOf_s
  -- cites: 7.2 java/util/Arrays.fill([CC)V: "Evaluate and stabilize all arguments"
  | "java.util.Arrays#fill([CC)V", [.ref r, .int v] =>
    jdkFill s r .C (fun | .c a => some a | _ => none) Arr.c (Java.toChar v) Jdk.Arrays.fill_c
  -- cites: 7.2 java/util/Arrays.copyOf([CI)[C: "Evaluate and stabilize all arguments"
  | "java.util.Arrays#copyOf([CI)[C", [.ref r, .int n] =>
    jdkCopyOf s r .C (fun | .c a => some a | _ => none) Arr.c n Jdk.Arrays.copyOf_c
  -- cites: 7.2 java/lang/System.arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V: "The sole descriptor adaptation"
  | "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", [.ref src, .int sp, .ref dst, .int dp, .int len] =>
    arraycopy s src dst sp dp len
  | _, _ => .ok .stuck

end Sem
