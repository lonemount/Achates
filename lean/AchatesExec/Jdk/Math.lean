import AchatesExec.Java.Prim

/-!
# The six admitted `java.lang.Math` rows (IR 7.2; naming, JDK models)

Signed comparisons and wrapping negation match the pinned JDK. Every model returns
`JResult`, even though these six always succeed. Sealing keeps their bodies out of
kernel reduction in a generated fixpoint; the compiler runs their real definitions.
-/

namespace Jdk.Math

/-- `Math.abs(I)I`, including `abs(MIN) = MIN`. -/
sealed def abs_i (a : JInt) : JResult JInt := .ok (if a.slt 0#32 then -a else a)

/-- `Math.abs(J)J`, including `abs(MIN) = MIN`. -/
sealed def abs_j (a : JLong) : JResult JLong := .ok (if a.slt 0#64 then -a else a)

/-- `Math.min(II)I`: signed minimum. -/
sealed def min_i (a b : JInt) : JResult JInt := .ok (if a.slt b then a else b)

/-- `Math.min(JJ)J`: signed minimum. -/
sealed def min_j (a b : JLong) : JResult JLong := .ok (if a.slt b then a else b)

/-- `Math.max(II)I`: signed maximum. -/
sealed def max_i (a b : JInt) : JResult JInt := .ok (if a.slt b then b else a)

/-- `Math.max(JJ)J`: signed maximum. -/
sealed def max_j (a b : JLong) : JResult JLong := .ok (if a.slt b then b else a)

end Jdk.Math
