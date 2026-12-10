import AchatesExec

/-!
# `AchatesExec` against the JDK, on a grid of edge values

Every M1 operation is applied to a grid of operand values (34 ints, 30 longs and 22 shift counts,
with each operation's operands, `MIN`, `MAX` and their neighbours, and a zero divisor: 20,800 rows
in all), and the outcomes are folded, in row order, into one checksum per operation. The expected
checksums are the ones the JDK produced for the same grid: `RuntimeOracle` in
`docs/notes/runtime-check.md` runs the operations as bytecode instructions on JDK 21.0.12.1
(with the JIT and with `-Xint`, identical) and prints a `# checksum <op>` line for each. So a
definition that disagrees with the JVM on any one of the rows fails this file.

The grid is the one of `Spikes/D1.lean` (M0-T4, decision D1); the checksums of the operations that
both files have are equal to D1's. The six bitwise operations are new.

**`ArithmeticException` is out of band.** A row's outcome is a word, `arith`, or `other`, never a
word standing for the exception: every 64-bit word is a result some operation can produce
(`lmul 4294967297 1099511627776` is `2^40`). The fold gives each of the three a tag of its own
(`0` then the word, `1` alone, `2` alone), so it is prefix-free. `other` (another exception, or
divergence) is not in the JDK's output, so a definition that threw the wrong class fails here.

This is a regression check that runs offline in `lake build AchatesProof`. The check that runs
the JVM is conformance (M1-T5b), which also draws random operands.
-/

namespace AchatesProof.JdkGrid

open Java

abbrev Word := BitVec 64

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

/-- The outcome of one row. An int result is sign-extended to a word, as the oracle's `long`. -/
inductive Out where
  | word (w : Word)
  | arith
  | other
  deriving DecidableEq

def Out.ofResult {w : Nat} : JResult (BitVec w) → Out
  | .ok v => .word (v.signExtend 64)
  | .throw e => if e = JExn.arithmeticException then .arith else .other
  | .div => .other

def i32 (n : Int) : JInt := BitVec.ofInt 32 n
def i64 (n : Int) : JLong := BitVec.ofInt 64 n

def grid2 {α β : Type} {w : Nat} (as bs : List Int) (mkA : Int → α) (mkB : Int → β)
    (f : α → β → JResult (BitVec w)) : List Out :=
  as.flatMap fun a => bs.map fun b => Out.ofResult (f (mkA a) (mkB b))

def grid1 {α : Type} {w : Nat} (as : List Int) (mkA : Int → α) (f : α → JResult (BitVec w)) :
    List Out :=
  as.map fun a => Out.ofResult (f (mkA a))

/-- The operations, in the order of the oracle's output. A total operation is lifted with `.ok`. -/
def ops : List (String × List Out) :=
  let ii {w} (f : JInt → JInt → JResult (BitVec w)) := grid2 INTS INTS i32 i32 f
  let is (f : JInt → JInt → JInt) := grid2 INTS SHIFTS i32 i32 fun a s => JResult.ok (f a s)
  let ll {w} (f : JLong → JLong → JResult (BitVec w)) := grid2 LONGS LONGS i64 i64 f
  let ls (f : JLong → JInt → JLong) := grid2 LONGS SHIFTS i64 i32 fun a s => JResult.ok (f a s)
  [ ("iadd", ii fun a b => .ok (iadd a b)),
    ("isub", ii fun a b => .ok (isub a b)),
    ("imul", ii fun a b => .ok (imul a b)),
    ("idiv", ii idiv),
    ("irem", ii irem),
    ("ishl", is ishl),
    ("ishr", is ishr),
    ("iushr", is iushr),
    ("ineg", grid1 INTS i32 fun a => .ok (ineg a)),
    ("i2l", grid1 INTS i32 fun a => .ok (i2l a)),
    ("ladd", ll fun a b => .ok (ladd a b)),
    ("lsub", ll fun a b => .ok (lsub a b)),
    ("lmul", ll fun a b => .ok (lmul a b)),
    ("ldiv", ll ldiv),
    ("lrem", ll lrem),
    ("lshl", ls lshl),
    ("lshr", ls lshr),
    ("lushr", ls lushr),
    ("lneg", grid1 LONGS i64 fun a => .ok (lneg a)),
    ("l2i", grid1 LONGS i64 fun a => .ok (l2i a)),
    ("iand", ii fun a b => .ok (iand a b)),
    ("ior", ii fun a b => .ok (ior a b)),
    ("ixor", ii fun a b => .ok (ixor a b)),
    ("land", ll fun a b => .ok (land a b)),
    ("lor", ll fun a b => .ok (lor a b)),
    ("lxor", ll fun a b => .ok (lxor a b)) ]

/-- The FNV-1a-style step of the oracle: `h = (h ^ x) * 0x100000001b3` per word `x`. -/
def P : Word := 0x100000001b3#64

def foldOut (h : Word) : Out → Word
  | .word w => (((h ^^^ 0#64) * P) ^^^ w) * P
  | .arith => (h ^^^ 1#64) * P
  | .other => (h ^^^ 2#64) * P

def checksum (rows : List Out) : Word :=
  rows.foldl foldOut 0xcbf29ce484222325#64

/-- From the JDK oracle (`# checksum <op> <hex>` lines of `RuntimeOracle`), in the same order. -/
def expected : List (String × Word) :=
  [ ("iadd", 0xa5b15c0f2121c455#64), ("isub", 0x1762edbe3082fe45#64),
    ("imul", 0x1c44120183d588ed#64), ("idiv", 0xb7ee0494cbe9002e#64),
    ("irem", 0x46552dbc87bcab05#64), ("ishl", 0x19a6a769151544a5#64),
    ("ishr", 0x595a23e502b63e5b#64), ("iushr", 0x632f5bc6bf3e7761#64),
    ("ineg", 0x43ad09544a730825#64), ("i2l", 0xe995f275f6e61ff5#64),
    ("ladd", 0x53d3aceaf4827d91#64), ("lsub", 0x61100427528e7559#64),
    ("lmul", 0xbd7302e16fdf225d#64), ("ldiv", 0x78baaa46d20e3dc4#64),
    ("lrem", 0x353b2245ecf951a7#64), ("lshl", 0x6790d5c9ca17de7d#64),
    ("lshr", 0xc60b4a5adc51ac38#64), ("lushr", 0x82fbc8c3fb243fde#64),
    ("lneg", 0xef21a2347df5be53#64), ("l2i", 0xae1b4b631769e873#64),
    ("iand", 0x18a84fd171fa7e2d#64), ("ior", 0xd6b22af7ef0bd31d#64),
    ("ixor", 0x11be68413c8528f5#64), ("land", 0x1f45b2cecb3159ab#64),
    ("lor", 0x8453753803cac5bb#64), ("lxor", 0xe4e2c307c0c6f435#64) ]

/-- The operations whose checksum differs from the JDK's. If a `#guard` below fails, `#eval` this to
see which. -/
def mismatching : List String :=
  ops.filterMap fun (name, rows) =>
    if (expected.find? (·.1 == name)).map (·.2) == some (checksum rows) then none else some name

#guard ops.map (·.1) = expected.map (·.1)
#guard (ops.map fun p => p.2.length).sum = 20800
#guard mismatching = []

-- The exception is not a word: `2^40` (which `lmul` can produce) and the exception fold apart.
#guard lmul (i64 4294967297) (i64 1099511627776) = 1#64 <<< 40
#guard Out.ofResult (ldiv (i64 1) (i64 0)) = .arith
#guard Out.ofResult (lmul (i64 4294967297) (i64 1099511627776) |> JResult.ok) = .word (1#64 <<< 40)
#guard foldOut 0#64 (.word (1#64 <<< 40)) ≠ foldOut 0#64 .arith
#guard foldOut 0#64 .other ≠ foldOut 0#64 .arith
-- Another exception class is not `arith`.
#guard Out.ofResult (JResult.throw JExn.nullPointerException : JResult JInt) = .other
#guard Out.ofResult (JResult.div : JResult JInt) = .other

end AchatesProof.JdkGrid
