import Std.Tactic.BVDecide

/-!
# D1 spike (M0-T4): Java integer operations over Lean-core `BitVec`

Question (PLAN §4, D1): can `JInt := BitVec 32` and `JLong := BitVec 64` carry the JVMS integer
semantics exactly, with `bv_decide` applying directly?

Self-contained: imports nothing but `Std.Tactic.BVDecide` (shipped with the toolchain). Run with
`cd lean && lake env lean Spikes/D1.lean`. Every check is a `#guard` or a theorem, so a wrong
value fails the file. `lake env lean --run Spikes/D1.lean` runs `main`, which prints the whole
operand grid in the format of the JDK oracle (`docs/notes/lean-bitvec.md`) so that the two
outputs can be compared with `diff`.

Sources of the expected values:
* Section 2: values worked out by hand from JVMS §6.5 (and JLS §15.17–§15.19), written before
  the oracle was run.
* Section 3: FNV-1a-style checksums, one per operation, over a grid of edge values, produced by
  a scratch Java program on the pinned JDK (Temurin 21.0.12.1+1), also with `-Xint`.
* Section 4: proofs of properties that the JVMS states: with `bv_decide` for shifts and
  conversions, and from core lemmas for division.

Which core `BitVec` functions match the JVMS as they are, and which need a wrapper, is in
`docs/decisions.md` (D1) and `docs/notes/lean-bitvec.md`.
-/

namespace D1

/-! ## 1. Definitions -/

abbrev JInt := BitVec 32
abbrev JLong := BitVec 64

/-- Minimal local outcome type. `JResult` (with `throw` and `div`) is D2's subject. -/
inductive Res (α : Type) where
  | ok (a : α)
  /-- `ArithmeticException`: division or remainder by zero. -/
  | arith
  deriving DecidableEq, Repr

/-! Wrapping arithmetic: `BitVec` addition is modular, which is what `iadd` and `ladd` specify
(JVMS §6.5: "the 32 (64) low-order bits of the true mathematical result"). -/

def iadd (a b : JInt) : JInt := a + b
def isub (a b : JInt) : JInt := a - b
def imul (a b : JInt) : JInt := a * b
def ineg (a : JInt) : JInt := -a
def ladd (a b : JLong) : JLong := a + b
def lsub (a b : JLong) : JLong := a - b
def lmul (a b : JLong) : JLong := a * b
def lneg (a : JLong) : JLong := -a

/-! Shifts. The count is always an `int` (also for the long shifts). Only its low 5 (int) or
6 (long) bits are used, so the count is masked first: the core shifts by `s.toNat`, and by
`w` or more they give 0 (or the sign fill), which is not what the JVM does.

Use `sshiftRight'` for `>>`. In the core `>>>` on a `BitVec` is the *logical* shift (`ushiftRight`),
so it is Java's `>>>`, and there is no operator for Java's `>>`. -/

def ishl (a s : JInt) : JInt := a <<< (s &&& 31#32)
def ishr (a s : JInt) : JInt := a.sshiftRight' (s &&& 31#32)
def iushr (a s : JInt) : JInt := a >>> (s &&& 31#32)
def lshl (a : JLong) (s : JInt) : JLong := a <<< (s &&& 63#32)
def lshr (a : JLong) (s : JInt) : JLong := a.sshiftRight' (s &&& 63#32)
def lushr (a : JLong) (s : JInt) : JLong := a >>> (s &&& 63#32)

/-! Conversions. `setWidth` truncates (keeps the low bits) when the target is narrower;
`signExtend` sign-extends. -/

def i2l (a : JInt) : JLong := a.signExtend 64
def l2i (a : JLong) : JInt := a.setWidth 32
/-- "truncated to a byte, then sign-extended to an int" -/
def i2b (a : JInt) : JInt := (a.setWidth 8).signExtend 32
def i2s (a : JInt) : JInt := (a.setWidth 16).signExtend 32
/-- "truncated to char, then zero-extended to an int" -/
def i2c (a : JInt) : JInt := (a.setWidth 16).setWidth 32

/-! Division and remainder. `BitVec.sdiv` truncates toward zero and `BitVec.srem` takes the sign
of the dividend, as Java does; both return without an error for a zero divisor, so the error is
added here. The core `/`, `%`, `<` and `≤` on `BitVec` are the *unsigned* ones and `BitVec.smod` is
the floor modulus (sign of the divisor), so none of these is used for Java operations. -/

def idiv (a b : JInt) : Res JInt := if b = 0#32 then .arith else .ok (a.sdiv b)
def irem (a b : JInt) : Res JInt := if b = 0#32 then .arith else .ok (a.srem b)
def ldiv (a b : JLong) : Res JLong := if b = 0#64 then .arith else .ok (a.sdiv b)
def lrem (a b : JLong) : Res JLong := if b = 0#64 then .arith else .ok (a.srem b)

/-- `lcmp`: -1, 0 or 1 by *signed* comparison. -/
def lcmp (a b : JLong) : JInt := if a = b then 0#32 else if a.slt b then -1#32 else 1#32

/-! ## 2. Values worked out from the specification

`i32 n` and `i64 n` build the value with two's-complement wrap-around; results are compared as
the signed integers a Java program would print. -/

def i32 (n : Int) : JInt := BitVec.ofInt 32 n
def i64 (n : Int) : JLong := BitVec.ofInt 64 n

-- The helpers themselves.
example : i32 (-1) = 0xFFFFFFFF#32 := by decide
example : i32 (-2147483648) = 0x80000000#32 := by decide
example : i64 (-1) = 0xFFFFFFFFFFFFFFFF#64 := by decide
example : i64 (-9223372036854775808) = 0x8000000000000000#64 := by decide

-- iadd / ladd: wrap on overflow, never throw (JVMS §6.5 iadd, ladd).
#guard (iadd (i32 2147483647) (i32 1)).toInt = -2147483648
#guard (iadd (i32 (-2147483648)) (i32 (-1))).toInt = 2147483647
#guard (iadd (i32 (-2147483648)) (i32 (-2147483648))).toInt = 0
#guard (iadd (i32 2147483647) (i32 2147483647)).toInt = -2
#guard (iadd (i32 1) (i32 (-1))).toInt = 0
#guard (iadd (i32 0) (i32 0)).toInt = 0
#guard (ladd (i64 9223372036854775807) (i64 1)).toInt = -9223372036854775808
#guard (ladd (i64 (-9223372036854775808)) (i64 (-1))).toInt = 9223372036854775807
#guard (ladd (i64 (-9223372036854775808)) (i64 (-9223372036854775808))).toInt = 0
#guard (ladd (i64 9223372036854775807) (i64 9223372036854775807)).toInt = -2
#guard (ladd (i64 4294967295) (i64 1)).toInt = 4294967296

-- ishl: count masked to 5 bits (JVMS §6.5 ishl).
#guard (ishl (i32 1) (i32 0)).toInt = 1
#guard (ishl (i32 1) (i32 1)).toInt = 2
#guard (ishl (i32 1) (i32 31)).toInt = -2147483648
#guard (ishl (i32 1) (i32 32)).toInt = 1
#guard (ishl (i32 1) (i32 33)).toInt = 2
#guard (ishl (i32 1) (i32 (-1))).toInt = -2147483648
#guard (ishl (i32 1) (i32 64)).toInt = 1
#guard (ishl (i32 (-1)) (i32 31)).toInt = -2147483648
#guard (ishl (i32 (-2147483648)) (i32 1)).toInt = 0
#guard (ishl (i32 2147483647) (i32 1)).toInt = -2
#guard (ishl (i32 3) (i32 30)).toInt = -1073741824

-- ishr / iushr, the int siblings (arithmetic and logical right shift).
#guard (ishr (i32 (-2147483648)) (i32 31)).toInt = -1
#guard (ishr (i32 (-2147483648)) (i32 32)).toInt = -2147483648
#guard (ishr (i32 (-2147483648)) (i32 33)).toInt = -1073741824
#guard (ishr (i32 (-7)) (i32 1)).toInt = -4    -- floor, not truncation
#guard (ishr (i32 7) (i32 1)).toInt = 3
#guard (iushr (i32 (-1)) (i32 31)).toInt = 1
#guard (iushr (i32 (-1)) (i32 32)).toInt = -1
#guard (iushr (i32 (-1)) (i32 33)).toInt = 2147483647
#guard (iushr (i32 (-1)) (i32 (-1))).toInt = 1

-- lshl / lshr / lushr: count is an int, masked to 6 bits (JVMS §6.5 lshl, lshr, lushr).
#guard (lshl (i64 1) (i32 63)).toInt = -9223372036854775808
#guard (lshl (i64 1) (i32 64)).toInt = 1
#guard (lshl (i64 1) (i32 65)).toInt = 2
#guard (lshl (i64 1) (i32 (-1))).toInt = -9223372036854775808
#guard (lshl (i64 1) (i32 32)).toInt = 4294967296
#guard (lshr (i64 (-1)) (i32 63)).toInt = -1
#guard (lshr (i64 (-9223372036854775808)) (i32 63)).toInt = -1
#guard (lshr (i64 (-9223372036854775808)) (i32 64)).toInt = -9223372036854775808
#guard (lshr (i64 (-9223372036854775808)) (i32 65)).toInt = -4611686018427387904
#guard (lshr (i64 1) (i32 64)).toInt = 1
#guard (lshr (i64 9223372036854775807) (i32 62)).toInt = 1
#guard (lshr (i64 (-8)) (i32 1)).toInt = -4
#guard (lshr (i64 (-7)) (i32 1)).toInt = -4    -- floor, not truncation
#guard (lshr (i64 7) (i32 1)).toInt = 3
#guard (lshr (i64 (-2)) (i32 (-1))).toInt = -1  -- count -1 is 63
#guard (lushr (i64 (-1)) (i32 63)).toInt = 1
#guard (lushr (i64 (-1)) (i32 64)).toInt = -1
#guard (lushr (i64 (-1)) (i32 65)).toInt = 9223372036854775807
#guard (lushr (i64 (-1)) (i32 (-1))).toInt = 1
#guard (lushr (i64 (-9223372036854775808)) (i32 63)).toInt = 1
#guard (lushr (i64 (-8)) (i32 1)).toInt = 9223372036854775804
#guard (lushr (i64 8) (i32 1)).toInt = 4
#guard (lushr (i64 0) (i32 0)).toInt = 0

-- i2b, i2s, i2c, i2l, l2i (JVMS §6.5 i2b, l2i, ...).
#guard (i2b (i32 127)).toInt = 127
#guard (i2b (i32 128)).toInt = -128
#guard (i2b (i32 255)).toInt = -1
#guard (i2b (i32 256)).toInt = 0
#guard (i2b (i32 (-128))).toInt = -128
#guard (i2b (i32 (-129))).toInt = 127
#guard (i2b (i32 (-2147483648))).toInt = 0
#guard (i2b (i32 2147483647)).toInt = -1
#guard (i2b (i32 0x1234567F)).toInt = 127
#guard (i2s (i32 32767)).toInt = 32767
#guard (i2s (i32 32768)).toInt = -32768
#guard (i2s (i32 65535)).toInt = -1
#guard (i2s (i32 65536)).toInt = 0
#guard (i2s (i32 (-32769))).toInt = 32767
#guard (i2c (i32 (-1))).toInt = 65535
#guard (i2c (i32 65536)).toInt = 0
#guard (i2c (i32 32768)).toInt = 32768
#guard (i2c (i32 (-2147483648))).toInt = 0
#guard (i2l (i32 (-1))).toInt = -1
#guard (i2l (i32 (-2147483648))).toInt = -2147483648
#guard (i2l (i32 2147483647)).toInt = 2147483647
#guard (l2i (i64 4294967296)).toInt = 0
#guard (l2i (i64 8589934591)).toInt = -1                     -- 0x1_FFFF_FFFF
#guard (l2i (i64 2147483648)).toInt = -2147483648
#guard (l2i (i64 (-2147483649))).toInt = 2147483647
#guard (l2i (i64 9223372036854775807)).toInt = -1
#guard (l2i (i64 (-9223372036854775808))).toInt = 0
#guard (l2i (i64 (-1))).toInt = -1

-- idiv, irem, ldiv, lrem (JVMS §6.5 idiv: rounds toward 0; MIN / -1 = MIN, no exception;
-- divisor 0 throws ArithmeticException).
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
#guard idiv (i32 1) (i32 0) = .arith
#guard idiv (i32 (-1)) (i32 0) = .arith
#guard idiv (i32 (-2147483648)) (i32 0) = .arith
#guard idiv (i32 0) (i32 0) = .arith
#guard irem (i32 7) (i32 2) = .ok (i32 1)
#guard irem (i32 (-7)) (i32 2) = .ok (i32 (-1))               -- sign of the dividend
#guard irem (i32 7) (i32 (-2)) = .ok (i32 1)
#guard irem (i32 (-7)) (i32 (-2)) = .ok (i32 (-1))
#guard irem (i32 (-2147483648)) (i32 (-1)) = .ok (i32 0)
#guard irem (i32 5) (i32 0) = .arith
#guard ldiv (i64 (-9223372036854775808)) (i64 (-1)) = .ok (i64 (-9223372036854775808))
#guard ldiv (i64 (-7)) (i64 2) = .ok (i64 (-3))
#guard ldiv (i64 7) (i64 (-2)) = .ok (i64 (-3))
#guard ldiv (i64 (-1)) (i64 9223372036854775807) = .ok (i64 0)
#guard ldiv (i64 (-9223372036854775808)) (i64 2) = .ok (i64 (-4611686018427387904))
#guard ldiv (i64 1) (i64 0) = .arith
#guard lrem (i64 (-9223372036854775808)) (i64 (-1)) = .ok (i64 0)
#guard lrem (i64 (-7)) (i64 2) = .ok (i64 (-1))
#guard lrem (i64 7) (i64 (-2)) = .ok (i64 1)
#guard lrem (i64 1) (i64 0) = .arith

-- lcmp: signed.
#guard (lcmp (i64 1) (i64 2)).toInt = -1
#guard (lcmp (i64 2) (i64 2)).toInt = 0
#guard (lcmp (i64 3) (i64 2)).toInt = 1
#guard (lcmp (i64 (-1)) (i64 1)).toInt = -1                   -- unsigned `<` would say 1
#guard (lcmp (i64 (-9223372036854775808)) (i64 9223372036854775807)).toInt = -1
#guard (lcmp (i64 9223372036854775807) (i64 (-9223372036854775808))).toInt = 1

-- Wrap-around of the sibling operations.
#guard (imul (i32 65536) (i32 65536)).toInt = 0
#guard (imul (i32 (-2147483648)) (i32 (-1))).toInt = -2147483648
#guard (ineg (i32 (-2147483648))).toInt = -2147483648
#guard (isub (i32 (-2147483648)) (i32 1)).toInt = 2147483647
#guard (lneg (i64 (-9223372036854775808))).toInt = -9223372036854775808
#guard (lmul (i64 4294967296) (i64 4294967296)).toInt = 0
#guard (lsub (i64 (-9223372036854775808)) (i64 1)).toInt = 9223372036854775807

/-! ## 3. The JDK oracle

The operand lists are the ones in the Java program (`docs/notes/lean-bitvec.md`). A row is
`(a, b, result)` where `result` is `some w` (the signed result as a 64-bit word) or `none` for
`ArithmeticException`. The exception is out of band: no 64-bit word stands for it, because every
word is a result some operation can produce (`lmul 4294967297 1099511627776` is `2^40`). -/

def INTS : List Int :=
  [0, 1, -1, 2, -2, 3, -3, 7, -7, 10, -10, 31, 32, 33, 127, 128, -128, -129, 255, 256,
   32767, 32768, -32768, -32769, 65535, 65536, 2147483647, 2147483646, -2147483648, -2147483647,
   1431655765, -1431655766, 305419896, -559038737]

def LONGS : List Int :=
  [0, 1, -1, 2, -2, 3, -3, 7, -7, 10, -10, 127, -128, 255, 65535,
   2147483647, 2147483648, -2147483648, -2147483649, 4294967295, 4294967296, -4294967296,
   9223372036854775807, 9223372036854775806, -9223372036854775808, -9223372036854775807,
   6148914691236517205, -6148914691236517206, 1311768467463790320, -2401053088876216593]

def SHIFTS : List Int :=
  [0, 1, 2, 5, 31, 32, 33, 63, 64, 65, -1, -2, -31, -32, -33, -64,
   -2147483648, 2147483647, 127, 128, 255, 256]

abbrev Word := BitVec 64
/-- The outcome of one row: `none` is `ArithmeticException`, out of band. -/
abbrev Outcome := Option Word
abbrev Row := Int × Option Int × Outcome

def Res.word {w : Nat} : Res (BitVec w) → Outcome
  | .ok v => some (v.signExtend 64)
  | .arith => none

def grid {α β : Type} {w : Nat} (as bs : List Int) (mkA : Int → α) (mkB : Int → β)
    (f : α → β → Res (BitVec w)) : List Row :=
  as.flatMap fun a => bs.map fun b => (a, some b, (f (mkA a) (mkB b)).word)

def grid1 {α : Type} {w : Nat} (as : List Int) (mkA : Int → α) (f : α → Res (BitVec w)) :
    List Row :=
  as.map fun a => (a, none, (f (mkA a)).word)

def ops : List (String × List Row) :=
  let ii (f : JInt → JInt → Res JInt) := grid INTS INTS i32 i32 f
  let is (f : JInt → JInt → JInt) := grid INTS SHIFTS i32 i32 fun a s => Res.ok (f a s)
  let ll {w} (f : JLong → JLong → Res (BitVec w)) := grid LONGS LONGS i64 i64 f
  let ls (f : JLong → JInt → JLong) := grid LONGS SHIFTS i64 i32 fun a s => Res.ok (f a s)
  [ ("iadd", ii fun a b => .ok (iadd a b)),
    ("isub", ii fun a b => .ok (isub a b)),
    ("imul", ii fun a b => .ok (imul a b)),
    ("idiv", ii idiv),
    ("irem", ii irem),
    ("ishl", is ishl),
    ("ishr", is ishr),
    ("iushr", is iushr),
    ("ineg", grid1 INTS i32 fun a => Res.ok (ineg a)),
    ("i2l", grid1 INTS i32 fun a => Res.ok (i2l a)),
    ("i2b", grid1 INTS i32 fun a => Res.ok (i2b a)),
    ("i2s", grid1 INTS i32 fun a => Res.ok (i2s a)),
    ("i2c", grid1 INTS i32 fun a => Res.ok (i2c a)),
    ("ladd", ll fun a b => .ok (ladd a b)),
    ("lsub", ll fun a b => .ok (lsub a b)),
    ("lmul", ll fun a b => .ok (lmul a b)),
    ("ldiv", ll ldiv),
    ("lrem", ll lrem),
    ("lshl", ls lshl),
    ("lshr", ls lshr),
    ("lushr", ls lushr),
    ("lneg", grid1 LONGS i64 fun a => Res.ok (lneg a)),
    ("l2i", grid1 LONGS i64 fun a => Res.ok (l2i a)),
    ("lcmp", ll fun a b => .ok (lcmp a b)) ]

/-- One FNV-1a-style step over an outcome. A tag word comes first, `0` for a result and `1` for
`ArithmeticException`; only a result is followed by its word. The encoding is prefix-free, so a
result word never stands for the exception. -/
def foldOutcome (h : Word) : Outcome → Word
  | some w => (((h ^^^ 0#64) * 0x100000001b3#64) ^^^ w) * 0x100000001b3#64
  | none => (h ^^^ 1#64) * 0x100000001b3#64

/-- Fold over the outcomes, in row order. -/
def checksum (rows : List Row) : Word :=
  rows.foldl (fun h row => foldOutcome h row.2.2) 0xcbf29ce484222325#64

/-- From the JDK oracle (`# checksum <op> <hex>` lines), same operation order and fold (`foldOutcome`). -/
def expected : List (String × Word) :=
  [ ("iadd", 0xa5b15c0f2121c455#64), ("isub", 0x1762edbe3082fe45#64),
    ("imul", 0x1c44120183d588ed#64), ("idiv", 0xb7ee0494cbe9002e#64),
    ("irem", 0x46552dbc87bcab05#64), ("ishl", 0x19a6a769151544a5#64),
    ("ishr", 0x595a23e502b63e5b#64), ("iushr", 0x632f5bc6bf3e7761#64),
    ("ineg", 0x43ad09544a730825#64), ("i2l", 0xe995f275f6e61ff5#64),
    ("i2b", 0x604272f51a8758f5#64), ("i2s", 0xa032ce9d311e1ff5#64),
    ("i2c", 0x511437a9d8c41ff5#64), ("ladd", 0x53d3aceaf4827d91#64),
    ("lsub", 0x61100427528e7559#64), ("lmul", 0xbd7302e16fdf225d#64),
    ("ldiv", 0x78baaa46d20e3dc4#64), ("lrem", 0x353b2245ecf951a7#64),
    ("lshl", 0x6790d5c9ca17de7d#64), ("lshr", 0xc60b4a5adc51ac38#64),
    ("lushr", 0x82fbc8c3fb243fde#64), ("lneg", 0xef21a2347df5be53#64),
    ("l2i", 0xae1b4b631769e873#64), ("lcmp", 0x58c51299d22b0e43#64) ]

/-- The operations whose checksum differs from the JDK's. If a `#guard` below fails, `#eval` this
to see which, and diff the output of `main` against the oracle's to see the row. -/
def mismatching : List String :=
  ops.filterMap fun (name, rows) =>
    if (expected.find? (·.1 == name)).map (·.2) == some (checksum rows) then none else some name

#guard ops.map (·.1) = expected.map (·.1)
#guard (ops.map fun p => p.2.length).sum = 15634
#guard mismatching = []

/-! ## 4. Properties the JVMS states, proved -/

/-- JVMS §6.5 `lushr`, Notes: "If value1 is positive and s is value2 & 0x3f, the result is the
same as that of value1 >> s". -/
theorem lushr_nonneg (a : JLong) (s : JInt) (h : a.msb = false) : lushr a s = lshr a s := by
  unfold lushr lshr
  bv_decide

/-- JVMS §6.5 `lushr`, Notes: "if value1 is negative, the result is equal to the value of the
expression (value1 >> s) + (2L << ~s)". -/
theorem lushr_neg (a : JLong) (s : JInt) (h : a.msb = true) :
    lushr a s = ladd (lshr a s) (lshl 2#64 (~~~s)) := by
  unfold lushr lshr ladd lshl
  bv_decide

/-- JVMS §6.5 `ishl`, Notes: "the shift distance actually used is always in the range 0 to 31,
as if value2 were subjected to a bitwise logical AND with the mask value 0x1f". -/
theorem ishl_count_mod (a s : JInt) : ishl a (s + 32#32) = ishl a s := by
  unfold ishl
  bv_decide

/-- JLS §5.1.3: the narrowing conversion to `byte` keeps the low 8 bits and sign-extends;
the classic identity `(byte) x == (x << 24) >> 24`, with Java's shifts. -/
theorem i2b_eq_shifts (a : JInt) : i2b a = ishr (ishl a 24#32) 24#32 := by
  unfold i2b ishr ishl
  bv_decide

/-- `l2i` then `i2l` recovers the sign extension of the low 32 bits. -/
theorem i2l_l2i (a : JLong) : i2l (l2i a) = (a <<< 32).sshiftRight 32 := by
  unfold i2l l2i
  bv_decide

/-- JVMS §6.5 `idiv`: the one overflow case; `x / -1` is `-x` (so `MIN / -1 = MIN`), no exception. -/
theorem idiv_neg_one (a : JInt) : idiv a (-1#32) = .ok (-a) := by
  simp only [idiv]
  split
  · next h => exact absurd h (by decide)
  · congr 1
    bv_decide

/-! Division does not need the solver. The core proves `BitVec.toInt_sdiv` and
`BitVec.toInt_srem`, which state the JVMS rule (round toward zero; the wrapped `MIN / -1`) in
terms of `Int.tdiv` and `Int.tmod`. The multiplicative relation `a = q * b + r` is out of reach of
`bv_decide` (it times out at 16 bits; see `docs/notes/lean-bitvec.md`) but follows from them. -/

/-- JVMS §6.5 `idiv`, as a statement about integers: for a nonzero divisor the result is the
quotient rounded toward zero, wrapped to 32 bits (which is the `MIN / -1 = MIN` case). -/
theorem idiv_spec (a b : JInt) (h : b ≠ 0#32) :
    ∃ q, idiv a b = .ok q ∧ q.toInt = (a.toInt.tdiv b.toInt).bmod (2 ^ 32) :=
  ⟨a.sdiv b, by simp [idiv, h], BitVec.toInt_sdiv a b⟩

/-- JVMS §6.5 `irem`: the remainder has the sign of the dividend (`Int.tmod`). -/
theorem irem_spec (a b : JInt) (h : b ≠ 0#32) :
    ∃ r, irem a b = .ok r ∧ r.toInt = a.toInt.tmod b.toInt :=
  ⟨a.srem b, by simp [irem, h], BitVec.toInt_srem a b⟩

/-- The identity JVMS §6.5 `irem` states: "(a/b)*b + (a%b) is equal to a", also for `MIN / -1`.
Proved for every width from the core lemmas about `Int.tdiv` and `Int.tmod`. Through `bv_decide`
it is 8 bits at most: it times out at 16. -/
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
  ⟨a.sdiv b, a.srem b, by simp [idiv, h], by simp [irem, h], sdiv_mul_add_srem a b⟩

theorem ldiv_lrem_euclid (a b : JLong) (h : b ≠ 0#64) :
    ∃ q r, ldiv a b = .ok q ∧ lrem a b = .ok r ∧ q * b + r = a :=
  ⟨a.sdiv b, a.srem b, by simp [ldiv, h], by simp [lrem, h], sdiv_mul_add_srem a b⟩

theorem idiv_zero (a : JInt) : idiv a 0#32 = .arith := by simp [idiv]
theorem irem_zero (a : JInt) : irem a 0#32 = .arith := by simp [irem]

/-- The one overflow case of `idiv`, by evaluation. -/
theorem idiv_min_neg_one : idiv 0x80000000#32 (-1#32) = .ok 0x80000000#32 := by decide

#print axioms lushr_nonneg
#print axioms lushr_neg
#print axioms ishl_count_mod
#print axioms i2b_eq_shifts
#print axioms i2l_l2i
#print axioms idiv_neg_one
#print axioms idiv_spec
#print axioms idiv_irem_euclid
#print axioms ldiv_lrem_euclid
#print axioms irem_spec
#print axioms idiv_zero
#print axioms idiv_min_neg_one

/-! Executable-side axioms: the definitions must not depend on anything beyond Lean's core
axioms, because `AchatesExec` is definitions only (D7). -/
#print axioms iadd
#print axioms ishr
#print axioms lushr
#print axioms i2b
#print axioms idiv
#print axioms irem
#print axioms lcmp
#print axioms mismatching

/-! ## 5. The grid, printed in the oracle's format -/

def hex16 (w : Word) : String :=
  let s := String.ofList (Nat.toDigits 16 w.toNat)
  "".pushn '0' (16 - s.length) ++ s

def renderRow (name : String) (row : Row) : String :=
  let (a, b, r) := row
  let res := match r with
    | some w => toString w.toInt
    | none => "ArithmeticException"
  s!"{name} {a} {(b.map toString).getD "_"} {res}"

-- The exception is not a word: `2^40` (which `lmul` can produce) prints as a number, the
-- exception as `ArithmeticException`, and the two fold differently into the checksum.
#guard (lmul (i64 4294967297) (i64 1099511627776)) = 1#64 <<< 40
#guard renderRow "lmul" (4294967297, some 1099511627776,
    (Res.ok (lmul (i64 4294967297) (i64 1099511627776))).word) = "lmul 4294967297 1099511627776 1099511627776"
#guard renderRow "idiv" (7, some 0, (idiv (i32 7) (i32 0)).word) = "idiv 7 0 ArithmeticException"
#guard foldOutcome 0#64 (some (1#64 <<< 40)) ≠ foldOutcome 0#64 none

def printGrid : IO Unit := do
  for (name, rows) in ops do
    for row in rows do
      IO.println (renderRow name row)
    IO.println s!"# checksum {name} 0x{hex16 (checksum rows)}"

end D1

def main : IO Unit := D1.printGrid
