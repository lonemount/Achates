status: approved

Diff range `main...C2-T1zc`.

# C2-T1zc ownership boundary tests

Review step 1 of `## C2-T1zc`, the rule “Sizes within the envelope” and items 3 and 5 of decision “C2-T1zb”. [Task plan](../../plan/C2-tasks.md) · [Decisions](../decisions.md)

`FixpointBlockTest` checks acceptance at the last fitting size and refusal after adding one statement. The cycle checks that both members receive `FIXPOINT_BLOCK` and that the caller and marker report `UNKNOWN_EXTERNAL` for the refused callee. The body cases pin each kind’s exact counts. The internal loop and standalone definition also use smaller inputs. [Boundary inputs and counts](../notes/c2-t1zc.md)

`./gradlew :frontend:own:test` exited 0 in 11 seconds. All 499 module tests passed, including all eight `FixpointBlockTest` cases, with zero failures or skips. `make t0` passed after the prescribed cold Gradle recovery. The reviewer’s sets in step 2 precede `make gate` on lane T.

## Round 1 (reviewer, 2026-11-22, on `48593b318`; lane S1, cores 12 to 15, 16 GB)

**Verdict: rejected (round 1).** One finding on step 1, F1, with its repair as a patch that was run. Step 2, the sets, is done and green; its record is below.

### Part 1: `FixpointBlockTest` (`git diff main...48593b318 -- frontend/own/src/test`)

**The property** (decision "C2-T1zb", items 1 and 3; `plan/C2-tasks.md`, "C2-T1zc", step 1; `docs/ownership.md`, section 7, "Mutual-block bound"). Each input of `FixpointBlockTest` that was above the envelope is a shape within it at the face of the bound and one statement past it; each test still notices what it noticed before (a block at the face accepted, the next statement refusing every member and closing callers and marker records, each body kind's N, Q and P exact, each of the five measures in the judgement); and nothing else changes.

**F1. No test of `frontend/own` notices the J measure any more.** Section 7 judges J = nR with the four other measures. On `main` the rings of 118 and 119 methods put J at 0.85 of the bound, so `theLargestSimpleCycleFits…` and `markerWithItsOwnReason…` failed when J was miscounted. On the branch every block of the test class has J = 4 or 6 (2,048 or 3,072 of the 8,388,608), less than the margin one statement leaves, and no test reads `Block.j()`. Three plants in `FixpointCheck.java`, each run against `main`'s test class and the branch's:

| Plant | `main`'s tests | The branch's tests |
|---|---|---|
| `j()` returns R (the number of functions left out) | 2 fail | 8 pass |
| `j()` returns 0 | 2 fail | 8 pass |
| `Block.within()` passes 0 for J | 2 fail | 8 pass |

With either of the first two planted, the module's fast tests run outside Gradle give what they give with no plant: 501 of 502 pass (the one left needs Gradle's `ACHATES_CATCH_SOURCES` and fails with and without a plant). The same kind, searched over the whole change: 21 more plants (N, Q, P and A left out of the judgement or miscounted; J_MAX doubled; signature, pattern, step, `else` and bind counts; the refusal of the first member only; callers not closed; markers not given the closure reason; two-function blocks never refused; a lone definition judged) each fail at least one test of the branch, as on `main`. J is the only instance. (A 25th plant, every block of exactly three functions refused, fails no test on `main` or on the branch: no loss of the change.)

It is a finding within the envelope, not a size above it: a block of 32 functions of 4 references each, the envelope's own block, has J = 32 × 128 = 4,096, a quarter of the bound.

**Repair** (`tests/fixtures/review/C2-T1zc/repair/F1.patch`; `git apply` it, 42 lines added to `FixpointBlockTest.java`, nothing removed): one more test, `aCycleOfThirtyTwoMembersOfFourCallsReachesTheFaceByItsReferences`, and its helper `ring`. A cycle of 32 members, each calling the next four times, the first with 120 checked array reads and 18 increments: n = 32, R = 128, J = 4,096, N = 2,810, Q = 150,980, P = 584,870, A = 128, weighted sum 8,374,004 (accepted, 33 methods with the caller); with a 19th increment 8,392,017 (every member `FIXPOINT_BLOCK`, the caller `UNKNOWN_EXTERNAL`). 634 steps in the block, no division, three locals a function: within the envelope. It asserts n, R, J, N, Q and P exactly and both verdicts. Run as written: the 9 tests pass on the branch's checker; the three plants above each fail the new test (the third by the verdict alone); the set below is green with it (12 `PASS`: its eight other plants fail as before, and so do J_MAX doubled, two-function blocks never refused and a lone definition judged, run beside it). `docs/notes/c2-t1zc.md` takes one more row for it (the numbers above).

**Fixture filed:** `tests/fixtures/review/C2-T1zc/` (`run.sh`, `tools/Plants.java`, `tools/plants.tsv`, `repair/F1.patch`). One JVM: the branch's `FixpointBlockTest` on the install's checker (the control, at least 8 tests, none failing) and on eleven planted checkers, one file each, each in its own class loader; every plant must fail a test. On the branch: `C2-T1zc review: FAILED (9 PASS, 3 FAIL)` (the three J plants); in a root with the repair: `C2-T1zc review: ok (12 PASS)`. About 15 CPU seconds; no timed assertion; the same result in the deep tier's scratch copy (`review_scratch`).

**What I tried that did not break it.**
- The four rows of `docs/notes/c2-t1zc.md` recounted from section 7's form (512 J + 512 N + Q + 8 P + 64 A against 8,388,608) with a scratch probe that rebuilds each shape: every accepted and refused sum is the note's. The lone definition: s = 505, b = 421, N at least 2,100, so at least 8,403,025 if it were charged, as the note says; accepted, no block.
- The envelope, input by input: at most 507 steps a block, at most 56 divisor checks, two functions, N at most 2,126, three locals a function; the 64-term expression is one statement. The tests the entry leaves alone (`carryingLocals(126)`, the arithmetic test) are within.
- One past the face is one statement in every pair; each face has a margin under one statement's step.
- Nothing else changed: the diff is `FixpointBlockTest.java`, the note, the request and `STATUS.md`; no product code, constant, rule, reason code, golden or comparison.

**Observation (blocks nothing).** O1: `docs/ownership.md`, section 7, third paragraph, still says "module tests cover the four ends and one past". The ends along one measure are no longer test inputs (decision "C2-T1zb", item 3); the sentence is the architect's or C2-T1x's to bring to the decision, with the list of notes that round 2 of C2-T1w left to C2-T1x.

**Builder response (2026-11-22, `50df649b7`).** Applied F1's 32-function cycle and added an exact assertion for A. The accepted and refused variants differ by one increment, and omitting any of the five measures would make the refused variant fit. `./gradlew :frontend:own:test` passed all 500 tests in 14 seconds, including all nine `FixpointBlockTest` cases. `make t0` passed, and `tests/fixtures/review/C2-T1zc/run.sh .` reported `ok (12 PASS)`.

### Part 2: the sets of `docs/notes/c2-t1zb.md`, section 5

Each changed set's `run.sh` header and README name the instruction (the person to the operator, 2026-11-21 about 18:02 -0800; decision "C2-T1zb") and the purpose the set keeps, under "Sizes". No comparison, rule of a result, verdict of a kept input, timeout or budget changed. Every run below was in the foreground on the branch, one at a time (the lane's host at a 1-minute load of 5 to 16).

| Set | Route | What changed | `run.sh .` | `run.sh --deep .` |
|---|---|---|---|---|
| `C2-T1w` | T | part 2: seven kinds within the envelope for ten (`aloop` 136 / 137 and `mix` 223 / 224 kept; F3's loops `live138` 3 / 4, `live100` 7 / 8, `live64` 15 / 16; `pcycle`, 8 methods of 115 / 116 parameters; `jloop`, 119 / 120 loads with 31 joins, 32 functions); `Refuse.java` and `Blk.kt`: the blocks past the bound are F3's loop over 100 locals with 12 `if`/`else`, a cycle of 4 methods and a lone definition with 170 array loads (verdicts and reasons method for method as before); part 6: `Live100x31` for `Live100x42`; part 7: `lrem` 23 / 24, `jdivu` 24 / 25, `sw` 17 / 18, `tern` 28 / 29, `kwhen` 17 / 18 after a base of array loads, `vrot` 48 / 49 parameters in 32 methods; part 1 unchanged | `C2-T1w review set: all ok` (16 `PASS`, 30 s) | `C2-T1w review set: all ok` (58 `PASS`, 284 s; every accepted program built at the default count) |
| `M12-T4` | T | F3's bodies 800 statements for 1,200; F4's switch 800 cases for 1,700 | `M12-T4 review: 0 failure(s)` (41 s) | the set has no `--deep` part |
| `M12-T5a` | T | `--deep`: `fresh140`, `divs64`, `live140` for `fresh400`, `divs400`, `live150` | `M12-T5a: 0 failure(s)` (296 s) | `M12-T5a: 0 failure(s)` (313 s) |
| `M2-T2a` | T | the loop nest 66 loops (334 statements, two outlines, one inside the other) for 400 (2,000 statements) | `M2-T2a review fixtures: all ok` (15 s) | `M2-T2a review fixtures: all ok` (22 s) |
| `C2-T1s` | T (deep), B (gate) | `--deep`: the documents `k65536`, `k65537`, `s65536`, `s65537`, `e65537`, `l65537`, `o65536` and the package `q300` gone; part 2's cut (65,537 and 131,073 part names) and the documents of 65,536 and more methods, classes and fields stay | `C2-T1s review: ok` (13 `PASS`, 56 s) | `C2-T1s review: ok` (42 `PASS`, 1,263 s; about 30 minutes before) |
| `M3-R2` | B? | the two chains read as text 25 × 31 and 400 × 1 (about 800 statements) for 300 × 31 and 3,000 × 1; the chains of 32,768 and 65,536 outlines of 31 switches stay, each the smallest shape at its boundary (the depth round 1's walk overflowed at; the longest the ids and the nesting allow) | `M3-R2 review fixtures: all ok (13 checks)` (18 s) | `M3-R2 review fixtures: all ok (13 checks)` (189 s) |
| `M5-T2c` | B? | N10's `JsrCopy` and `JsrPlain` 2,000 `jsr` sites for 8,000 (an analysis of 2,000 was measured at 18.4 CPU s against under 1 s, so the comparisons separate it); `DeepDefaults` (5,400 and 3,000 levels) and `WideLocals` stay, the smallest shapes recorded to reach the JVM's stack and heap | `M5-T2c review: all ok (272 checks)` (32 s) | `M5-T2c review: all ok (275 checks)` (41 s; see below) |
| `M5-T2-f1` | B? | round 2's chain at 64, 128 and 140 locals for 64, 128 and 256 (the pinned line written from the tool's formula, then equal to the run); `Slots`, `DeepDefaults`, the element values and `Dims2f1`'s shapes stay, each about the thread, the heap or the reader's bound | `M5-T2-f1 review: 40 ok, 0 failed` (24 s) | `M5-T2-f1 review: 41 ok, 0 failed` (40 s) |

The route B sets (`C2-T1s`'s lists of 255 and 257, `M2-T1a`, `M2-T1d`, `C1-N1`, `C1-codecache-f1`, `M5-T1a`, `M5-T1c`, `M5-T1d-d3`, `M5-T2a`, `M5-T2d`, the fixture `java/spec/LocalsWide`) are as they were.

**`tools/gen_end.py` keeps its old kinds.** Branch `C2-T1n` reads `review/C2-T1w`'s `tools/gen_end.py qloop` (decision "C2-T1zb", item 2: the long loop at 737 and 738, `ncycle`'s 16 members), so the generator still writes the eight kinds that left `expected/ends.tsv`, byte for byte as on `main` (compared for the ten old kinds at sizes within the envelope); only the pinned sizes above the envelope went, and `run.sh` builds none of those kinds. This was put back after the `--deep` run in the table: the fourteen programs of `expected/ends.tsv` are byte for byte the ones that run built, and the gate's part was run again after it (`C2-T1w review set: all ok`, 16 `PASS`, 25 s).

**Checks that keep a size above the envelope, each said in its set:** `M3-R2`'s two long chains; `M5-T2c`'s `DeepDefaults`, `DeepDefaults3000` and `WideLocals`; `M5-T2-f1`'s frames, stack and heap shapes. `C2-T1w`, `M12-T4`, `M12-T5a`, `M2-T2a` and `C2-T1s` keep none.

**What a trimmed check no longer separates, said in its set.** `M12-T4`'s F3 at 800 statements holds the cost real code meets (1.21 / 2.34 s and 1.06 / 2.08 s against a limit of 3x + 2 s); by the recorded numbers round 1's defect (8 s against 1 s at 1,200 statements) would cost about 3.6 s there, under the limit. That defect was a cost above the envelope, a measurement under the size scope. `C2-T1s`'s two plants of a second-level list of part names went with `q300`; the writer's second level is part 2's.

**Runs that were not green at first, and why.**
- `M5-T2c`, `--deep`, first run: `M5-T2c review: FAILED (1 FAIL, 274 ok)`, the one `FAIL deep: F3: the build of generated code refuses a package with a JDK call (exit 1)`: `scripts/build-generated.sh` found no build output of the fixture `tests/fixtures/review/M2-T1a/Calls2.java` in this worktree (`run achates fixtures build`), which the deep tier builds before its sets. After `bin/achates fixtures build --out=build/fixtures tests/fixtures/review/M2-T1a/Calls2.java` the same run is the line in the table. Not the change's and not a product failure.
- `C2-T1s`, gate part, first run: two lines of part 4 failed for want of `AchatesProof.TvCheck.SelfTest`'s object file in this worktree (built in 11 s with `scripts/lake.sh … build AchatesProof.TvCheck.SelfTest`), and one for a pin of the removed `s65536` left in `expected/within.sha256` (removed). The run after both is the line in the table.

**For the gate on T.** `tests/fixtures/review/C2-T1zc/run.sh` fails until F1's repair is on the branch; every other set above is green. No set gained a timed assertion, so `TIMED_REVIEW_SETS` does not change.

**Round 2** checks the repair and what it touches: the patch as applied, the note's row, the module's tests, this set.

## Round 2 (reviewer, 2026-11-22, on `5737f6067`; lane S1, cores 12 to 15, 16 GB)

**Verdict: approved.** F1 is repaired; the repair touches nothing found sound in round 1; no new finding. The property is round 1's.

**F1, the repair (`50df649b7`).** `git diff 55adff2ff..5737f6067` is four files: `FixpointBlockTest.java` (43 lines added, none removed), `docs/notes/c2-t1zc.md`, this file and `STATUS.md`. The 43 lines are `repair/F1.patch` word for word and one line the builder added, `assertEquals(BigInteger.valueOf(128), block.a())`.

- *The added line is section 7's count.* A = Σ a_f × max(a_f, w_f); each of the 32 members has two parameters and one result component: 32 × 2 × 2 = 128.
- *The J plants.* The set on the branch: `C2-T1zc review: ok (12 PASS)`, 11 s; `jn`, `j0` and `jw0` each fail `aCycleOfThirtyTwoMembersOfFourCallsReachesTheFaceByItsReferences`; the eight other plants fail what they failed in round 1, and the new test beside it for seven of them.
- *More of the same kind, run once in a scratch copy of the set (not filed: each fails).* J = (n − 1)R, J = n², the judgement with R in J's place: each fails the new test. A = Σ a_f w_f fails the new test only; A = Σ a_f fails it and two others; A = Σ a_f² fails `aLoopWithMoreResultComponentsThanParametersChargesTheResultWidth`. The judgement without P fails five tests, the new one among them. So "omitting any of the five measures changes the verdict one increment past the face" holds by run (`jw0`, `n0`, `q0`, `aw0` of the set and the scratch plant for P) and by count: the refused block is 3,409 over; J carries 2,097,152, A 8,192, and N, Q and P more than that each.
- *The note's row and paragraph,* recounted: 512 × 4,096 + 512 × 2,810 + 150,980 + 8 × 584,870 + 64 × 128 = 8,374,004 (14,604 under the cutoff); 8,392,017 − 8,388,608 = 3,409; Q = 386² + 31 × 8² = 150,980, so 386 + 31 × 8 = 634 steps, the first member's 120 × 3 + 18 + 8. The first paragraph's "these cases" (under 520 statements a block) are the two-function cycle and the internal case it has just described; the ring's 634 steps are in its own paragraph. Within the envelope: 32 functions of 4 references, the largest method 145 statements, three locals, no division.
- *The module's tests.* `./gradlew -q :frontend:own:test` exit 0: 500 tests, 0 failures, 0 errors, 0 skipped, `FixpointBlockTest` 9. Gradle found the task up to date, so the result files are the builder's of 05:20 UTC on the same inputs; the nine tests ran again here in the set's own JVM (its control line).
- *Nothing else changed.* `git diff --name-only main...5737f6067` outside `tests/fixtures/review/`: `FixpointBlockTest.java`, the note, this file, `STATUS.md`. No product code, constant, rule, reason code, golden or comparison. `main` has moved by `Merge C2-T1zd` (plan and decisions only; nothing under `frontend/own`, `tests/fixtures/review` or `docs/ownership.md`).

**The set, changed in this round** (`tests/fixtures/review/C2-T1zc/`): the header of `run.sh` says the branch carries the repair since round 2, and the control of `tools/Plants.java` wants at least nine tests (eight before), so the ring test cannot leave without the set failing at its first line. The plants, the count of 12 and `repair/F1.patch` (the record of the repair as filed) are as they were.

| Run, in the foreground on the branch | Result line | Exit, wall |
|---|---|---|
| `tests/fixtures/review/C2-T1zc/run.sh .` | `C2-T1zc review: ok (12 PASS)` | 0, 11 s |
| `tests/fixtures/review/C2-T1zc/run.sh --deep .` | `C2-T1zc review: ok (12 PASS)` | 0, 11 s |
| the same in the deep tier's scratch copy (`review_scratch`) | `C2-T1zc review: ok (12 PASS)` | 0, 15 s |

**Part 2 in this round.** The repair touches one set, the one above: no other set under `tests/fixtures/review` or script reads `FixpointBlockTest` (`git grep -ln`). The eight sets of round 1 are unchanged since `55adff2ff` and were not run again; their lines above stand.

**Observation (blocks nothing).** O1 of round 1 stands as it was, for the architect or C2-T1x.

**For the gate on T.** Every set of this task is green on the branch; no set has a timed assertion; `TIMED_REVIEW_SETS` does not change.
