import AchatesExec.Java.Prim

/-!
# The admitted `java.lang.Long` rows (IR 7.2; naming, JDK models)

Counts inspect all 64 bits, with 64 zeros at zero, and return a Java int.
The rotation distance is a Java int; its unsigned reading modulo 64 is
exactly its low 6 bits, also for a negative distance.
-/

namespace Jdk.Long

/-- Zeros preceding the highest set bit; 64 at zero. -/
sealed def numberOfLeadingZeros (a : JLong) : JResult JInt := .ok (a.clz.setWidth 32)

/-- Zeros following the lowest set bit; 64 at zero. -/
sealed def numberOfTrailingZeros (a : JLong) : JResult JInt := .ok (a.ctz.setWidth 32)

/-- Set bits in the two's-complement representation. -/
sealed def bitCount (a : JLong) : JResult JInt := .ok (a.cpop.setWidth 32)

/-- Rotate left by the low 6 bits of the distance. -/
sealed def rotateLeft (a : JLong) (distance : JInt) : JResult JLong :=
  .ok (a.rotateLeft distance.toNat)

/-- Rotate right by the low 6 bits of the distance. -/
sealed def rotateRight (a : JLong) (distance : JInt) : JResult JLong :=
  .ok (a.rotateRight distance.toNat)

/-- Quotient of the unsigned 64-bit operands; a zero divisor throws. -/
sealed def divideUnsigned (a b : JLong) : JResult JLong :=
  if b = 0#64 then .throw JExn.arithmeticException else .ok (a.udiv b)

/-- Remainder of the unsigned 64-bit operands; a zero divisor throws. -/
sealed def remainderUnsigned (a b : JLong) : JResult JLong :=
  if b = 0#64 then .throw JExn.arithmeticException else .ok (a.umod b)

/-- Unsigned order, returning exactly -1, 0 or 1 as a Java int. -/
sealed def compareUnsigned (a b : JLong) : JResult JInt :=
  .ok (if a = b then 0#32 else if a.ult b then -1#32 else 1#32)

end Jdk.Long
