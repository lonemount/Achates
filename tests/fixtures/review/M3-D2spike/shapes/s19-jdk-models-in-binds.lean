import AchatesExec

set_option linter.unusedVariables false

-- M5-T2b review: a loop whose binds are calls of the JDK models in the form M5-T2c's emitter will write
-- (docs/naming.md, "JDK models (M5)": `_root_.Jdk.<Class>.<model>`, the IR's `check.nonnull` of each array argument as a step,
-- the updated reference rebinding the array): the scalar models on a variable and on a hash-sized constant, the results feeding
-- a divisor check, an equal-path arraycopy whose length is moved by a large constant, a fill and a copy by a computed length.
def f (a : JArrayRef JInt) (p : JInt) (q : JLong) : JResult JInt := do
  let m ← _root_.Jdk.Math.max_i p 1000000007#32
  let r ← _root_.Jdk.Integer.rotateLeft m 1000000007#32
  let c ← _root_.Jdk.Long.numberOfLeadingZeros (Java.lshl q r)
  let k ← _root_.Jdk.Math.abs_i (Java.isub r 1000000007#32)
  Java.checkDivisor (Java.iadd k 1000000#32)
  let d ← Java.idiv 1000000007#32 (Java.iadd k 1000000#32)
  Java.checkNonnull a
  Java.checkNonnull a
  let a ← _root_.Jdk.System.arraycopy a 0#32 a 1#32 (Java.isub d 1000000#32)
  Java.checkNonnull a
  let a ← _root_.Jdk.Arrays.fill_i a (Java.imul c 1000000007#32)
  Java.checkNonnull a
  let b ← _root_.Jdk.Arrays.copyOf_i a (Java.iadd c 1000000#32)
  let n ← _root_.Jdk.Integer.bitCount (Java.imul p 1000000007#32)
  if Java.icmpge n 1000000#32 then .ok d else f b (Java.iadd p 1000000#32) (Java.ladd q 1000000000000#64)
partial_fixpoint

-- the same models with literal and variable arguments that a transparent body would compute with: Long's rotations and counts
-- of a large constant shifted by a variable, min of a variable and MIN, copyOf of a literal array to a variable length
def g (p : JInt) (q : JLong) : JResult JLong := do
  let x ← _root_.Jdk.Long.rotateRight (Java.lshl (-1#64) p) 1000000007#32
  let t ← _root_.Jdk.Long.numberOfTrailingZeros (Java.ladd x 1000000000000#64)
  let u ← _root_.Jdk.Long.bitCount (Java.lmul q 1000000007#64)
  let w ← _root_.Jdk.Math.min_j (Java.lsub q 1000000000000#64) (-9223372036854775808#64)
  let z ← _root_.Jdk.Integer.numberOfTrailingZeros (Java.iadd t 1000000#32)
  let y ← _root_.Jdk.Integer.numberOfLeadingZeros (Java.imul u 1000000007#32)
  let v ← _root_.Jdk.Math.abs_j (Java.ladd w 1000000000000#64)
  let s ← _root_.Jdk.Math.max_j v 1000000000000#64
  Java.checkDivisor (Java.iadd z y)
  let e ← Java.idiv 1000000#32 (Java.iadd z y)
  Java.checkDivisor 1000000007#64
  let h ← Java.lrem s 1000000007#64
  if Java.icmpge e p then .ok s else g (Java.iadd p 1000000#32) h
partial_fixpoint
