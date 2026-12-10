import AchatesExec
import AchatesProof.JdkGrid

/-!
# The comparisons of `AchatesExec` against the JDK, on the grid of `JdkGrid`

`AchatesProof/JdkGrid.lean` does this for the M1 operations, with the checksums of the JDK's own
instructions. Here are the M2 ones, on the same grid (34 ints, 30 longs) and with the same fold
(`JdkGrid.foldOut`, `JdkGrid.checksum`): 13 instructions, 8,040 rows.

| Instruction | Grid | Lean |
|---|---|---|
| `lcmp` | `LONGS × LONGS` | `lcmp a b` |
| `if_icmpeq` … `if_icmple` | `INTS × INTS` | `ofBool (icmp<cond> a b)` |
| `ifeq` … `ifle` | `INTS` | `ofBool (icmp<cond> a 0)` |

A branch has no value of its own, so the oracle runs it as a method: `iload; iload; if_icmp<cond> T;
iconst_0; ireturn; T: iconst_1; ireturn`, and the row is the 0 or 1 it returns. `ofBool` is that 0 or 1.
The expected checksums are the ones the JDK produced for the same grid, from a class assembled with the
JDK's own copy of ASM, so that each method is the instruction under test and no compiler chose how
the comparison is written (`CmpOracle` in `docs/notes/comparisons.md`; the JIT, `-Xint` and a C2
build warmed by 30,000 calls print byte-identical output). The checksum of `lcmp` equals the one that
`Long.compare` gave in D1 (`lean/Spikes/D1.lean`), which is the same instruction behind a library
method.

None of the instructions throws, so every row is a word. This is a regression check that runs offline
in `lake build AchatesProof`; the check that runs the JVM is conformance.
-/

namespace AchatesProof.JdkGridCmp

open Java AchatesProof.JdkGrid

/-- The instructions in the order of the oracle's output. -/
def cmpOps : List (String × List Out) :=
  let ll (f : JLong → JLong → JInt) := grid2 LONGS LONGS i64 i64 fun a b => JResult.ok (f a b)
  let ii (f : JInt → JInt → Bool) :=
    grid2 INTS INTS i32 i32 fun a b => JResult.ok (ofBool (f a b))
  let i0 (f : JInt → JInt → Bool) := grid1 INTS i32 fun a => JResult.ok (ofBool (f a 0#32))
  [ ("lcmp", ll lcmp),
    ("if_icmpeq", ii icmpeq), ("if_icmpne", ii icmpne), ("if_icmplt", ii icmplt),
    ("if_icmpge", ii icmpge), ("if_icmpgt", ii icmpgt), ("if_icmple", ii icmple),
    ("ifeq", i0 icmpeq), ("ifne", i0 icmpne), ("iflt", i0 icmplt),
    ("ifge", i0 icmpge), ("ifgt", i0 icmpgt), ("ifle", i0 icmple) ]

/-- From the JDK oracle (`# checksum <instruction> <hex>` lines of `CmpOracle`), in the same order. -/
def cmpExpected : List (String × Word) :=
  [ ("lcmp", 0x58c51299d22b0e43#64),
    ("if_icmpeq", 0x07b4bb71f9b5e31d#64), ("if_icmpne", 0x66aef8e03d71ff8d#64),
    ("if_icmplt", 0xf7bed7fb56c70ffa#64), ("if_icmpge", 0x3c0883d8880619da#64),
    ("if_icmpgt", 0xbe04e6ebda931562#64), ("if_icmple", 0xf82c3989d7864b62#64),
    ("ifeq", 0x1603a978afaadf4a#64), ("ifne", 0x9f40181b41c487c2#64),
    ("iflt", 0xc8cfffea38f58cf2#64), ("ifge", 0x5dd935500ad940da#64),
    ("ifgt", 0x9ffbe093c9c76765#64), ("ifle", 0x350515f99bab1b4d#64) ]

/-- The instructions whose checksum differs from the JDK's. If a `#guard` below fails, `#eval` this to
see which. -/
def cmpMismatching : List String :=
  cmpOps.filterMap fun (name, rows) =>
    if (cmpExpected.find? (·.1 == name)).map (·.2) == some (checksum rows) then none else some name

#guard cmpOps.map (·.1) = cmpExpected.map (·.1)
#guard (cmpOps.map fun p => p.2.length).sum = 8040
#guard cmpMismatching = []

-- The grid tells the signed comparison from the unsigned one: on `INTS × INTS` the two disagree on a
-- row, so a definition that used the core's `<` would not reproduce the JDK's checksum.
#guard (grid2 INTS INTS i32 i32 fun (a b : JInt) => JResult.ok (ofBool (decide (a < b)))) ≠
  (grid2 INTS INTS i32 i32 fun (a b : JInt) => JResult.ok (ofBool (icmplt a b)))
#guard checksum (grid2 INTS INTS i32 i32 fun (a b : JInt) => JResult.ok (ofBool (decide (a < b)))) ≠
  0xf7bed7fb56c70ffa#64

end AchatesProof.JdkGridCmp
