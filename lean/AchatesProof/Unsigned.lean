import AchatesExec
import AchatesProof.SealedEquations

/-!
# M6 unsigned model checks

The 898 literal results below are the reviewer's pinned JVM edge cells from
`tests/fixtures/review/M6-T2a/expected/probes.txt` at `18629b0a` (N1).
They are copied as data, with no reference to the runtime's arithmetic and no
file read during a build. Each `#guard` compares the compiled public operation
with every expected result, including the exact exception class and exact
comparison value. Unlike the source probe's signum check for unsigned comparisons,
these checks require the result itself to be -1, 0 or 1 (IR section 4).

The four constructors also have equations at all inputs and compiled boundary
checks below. Conformance against a running JVM is the later runner task's work.
-/

namespace AchatesProof.Unsigned

private def ints : List JInt :=
  [0#32, 1#32, 2#32, 7#32, 0x7fffffff#32, 0x80000000#32,
   0x80000001#32, 0xfffffffe#32, 0xffffffff#32]

private def longs : List JLong :=
  [0#64, 1#64, 2#64, 7#64, 0xffffffff#64, 0x100000000#64,
   0x7fffffffffffffff#64, 0x8000000000000000#64, 0x8000000000000001#64,
   0xfffffffffffffffe#64, 0xffffffffffffffff#64]

private def grid {n w : Nat} (inputs : List (BitVec n))
    (f : BitVec n → BitVec n → JResult (BitVec w)) : List (JResult (BitVec w)) :=
  inputs.flatMap fun a => inputs.map (f a)

private def v {w : Nat} (n : Int) : JResult (BitVec w) := .ok (BitVec.ofInt w n)
private def arith {w : Nat} : JResult (BitVec w) := .throw JExn.arithmeticException

#guard ints.length = 9
#guard longs.length = 11
#guard 5 * ints.length ^ 2 + ints.length + 4 * longs.length ^ 2 = 898

-- Integer.divideUnsigned: 81 cells; each line fixes the first operand.
#guard grid ints Jdk.Integer.divideUnsigned = [
  arith, v 0, v 0, v 0, v 0, v 0, v 0, v 0, v 0,
  arith, v 1, v 0, v 0, v 0, v 0, v 0, v 0, v 0,
  arith, v 2, v 1, v 0, v 0, v 0, v 0, v 0, v 0,
  arith, v 7, v 3, v 1, v 0, v 0, v 0, v 0, v 0,
  arith, v 2147483647, v 1073741823, v 306783378, v 1, v 0, v 0, v 0, v 0,
  arith, v (-2147483648), v 1073741824, v 306783378, v 1, v 1, v 0, v 0, v 0,
  arith, v (-2147483647), v 1073741824, v 306783378, v 1, v 1, v 1, v 0, v 0,
  arith, v (-2), v 2147483647, v 613566756, v 2, v 1, v 1, v 1, v 0,
  arith, v (-1), v 2147483647, v 613566756, v 2, v 1, v 1, v 1, v 1
]

-- Integer.remainderUnsigned: 81 cells; each line fixes the first operand.
#guard grid ints Jdk.Integer.remainderUnsigned = [
  arith, v 0, v 0, v 0, v 0, v 0, v 0, v 0, v 0,
  arith, v 0, v 1, v 1, v 1, v 1, v 1, v 1, v 1,
  arith, v 0, v 0, v 2, v 2, v 2, v 2, v 2, v 2,
  arith, v 0, v 1, v 0, v 7, v 7, v 7, v 7, v 7,
  arith, v 0, v 1, v 1, v 0, v 2147483647, v 2147483647, v 2147483647, v 2147483647,
  arith, v 0, v 0, v 2, v 1, v 0, v (-2147483648), v (-2147483648), v (-2147483648),
  arith, v 0, v 1, v 3, v 2, v 1, v 0, v (-2147483647), v (-2147483647),
  arith, v 0, v 0, v 2, v 0, v 2147483646, v 2147483645, v 0, v (-2),
  arith, v 0, v 1, v 3, v 1, v 2147483647, v 2147483646, v 1, v 0
]

-- Integer.compareUnsigned: 81 cells; each line fixes the first operand.
#guard grid ints Jdk.Integer.compareUnsigned = [
  v 0, v (-1), v (-1), v (-1), v (-1), v (-1), v (-1), v (-1), v (-1),
  v 1, v 0, v (-1), v (-1), v (-1), v (-1), v (-1), v (-1), v (-1),
  v 1, v 1, v 0, v (-1), v (-1), v (-1), v (-1), v (-1), v (-1),
  v 1, v 1, v 1, v 0, v (-1), v (-1), v (-1), v (-1), v (-1),
  v 1, v 1, v 1, v 1, v 0, v (-1), v (-1), v (-1), v (-1),
  v 1, v 1, v 1, v 1, v 1, v 0, v (-1), v (-1), v (-1),
  v 1, v 1, v 1, v 1, v 1, v 1, v 0, v (-1), v (-1),
  v 1, v 1, v 1, v 1, v 1, v 1, v 1, v 0, v (-1),
  v 1, v 1, v 1, v 1, v 1, v 1, v 1, v 1, v 0
]

-- Integer.toUnsignedLong: 9 cells; each line fixes the first operand.
#guard ints.map Jdk.Integer.toUnsignedLong = [
  v 0, v 1, v 2, v 7, v 2147483647, v 2147483648, v 2147483649, v 4294967294, v 4294967295
]

-- Long.divideUnsigned: 121 cells; each line fixes the first operand.
#guard grid longs Jdk.Long.divideUnsigned = [
  arith, v 0, v 0, v 0, v 0, v 0, v 0, v 0, v 0, v 0, v 0,
  arith, v 1, v 0, v 0, v 0, v 0, v 0, v 0, v 0, v 0, v 0,
  arith, v 2, v 1, v 0, v 0, v 0, v 0, v 0, v 0, v 0, v 0,
  arith, v 7, v 3, v 1, v 0, v 0, v 0, v 0, v 0, v 0, v 0,
  arith, v 4294967295, v 2147483647, v 613566756, v 1, v 0, v 0, v 0, v 0, v 0, v 0,
  arith, v 4294967296, v 2147483648, v 613566756, v 1, v 1, v 0, v 0, v 0, v 0, v 0,
  arith, v 9223372036854775807, v 4611686018427387903, v 1317624576693539401, v 2147483648, v 2147483647, v 1, v 0, v 0, v 0, v 0,
  arith, v (-9223372036854775808), v 4611686018427387904, v 1317624576693539401, v 2147483648, v 2147483648, v 1, v 1, v 0, v 0, v 0,
  arith, v (-9223372036854775807), v 4611686018427387904, v 1317624576693539401, v 2147483648, v 2147483648, v 1, v 1, v 1, v 0, v 0,
  arith, v (-2), v 9223372036854775807, v 2635249153387078802, v 4294967296, v 4294967295, v 2, v 1, v 1, v 1, v 0,
  arith, v (-1), v 9223372036854775807, v 2635249153387078802, v 4294967297, v 4294967295, v 2, v 1, v 1, v 1, v 1
]

-- Long.remainderUnsigned: 121 cells; each line fixes the first operand.
#guard grid longs Jdk.Long.remainderUnsigned = [
  arith, v 0, v 0, v 0, v 0, v 0, v 0, v 0, v 0, v 0, v 0,
  arith, v 0, v 1, v 1, v 1, v 1, v 1, v 1, v 1, v 1, v 1,
  arith, v 0, v 0, v 2, v 2, v 2, v 2, v 2, v 2, v 2, v 2,
  arith, v 0, v 1, v 0, v 7, v 7, v 7, v 7, v 7, v 7, v 7,
  arith, v 0, v 1, v 3, v 0, v 4294967295, v 4294967295, v 4294967295, v 4294967295, v 4294967295, v 4294967295,
  arith, v 0, v 0, v 4, v 1, v 0, v 4294967296, v 4294967296, v 4294967296, v 4294967296, v 4294967296,
  arith, v 0, v 1, v 0, v 2147483647, v 4294967295, v 0, v 9223372036854775807, v 9223372036854775807, v 9223372036854775807, v 9223372036854775807,
  arith, v 0, v 0, v 1, v 2147483648, v 0, v 1, v 0, v (-9223372036854775808), v (-9223372036854775808), v (-9223372036854775808),
  arith, v 0, v 1, v 2, v 2147483649, v 1, v 2, v 1, v 0, v (-9223372036854775807), v (-9223372036854775807),
  arith, v 0, v 0, v 0, v 4294967294, v 4294967294, v 0, v 9223372036854775806, v 9223372036854775805, v 0, v (-2),
  arith, v 0, v 1, v 1, v 0, v 4294967295, v 1, v 9223372036854775807, v 9223372036854775806, v 1, v 0
]

-- Long.compareUnsigned: 121 cells; each line fixes the first operand.
#guard grid longs Jdk.Long.compareUnsigned = [
  v 0, v (-1), v (-1), v (-1), v (-1), v (-1), v (-1), v (-1), v (-1), v (-1), v (-1),
  v 1, v 0, v (-1), v (-1), v (-1), v (-1), v (-1), v (-1), v (-1), v (-1), v (-1),
  v 1, v 1, v 0, v (-1), v (-1), v (-1), v (-1), v (-1), v (-1), v (-1), v (-1),
  v 1, v 1, v 1, v 0, v (-1), v (-1), v (-1), v (-1), v (-1), v (-1), v (-1),
  v 1, v 1, v 1, v 1, v 0, v (-1), v (-1), v (-1), v (-1), v (-1), v (-1),
  v 1, v 1, v 1, v 1, v 1, v 0, v (-1), v (-1), v (-1), v (-1), v (-1),
  v 1, v 1, v 1, v 1, v 1, v 1, v 0, v (-1), v (-1), v (-1), v (-1),
  v 1, v 1, v 1, v 1, v 1, v 1, v 1, v 0, v (-1), v (-1), v (-1),
  v 1, v 1, v 1, v 1, v 1, v 1, v 1, v 1, v 0, v (-1), v (-1),
  v 1, v 1, v 1, v 1, v 1, v 1, v 1, v 1, v 1, v 0, v (-1),
  v 1, v 1, v 1, v 1, v 1, v 1, v 1, v 1, v 1, v 1, v 0
]

-- Intrinsics.compare: 81 cells; each line fixes the first operand.
#guard grid ints Jdk.Kotlin.compare_i = [
  v 0, v (-1), v (-1), v (-1), v (-1), v 1, v 1, v 1, v 1,
  v 1, v 0, v (-1), v (-1), v (-1), v 1, v 1, v 1, v 1,
  v 1, v 1, v 0, v (-1), v (-1), v 1, v 1, v 1, v 1,
  v 1, v 1, v 1, v 0, v (-1), v 1, v 1, v 1, v 1,
  v 1, v 1, v 1, v 1, v 0, v 1, v 1, v 1, v 1,
  v (-1), v (-1), v (-1), v (-1), v (-1), v 0, v (-1), v (-1), v (-1),
  v (-1), v (-1), v (-1), v (-1), v (-1), v 1, v 0, v (-1), v (-1),
  v (-1), v (-1), v (-1), v (-1), v (-1), v 1, v 1, v 0, v (-1),
  v (-1), v (-1), v (-1), v (-1), v (-1), v 1, v 1, v 1, v 0
]

-- UnsignedKt.uintCompare: 81 cells; each line fixes the first operand.
#guard grid ints Jdk.Kotlin.uintCompare = [
  v 0, v (-1), v (-1), v (-1), v (-1), v (-1), v (-1), v (-1), v (-1),
  v 1, v 0, v (-1), v (-1), v (-1), v (-1), v (-1), v (-1), v (-1),
  v 1, v 1, v 0, v (-1), v (-1), v (-1), v (-1), v (-1), v (-1),
  v 1, v 1, v 1, v 0, v (-1), v (-1), v (-1), v (-1), v (-1),
  v 1, v 1, v 1, v 1, v 0, v (-1), v (-1), v (-1), v (-1),
  v 1, v 1, v 1, v 1, v 1, v 0, v (-1), v (-1), v (-1),
  v 1, v 1, v 1, v 1, v 1, v 1, v 0, v (-1), v (-1),
  v 1, v 1, v 1, v 1, v 1, v 1, v 1, v 0, v (-1),
  v 1, v 1, v 1, v 1, v 1, v 1, v 1, v 1, v 0
]

-- UnsignedKt.ulongCompare: 121 cells; each line fixes the first operand.
#guard grid longs Jdk.Kotlin.ulongCompare = [
  v 0, v (-1), v (-1), v (-1), v (-1), v (-1), v (-1), v (-1), v (-1), v (-1), v (-1),
  v 1, v 0, v (-1), v (-1), v (-1), v (-1), v (-1), v (-1), v (-1), v (-1), v (-1),
  v 1, v 1, v 0, v (-1), v (-1), v (-1), v (-1), v (-1), v (-1), v (-1), v (-1),
  v 1, v 1, v 1, v 0, v (-1), v (-1), v (-1), v (-1), v (-1), v (-1), v (-1),
  v 1, v 1, v 1, v 1, v 0, v (-1), v (-1), v (-1), v (-1), v (-1), v (-1),
  v 1, v 1, v 1, v 1, v 1, v 0, v (-1), v (-1), v (-1), v (-1), v (-1),
  v 1, v 1, v 1, v 1, v 1, v 1, v 0, v (-1), v (-1), v (-1), v (-1),
  v 1, v 1, v 1, v 1, v 1, v 1, v 1, v 0, v (-1), v (-1), v (-1),
  v 1, v 1, v 1, v 1, v 1, v 1, v 1, v 1, v 0, v (-1), v (-1),
  v 1, v 1, v 1, v 1, v 1, v 1, v 1, v 1, v 1, v 0, v (-1),
  v 1, v 1, v 1, v 1, v 1, v 1, v 1, v 1, v 1, v 1, v 0
]

-- The generated equations are usable in ordinary proofs, at every carrier value.
theorem uintConstructor_eq (a : JInt) : Jdk.Kotlin.uintConstructor a = .ok a := by
  rw [Jdk.Kotlin.uintConstructor_def]

theorem ulongConstructor_eq (a : JLong) : Jdk.Kotlin.ulongConstructor a = .ok a := by
  rw [Jdk.Kotlin.ulongConstructor_def]

theorem ubyteConstructor_eq (a : JByte) : Jdk.Kotlin.ubyteConstructor a = .ok a := by
  rw [Jdk.Kotlin.ubyteConstructor_def]

theorem ushortConstructor_eq (a : JShort) : Jdk.Kotlin.ushortConstructor a = .ok a := by
  rw [Jdk.Kotlin.ushortConstructor_def]

-- Compiled calls exercise the substitution as well as the equations above.
#guard ints.map Jdk.Kotlin.uintConstructor = ints.map JResult.ok
#guard longs.map Jdk.Kotlin.ulongConstructor = longs.map JResult.ok
#guard ([0#8, 1#8, 0x7f#8, 0x80#8, 0xfe#8, 0xff#8].map Jdk.Kotlin.ubyteConstructor) =
  [v 0, v 1, v 127, v (-128), v (-2), v (-1)]
#guard ([0#16, 1#16, 0x7fff#16, 0x8000#16, 0xfffe#16, 0xffff#16].map Jdk.Kotlin.ushortConstructor) =
  [v 0, v 1, v 32767, v (-32768), v (-2), v (-1)]

end AchatesProof.Unsigned
