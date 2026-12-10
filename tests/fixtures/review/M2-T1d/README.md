# Reviewer fixtures for M2-T1d (the lifter's block form, `frontend/lift`)

Filed by the reviewer on 2026-10-01 against branch `M2-T1d` (range `e0fde93...M2-T1d`: `BlockForm`, `Flow`, `Translator.liftBlocks`,
`Refusal.Subset.BLOCKS`, `Lifter.liftBlocks`). Verdict in `docs/reviews/M2-T1d.md`.

**Property.** For every method that `Lifter.liftBlocks` lifts, running its blocks as 13.1 says (the entry stack as loads
of `s_i`, the statements in order, the flush, the terminator) gives the JVM's outcome on every input: the same value or the
same exception, the same arm taken at every branch and switch, and no stack variable or local read before a path assigned
it; and the names (2.5), the order of the locals, the offsets and the lines (L10) are those of the text, so that the same
class file gives the same block form whoever implements the text. `Lifter.lift` is unchanged (the builder's claim; the
M1 and M2-T1a review sets, which run in the gate, judge it).

**Run.** `tests/fixtures/review/M2-T1d/run.sh [--deep] [<repo root>]` (the gate runs it without `--deep`, `make deep` with it;
"In the gate and in the deep tier" below). Needs `java`, `javac` (the
pinned JDK 21), Gradle (it builds `frontend/lift` and `frontend/ir`), the pinned ASM and Jackson jars in a Gradle
dependency cache, `bin/achates` (`validate-ir`), and the M2-T1a review's tools (`../M2-T1a/tools`: Relift2, Shapes, Spec2,
Judge), which are compiled with this set's.

| Tool | What it is |
|---|---|
| `tools/Blocks.java` | The driver. It reaches the trusted code only through `Lifter.liftBlocks` and `BlockForm` (nothing of the lifter's tests), prints the block form as text (names, locals in creation order, every statement with its line, every terminator with its arms and line, the offset and line of every block), prints Relift2's block form in the same text (taken before Relift2's structurer threads the jumps), compares the two method by method, runs the trusted blocks under an interpreter written for this review (13.1, section 4) against the JVM on edge inputs (the header's `bound`s apply; the model runs first, so an input it cannot finish is skipped), and checks numbering, arms, returns, names and depth on their own. Since M2-T1e it reads the statements of L19 (`call`, and `assign` of a call node), compares every method with Relift2's (7.1 and L19's linking applied over the run from the text: a method refused for `UNKNOWN_EXTERNAL` must be refused with the same reasons by both), and runs calls (3.3: arguments left to right, the callee's blocks in a state of its own, a `Z` result as 0 or 1, one fuel for the run). Modes: `asm`, `java`, `print`, `examples`, `random`, `wide`. |
| `tools/Gen.java` | Random verifiable methods in the subset of the block form, built so that values are held on the operand stack across joins, loop headers (do-while and while shapes, with a break), switch arms (dense and sparse keys, keys at `MIN` and `MAX`, keys to the default, shared arms, fall-through, arms that return), ternary-like branches with an arm that returns, `lcmp`, longs under ints, every `dup` form, `swap`, divisions, `iinc`, and `goto` chains. A counter slot that no random code stores to is decremented at every back edge, so every program ends; no dead code is written. |

What `run.sh` checks: (1) each fixture here lifts to `expected/<Name>.blocks.txt` byte for byte, Relift2's block form is the
same text, the blocks agree with the JVM, and the expected documents `expected/<Name>.ir.json` (what `achates extract` must
write once the structurer exists: Relift2's reading; IincBeforeStore's was written by hand first and Relift2 gives the same bytes) are reproduced by Relift2,
canonical, valid under Spec2 and `achates validate-ir`, and agree with the JVM under Spec2's interpreter; (2) the M2-T1a
review's fixtures (7 `.asm`, 7 `.java`) and the eight `m2-` examples of `docs/ir-spec.md` section 11 through the same
comparison (since M2-T1e the methods with calls too, lifted or refused: `Blocks` prints L19's statements, applies 7.1 and L19's
linking to Relift2's side as read from the text, bounds a call's arguments at 63 (L13) and runs calls in its interpreter, the
callees' blocks included, 3.3); (3) 1,500 random programs at class version 52 and 500 at
version 49 (no frames) through both lifters and the JVM (30,000 and 10,000 were run for the review: no difference, no
mismatch); (4) `goto_w` and a far conditional branch (ASM writes `ifeq FAR` as `ifne SKIP; goto_w FAR`): the block offsets
by arithmetic (Relift2 counts a `goto_w` as three bytes, a gap of that tool found here); (5) planted errors in copies of
the expected texts (a dropped store of the flush, swapped arms, a key to the wrong arm, a wrong line) are refused; (6) since
the M6-T4b reviewer step, the forms of M6 that `Blocks` prints, measures and keeps out of its M1/M2 interpreter, on hand-built
nodes (`tools/M6Forms.java`, no lifter writes them before the activation): a tag test prints `(test <class> <arg>)` with 3.2.4's
member order and has the depth 1 plus its operand's, a narrowing assign prints `narrow` after the value and before the line
(section 9's order of 3.3's member), both put a block form outside the M2 readings, and the interpreter names a test as M6's.

**In the gate and in the deep tier** (M2-R1, 2026-10-02: a set has 60 CPU-seconds in the gate, decision "M2-S2"; a check moves,
none is dropped). The gate runs every check above on fewer inputs: 100 inputs for each method against the JVM (`-Dinputs=100`;
400 for the blocks' interpreter and 300 for Judge's otherwise), 100,000 steps of Spec2's interpreter before an input counts as
diverging and is skipped (`-Dsteps`; 500,000 otherwise), 300 random programs at class version 52 and 100 at version 49 (1,500
and 500 otherwise, the same seeds), and the tools on a C1-only JVM with the serial collector (as the gate runs the CLI; a third to
a half less CPU on these short runs, and a third of the random programs' CPU). Every fixture, every M2-T1a fixture and example,
`goto_w` and every plant run in the gate. `run.sh --deep` runs every check at its full size with the JVM's defaults. Measured
alone from the root in the agent container (a quota of two cores), CPU as user + system seconds of the set's processes: before,
60.6 CPU s (39.3 s of wall at host load 8); the gate part now, 41.5 CPU s (33.7 s at load 14, host CPU pressure 60 to 80 %)
and 34.9 CPU s (22.0 s at load 4).

**Header.** Each `.asm` and `.java` file starts with the `// achates-fixture` marker and a `docs/fixture-format.md` header:
`source: promoted:review-M2-T1d`, `feature` equal to the file's stem, `compilers: assembler` or `javac`, `milestone: M2`,
`verdict: ACCEPT`, `evidence: diff+monitor`, and method parts with `bound`s for the loops. The files under `tools/` and
`expected/` carry no marker. `expected/<Name>.blocks.txt` is the reviewer's text of the trusted block form, checked by hand
against the rules; `expected/<Name>.ir.json` is the document the structurer must later give for it.

| File | What it pins |
|---|---|
| `NameOrder.asm` | 2.5 as M2-T1d worded it: a stack variable is created by the first block whose entry stack has its position and type, or by the flush that first assigns it, whichever the walk meets first. One position holds a long and an int in different blocks, and the flushes come in the other order than the entries: by the walk the long is `s0` and the int `s0_1` (`flushOrder`); with two positions the locals list is `s0:J s0_1:I s1:J` (`twoPositions`). Relift2 reads the text the same way. |
| `IincBeforeStore.asm` | 2.5: a local met first by an `iinc`, when a jump goes round its only store (`f`: `l1`, the companion of M2-T1a's `LoadBeforeStore`; Relift2 did not lift it until this review taught it the rule: a gap of that tool, now closed); a slot used as a long and then as an int, the int local created at a load before its store and named `l1_1` (`reusedSlot`, L1). |
| `FlushReaders.asm` | L15's flush and `Translator.flush`'s readers index (place 1 of the request): an entry that reads two stack variables the flush assigns is stored once, at the first, and the re-test at the second finds a `load t` (`twoRead`: `[s0+s1, s0, s1, s0+s1]` after `dup2 iadd dup_x2`, entered in two orders); both operands of an `if_icmplt` read `s0` while the flush assigns it (`cmpBothRead`: the left one stored first); a switch selector that reads `s0` (`selectorReads`). |
| `Switches2.asm` | L18, 13.1, L16: a long under the selector of a `tableswitch` whose low key is `Integer.MIN_VALUE` (`longUnder`); a high key of `Integer.MAX_VALUE` (`maxHigh`); a `lookupswitch` with no pair (`emptyLookup`: `keys` empty); a key whose target is the default's block between two keys to one arm (`keyToDefault`); a conditional branch to the next instruction with a value on the stack, both arms the next block (`sameArms`). |
| `LongThenInt.asm` | L15: one position with two types, `s0:J` at the branch and `s0_1:I` at the join, assigned by an arm that jumps and an arm that falls through. |
| `Edges.asm` | L13 with L15, L14: a depth-64 operand of an `ifeq` with the same tree below it (the L13 store `t1`, then the flush assigns the tree at depth 64, `deepOperand`); a depth-64 entry under a dup'd `s0` that the left operand reads (`t1`, `t2` stored before `s0`, `deepEntry`); a branch whose taken arm is its own block, entered with a value (`selfBranch`: it never ends at p0 = 0, so its bound is `1..100` since M2-T2c); a `goto` to itself at offset 0 with no return (`spin`: one block, `goto 0`; it ends on no input and has no parameter, so since M2-T2c it is no judged part of the header and the differential leaves it alone, while `Blocks.java` still checks its block form). `FlushReaders`' `cmpBothRead` got a bound the same day (its loop counts p0 down only above 2^30). |
| `WideSlots.asm` | Section 6 and 7: `wide istore`, `wide iinc` (a 16-bit increment), `wide iload`, `wide lstore`, `wide lload` (slots 300 to 302) in a method with a branch. |
| `Names.java` | 2.5, L10, L15 on `javac -g`: source variables called `s0`, `s0_1` and `t1`, so the stack variable is `s0_2` and L3's temporary `t1_1` (`stackName`); a long through a stack variable (`longTernary`); nested ternaries with the arms on their own lines: each flush has the line of its arm's last instruction, each `if` the line of its comparison (`nestedTernary`); a boolean from a chain of comparisons (`shortCircuit`); a `boolean` parameter assigned in a loop and read through its copy (`flips`). |

**Also run for the review, not in `run.sh`** (scratch under `build/review-M2-T1d/`, reproducible with `Blocks random`):
30,000 random programs at class version 52 (seed 3; 2.94 million instructions, 586,508 blocks) and 10,000 at version 49
(seed 4): every one verified, lifted, equal under both lifters, and in agreement with the JVM (60 inputs each); none
refused.

**M5-T2c reviewer step (2026-10-09).** tools/Blocks.java: 7.1 is `Blocks.satisfied` (a callee in M* and linked, or no record and E2 by `Blocks.e2`: an admitted scalar row through a Methodref); the block-form interpreter runs a linked row by `Spec2.jdkScalar`. Calls2's records under the M2-T1a run move with the text.

**M4-T2a reviewer step (2026-10-07).** `Blocks` compares Relift2's block form with the trusted one except for the methods of M4
(`m4Later`, by M2-T1a/tools/M4Scope: an instruction, a class type, a row or a widened L19 call of M4, a trusted form with such content,
and up the calls the callers refused for them alone), and two refusals agree when they differ only by an `UNKNOWN_EXTERNAL` of such a
callee (undecided here); the interpreter does not run a block form with a call that M4's L19 links (`m4Form`). `Calls2#useZ` and
the `m2-calls` example's `useFlag` are such methods (a `Z` argument in range, 3.2.3).

**Since M5-T1b's reviewer step (2026-10-09; `docs/reviews/M5-T1b.md`, "Reviewer step").** The IR has the place `static` since M5 (`docs/ir-spec.md` 3.1).
`Blocks.place` prints it with its whole triple (`static(class, name, descriptor)`), so its exhaustive switch compiles; no check of M1
to M3 reads it: the interpreter casts a load's place to a local and fails on one, and Relift2 refuses `getstatic`, so a block form that
holds one is compared with a refusal and fails. No lifted document holds one until M5-T1d, whose reviewer step brings the sets that pin
`UNSUPPORTED_INSN:getstatic` to the text. Every other check unchanged.
