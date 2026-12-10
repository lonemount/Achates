/-!
# Reviewer fixture for M0-T4 (D1 spike), Lean side

`check.sh` appends this file to `lean/Spikes/D1.lean` (minus the spike's `main`), so everything in
`namespace D1` is in scope. Section A holds values the reviewer worked out from JVMS SE 21 §6.5
(and JLS §5.1.3, §15.17–§15.19) by hand, before the JDK was run on them; each is a `#guard`, so a
wrong definition fails the file. A few are repeated as `example … := by decide`, which evaluates
in the kernel rather than the interpreter (the spike covered the interpreter and native code).
Section B prints the grid of `D1Edge.java` from the D1 definitions; `check.sh` compares it with the
JDK's output byte for byte. The operand lists must equal those in `D1Edge.java`.
`OracleWord.lean`, next to this file, pins the spike's oracle encoding separately.
-/

open D1
namespace D1Edge

/-! ## A. Values from the specification -/

-- Long shifts: only the low 6 bits of the *int* count are used (JVMS §6.5 lshl/lshr/lushr).
#guard (lshl (i64 9223372036854775807) (i32 (-65))).toInt = -9223372036854775808   -- -65 & 63 = 63
#guard (lshl (i64 (-9223372036854775808)) (i32 2147483584)).toInt = -9223372036854775808  -- 0x7FFFFFC0 & 63 = 0
#guard (lshl (i64 1) (i32 (-2147483583))).toInt = 2                                -- (MIN+65) & 63 = 1
#guard (lshr (i64 (-9223372036854775808)) (i32 62)).toInt = -2
#guard (lushr (i64 (-9223372036854775808)) (i32 62)).toInt = 2
#guard (lushr (i64 (-9223372036854775808)) (i32 (-66))).toInt = 2                  -- -66 & 63 = 62
#guard (lshr (i64 (-1)) (i32 (-66))).toInt = -1
#guard (lshl (i64 1) (i32 1000000007)).toInt = 128                                 -- 1000000007 & 63 = 7
#guard (lshl (i64 1) (i32 (-1000000007))).toInt = 144115188075855872              -- (-1000000007) & 63 = 57
#guard (lshl (i64 3037000500) (i32 1073741824)).toInt = 3037000500                 -- 2^30 & 63 = 0

-- Int shifts: low 5 bits of the count (JVMS §6.5 ishl/ishr/iushr).
#guard (ishl (i32 1) (i32 2147483616)).toInt = 1                                   -- 0x7FFFFFE0 & 31 = 0
#guard (ishl (i32 1) (i32 2147483615)).toInt = -2147483648                         -- 0x7FFFFFDF & 31 = 31
#guard (ishr (i32 (-2147483648)) (i32 (-33))).toInt = -1                           -- -33 & 31 = 31
#guard (iushr (i32 (-2147483648)) (i32 (-33))).toInt = 1
#guard (ishl (i32 1) (i32 1000000007)).toInt = 128                                 -- & 31 = 7
#guard (ishl (i32 1) (i32 (-1000000007))).toInt = 33554432                         -- & 31 = 25
#guard (ishr (i32 (-1073741825)) (i32 30)).toInt = -2                              -- 0xBFFFFFFF >> 30
#guard (iushr (i32 (-1073741825)) (i32 30)).toInt = 2

-- Narrowing (JVMS §6.5 i2b/i2s/i2c; JLS §5.1.3): low bits, then sign- or zero-extend.
#guard (i2c (i32 (-65537))).toInt = 65535
#guard (i2c (i32 (-65536))).toInt = 0
#guard (i2c (i32 (-32767))).toInt = 32769
#guard (i2c (i32 (-889275714))).toInt = 47806                                      -- 0xCAFEBABE → 0xBABE
#guard (i2b (i32 129)).toInt = -127
#guard (i2b (i32 (-255))).toInt = 1
#guard (i2b (i32 (-256))).toInt = 0
#guard (i2b (i32 (-257))).toInt = -1
#guard (i2b (i32 383)).toInt = 127                                                 -- 0x17F
#guard (i2b (i32 (-383))).toInt = -127                                             -- low byte 0x81
#guard (i2s (i32 32769)).toInt = -32767
#guard (i2s (i32 65537)).toInt = 1
#guard (i2s (i32 (-65535))).toInt = 1
#guard (i2s (i32 (-65537))).toInt = -1
#guard (i2s (i32 (-2147418113))).toInt = -1                                        -- 0x8000FFFF
#guard (i2c (i32 (-2147418113))).toInt = 65535
#guard (l2i (i64 (-9223372034707292161))).toInt = 2147483647                      -- 0x800000007FFFFFFF
#guard (l2i (i64 9223372034707292160)).toInt = -2147483648                        -- 0x7FFFFFFF80000000
#guard (l2i (i64 4294967297)).toInt = 1
#guard (l2i (i64 (-4294967297))).toInt = -1

-- Division and remainder (JVMS §6.5 idiv/irem/ldiv/lrem): toward zero; sign of the dividend.
#guard idiv (i32 (-2147483648)) (i32 3) = .ok (i32 (-715827882))
#guard irem (i32 (-2147483648)) (i32 3) = .ok (i32 (-2))
#guard irem (i32 (-2147483648)) (i32 (-3)) = .ok (i32 (-2))
#guard idiv (i32 2147483647) (i32 (-2147483648)) = .ok (i32 0)
#guard idiv (i32 (-2147483648)) (i32 2147483647) = .ok (i32 (-1))
#guard idiv (i32 (-2147483647)) (i32 (-2147483648)) = .ok (i32 0)
#guard idiv (i32 (-2147483648)) (i32 (-2147483647)) = .ok (i32 1)
#guard irem (i32 1) (i32 (-2147483648)) = .ok (i32 1)
#guard irem (i32 2147483647) (i32 (-2147483648)) = .ok (i32 2147483647)
#guard irem (i32 (-2147483648)) (i32 2147483647) = .ok (i32 (-1))
#guard idiv (i32 1000000007) (i32 (-1000)) = .ok (i32 (-1000000))
#guard irem (i32 1000000007) (i32 (-1000)) = .ok (i32 7)
#guard idiv (i32 (-1000000007)) (i32 1000) = .ok (i32 (-1000000))
#guard irem (i32 (-1000000007)) (i32 1000) = .ok (i32 (-7))
#guard ldiv (i64 (-9223372036854775808)) (i64 3) = .ok (i64 (-3074457345618258602))
#guard lrem (i64 (-9223372036854775808)) (i64 3) = .ok (i64 (-2))
#guard ldiv (i64 (-9223372036854775808)) (i64 4611686018427387904) = .ok (i64 (-2))
#guard lrem (i64 (-9223372036854775808)) (i64 4611686018427387904) = .ok (i64 0)
#guard ldiv (i64 4611686018427387904) (i64 (-9223372036854775808)) = .ok (i64 0)
#guard lrem (i64 (-4611686018427387904)) (i64 (-9223372036854775808)) = .ok (i64 (-4611686018427387904))
#guard ldiv (i64 (-9223372036854775808)) (i64 9223372036854775807) = .ok (i64 (-1))
#guard lrem (i64 (-9223372036854775808)) (i64 9223372036854775807) = .ok (i64 (-1))
#guard lrem (i64 9223372036854775807) (i64 (-9223372036854775808)) = .ok (i64 9223372036854775807)
#guard ldiv (i64 (-9223372036854775806)) (i64 (-9223372036854775808)) = .ok (i64 0)

-- Wrap-around at the square root of the range.
#guard (imul (i32 46341) (i32 46341)).toInt = -2147479015                          -- 46341² = 2^31 + 4633
#guard (imul (i32 46340) (i32 46340)).toInt = 2147395600
#guard (imul (i32 65537) (i32 65537)).toInt = 131073
#guard (lmul (i64 3037000500) (i64 3037000500)).toInt = -9223372036709301616
#guard (lmul (i64 3037000499) (i64 3037000499)).toInt = 9223372030926249001
#guard (ladd (i64 9223372036854775805) (i64 4)).toInt = -9223372036854775807

-- lcmp is signed; 2^40 is a value like any other (the spike's oracle uses it as the exception word).
#guard (lcmp (i64 1099511627776) (i64 1099511627776)).toInt = 0
#guard (lcmp (i64 1085102592571150095) (i64 (-1085102592571150096))).toInt = 1     -- 0x0F0F… > 0xF0F0…
#guard (lcmp (i64 (-9223372036854775806)) (i64 9223372036854775805)).toInt = -1

-- The same through the kernel (`decide`), not the interpreter.
example : lshl (i64 9223372036854775807) (i32 (-65)) = i64 (-9223372036854775808) := by decide
example : ishl (i32 1) (i32 (-1000000007)) = i32 33554432 := by decide
example : i2c (i32 (-65537)) = i32 65535 := by decide
example : i2b (i32 (-383)) = i32 (-127) := by decide
example : idiv (i32 (-2147483648)) (i32 3) = .ok (i32 (-715827882)) := by decide
example : lrem (i64 (-9223372036854775808)) (i64 3) = .ok (i64 (-2)) := by decide
example : lcmp (i64 1085102592571150095) (i64 (-1085102592571150096)) = i32 1 := by decide
example : imul (i32 46341) (i32 46341) = i32 (-2147479015) := by decide

/-! ## B. The grid of `D1Edge.java`, from the D1 definitions

Rendered here with the exception out of band, so the comparison tests the definitions only. -/

inductive Out where
  | val (w : Word)
  | exc

def out {w : Nat} : Res (BitVec w) → Out
  | .ok v => .val (v.signExtend 64)
  | .arith => .exc

def render (name : String) (a : Int) (b : Option Int) : Out → String
  | .val w => s!"{name} {a} {(b.map toString).getD "_"} {w.toInt}"
  | .exc => s!"{name} {a} {(b.map toString).getD "_"} ArithmeticException"

def grid2 {α β : Type} {w : Nat} (name : String) (as bs : List Int) (mkA : Int → α) (mkB : Int → β)
    (f : α → β → Res (BitVec w)) : List String :=
  as.flatMap fun a => bs.map fun b => render name a (some b) (out (f (mkA a) (mkB b)))

def grid1' {α : Type} {w : Nat} (name : String) (as : List Int) (mkA : Int → α)
    (f : α → Res (BitVec w)) : List String :=
  as.map fun a => render name a none (out (f (mkA a)))


-- Compositions, as `D1Edge.java` has them (javac inserts `l2i` before a shift with a long count).
def addB (a b : JInt) : JInt := i2b (iadd a b)
def mulC (a b : JInt) : JInt := i2c (imul a b)
def shrS (a s : JInt) : JInt := i2s (ishr a s)
def mulL2I (a b : JLong) : JInt := l2i (lmul a b)
def divBS (a b : JInt) : Res JInt := idiv (i2b a) (i2s b)
def i2lShl (a s : JInt) : JLong := lshl (i2l a) s
def l2iUshr (a : JLong) (s : JInt) : JInt := iushr (l2i a) s
def shlLL (a s : JLong) : JLong := lshl a (l2i s)
def shlIL (a : JInt) (s : JLong) : JInt := ishl a (l2i s)
def shlCmp (a : JLong) (s : JInt) : JInt := lcmp (lshl a s) a

#guard divBS (i32 129) (i32 65536) = .arith                                        -- (short) 65536 = 0
#guard divBS (i32 (-383)) (i32 (-65537)) = .ok (i32 127)                           -- -127 / -1
#guard (shlLL (i64 1) (i64 4294967297)).toInt = 2                                  -- (int) 2^32+1 = 1
#guard (shlIL (i32 1) (i64 (-4294967297))).toInt = -2147483648                     -- (int) = -1, & 31 = 31
#guard (shlCmp (i64 3037000500) (i32 1073741824)).toInt = 0

def INTS : List Int :=
  [4, -4, 5, -5, 6, -6, 9, -9, 11, -11, 13, 100, -100, 1000, -1000,
   129, -127, -255, -256, -257, 257, 383, -383, 32769, -32767, 65537, -65535, -65536, -65537,
   16711935, -16711936, 2147418112, -2147418113, 65408, -889275714,
   1073741824, -1073741824, 1073741823, -1073741825, 2147483629, -2147483629,
   1000000007, -1000000007, 46341, -46341, 46340]

def LONGS : List Int :=
  [4, -4, 5, -5, 6, -6, 9, -9, 100, -100,
   4294967297, -4294967297, 281474976710655, -281474976710656,
   4611686018427387904, -4611686018427387904, 4611686018427387905,
   1099511627776, -1099511627776, 1000000000000000003, -1000000000000000003,
   1085102592571150095, -1085102592571150096, 3037000499, 3037000500, -3037000500,
   9223372034707292160, -9223372034707292161, 9223372036854775805, -9223372036854775806]

def SHIFTS : List Int :=
  [3, 4, 6, 7, 8, 15, 16, 17, 24, 30, 34, 40, 48, 62, 66, 95, 96, 97, 126, 129, 191, 192, 1023, 1024,
   -3, -30, -63, -65, -66, -96, -128, -129, 65535, 65536,
   2147483584, 2147483616, 2147483615, -2147483647, -2147483583, 1000000007, -1000000007,
   1073741824, 1073741823]

def ops : List (List String) :=
  let ii (n : String) (f : JInt → JInt → Res JInt) := grid2 n INTS INTS i32 i32 f
  let is {w} (n : String) (f : JInt → JInt → BitVec w) := grid2 n INTS SHIFTS i32 i32 fun a s => Res.ok (f a s)
  let ll {w} (n : String) (f : JLong → JLong → Res (BitVec w)) := grid2 n LONGS LONGS i64 i64 f
  let ls {w} (n : String) (f : JLong → JInt → BitVec w) := grid2 n LONGS SHIFTS i64 i32 fun a s => Res.ok (f a s)
  let il (n : String) (f : JInt → JLong → JInt) := grid2 n INTS LONGS i32 i64 fun a b => Res.ok (f a b)
  [ (ii "iadd" fun a b => .ok (iadd a b)), (ii "isub" fun a b => .ok (isub a b)),
    (ii "imul" fun a b => .ok (imul a b)), (ii "idiv" idiv), (ii "irem" irem),
    (is "ishl" ishl), (is "ishr" ishr), (is "iushr" iushr),
    (grid1' "ineg" INTS i32 fun a => Res.ok (ineg a)), (grid1' "i2l" INTS i32 fun a => Res.ok (i2l a)),
    (grid1' "i2b" INTS i32 fun a => Res.ok (i2b a)), (grid1' "i2s" INTS i32 fun a => Res.ok (i2s a)),
    (grid1' "i2c" INTS i32 fun a => Res.ok (i2c a)),
    (ll "ladd" fun a b => .ok (ladd a b)), (ll "lsub" fun a b => .ok (lsub a b)),
    (ll "lmul" fun a b => .ok (lmul a b)), (ll "ldiv" ldiv), (ll "lrem" lrem),
    (ls "lshl" lshl), (ls "lshr" lshr), (ls "lushr" lushr),
    (grid1' "lneg" LONGS i64 fun a => Res.ok (lneg a)), (grid1' "l2i" LONGS i64 fun a => Res.ok (l2i a)),
    (ll "lcmp" fun a b => .ok (lcmp a b)),
    (ii "addB" fun a b => .ok (addB a b)), (ii "mulC" fun a b => .ok (mulC a b)), (is "shrS" shrS),
    (ll "mulL2I" fun a b => .ok (mulL2I a b)), (ii "divBS" divBS),
    (is "i2lShl" i2lShl), (ls "l2iUshr" l2iUshr),
    (ll "shlLL" fun a b => .ok (shlLL a b)), (il "shlIL" shlIL), (ls "shlCmp" shlCmp) ]

def printGrid : IO Unit := do
  for rows in ops do
    for row in rows do
      IO.println row

end D1Edge

def main : IO Unit := D1Edge.printGrid
