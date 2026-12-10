# Reviewer fixtures for M1-T2 (`frontend/lift`, the ASM lifter)

Filed by the reviewer on 2026-09-30 against branch `M1-T2`. Verdict in `docs/reviews/M1-T2.md`.

**Round 2 (reviewer, 2026-10-01).** Verdict in `docs/reviews/M1-T2.md`. Added against the round-2 diff (L13 in
`Translator`): five `javac` methods in `Deep.java` (`divBoth`, `negChain`, `tempName`, `tempTaken`, `tempTwo`) judged by the
model and their shapes, and seventeen assembled shapes in `tools/Drive.java` `asm` (`deepShapes`, `deepEdges`), each with its exact body
written out from the spec, the validator, the driver's depth count and the JVM (table below). `run.sh` now finds the
jars under the gate's private Gradle home (it searched `$GRADLE_USER_HOME` only, and that home holds no jars since
`scripts/gradle-env.sh`).

**Round 2, step 1 (reviewer, 2026-10-01).** After round 1 the spec changed (decision "IR expression depth" in
`docs/decisions.md`; `docs/ir-spec.md` 3.4, L13 and V-SYN-4 on main): every statement of a valid document is at most
64 deep, and the lifter keeps to that by storing a popped entry of depth 64 in a temporary, never by refusing. `Deep.java`
and `CopyBound.java` pinned shapes written before that rule (one `return` 500 and 1000 deep; copies of trees 128 and
129 deep), so their expectations, `tools/Drive.java`'s `deep` and `copybound` modes and this file were brought in line
with the amended spec before the round-2 implementation, as `plan/M1-tasks.md` ("M1-T2 round 2", step 1) says. This
follows the change of the spec, not a disagreement with the builder; the verdict stays `rejected (round 1)` until
round 2. The driver now judges both files against its own model of the rules on `javac`'s straight-line `int` code
(`Drive.Model`: L2, L3, L4, L10, L11, L13 and 2.5), against the depth of every statement (its own count, since the
validator of a branch may predate V-SYN-4), against the shape each method pins, and against the JVM.

**Property.** For every method the lifter gives a body, the outcome of the IR under `docs/ir-spec.md` section 4 is
the JVMS outcome of the bytecode for every argument tuple (booleans 0 or 1), with the checks in bytecode order; the
document is valid (section 10, so no statement deeper than 64, V-SYN-4) and canonical (section 9), and equal input
gives equal bytes; no method is refused or fails for its depth (3.4, L13); a method outside the subset gets the
reasons of section 7 and no body; anything the tool cannot answer faithfully is a `LiftFailure` that names the
method (L12), never a wrong document and never an exception of another kind.

**Run.** `tests/fixtures/review/M1-T2/run.sh [<repo root>]` (about 25 s; the gate runs it). Needs `java`, `javac`
(the pinned JDK 21) and Gradle (it builds `frontend/lift` and `frontend/ir` and takes the pinned ASM and Jackson jars
from a Gradle dependency cache: `$GRADLE_USER_HOME/caches`, `$GRADLE_RO_DEP_CACHE` (the gate's private home reads
its dependencies from there, `scripts/gradle-env.sh`), `$ACHATES_GRADLE_SHARED_HOME/caches` or `~/.gradle/caches`,
whichever holds them). `tools/Drive.java` is the reviewer's driver: it calls `achates.lift.Lifter` on classes
compiled in process by `javac -g --release 21` or assembled with ASM, and judges the result with its own reading of
the spec (an interpreter of section 4 compared with the JVM by reflection on the edge values of each parameter type,
a model of the rules on `javac`'s straight-line `int` code, the shapes L3 and L13 prescribe, expected documents byte
for byte). `achates extract` and `achates evidence` do not exist
yet (M1-T2b, M3); when they do, `expected/Shared.ir.json` is the byte-for-byte output `extract` must give for
`Shared.java` with the class's static methods as entries (the implicit entry of `docs/fixture-format.md` section 4).

**Header.** Each `.java` file starts with the `// achates-fixture` marker and a `docs/fixture-format.md` v2 header:
`source: promoted:review-M1-T2`, `feature` equal to the file's stem, `milestone: M1`, `compilers: javac`,
`verdict: ACCEPT`, `evidence: diff+monitor`. The files under `tools/` and `expected/` carry no marker.

| File | What it pins | On the branch |
|---|---|---|
| `Deep.java` (`sum500`, `sum1000`, `both64`, `divDeep`; round 2: `divBoth`, `negChain`, `tempName`, `tempTaken`, `tempTwo`) | 3.4 and L13 on `javac` output. A left-nested sum of n terms is n instruction pairs and 2 KB of bytecode for n = 1000; the JVM runs it; without a bound its IR would be one `return` n deep. Under L13 `sum<n>` is ⌊(n − 2) / 63⌋ temporaries (7 and 15), each a tree of depth exactly 64 (the policy stores the popped entries of depth 64 and nothing else, at the 64th `iadd` and then every 63rd), then one `return` at most 64 deep; inlining the temporaries gives back the sum of n loads. `both64`: both operands of the last `iadd` have depth 64, so both are stored, the left one first (`t1 := …; t2 := …; return t1 + t2`). `divDeep`: the divisor is the deep operand, so its store comes before L4's check, which tests the temporary (`t1 := …; check.divisor(t1); return a / t1`). Each method lifts, is valid, is at most 64 deep, equals the model, has its shape, and agrees with the JVM (n·x, wrapping; the division throws at b = 0). Round 2: `divBoth`, both operands of the division 64 deep (`t1 := …; t2 := …; check.divisor(t2); return t1 / t2`, the left first, the check on the stored divisor; 64·b wraps to 0 at b = 2²⁶ and the JVM throws); `negChain`, 70 unary minuses (`javac` emits 70 `ineg`: `t1 := ineg⁶³(x); return ineg⁷(t1)`); `tempName` and `tempTaken`, 2.5 step 3 between L13's temporaries and a source local named `t1`: whichever is assigned first takes `t1`, the other `t1_1`; `tempTwo`, a local named `t2` beside the temporary `t1`, no clash. | passes (round 2) |
| `CopyBound.java` (`at255`, `at256`, `at257`, `left129`) | L3's bound on copies, on `javac` output, under L13: `int z = y = e;` is `<e>; dup; istore y; istore z`, so `javac` does reach the bound. Since L13 keeps every entry at depth 64 or less, a left-nested chain no longer reaches it, so `e` is a balanced tree here (depth 8 or 9; L13 stores nothing). 255 and 256 nodes: `y := e; z := e` (copied); 257 nodes: `t1 := e; y := t1; z := t1`. Node count as L3 says (a `const` or `load` 1, others 1 plus operands; `at256` has an `ineg`). `left129`, the left-nested sum of 129 loads under the same statement: L13 stores `t1` at the 64th `iadd` and `t2` at the 127th, both of depth 64, and `dup` copies `(t2 + x) + x`, 5 nodes: L3 counts nodes and L13 counts levels, neither changes the other. The JVM agrees. | `at255`, `at256`, `at257` pass; **`left129` fails until round 2** (a tree 129 deep). |
| `Shared.java`, `expected/Shared.ir.json` | L1 and 2.5 on `javac`'s slot reuse: slot 3 holds `a` (int) and then `a` (long, over `b`'s slot 4): a second local `a_1` of type `J`, `b` kept; two `a`s of one type in one slot are one local; a `boolean` local (`Z` in the LocalVariableTable) is an `I` local assigned from the parameter's copy. Byte for byte; valid; the JVM agrees on the edge product. | passes |
| `tools/Drive.java` `asm`: `LineZero`, `LineZeroThen7` | L10: a LineNumberTable entry with line 0 gives no `line` for its instruction and those after it, until the next entry. | passes |
| `asm`: `BoolIinc` | L7: `iinc` on a `Z` parameter's slot targets the copy; `(Z)Z` returns `toBool` of it, as the JVM returns the low bit (`true` gives `false`). | passes |
| `asm`: `LongHalf` | L1: an `int` stored into the second slot of a `long` parameter is a new local; the pending load of the `long` is not touched (its IR local is never assigned). | passes |
| `asm`: `SwapIinc`, `DupX2Long`, `Dup2X2Longs`, `Dup2X1Mixed`, `PopDivision`, `Pop2Division`, `DupStoreDivisor` | L2, L3, L4, L9 on shapes `javac` never writes: `swap` then `iinc` of both slots; `dup_x2` form 2 and `dup2_x2` form 4 with stores into the slots the moved entries read; `dup2_x1` over a division whose divisor's slot is then stored; a dropped division keeps its check (one check each); a quotient copied by `dup` and stored into its own divisor's slot. The JVM is the judge, and the number of checks is counted. | passes |
| `asm`: refusals | Section 7 on assembled code: `wide iinc` is translatable and the offsets after it are the walk's (`UNSUPPORTED_INSN:ldc@6`, `FLOAT:ldc@9`); `synchronized` plus `monitorenter` on `aconst_null`; the last row alone (`UNSUPPORTED_INSN:iload@2` after the first `ireturn`); the last row not applied when another row fired. | passes |
| `asm`: `Determinism` | Entries in another order, one repeated: the same bytes. | passes |
| `asm`: `NoDebug` | 2.5 without a LocalVariableTable (`javac -g:none`): `p0`, `p1`, the copy `p1_1`, `l2`; no `line` anywhere. | passes |
| `asm` (round 2): `NegChainLimit`, `LnegChainLimit` | L13 to the class-file limit: `iload_0`, 65,533 `ineg` (or `lneg`), `ireturn`: 65,535 bytes of code. 1,040 temporaries (⌊(n − 1) / 63⌋), each 63 negations over the one before, then a return of 13 over `t1040`; the document is valid; the JVM agrees (−x). | passes |
| `asm` (round 2): `DupDeepDivide`, `DeepUnderSwap`, `DeepDupX1` | A depth-64 entry under the stack instructions: copied by `dup` and divided by itself (each copy stored when popped, the left first, the check on `t2`); moved under a load by `swap` (the right operand is the deep one after the move); copied under a load by `dup_x1` (the top copy stored at the `iadd`, the lower one at the `isub`). Exact bodies; the JVM agrees (the division throws at x = 0). | passes |
| `asm` (round 2): `TwoDeepBelowIinc`, `L3ResetsDepth` | L3 and L13 in one method: two depth-64 entries below an `iinc` of the slot they read are stored by L3 whole, bottom first (a statement of depth 64 is valid), and L13 then sees loads; an L3 store inside a chain resets the depth, so the next L13 store comes 63 negations later. | passes |
| `asm` (round 2): `ZReturnDeep64`, `ZReturnDeep63`, `ZParamDeepReturn` | L7 under L13: `(I)Z` over depth 64 stores and `toBool` takes the load; over depth 63 `toBool` is the 64th level and nothing is stored; a `Z` parameter's chain is built over the copy, which is first in `locals`. The JVM agrees (the low bit). | passes |
| `asm` (round 2): `LongStoreDeepWhole`, `L2iDeep`, `DivInsideConvChain` | Longs: a depth-64 long stored whole into a slot a pending load reads (L3 stores the load, the value is assigned as it is); `l2i` over a deep long gives a temporary of type `J` (L11); `l2i`/`i2l` alternating over a long division: the 62nd conversion stores an `int` of depth 64 and the division's check stays before that store (V-DIV-1). | passes |
| `asm` (round 2): `Balanced16384`, `DupDoubling` | Size is not bounded, only depth: a balanced sum of 2¹⁴ loads under one `return` (32,768 bytes of code, depth 15, 32,767 nodes) is lifted, written, validated and agrees with the JVM. L3's node bound alone: `iload`, then 20 times `dup; iadd` doubles the nodes at each step; a store before the `dup` at 511 nodes (steps 9 and 17), so `t1 := <511 nodes>; t2 := <511 nodes over t1>; return <31 nodes over t2>`, depth 9 at most. | passes |
| `asm` (round 2): `Depth63Divisor`, `DeepPopped`, `ConstLnegLdc`, `Dup2DeepLadd` | The boundary from below and the drops: a divisor of depth 63 is not stored (the check tests the tree, the node is depth 64); a depth-64 entry dropped by `pop` stores nothing; a constant under `ldc2_w` counts 1 and the 64th `lneg` stores; `dup2` of a depth-64 long then `ladd` gives two stores, left first. | passes |
| `asm`: `FrameTop` (deferred to M2) | A StackMapTable frame in straight-line code that says local 1 is `TOP` where the analysis says `int`, then `iload 1`. JVMS §4.10.1.6 makes the frame the state for the code after it, so HotSpot rejects the class (`VerifyError`, checked in the driver); the lifter lifts it (`l1 := p0; return l1`) because its cross-check reads `TOP` as "claims nothing" and ASM's `Analyzer` ignores frames. Printed as `deferred` until `STATUS.md` says M2 (the milestone that lifts methods with frames); from then on the lifter must fail or refuse. | deferred (would fail) |

## C2-S1-r (2026-12-09): tokens by the road

`FrameTop` is deferred while `STATUS.md`'s token is before `M2` on the road (`docs/fixture-format.md` 3.1): `run.sh` asks `../C2-S1-r/tools/road.sh` and passes `yes` or `no` to `Drive asm`, where `Drive` compared the number with 2. The two orders agree before `M2`, so nothing moved: the same 98 `ok` lines under `M12` and `M10`. A token off the road is refused.
