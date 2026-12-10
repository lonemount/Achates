status: approved

# Review request: M2-T1d — the lifter's block form (`frontend/lift`)

**Author:** builder-trusted, 2026-10-01. **Diff range:** `main...M2-T1d`. The branch starts from M2-T1a (spec, approved in `docs/reviews/M2-T1a.md`) and M2-T1b, which are not on `main` yet, so the range holds their commits too; this task's own commits are `git log --no-merges e0fde93..M2-T1d` (`e0fde93` is the approved head of M2-T1a; `git diff e0fde93...M2-T1d -- frontend/lift docs/ir-spec.md docs/decisions.md docs/notes/lift.md` is what to read). `main` was merged into the branch twice (`f1d048d`, `39b408e`; the one conflict, item A6 of `docs/ir-spec.md` section 12, was resolved to `main`'s text and the branch's A7, A8 and section 13).

## What changed

| File | Content |
|---|---|
| `frontend/lift/src/main/java/achates/lift/BlockForm.java` | **New.** The block form of `docs/ir-spec.md` 13.1 as records: `Lifted`, `Refused`, `Block(number, at, line, statements, terminator)`, `Exit`, `Goto`, `Branch`, `Switch` with `groups()` and `arms()`. |
| `…/Flow.java` | **New.** Successors of an instruction; `reachable`. |
| `…/Translator.java` | `liftBlocks`: leaders (L14), the entry block (L7), the entry stack as `load s_i` from the verifier's frame (L15), `if<cond>`, `if_icmp<cond>` (L16), `goto` (L17), `tableswitch`, `lookupswitch` (L18), `lcmp`, the flush (L15); a local read before its lowest-offset store is created at its first need. The M1 path (`lift`, `run`) is the same code with `body` renamed `out`. |
| `…/Refusal.java` | `Subset.M1` (unchanged reasons) and `Subset.BLOCKS` (adds the branch instructions; step 2 follows the jumps; the stack-entry reason of step 3). |
| `…/Lifter.java` | `liftBlocks`; `lift` shares `prepare` with it and is unchanged in behaviour. |
| `frontend/lift/src/test/**` | 70 new tests in seven classes, `BlockInterp`, `BlockCheck`, `BlockLift`, `Listing` (a test-only assembler of the `.asm` listings), `Asm` with frames and a version. |
| `frontend/lift/build.gradle.kts` | The test task reads `tests/fixtures/review/M2-T1a` too (`inputs.files`, not `inputs.dir`). |
| `docs/ir-spec.md` | Wording only, from the M2-T1a review's "for the next edit": 2.5, L19, 3.3, 13.6, section 7. |
| `docs/decisions.md`, `docs/notes/lift.md`, `STATUS.md` | Decision "M2-T1d"; the notes, with what was inspected and what is not covered. |

No change to `frontend/{ir,emit,cli,fixture}` main code, to `lean/**`, to any fixture, golden or `docs/promise/**`.

## Spec sections implemented

`docs/ir-spec.md` L14 to L18, 13.1 (the block form), 2.5 (names), section 7 (steps 1 to 3); PLAN §3.1, §3.3, §6.1, §6.3; JVMS §4.10.1 and §6.5 for `if<cond>`, `if_icmp<cond>`, `lcmp`, `goto`, `goto_w`, `tableswitch`, `lookupswitch` and `wide`.

## The reviewer's question (`plan/M2-tasks.md`, M2-T1d)

**Which operand values or stack shapes at a join make the lifter's blocks compute something other than the bytecode?** The stack shapes of the M2-T1a review are all in the tests (`StackJoin`, `Joins`, `Loops2`, `SharedExit`, `EcjLoop` are matched statement for statement), and the random programs go for more.

## Where to push

1. **L15's flush** (`Translator.flush`): an entry that reads `s_i` is stored before `s_i` is assigned; so are the operands of the terminator. Tried: `swap` before a branch and before a switch, a `long` under an `int`, an entry that is `load s_j`, a block that is a header and a join, three entries where one reads two variables the flush assigns, entries below a `return`. The flush now finds the entries that read a variable by an index built at its start (instead of a scan for every position); look at `readers` and at the re-test `stack.get(j).reads.contains(name)`.
2. **The creation order of stack variables and locals** (2.5, changed in this task): a local is created at its first need, which can be a load that comes before every store in the text; a stack variable at the start of the first block whose entry stack has it, or at the flush that first assigns it. The first sentence is the review's own; **the second is a choice between two readings of "a block that reads it"**: please check which one `Relift2` has, and whether a source variable called `s0` (`NamesAndLinesTest.aStackVariableTakesTheNextFreeNameWhenASourceVariableHasIt`) comes out the same.
3. **`Lifter.lift` is unchanged**: the claim to attack is that the same bytes, refusals and failures come out for every input. The old sources and the new `Lifter.lift` agree on 4,474 methods (below); `Refusal.reasons(cn, mn, code)` keeps its signature and subset.
4. **Step 2 and jump targets**: the scan reads jump targets before the verifier (`Flow.successors`). A jump into the middle of an instruction is a `LiftFailure`, not a refusal; a method that falls off its end reaches the verifier, which rejects it.
5. **`BlockForm.Switch`**: `keys` holds every key in ascending order; `groups()` is 13.1's grouping; the translator checks that keys ascend and do not repeat (HotSpot already does: `VerifyError: Bad lookupswitch instruction`).
6. **Offsets and lines** the structurer will read: `Block.at`, `Block.line` (the first instruction), `Branch.line`, `Switch.line`, the flush's `line` (the last instruction of the block, L15).

## Evidence

- **`./gradlew :frontend:lift:test`**: 175 tests, about 16 s (the new classes about 2.5 s). `RandomBranchTest` in the deep tier: 20,000 programs, 16.7 s, no mismatch.
- **The lifter against documents written before it** (`ExpectedDocumentsTest`): 110 methods of the 8 `m2-…` examples and the 14 documents of M2-T1a; calls (29 methods) wait for M2-T1e.
- **Against the JVM**: 74 `javac` methods with branches (15,219 runs), 21 switch methods, 25 assembled shapes, 150 random programs; the block form passes `BlockCheck` (types, depth, V-DIV-1, V-USE-2).
- **Mutants**: 42 edits of the new code, 41 caught by the new tests, one equivalent; three were not caught at first and have a test each.
- **`Lifter.lift` unchanged**: old (parent commit, other package) against new on 4,474 methods, same bytes. `achates fixtures golden`: 119 documents and 595 Lean modules equal, none changed.
- **`make t0`** passes on every commit of this branch (before the merge of main, `bd8ae52`, with `tests/fixtures/review/M2-T1a/` moved out of the working tree for the hook run; since M2-T12 the set is a waiting fixture and stays in).
- **`make gate`**: green on the merge of main (`bd8ae52`): every step ok, 583.4 s at load 7 to 9 on 4 cores (`STATUS.md`, the M2-T1d line). Before that merge the branch was red at two steps outside this task, both since resolved on `main`: `review fixtures: M2-T1c` lacked `case lcmp` in the reviewer's `Drive.java` (applied in `51f69ae`, M2-T1a step 6), and `diff --profile quick` counted the `milestone: M2` parts of `tests/fixtures/review/M2-T1a` as "not modeled" (M2-T12: they wait under `STATUS.md` "Waiting fixtures" until M2-T2c, M2-T3b and M2-T3c). `bash tests/fixtures/review/M2-T1a/run.sh` against this branch alone: 42.6 s, `0 failed`.

## Not covered

- ECJ and `kotlinc` output (M2-T2b), calls (M2-T1e), methods near the 64 KB limit, the structurer (M2-T2a: the block form is checked against structured documents, not structured).
- **Resolved by M2-T12 (decision "M2-replan"), not by this task:** the `milestone: M2` parts of `tests/fixtures/review/M2-T1a` and of the review's `tests/fixtures/review/M2-T1d` are waiting fixtures (`STATUS.md`, "Waiting fixtures") until M2-T2c, M2-T3b and M2-T3c; `fixtures lint` prints them as `waiting`, `diff` does not count them. `ExpectedDocumentsTest` still skips when the M2-T1a directory is absent.
- **Fixtures wanted from the test writer** (none written here): a Java source with a local called `s0` or `t1` under a ternary (the name clash), an ECJ-compiled loop with a local read before its first store and a LocalVariableTable (the debug name), a `tableswitch` with `low = Integer.MIN_VALUE` in Java source.

---

# Review: M2-T1d, round 1 (reviewer, 2026-10-01)

**Status: approved.** Read: this request; `docs/ir-spec.md` 2.5, section 6 (L1 to L20), section 7, 13.1 and 13.2; PLAN §3.1, §3.3, §6.1, §6.3; JVMS §4.10.1 and §6.5 for the branches, `lcmp`, `goto_w`, the switches and `wide`; `plan/M2-tasks.md` M2-T1d; then `git diff e0fde93...M2-T1d -- frontend/lift docs/ir-spec.md docs/decisions.md docs/notes/lift.md` (`BlockForm`, `Flow`, `Translator.liftBlocks`, `Refusal.Subset`, `Lifter.liftBlocks`) and `git diff main...M2-T1d --stat` for the tree. No golden changed, no fixture of `tests/fixtures/{java,kotlin,public}` or `conformance/` is touched, `docs/promise/**` is not touched, and the three documents of the diff add no `assumes` word. The wording changes of `docs/ir-spec.md` (2.5, L12's A6 text from `main`, L19, 3.3, 13.6, section 7) say what the M2-T1a review asked for and change no byte of a document.

## The property

For every method that `Lifter.liftBlocks` lifts, running its blocks as 13.1 says (the entry stack as `load s_i`, the statements in order, the flush, the terminator) gives the JVM's outcome on every input: the same value or the same exception, the same arm at every branch and switch, no stack variable or local read before a path assigned it. The names (2.5), the order of the locals, the offsets and the lines (L10) are those of the text, so the same class file gives the same block form whoever implements the text. `Lifter.lift` is unchanged for every input.

## What was filed: `tests/fixtures/review/M2-T1d/` (`run.sh` in the gate, about 40 s; `README.md` has the table)

The judge is independent of the builder's tests: `tools/Blocks.java` reaches the trusted code only through `Lifter.liftBlocks` and `BlockForm`, prints the block form as text (names, locals in creation order, statements with lines, terminators with arms and lines, block offsets and lines), prints the block form of the M2-T1a review's second lifter Relift2 in the same text (taken before its structurer threads the jumps) and compares method by method, runs the trusted blocks under an interpreter written for this review against the JVM on edge inputs (the header's bounds apply), and checks numbering, arms, returns, names, depth and `Switch.groups()` on their own. `tools/Gen.java` generates verified random programs with values held on the operand stack across joins, loop headers (do-while and while shapes, with breaks), switch arms (dense and sparse, keys at `MIN` and `MAX`, keys to the default, shared arms, fall-through, arms that return), branches whose arm returns, `lcmp`, longs under ints, every `dup` form, `swap`, divisions, `iinc` and `goto` chains, with no dead code and a counter that ends every loop.

Fixtures (every method `ACCEPT`, `milestone: M2`; `expected/<Name>.blocks.txt` checked by hand against the rules, `expected/<Name>.ir.json` what the structurer must give for them, Relift2's reading):

| File | Pins |
|---|---|
| `NameOrder.asm` | Question 2 of the request: the two readings of 2.5 differ when one position holds a long and an int in different blocks and the flushes come in the other order than the entries. By the walk (M2-T1d's wording) the long is `s0` and the int `s0_1` (`flushOrder`); with two positions the locals list is `s0:J s0_1:I s1:J` (`twoPositions`). **Relift2 takes the same reading** (it creates a stack variable at the entry or at the flush, whichever its walk meets first), so the question's two readings never differed between the two implementations; the fixture pins the choice. |
| `IincBeforeStore.asm` | A local met first by an `iinc` round which a jump goes (`f`: `l1`, the companion of M2-T1a's `LoadBeforeStore`), and a slot used as a long then as an int with the int local created at a load before its store, named `l1_1` (`reusedSlot`). |
| `FlushReaders.asm` | Question 1: an entry that reads two stack variables the flush assigns is stored once and the re-test at the second variable finds `load t` (`twoRead`, `[s0+s1, s0, s1, s0+s1]` after `dup2 iadd dup_x2`, entered in two orders); both operands of `if_icmplt` reading `s0` are stored left first (`cmpBothRead`); a selector reading `s0` (`selectorReads`). |
| `Switches2.asm` | Question 5: a long under a `tableswitch` whose low is `Integer.MIN_VALUE`, a high of `Integer.MAX_VALUE`, a `lookupswitch` with no pair, a key to the default's block between keys to one arm, and a branch to the next instruction with a value held (both arms the next block). |
| `LongThenInt.asm` | One position with two types in one method (`s0:J`, `s0_1:I`), assigned by a jumping arm and a falling arm. |
| `WideSlots.asm` | `wide istore`, `wide iinc` (16-bit increment), `wide iload`, `wide lstore`, `wide lload` with a branch. |
| `Edges.asm` | L13 with L15: a depth-64 operand of `ifeq` with the same tree below (the L13 store first, then the flush's depth-64 assign); a depth-64 entry under a dup'd `s0` read by the left operand (stores bottom to top, then the operand, then `s0`); a branch whose taken arm is itself with a value held; `goto 0` with no return (one block). |
| `Names.java` | Question 2's second half and question 6: source variables `s0`, `s0_1`, `t1` give the stack variable `s0_2` and the temporary `t1_1`; a long through a stack variable; nested ternaries on their own lines (each flush has the line of its arm's last instruction, each branch the line of its comparison); a boolean from a chain of comparisons; a `boolean` parameter assigned in a loop. |

`run.sh` also runs the 14 fixtures of M2-T1a and the eight `m2-` examples through both lifters and the JVM (calls skipped: M2-T1e), 1,500 random programs at class version 52 and 500 at version 49, the `goto_w` check (ASM writes `ifeq FAR` as `ifne SKIP; goto_w FAR`: the blocks start at 0, 5, 10, 40010, 40017 and 40018, by arithmetic), and four planted errors (a dropped flush store, swapped arms, a key to the wrong arm, a wrong line), each refused.

## What I tried that did not break it

- **The flush (question 1).** Every shape of the request and the ones above; 30,000 random programs at version 52 (2.94 million instructions, 586,508 blocks) and 10,000 at version 49: the trusted block form and Relift2's are the same text on every one, the blocks agree with the JVM on 60 inputs each (2.4 million runs), none refused, two lifts of one class equal. The readers index: an entry stored at a lower position is a `load t` at the re-test and is not stored twice; the operands are stored after the entries and left before right.
- **Names (question 2).** Both implementations create a stack variable at the first entry or the first flush of the walk; `NameOrder` is the case where the readings differ and both give `s0:J s0_1:I`. A source variable `s0` gives `s0_2` when `s0_1` is also a source name (`Names.stackName`); `t1` taken gives `t1_1`. A local met at a load or an `iinc` before its lowest-offset store is named from that store (`IincBeforeStore`, `LoadBeforeStore`); a slot at two types is two locals.
- **`Lifter.lift` unchanged (question 3).** Not re-measured here beyond the sets that run in the gate (M1-T2, M1-S1, M2-S1, M2-T1a: their goldens and judges are unchanged); the diff of `run()`, `signature()` and `step()` is a rename of `body` to `out`, and `variable()` reaches its new branch (`firstStore`) only for a load or an `iinc` before a store, which no straight-line method that verifies has.
- **Step 2 and jump targets (question 4).** `Refusals.asm` (dead code after a `goto`, after a switch's arms, not reported when step 1 found something) gives the same reasons as Relift2; a jump into the middle of an instruction cannot be assembled by either assembler (ASM resolves labels), so the `LiftFailure` path was read, not run.
- **Switches (question 5).** Keys at `MIN` and `MAX`, no pairs, keys to the default, shared arms; `groups()` checked on every switch of every program: by target, the default's keys left out, keys and groups ascending, arms the groups' targets then the default.
- **Offsets and lines (question 6).** `Block.at` past 32767 after a `goto_w`; `Block.line`, `Branch.line`, `Switch.line` and the flush's line equal Relift2's on every javac fixture (M2-T1a's seven, `Names.java`, the examples).
- **Also.** `Z` parameters with the entry block before a loop header at offset 0 (`EcjLoop.zHeader`), a `Z` return through `toBool` in several blocks, `lcmp` under branches, a `long` held across a switch, every `dup` form before a branch, `wide` forms, class version 49 without frames.

## Notes, no rejection

- **Relift2** (the M2-T1a review's tool, the reviewer's path) had two gaps found here: it did not lift an `iinc` before the first store of its slot (fixed in this round, mirrors its load path; `tests/fixtures/review/M2-T1a/run.sh` still passes), and it computes offsets from ASM's tree, so a `goto_w` counts as three bytes and every offset after it is two short (left as is; the `goto_w` check uses arithmetic). Neither is a finding against the branch: the trusted `Code` walk reads the real bytes.
- **Waiting fixtures:** this set adds 23 `ACCEPT` methods at `milestone: M2` that no tool models until M2-T2c and M2-T3b; `tests/fixtures/review/M2-T1d/` has its line under `STATUS.md` "Waiting fixtures" (architect, M2-T12), so `achates diff` leaves them out until then. The headers say what the fixtures are.
- **For M2-T2a's review:** `expected/*.ir.json` here are Relift2's documents for these block forms; `Blocks print` gives the block form of any `.asm` or `.java` for a structurer review to start from.

## Round 1 over the merge of main (reviewer, 2026-10-02)

The builder merged `main` into the branch (`bd8ae52`: M2-T12 and M2-T1a are on `main`; `docs/ir-spec.md` is `main`'s with this task's five wordings; no change to `frontend/lift` beyond the merge). The approval above was re-applied from `build/m2t1d-review.patch` (`git apply --3way --index`): `tests/fixtures/review/M2-T1d/` and the `Relift2.java` change are as staged in round 1, byte for byte; only this file and `STATUS.md` were re-worded (the gate bullets above, which described the red gate before M2-T12). `make gate` on the result: every step ok, 403.3 s (`review fixtures: M2-T1d` 148.6 s inside the parallel gate, `M2-T1a` 120.8 s, `diff --profile quick` 41.7 s, `coverage M2: ok`). **Status: approved** stands.
