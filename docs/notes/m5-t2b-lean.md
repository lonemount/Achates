# M5-T2b: Lean counts, lists and sealing

Builder-trusted, 2026-10-09; Lean `leanprover/lean4:v4.34.1`.

Read the [Lean definitions reference](https://lean-lang.org/doc/reference/latest/Definitions/Definitions/):
definitions participate in kernel reduction; opaque constants do not. An opaque
right-hand side supplies compiled code but is hidden from kernel reduction.
The existing `Java.Sealed` holder with its equality proof and compiler theorem is
therefore reused for each JDK model, with no new sealing mechanism.

Read the pinned source `Init/Data/BitVec/Basic.lean` (624–665, 878–906):
rotateLeft/Right reduce a natural count modulo the bit width; clz checks bits from
high to low, including the zero case; ctz is clz of the reversed word; cpop counts
all width bits. Thus the fixed 32/64-bit operations supply the JDK counts directly;
Long count results narrow to 32 bits, which preserves their range 0–64.
The unsigned reading of a 32-bit distance has the same residue modulo 32 or 64
as its signed reading because 2^32 is divisible by both. No large-count shifts
or arithmetic right shift enter the rotations.

Read pinned `Init/Data/List/Basic.lean`, `Lemmas.lean`, and `TakeDrop.lean`:
take has length min(count, length), drop has length length − count, replicate
has its stated length, and append adds lengths. Those equations prove the bounds
of arraycopy's splice and copyOf's prefix/padding at construction. They are proof
terms inside definitions, not executable-path specification theorems. Existing
core list substitutions supply compiled list operations; no separate fast path
is introduced.

Read pinned `Lean/Compiler/CSimpAttr.lean` (60–66): a compiler substitution theorem
has no arguments and equates two constants. The existing `sealed def` macro
provides exactly this theorem for each `.real` model. `SealedEquations` now gathers
both Java and Jdk holders and puts equations in AchatesProof only.

`AchatesProof.Sealed` checks every direct definition in Java and each Jdk class
namespace, its four companions, its holder projection, its theorem dependencies
and its compiler-table entry. Every opaque constant in AchatesExec is still
checked; Jdk holders are permitted without permitting other opaque declarations.
The pinned count is 116 = 87 Java operations + 29 JDK models. The seventh kernel
probe is overlapping primitive System.arraycopy with bounds checks: its public
application cannot reduce to the result; its real definition can. The existing
six probes and global-assumption checks remain.

Two negative probes copied the scanner to `/tmp/M5-T2b-SealedPlain.lean` and
`/tmp/M5-T2b-SealedSuffix.lean`, inserting `namespace Jdk.ScanProbe` with
`def plain (x : JInt) : JInt := x` or `def plain_def ...` before its checks.
`env -C lean lake env lean <probe>` exits 1 for each with six diagnostics:
missing holder, real definition, equation, compiler theorem, holder projection,
and compiler replacement. The scan no longer excludes names ending `_def`:
equation theorems are already excluded by their constant kind; a plain definition
with that suffix must satisfy the same sealing checks as every other definition.
