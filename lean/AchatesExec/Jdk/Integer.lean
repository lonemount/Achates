import AchatesExec.Java.Prim

/-!
# The admitted `java.lang.Integer` rows (IR 7.2; naming, JDK models)

Counts inspect all 32 bits, with 32 zeros at zero, and return a Java int.
The rotation distance is a Java int; its unsigned reading modulo 32 is
exactly its low 5 bits, also for a negative distance.
-/

namespace Jdk.Integer

/-- Zeros preceding the highest set bit; 32 at zero. -/
sealed def numberOfLeadingZeros (a : JInt) : JResult JInt := .ok (a.clz)

/-- Zeros following the lowest set bit; 32 at zero. -/
sealed def numberOfTrailingZeros (a : JInt) : JResult JInt := .ok (a.ctz)

/-- Set bits in the two's-complement representation. -/
sealed def bitCount (a : JInt) : JResult JInt := .ok (a.cpop)

/-- Rotate left by the low 5 bits of the distance. -/
sealed def rotateLeft (a : JInt) (distance : JInt) : JResult JInt :=
  .ok (a.rotateLeft distance.toNat)

/-- Rotate right by the low 5 bits of the distance. -/
sealed def rotateRight (a : JInt) (distance : JInt) : JResult JInt :=
  .ok (a.rotateRight distance.toNat)

/-- Quotient of the unsigned 32-bit operands; a zero divisor throws. -/
sealed def divideUnsigned (a b : JInt) : JResult JInt :=
  if b = 0#32 then .throw JExn.arithmeticException else .ok (a.udiv b)

/-- Remainder of the unsigned 32-bit operands; a zero divisor throws. -/
sealed def remainderUnsigned (a b : JInt) : JResult JInt :=
  if b = 0#32 then .throw JExn.arithmeticException else .ok (a.umod b)

/-- Unsigned order, returning exactly -1, 0 or 1 as a Java int. -/
sealed def compareUnsigned (a b : JInt) : JResult JInt :=
  .ok (if a = b then 0#32 else if a.ult b then -1#32 else 1#32)

/-- Copy the 32 operand bits into a long with zero high bits. -/
sealed def toUnsignedLong (a : JInt) : JResult JLong := .ok (a.zeroExtend 64)

end Jdk.Integer
