import AchatesExec.Java.Conv

/-!
# The seven scalar rows of the pinned Kotlin standard library (IR 7.2)

The four unboxed constructors return their descriptor-width bits unchanged.
`Intrinsics.compare(II)I` is signed. The two `UnsignedKt` rows compare unsigned
operands, returning exactly -1, 0 or 1. Each model returns `JResult` in JVM
argument order, as specified in naming's "Unsigned boundaries and external rows".
-/

namespace Jdk.Kotlin

/-- `UInt.constructor-impl(I)I`: identity on the unboxed carrier. -/
sealed def uintConstructor (a : JInt) : JResult JInt := .ok a

/-- `ULong.constructor-impl(J)J`: identity on the unboxed carrier. -/
sealed def ulongConstructor (a : JLong) : JResult JLong := .ok a

/-- `UByte.constructor-impl(B)B`: identity at the byte boundary. -/
sealed def ubyteConstructor (a : JByte) : JResult JByte := .ok a

/-- `UShort.constructor-impl(S)S`: identity at the short boundary. -/
sealed def ushortConstructor (a : JShort) : JResult JShort := .ok a

/-- `Intrinsics.compare(II)I`: signed order of two Java ints. -/
sealed def compare_i (a b : JInt) : JResult JInt :=
  .ok (if a = b then 0#32 else if a.slt b then -1#32 else 1#32)

/-- `UnsignedKt.uintCompare(II)I`: unsigned order of two 32-bit carriers. -/
sealed def uintCompare (a b : JInt) : JResult JInt :=
  .ok (if a = b then 0#32 else if a.ult b then -1#32 else 1#32)

/-- `UnsignedKt.ulongCompare(JJ)I`: unsigned order of two 64-bit carriers. -/
sealed def ulongCompare (a b : JLong) : JResult JInt :=
  .ok (if a = b then 0#32 else if a.ult b then -1#32 else 1#32)

end Jdk.Kotlin
