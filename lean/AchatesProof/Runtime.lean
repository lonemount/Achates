import Std.Tactic.BVDecide
import AchatesExec
import AchatesProof.SealedEquations

/-!
# The M1 runtime against the JVMS

`AchatesExec` holds definitions only (PLAN D7); what the definitions mean is checked here and by
conformance against the JVM (M1-T5b). Two kinds of check:

* **Values worked out from the JVMS and JLS text** (section 1), written before any JVM was asked:
  each `#guard` is one line of arithmetic that the specification of the instruction gives, on the
  operand values where an implementation goes wrong (`MAX + 1`, `MIN / -1`, shift counts 32, 33,
  63, 64 and negative ones, sign of the remainder, truncation and not floor).
* **Theorems** (section 2) that state what the JVMS says about an instruction in its own words, so
  that a definition that satisfied only the examples would not pass. `bv_decide` proves the bit-level
  ones; division goes through the core's `Int` lemmas (`docs/notes/lean-bitvec.md`).

`AchatesProof/JdkGrid.lean` compares the definitions with the JDK on a grid of about 20,000 rows.

These checks are not the trust argument for `AchatesExec` (conformance is), but they fail at once,
offline, when a definition is changed.
-/

open Java

namespace AchatesProof.Runtime

def i32 (n : Int) : JInt := BitVec.ofInt 32 n
def i64 (n : Int) : JLong := BitVec.ofInt 64 n

-- The helpers themselves.
example : i32 (-1) = 0xFFFFFFFF#32 := by decide
example : i32 (-2147483648) = 0x80000000#32 := by decide
example : i64 (-1) = 0xFFFFFFFFFFFFFFFF#64 := by decide
example : i64 (-9223372036854775808) = 0x8000000000000000#64 := by decide

/-! ## 0. Exceptions

The chains are those of the JDK's class hierarchy (`Class.getSuperclass()`, JDK 21.0.12.1; the
program is in `docs/notes/runtime-check.md`). -/

#guard [JExn.throwable, JExn.exception, JExn.runtimeException, JExn.nullPointerException,
    JExn.arithmeticException, JExn.indexOutOfBoundsException, JExn.arrayIndexOutOfBoundsException,
    JExn.negativeArraySizeException, JExn.arrayStoreException, JExn.illegalArgumentException,
    JExn.illegalStateException, JExn.unsupportedOperationException].map (fun e => (e.cls, e.supers)) =
  [ ("java.lang.Throwable", ["java.lang.Object"]),
    ("java.lang.Exception", ["java.lang.Throwable", "java.lang.Object"]),
    ("java.lang.RuntimeException", ["java.lang.Exception", "java.lang.Throwable", "java.lang.Object"]),
    ("java.lang.NullPointerException", ["java.lang.RuntimeException", "java.lang.Exception", "java.lang.Throwable", "java.lang.Object"]),
    ("java.lang.ArithmeticException", ["java.lang.RuntimeException", "java.lang.Exception", "java.lang.Throwable", "java.lang.Object"]),
    ("java.lang.IndexOutOfBoundsException", ["java.lang.RuntimeException", "java.lang.Exception", "java.lang.Throwable", "java.lang.Object"]),
    ("java.lang.ArrayIndexOutOfBoundsException", ["java.lang.IndexOutOfBoundsException", "java.lang.RuntimeException", "java.lang.Exception", "java.lang.Throwable", "java.lang.Object"]),
    ("java.lang.NegativeArraySizeException", ["java.lang.RuntimeException", "java.lang.Exception", "java.lang.Throwable", "java.lang.Object"]),
    ("java.lang.ArrayStoreException", ["java.lang.RuntimeException", "java.lang.Exception", "java.lang.Throwable", "java.lang.Object"]),
    ("java.lang.IllegalArgumentException", ["java.lang.RuntimeException", "java.lang.Exception", "java.lang.Throwable", "java.lang.Object"]),
    ("java.lang.IllegalStateException", ["java.lang.RuntimeException", "java.lang.Exception", "java.lang.Throwable", "java.lang.Object"]),
    ("java.lang.UnsupportedOperationException", ["java.lang.RuntimeException", "java.lang.Exception", "java.lang.Throwable", "java.lang.Object"]) ]

/-! ## 1. Values worked out from the specification

Results are compared as the signed integers a Java program would print. -/

-- iadd / ladd: wrap on overflow, never throw (JVMS §6.5 iadd, ladd). `iinc` is `iadd` with the
-- constant sign-extended to an int, so `x++` at `MAX` is the first line.
#guard (iadd (i32 2147483647) (i32 1)).toInt = -2147483648
#guard (iadd (i32 (-2147483648)) (i32 (-1))).toInt = 2147483647
#guard (iadd (i32 (-2147483648)) (i32 (-2147483648))).toInt = 0
#guard (iadd (i32 2147483647) (i32 2147483647)).toInt = -2
#guard (iadd (i32 1) (i32 (-1))).toInt = 0
#guard (iadd (i32 0) (i32 0)).toInt = 0
#guard (iadd (i32 2147483647) (i32 (-128))).toInt = 2147483519
#guard (iadd (i32 (-2147483648)) (i32 (-32768))).toInt = 2147450880
#guard (ladd (i64 9223372036854775807) (i64 1)).toInt = -9223372036854775808
#guard (ladd (i64 (-9223372036854775808)) (i64 (-1))).toInt = 9223372036854775807
#guard (ladd (i64 (-9223372036854775808)) (i64 (-9223372036854775808))).toInt = 0
#guard (ladd (i64 9223372036854775807) (i64 9223372036854775807)).toInt = -2
#guard (ladd (i64 4294967295) (i64 1)).toInt = 4294967296

-- isub, imul, ineg and the long forms (JVMS §6.5 isub, imul, ineg): the 32 (64) low-order bits.
#guard (isub (i32 (-2147483648)) (i32 1)).toInt = 2147483647
#guard (isub (i32 0) (i32 (-2147483648))).toInt = -2147483648
#guard (isub (i32 5) (i32 7)).toInt = -2
#guard (imul (i32 65536) (i32 65536)).toInt = 0
#guard (imul (i32 (-2147483648)) (i32 (-1))).toInt = -2147483648
#guard (imul (i32 46341) (i32 46341)).toInt = -2147479015     -- 2147488281 - 2^32
#guard (imul (i32 (-3)) (i32 7)).toInt = -21
#guard (ineg (i32 (-2147483648))).toInt = -2147483648
#guard (ineg (i32 2147483647)).toInt = -2147483647
#guard (ineg (i32 0)).toInt = 0
#guard (lsub (i64 (-9223372036854775808)) (i64 1)).toInt = 9223372036854775807
#guard (lmul (i64 4294967296) (i64 4294967296)).toInt = 0
#guard (lmul (i64 4294967297) (i64 1099511627776)).toInt = 1099511627776   -- 2^72 + 2^40 wraps to 2^40
#guard (lmul (i64 (-9223372036854775808)) (i64 (-1))).toInt = -9223372036854775808
#guard (lneg (i64 (-9223372036854775808))).toInt = -9223372036854775808
#guard (lneg (i64 1)).toInt = -1

-- idiv, irem, ldiv, lrem (JVMS §6.5 idiv: rounds toward 0; MIN / -1 = MIN, no exception;
-- a zero divisor throws ArithmeticException).
#guard idiv (i32 7) (i32 2) = .ok (i32 3)
#guard idiv (i32 (-7)) (i32 2) = .ok (i32 (-3))
#guard idiv (i32 7) (i32 (-2)) = .ok (i32 (-3))
#guard idiv (i32 (-7)) (i32 (-2)) = .ok (i32 3)
#guard idiv (i32 (-1)) (i32 2) = .ok (i32 0)                  -- truncation, not floor
#guard idiv (i32 (-2147483648)) (i32 (-1)) = .ok (i32 (-2147483648))
#guard idiv (i32 2147483647) (i32 (-1)) = .ok (i32 (-2147483647))
#guard idiv (i32 (-2147483648)) (i32 1) = .ok (i32 (-2147483648))
#guard idiv (i32 (-2147483648)) (i32 2) = .ok (i32 (-1073741824))
#guard idiv (i32 (-2147483648)) (i32 (-2147483648)) = .ok (i32 1)
#guard idiv (i32 (-1)) (i32 (-2147483648)) = .ok (i32 0)
#guard idiv (i32 0) (i32 (-5)) = .ok (i32 0)
#guard idiv (i32 1) (i32 0) = .throw JExn.arithmeticException
#guard idiv (i32 (-1)) (i32 0) = .throw JExn.arithmeticException
#guard idiv (i32 (-2147483648)) (i32 0) = .throw JExn.arithmeticException
#guard idiv (i32 0) (i32 0) = .throw JExn.arithmeticException   -- a zero dividend does not help
#guard irem (i32 7) (i32 2) = .ok (i32 1)
#guard irem (i32 (-7)) (i32 2) = .ok (i32 (-1))               -- the sign of the dividend
#guard irem (i32 7) (i32 (-2)) = .ok (i32 1)
#guard irem (i32 (-7)) (i32 (-2)) = .ok (i32 (-1))
#guard irem (i32 (-2147483648)) (i32 (-1)) = .ok (i32 0)
#guard irem (i32 (-2147483648)) (i32 2147483647) = .ok (i32 (-1))
#guard irem (i32 0) (i32 5) = .ok (i32 0)
#guard irem (i32 5) (i32 0) = .throw JExn.arithmeticException
#guard irem (i32 0) (i32 0) = .throw JExn.arithmeticException
#guard ldiv (i64 (-9223372036854775808)) (i64 (-1)) = .ok (i64 (-9223372036854775808))
#guard ldiv (i64 (-7)) (i64 2) = .ok (i64 (-3))
#guard ldiv (i64 7) (i64 (-2)) = .ok (i64 (-3))
#guard ldiv (i64 (-1)) (i64 9223372036854775807) = .ok (i64 0)
#guard ldiv (i64 (-9223372036854775808)) (i64 2) = .ok (i64 (-4611686018427387904))
#guard ldiv (i64 1) (i64 0) = .throw JExn.arithmeticException
#guard ldiv (i64 0) (i64 0) = .throw JExn.arithmeticException
#guard lrem (i64 (-9223372036854775808)) (i64 (-1)) = .ok (i64 0)
#guard lrem (i64 (-7)) (i64 2) = .ok (i64 (-1))
#guard lrem (i64 7) (i64 (-2)) = .ok (i64 1)
#guard lrem (i64 1) (i64 0) = .throw JExn.arithmeticException

-- iand, ior, ixor, land, lor, lxor (JVMS §6.5 iand, ior, ixor, land, lor, lxor): bitwise, on the
-- two's-complement bits, so a negative operand has its high bits set.
#guard (iand (i32 (-1)) (i32 5)).toInt = 5
#guard (iand (i32 (-2)) (i32 3)).toInt = 2
#guard (iand (i32 (-2147483648)) (i32 2147483647)).toInt = 0
#guard (iand (i32 0xF0F0F0F0) (i32 0xFF00FF00)).toInt = -268374016     -- 0xF000F000
#guard (ior (i32 (-2147483648)) (i32 2147483647)).toInt = -1
#guard (ior (i32 0) (i32 0)).toInt = 0
#guard (ior (i32 1) (i32 2)).toInt = 3
#guard (ior (i32 3) (i32 1)).toInt = 3                                 -- overlapping bits: not xor
#guard (ior (i32 (-1)) (i32 5)).toInt = -1
#guard (ior (i32 0xF0F0F0F0) (i32 0xFF00FF00)).toInt = -983056         -- 0xFFF0FFF0
#guard (ixor (i32 5) (i32 (-1))).toInt = -6                            -- x ^ -1 is ~x
#guard (ixor (i32 5) (i32 5)).toInt = 0
#guard (ixor (i32 3) (i32 1)).toInt = 2
#guard (ixor (i32 (-2147483648)) (i32 2147483647)).toInt = -1
#guard (land (i64 (-1)) (i64 4294967295)).toInt = 4294967295
#guard (land (i64 (-9223372036854775808)) (i64 9223372036854775807)).toInt = 0
#guard (land (i64 (-2)) (i64 3)).toInt = 2
#guard (lor (i64 (-9223372036854775808)) (i64 9223372036854775807)).toInt = -1
#guard (lor (i64 4294967296) (i64 1)).toInt = 4294967297
#guard (lor (i64 3) (i64 1)).toInt = 3                                 -- overlapping bits: not xor
#guard (lor (i64 (-1)) (i64 5)).toInt = -1
#guard (lxor (i64 1) (i64 (-1))).toInt = -2
#guard (lxor (i64 (-9223372036854775808)) (i64 9223372036854775807)).toInt = -1
#guard (lxor (i64 7) (i64 7)).toInt = 0
#guard (lxor (i64 3) (i64 1)).toInt = 2

-- ishl: count masked to 5 bits (JVMS §6.5 ishl).
#guard (ishl (i32 1) (i32 0)).toInt = 1
#guard (ishl (i32 1) (i32 1)).toInt = 2
#guard (ishl (i32 1) (i32 31)).toInt = -2147483648
#guard (ishl (i32 1) (i32 32)).toInt = 1
#guard (ishl (i32 1) (i32 33)).toInt = 2
#guard (ishl (i32 1) (i32 (-1))).toInt = -2147483648
#guard (ishl (i32 1) (i32 64)).toInt = 1
#guard (ishl (i32 1) (i32 2147483647)).toInt = -2147483648             -- count MAX is 31
#guard (ishl (i32 1) (i32 (-2147483648))).toInt = 1                    -- count MIN is 0
#guard (ishl (i32 (-1)) (i32 31)).toInt = -2147483648
#guard (ishl (i32 (-2147483648)) (i32 1)).toInt = 0
#guard (ishl (i32 2147483647) (i32 1)).toInt = -2
#guard (ishl (i32 3) (i32 30)).toInt = -1073741824

-- ishr / iushr (arithmetic and logical right shift).
#guard (ishr (i32 (-2147483648)) (i32 31)).toInt = -1
#guard (ishr (i32 (-2147483648)) (i32 32)).toInt = -2147483648
#guard (ishr (i32 (-2147483648)) (i32 33)).toInt = -1073741824
#guard (ishr (i32 (-7)) (i32 1)).toInt = -4                            -- floor, not truncation
#guard (ishr (i32 7) (i32 1)).toInt = 3
#guard (ishr (i32 (-1)) (i32 (-1))).toInt = -1
#guard (ishr (i32 2147483647) (i32 (-1))).toInt = 0                    -- count -1 is 31
#guard (iushr (i32 (-1)) (i32 31)).toInt = 1
#guard (iushr (i32 (-1)) (i32 32)).toInt = -1
#guard (iushr (i32 (-1)) (i32 33)).toInt = 2147483647
#guard (iushr (i32 (-1)) (i32 (-1))).toInt = 1
#guard (iushr (i32 (-2147483648)) (i32 1)).toInt = 1073741824
#guard (iushr (i32 7) (i32 1)).toInt = 3

-- lshl / lshr / lushr: the count is an int, masked to 6 bits (JVMS §6.5 lshl, lshr, lushr).
#guard (lshl (i64 1) (i32 63)).toInt = -9223372036854775808
#guard (lshl (i64 1) (i32 64)).toInt = 1
#guard (lshl (i64 1) (i32 65)).toInt = 2
#guard (lshl (i64 1) (i32 (-1))).toInt = -9223372036854775808
#guard (lshl (i64 1) (i32 32)).toInt = 4294967296
#guard (lshl (i64 1) (i32 2147483647)).toInt = -9223372036854775808    -- count MAX is 63
#guard (lshl (i64 1) (i32 (-2147483648))).toInt = 1                    -- count MIN is 0
#guard (lshr (i64 (-1)) (i32 63)).toInt = -1
#guard (lshr (i64 (-9223372036854775808)) (i32 63)).toInt = -1
#guard (lshr (i64 (-9223372036854775808)) (i32 64)).toInt = -9223372036854775808
#guard (lshr (i64 (-9223372036854775808)) (i32 65)).toInt = -4611686018427387904
#guard (lshr (i64 1) (i32 64)).toInt = 1
#guard (lshr (i64 9223372036854775807) (i32 62)).toInt = 1
#guard (lshr (i64 (-8)) (i32 1)).toInt = -4
#guard (lshr (i64 (-7)) (i32 1)).toInt = -4                            -- floor, not truncation
#guard (lshr (i64 7) (i32 1)).toInt = 3
#guard (lshr (i64 (-2)) (i32 (-1))).toInt = -1                         -- count -1 is 63
#guard (lushr (i64 (-1)) (i32 63)).toInt = 1
#guard (lushr (i64 (-1)) (i32 64)).toInt = -1
#guard (lushr (i64 (-1)) (i32 65)).toInt = 9223372036854775807
#guard (lushr (i64 (-1)) (i32 (-1))).toInt = 1
#guard (lushr (i64 (-9223372036854775808)) (i32 63)).toInt = 1
#guard (lushr (i64 (-8)) (i32 1)).toInt = 9223372036854775804
#guard (lushr (i64 8) (i32 1)).toInt = 4
#guard (lushr (i64 0) (i32 0)).toInt = 0

-- i2l, l2i (JVMS §6.5 i2l, l2i).
#guard (i2l (i32 (-1))).toInt = -1
#guard (i2l (i32 (-2147483648))).toInt = -2147483648
#guard (i2l (i32 2147483647)).toInt = 2147483647
#guard (i2l (i32 0)).toInt = 0
#guard (l2i (i64 4294967296)).toInt = 0
#guard (l2i (i64 8589934591)).toInt = -1                               -- 0x1_FFFF_FFFF
#guard (l2i (i64 2147483648)).toInt = -2147483648
#guard (l2i (i64 (-2147483649))).toInt = 2147483647
#guard (l2i (i64 9223372036854775807)).toInt = -1
#guard (l2i (i64 (-9223372036854775808))).toInt = 0
#guard (l2i (i64 (-1))).toInt = -1
#guard (l2i (i64 2147483647)).toInt = 2147483647

-- ofBool, toBool (PLAN D10; JVMS §6.5 ireturn: "narrowed from int to boolean by taking the
-- bitwise AND of value and 1").
#guard ofBool true = 1#32
#guard ofBool false = 0#32
#guard Java.toBool 0#32 = false
#guard Java.toBool 1#32 = true
#guard Java.toBool 2#32 = false                    -- not "non-zero is true"
#guard Java.toBool 3#32 = true
#guard Java.toBool (i32 (-1)) = true
#guard Java.toBool (i32 (-2)) = false
#guard Java.toBool (i32 (-2147483648)) = false
#guard Java.toBool (i32 2147483647) = true
#guard Java.toBool 256#32 = false

/-! ## 2. Statements of the JVMS, proved -/

/-! ### Arithmetic: "the 32 (64) low-order bits of the true mathematical result" -/

theorem iadd_spec (a b : JInt) : (iadd a b).toInt = (a.toInt + b.toInt).bmod (2 ^ 32) := by
  rw [iadd_def]
  exact BitVec.toInt_add a b
theorem isub_spec (a b : JInt) : (isub a b).toInt = (a.toInt - b.toInt).bmod (2 ^ 32) := by
  rw [isub_def]
  exact BitVec.toInt_sub
theorem imul_spec (a b : JInt) : (imul a b).toInt = (a.toInt * b.toInt).bmod (2 ^ 32) := by
  rw [imul_def]
  exact BitVec.toInt_mul a b
theorem ineg_spec (a : JInt) : (ineg a).toInt = (-a.toInt).bmod (2 ^ 32) := by
  rw [ineg_def]
  exact BitVec.toInt_neg
theorem ladd_spec (a b : JLong) : (ladd a b).toInt = (a.toInt + b.toInt).bmod (2 ^ 64) := by
  rw [ladd_def]
  exact BitVec.toInt_add a b
theorem lsub_spec (a b : JLong) : (lsub a b).toInt = (a.toInt - b.toInt).bmod (2 ^ 64) := by
  rw [lsub_def]
  exact BitVec.toInt_sub
theorem lmul_spec (a b : JLong) : (lmul a b).toInt = (a.toInt * b.toInt).bmod (2 ^ 64) := by
  rw [lmul_def]
  exact BitVec.toInt_mul a b
theorem lneg_spec (a : JLong) : (lneg a).toInt = (-a.toInt).bmod (2 ^ 64) := by
  rw [lneg_def]
  exact BitVec.toInt_neg

/-! ### Shifts

The count is the low 5 (int) or 6 (long) bits of the second operand (`s = value2 & 0x1f`). -/

private theorem mask5 (s : JInt) : (s &&& 31#32).toNat = s.toNat % 32 := by
  rw [BitVec.toNat_and]; exact Nat.and_two_pow_sub_one_eq_mod s.toNat 5

private theorem mask6 (s : JInt) : (s &&& 63#32).toNat = s.toNat % 64 := by
  rw [BitVec.toNat_and]; exact Nat.and_two_pow_sub_one_eq_mod s.toNat 6

/-- JVMS §6.5 `ishl`: "value1 << s is value1 × 2^s, truncated to 32 bits". -/
theorem ishl_spec (a s : JInt) :
    (ishl a s).toNat = (a.toNat * 2 ^ (s.toNat % 32)) % 2 ^ 32 := by
  rw [ishl_def]
  rw [BitVec.shiftLeft_eq', BitVec.toNat_shiftLeft, mask5, Nat.shiftLeft_eq]

/-- JVMS §6.5 `ishr`: "the resulting value is ⌊value1 / 2^s⌋" (for a positive divisor, `/` on
`Int` rounds down). -/
theorem ishr_spec (a s : JInt) : (ishr a s).toInt = a.toInt / 2 ^ (s.toNat % 32) := by
  rw [ishr_def]
  rw [BitVec.toInt_sshiftRight', mask5, Int.shiftRight_eq_div_pow]
  simp

/-- JVMS §6.5 `iushr`: the zero-filling shift, an unsigned division by 2^s. -/
theorem iushr_spec (a s : JInt) : (iushr a s).toNat = a.toNat / 2 ^ (s.toNat % 32) := by
  rw [iushr_def]
  rw [BitVec.ushiftRight_eq', BitVec.toNat_ushiftRight, mask5, Nat.shiftRight_eq_div_pow]

/-- JVMS §6.5 `lshl`. -/
theorem lshl_spec (a : JLong) (s : JInt) :
    (lshl a s).toNat = (a.toNat * 2 ^ (s.toNat % 64)) % 2 ^ 64 := by
  rw [lshl_def]
  rw [BitVec.shiftLeft_eq', BitVec.toNat_shiftLeft, mask6, Nat.shiftLeft_eq]

/-- JVMS §6.5 `lshr`. -/
theorem lshr_spec (a : JLong) (s : JInt) : (lshr a s).toInt = a.toInt / 2 ^ (s.toNat % 64) := by
  rw [lshr_def]
  unfold BitVec.sshiftRight'
  rw [BitVec.toInt_sshiftRight, mask6, Int.shiftRight_eq_div_pow]
  simp

/-- JVMS §6.5 `lushr`. -/
theorem lushr_spec (a : JLong) (s : JInt) : (lushr a s).toNat = a.toNat / 2 ^ (s.toNat % 64) := by
  rw [lushr_def]
  rw [BitVec.ushiftRight_eq', BitVec.toNat_ushiftRight, mask6, Nat.shiftRight_eq_div_pow]

/-- JVMS §6.5 `iushr`, Notes: "If value1 is positive and s is value2 & 0x1f, the result is the same
as that of value1 >> s". -/
theorem iushr_nonneg (a s : JInt) (h : a.msb = false) : iushr a s = ishr a s := by
  simp only [iushr_def, ishr_def]
  bv_decide

/-- JVMS §6.5 `iushr`, Notes: "if value1 is negative, the result is equal to the value of the
expression (value1 >> s) + (2 << ~s)". -/
theorem iushr_neg (a s : JInt) (h : a.msb = true) :
    iushr a s = iadd (ishr a s) (ishl 2#32 (~~~s)) := by
  simp only [iushr_def, ishr_def, iadd_def, ishl_def]
  bv_decide

/-- JVMS §6.5 `lushr`, Notes: "If value1 is positive and s is value2 & 0x3f, the result is the same
as that of value1 >> s". -/
theorem lushr_nonneg (a : JLong) (s : JInt) (h : a.msb = false) : lushr a s = lshr a s := by
  simp only [lushr_def, lshr_def]
  bv_decide

/-- JVMS §6.5 `lushr`, Notes: "if value1 is negative, the result is equal to the value of the
expression (value1 >> s) + (2L << ~s)". -/
theorem lushr_neg (a : JLong) (s : JInt) (h : a.msb = true) :
    lushr a s = ladd (lshr a s) (lshl 2#64 (~~~s)) := by
  simp only [lushr_def, lshr_def, ladd_def, lshl_def]
  bv_decide

/-- JVMS §6.5 `ishl`, Notes: "the shift distance actually used is always in the range 0 to 31, as if
value2 were subjected to a bitwise logical AND with the mask value 0x1f". So the count is taken
modulo 32, for every count. -/
theorem ishl_count_mod (a s : JInt) : ishl a (s + 32#32) = ishl a s := by
  simp only [ishl_def]
  bv_decide

theorem ishr_count_mod (a s : JInt) : ishr a (s + 32#32) = ishr a s := by
  simp only [ishr_def]
  bv_decide

theorem iushr_count_mod (a s : JInt) : iushr a (s + 32#32) = iushr a s := by
  simp only [iushr_def]
  bv_decide

/-- The same for the long shifts, whose mask is 0x3f. -/
theorem lshl_count_mod (a : JLong) (s : JInt) : lshl a (s + 64#32) = lshl a s := by
  simp only [lshl_def]
  bv_decide

theorem lshr_count_mod (a : JLong) (s : JInt) : lshr a (s + 64#32) = lshr a s := by
  simp only [lshr_def]
  bv_decide

theorem lushr_count_mod (a : JLong) (s : JInt) : lushr a (s + 64#32) = lushr a s := by
  simp only [lushr_def]
  bv_decide

/-! ### Division and remainder

The core proves `BitVec.toInt_sdiv` and `BitVec.toInt_srem`, which state the JVMS rule (round toward
zero; the wrapped `MIN / -1`) in terms of `Int.tdiv` and `Int.tmod`. The multiplicative relation
`a = q * b + r` is out of reach of `bv_decide` (it times out at 16 bits; see
`docs/notes/lean-bitvec.md`) but follows from them. -/

/-- The check the JVMS requires first: a zero divisor throws `ArithmeticException`, whatever the
dividend. -/
theorem idiv_zero (a : JInt) : idiv a 0#32 = .throw JExn.arithmeticException := by simp [idiv_def]
theorem irem_zero (a : JInt) : irem a 0#32 = .throw JExn.arithmeticException := by simp [irem_def]
theorem ldiv_zero (a : JLong) : ldiv a 0#64 = .throw JExn.arithmeticException := by simp [ldiv_def]
theorem lrem_zero (a : JLong) : lrem a 0#64 = .throw JExn.arithmeticException := by simp [lrem_def]

/-- A nonzero divisor never throws. -/
theorem idiv_ne_zero (a b : JInt) (h : b ≠ 0#32) : idiv a b = .ok (a.sdiv b) := by simp [idiv_def, h]
theorem irem_ne_zero (a b : JInt) (h : b ≠ 0#32) : irem a b = .ok (a.srem b) := by simp [irem_def, h]
theorem ldiv_ne_zero (a b : JLong) (h : b ≠ 0#64) : ldiv a b = .ok (a.sdiv b) := by simp [ldiv_def, h]
theorem lrem_ne_zero (a b : JLong) (h : b ≠ 0#64) : lrem a b = .ok (a.srem b) := by simp [lrem_def, h]

/-- The step the emitter writes for an IR `check.divisor` (`docs/ir-spec.md` 3.3): a zero divisor at
its own width throws `ArithmeticException`, any other does nothing. -/
theorem checkDivisor_zero {w : Nat} : checkDivisor (0#w) = .throw JExn.arithmeticException := by
  simp [checkDivisor_def]

theorem checkDivisor_ne_zero {w : Nat} (d : BitVec w) (h : d ≠ 0#w) : checkDivisor d = .ok () := by
  simp [checkDivisor_def, h]

/-- The check agrees with the zero test inside the four operations, so a division after a passed
check cannot throw, and a division without one throws exactly when the check would. -/
theorem idiv_eq_check (a b : JInt) : idiv a b = (checkDivisor b >>= fun _ => JResult.ok (a.sdiv b)) := by
  by_cases h : b = 0#32 <;> simp [idiv_def, checkDivisor_def, h, bind]
theorem irem_eq_check (a b : JInt) : irem a b = (checkDivisor b >>= fun _ => JResult.ok (a.srem b)) := by
  by_cases h : b = 0#32 <;> simp [irem_def, checkDivisor_def, h, bind]
theorem ldiv_eq_check (a b : JLong) : ldiv a b = (checkDivisor b >>= fun _ => JResult.ok (a.sdiv b)) := by
  by_cases h : b = 0#64 <;> simp [ldiv_def, checkDivisor_def, h, bind]
theorem lrem_eq_check (a b : JLong) : lrem a b = (checkDivisor b >>= fun _ => JResult.ok (a.srem b)) := by
  by_cases h : b = 0#64 <;> simp [lrem_def, checkDivisor_def, h, bind]

/-- JVMS §6.5 `idiv`, as a statement about integers: for a nonzero divisor the result is the
quotient rounded toward zero, wrapped to 32 bits (which is the `MIN / -1 = MIN` case). -/
theorem idiv_spec (a b : JInt) (h : b ≠ 0#32) :
    ∃ q, idiv a b = .ok q ∧ q.toInt = (a.toInt.tdiv b.toInt).bmod (2 ^ 32) :=
  ⟨a.sdiv b, idiv_ne_zero a b h, BitVec.toInt_sdiv a b⟩

/-- JVMS §6.5 `irem`: the remainder has the sign of the dividend (`Int.tmod`). -/
theorem irem_spec (a b : JInt) (h : b ≠ 0#32) :
    ∃ r, irem a b = .ok r ∧ r.toInt = a.toInt.tmod b.toInt :=
  ⟨a.srem b, irem_ne_zero a b h, BitVec.toInt_srem a b⟩

theorem ldiv_spec (a b : JLong) (h : b ≠ 0#64) :
    ∃ q, ldiv a b = .ok q ∧ q.toInt = (a.toInt.tdiv b.toInt).bmod (2 ^ 64) :=
  ⟨a.sdiv b, ldiv_ne_zero a b h, BitVec.toInt_sdiv a b⟩

theorem lrem_spec (a b : JLong) (h : b ≠ 0#64) :
    ∃ r, lrem a b = .ok r ∧ r.toInt = a.toInt.tmod b.toInt :=
  ⟨a.srem b, lrem_ne_zero a b h, BitVec.toInt_srem a b⟩

/-- JVMS §6.5 `idiv`: the one overflow case; `x / -1` is `-x` (so `MIN / -1 = MIN`), no exception. -/
theorem idiv_neg_one (a : JInt) : idiv a (-1#32) = .ok (-a) := by
  rw [idiv_ne_zero a _ (by decide)]
  congr 1
  bv_decide

theorem ldiv_neg_one (a : JLong) : ldiv a (-1#64) = .ok (-a) := by
  rw [ldiv_ne_zero a _ (by decide)]
  congr 1
  bv_decide

/-- The identity JVMS §6.5 `irem` states: "(a/b)*b + (a%b) is equal to a", also for `MIN / -1`.
Proved for every width from the core lemmas about `Int.tdiv` and `Int.tmod`. Through `bv_decide` it
is 8 bits at most: it times out at 16. -/
theorem sdiv_mul_add_srem {w : Nat} (a b : BitVec w) : a.sdiv b * b + a.srem b = a := by
  apply BitVec.eq_of_toInt_eq
  simp only [BitVec.toInt_add, BitVec.toInt_mul, BitVec.toInt_sdiv, BitVec.toInt_srem]
  rw [Int.bmod_mul_bmod, Int.bmod_add_bmod]
  have h : (a.toInt.tdiv b.toInt) * b.toInt + a.toInt.tmod b.toInt = a.toInt := by
    rw [Int.mul_comm]
    exact Int.mul_tdiv_add_tmod a.toInt b.toInt
  rw [h, BitVec.toInt_bmod_cancel]

theorem idiv_irem_euclid (a b : JInt) (h : b ≠ 0#32) :
    ∃ q r, idiv a b = .ok q ∧ irem a b = .ok r ∧ q * b + r = a :=
  ⟨a.sdiv b, a.srem b, idiv_ne_zero a b h, irem_ne_zero a b h, sdiv_mul_add_srem a b⟩

theorem ldiv_lrem_euclid (a b : JLong) (h : b ≠ 0#64) :
    ∃ q r, ldiv a b = .ok q ∧ lrem a b = .ok r ∧ q * b + r = a :=
  ⟨a.sdiv b, a.srem b, ldiv_ne_zero a b h, lrem_ne_zero a b h, sdiv_mul_add_srem a b⟩

/-- The two overflow cases, by evaluation. -/
theorem idiv_min_neg_one : idiv 0x80000000#32 (-1#32) = .ok 0x80000000#32 := by rw [idiv_def]; decide
theorem irem_min_neg_one : irem 0x80000000#32 (-1#32) = .ok 0#32 := by rw [irem_def]; decide

/-! ### Conversions -/

/-- JVMS §6.5 `i2l`: the value is preserved. -/
theorem i2l_toInt (a : JInt) : (i2l a).toInt = a.toInt := by
  rw [i2l_def]
  exact BitVec.toInt_signExtend_of_le (by decide)

/-- JVMS §6.5 `l2i`: "the low-order 32 bits". -/
theorem l2i_toNat (a : JLong) : (l2i a).toNat = a.toNat % 2 ^ 32 := by
  rw [l2i_def]
  exact BitVec.toNat_setWidth 32 a

/-- Widening and then narrowing recovers the int. -/
theorem l2i_i2l (a : JInt) : l2i (i2l a) = a := by
  simp only [l2i_def, i2l_def]
  bv_decide

/-- Narrowing and then widening is the sign extension of the low 32 bits. -/
theorem i2l_l2i (a : JLong) : i2l (l2i a) = (a <<< 32).sshiftRight 32 := by
  simp only [i2l_def, l2i_def]
  bv_decide

/-! ### Booleans (PLAN D10) -/

-- `toBool` alone is the core's `ToBool.toBool` (exported to the root), so the qualified name is
-- needed wherever `Java` is open. Generated code always writes `Java.toBool`.
theorem toBool_ofBool (b : Bool) : Java.toBool (ofBool b) = b := by
  simp only [Java.toBool_def, ofBool_def]
  cases b <;> decide

/-- `toBool` reads the low bit. -/
theorem toBool_eq_lsb (a : JInt) : Java.toBool a = a.getLsbD 0 := by
  rw [Java.toBool_def]
  bv_decide

/-- An int that is not 0 or 1 is narrowed by keeping its low bit: `ofBool (toBool a)` is `a & 1`. -/
theorem ofBool_toBool (a : JInt) : ofBool (Java.toBool a) = a &&& 1#32 := by
  simp only [ofBool_def, Java.toBool_def]
  bv_decide

theorem ofBool_true : ofBool true = 1#32 := by simp [ofBool_def]
theorem ofBool_false : ofBool false = 0#32 := by simp [ofBool_def]

/-! ### Axioms

The definitions and the theorems above use Lean's core axioms only, apart from the theorems that
call `bv_decide`, which add the generated `_native.bv_decide.ax_<n>_<m>` axiom of the compiled
proof checker (`docs/decisions.md` D0, D1). -/

/-- info: 'Java.iadd' does not depend on any axioms -/
#guard_msgs in
#print axioms Java.iadd

/-- info: 'Java.ishr' depends on axioms: [propext, Quot.sound] -/
#guard_msgs in
#print axioms Java.ishr

/-- info: 'Java.idiv' depends on axioms: [propext] -/
#guard_msgs in
#print axioms Java.idiv

/-- info: 'Java.toBool' depends on axioms: [propext, Quot.sound] -/
#guard_msgs in
#print axioms Java.toBool

/-- info: 'JResult.instCCPO' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms JResult.instCCPO

/-- info: 'AchatesProof.Runtime.idiv_irem_euclid' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms idiv_irem_euclid

/-- info: 'Java.checkDivisor' does not depend on any axioms -/
#guard_msgs in
#print axioms Java.checkDivisor

/-- info: 'AchatesProof.Runtime.idiv_eq_check' depends on axioms: [propext] -/
#guard_msgs in
#print axioms idiv_eq_check

end AchatesProof.Runtime
