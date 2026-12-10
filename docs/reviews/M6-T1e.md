status: approved

Diff range: `main...M6-T1e`.

Implements PLAN.md §§6.1, 6.3, 7 and D12; docs/ir-spec.md
V-FLAG-1 and KN5; docs/ownership.md §§4, 5, 5.0, 5.1 and 9
(KN4, including the universal write, and E1–E3); docs/naming.md's
Option representation. The approval for this rule change is the text task's
redesign and step 0, recorded in plan/M6-tasks.md, Task 1.

This is the Lane S step-1 handoff. Before round 1, the test-writer step must
rederive ownership §6.2's fixture headers, and the reviewer step must update
its seven named sets and any further affected sets. The prerequisite
consumer branch must merge first, followed by main's merge into this branch.
Planting, make gate and the affected deep belong to the later Lane T session.
This request does not assert those prerequisites or the full task complete.

Implementation and module-test details: docs/notes/m6-t1e.md.
The new tests cover nullable slot positions, copy/slot partition joins,
refinement, invalidation, allocation reuse, null calls/returns/fields,
conditional moves/value copies, write-back and allocation placeholders.
Generated Lean is built and executed on both presence cases, including a
loop. R11 compares all emitted modules with three named committed packages.


Step-1 implementation commit: `99ca91d3`. Module acceptance: 730/730.
Required root Gradle: PASS. Ordinary T0: PASS, including 4,423 affected
smoke methods / 199,481 rows with zero mismatches or timeouts. Table and
artifact census are in docs/notes/m6-t1e.md; Lane T checks remain pending.

## Step before round 1 (reviewer, 2026-10-20, lane L2 (cores 9, 11); no gate)

**What it read.** The branch at `9ee21a3d`: the builder's code (`99ca91d3`, `e2f2ce29`: copy groups, the two refinements, event 3, the
universal write, the nullable boundary, V-FLAG-1, E1 to E3), the test writer's headers and three pairs (`0c8821ac`), triage's goldens and
evidence (`9ee21a3d`). The text is M6-T1a's on `main`: `docs/ownership.md` 4, 5, 5.0, 5.1, 6.1, 6.2 and 9; `docs/ir-spec.md` V-FLAG-1;
`docs/naming.md`. The step's commits: part 1 `096d9b8b` (the KN4 (g) sets), part 2 this one (the other sets, the record).

**The property the sets are held to.** Every review set reads the branch by M6-T1a's text: a maybe-null local (`M(p)`) is admitted at a
`nullcmp` and at a `check.nonnull`, which refine its copy group, and is refused at every other use but 5.0's flagged boundary; every store
with a usable base and every write of a callee is `write(q)`, whatever its value; a new run of an allocation stales the old object
(event 3); the emitter reads the snapshot at a test and supplies E3's `none` placeholder. A set whose pins, headers or second reading
say otherwise is brought to the text; where the branch, or a set with it, disagrees with the text, that is a finding for round 1, never a
set made to match.

### 1. The sets of KN4 (g), brought to the text

The headers were derived again by hand from sections 4, 5.0 and 5.1 (no flag is set on this branch, so 5.0's flagged boundary moves
nothing). Each edit replaces one header or comment line by one line: no code line moves, so no golden and no pin that carries a line
changes. Bounds are added where an accepted method allocates or loops on an `int` parameter, and where a loop never ends on an empty
array (`len(a) in 1..8`: a timeout is a mismatch, `docs/fixture-format.md` 9.2; the cost, not the meaning).

| Set | Parts that move to ACCEPT (the reading) | Kept refusals (their own rule) |
|---|---|---|
| `review/M3-T1a` | `Guards.whileNull` (head `M((P(0)))`, the exit test refines it before the `alen`; `len(a)`), `MergeLift.nullOne`, `Nulls.joinOne`, `Refusals.objFromNull` (`M((P(1)))` at the test), `Nulls.loopNull` (head `M((A(s)))`, refined to the last run's array before event 3; `n`), `Nulls.mixedSlot` (`n`), `Nulls.nullIndex` (V-NN-1's check refines `M((P(0), [i]))`), `NullShapes.loopMerge` (`#0`), `switchTyped` | `Nulls.retNull`, `switchNull`, `lenJoin`, `elemJoin`, `storeJoin`; `NullShapes.retNull2` |
| `review/M3-T1c` | `NullIf.loopExitNull`, `whileNotNull` (`len(a)`, `n`), `NullTable.flushNullVar` (the check refines the stack variable) | the five null returns and row stores of `NullTable` |
| `review/M3-T3a` | `AllocAgain.keepNull` (`n`); `Closure.bad`, `badRet`, `cycB` (`n in 1..40`: the cycle ends from 1), and the callers cut through them, `twoDead`, `cycA` (`n in 2..40`), `nullArmCall`, `callerOfNullArm`; `DeadArm.nullAfterAssign`; `DeadCall.bad`, `deadArmCall`, `afterNpe`, `callerOfDead`; `NullFlow.maybeNullTested`, `loopNull` (`n`), `nullRowRead`; `Intrinsics.pick`, `pickTested` (kotlinc) | `Closure.ownAndDead` (ALIAS_STORE); `DeadArm.nullStoreDead`, `deadNullReturn`; `NullFlow.maybeNullRowStore` |
| `review/M3-T3b` | `Callees.rejectedCallee`, `caller`, `callerOfCaller`; `OverloadScalar.h`, `g(II)I` (`k`) | `Lengths.nullThenFill`, `retNull`; `Switches.maybeNullArm` |
| `review/M3-T4b` | `Snapshots.maybeNullUse` | `Snapshots.storeNullRow` |
| `review/M4-T3a` | `Paths.may` | |
| `review/M4` | none: 6.2's `Rejects.retLoopNull` keeps AMBIGUOUS_PATH and NULL_ELEMENTS at its return (a maybe-null value with two paths, returned unflagged); the set runs ok | |

`achates evidence` on the six edited sets: 1,259 methods judged, 1,259 pass. Their 31 stored results (one per edited file and compiler)
still hold the old header verdicts: triage's `achates evidence --update` on them is owed (checked: with it, `review/M3-T6` passes,
22 CPU s; the files were restored, they are not a reviewer's).

What each set's own tools needed:
- **`review/M3-T3a`** (the v1 prototype, the v1 text's literal reading): `tools/Probe.java` reads `expected/m6.txt`, the 18 moved parts with
  the v1 reading the prototype must still give (so its planted faults are seen as before: the same files see the six gate faults) and
  the M6 reading the header gives.
- **`review/M3-T3b`** (the product): `tools/Judge.java` maps the resolution's new `M(p)` (an `UNUSABLE` binding for the kit's model: at a test
  the snapshot decides, E2; the refined uses after it carry `Ref(p)` and are compared); `expected/m6.txt` (5 parts) gives the v1 reading
  for `-Djudge=proto`, so the power check is not vacuous; the four pins of `Callees` and `OverloadScalar` move: the five methods are
  ACCEPT, reads and writes empty, `value`, the three base words, the overload suffixes (`g_II_I`). Its gate part's JVMs now run one at a
  time, with one processor and the full JIT (O5).
- **`review/M4-T4a`'s `Reemit4`** (read by `review/M3-T4a`, `M4-T4a`, `M4-T4b`, `M5-T1c`) and `review/M3-T4a`'s `CheckerFacts`: `M(p)` at a null
  test (a boundary use, which needs a flag, is an `IllegalStateException`, never a guess), and E3's placeholder in the product's form (O1).
  Reemit4 now equals all 1,919 Lean goldens.
- **`review/M5-T1c`**: `rb38` (a table rebound to `null` on one arm, read after its check) is accepted: the check refines `M((S(F)))`;
  `expected/verdicts.txt` loses its line, the gate's text says seven refusals, `--deep`'s count is 7 per seed; its package now runs against
  the JVM with the others (282 bridge lines equal).
- **`review/M3-T3c`** (`Manifests3c`, the v1 prototype over the manifest goldens): `m6Ids`, the methods whose v1 reading has NULL_ELEMENTS on
  the line of a null test or a `check.nonnull` and, up the calls, their callers, are taken as they stand (31 of the gate's 500 picks), as
  `m4Ids` takes M4's: they are the M6 readers' (below).
- **`review/M4-T2b/tools/own6.py`** (new): KN4 installed over the M4 prototype (`docs/notes/ownership-m4`), the way `review/M4-T2a`'s `own5.py`
  installs M5's words: copy groups with one binding each and their held slots, the joins that keep only what both states have together,
  the two refinements (a stale or two-path test reports AMBIGUOUS_PATH alone), the universal `write(q)` (a `const null`, a refused value,
  an ALIAS_STORE all write their slot; a call writes through `M(p)` arguments and rules 3 and 4 read them as `Ref(p)`), event 1's end of
  holds, event 3, the move's rewrite of holds. 5.0's flags are not read (a true flag stops it). `review/M4-T2b`'s `judge2b.py`,
  `review/M4-T16d`'s `judge16d.py` (and so `review/M4-T2a`'s `goldens4.py`), `review/M4-T1d`'s `judge1d.py` (its `reads` declares the file)
  and `review/M4-T3a`'s `judge.py` install it. Written from the text before any run, and unchanged after its first: with it the
  prototype agrees with the product on every random method of M4-T2b (60 documents, 1,951 methods; `--deep` 1,500 documents, 49,839
  methods, 39,150 accepted) and of M4-T16d (1,951: the same line on 1,901, that set's standing N1 on the other 50), on the 1,651 golden
  documents goldens4 reads (10,418 lines the same, its 11 standing N1), and on every probe it reads (M4-T2b's one standing note, M4-T1d's
  two); heap and model agree on every accepted one. An independent reading of KN4 for the flagless documents of the M4 subset.
- **Pins that the universal write moves** (the refused second store now writes): `review/M4-T2b`'s `d03_make_twice` W gains `P1.b` (6.2's
  prediction) and `review/M4-T16d`'s `e03_fresh_owned_leaf_stored_twice` W gains `P1.m`. **`review/M4-T1d`**: `expected/probes.txt` takes the
  product's lines of c30, c31, p28, v23, x02 and their facts, and `tools/probes1d.py` five expectations, each derived from the text first:
  c30's `bad` (its check refines `M((A(s)))`) and its caller are ACCEPT; c31 (the getfield's check refines `this`, `M((P(0)))`; the read
  before `w` is assigned stays rule 1) and v23 (the check refines `t`; rule 4 refuses the write to another instance) are REJECT
  NULLABLE_FIELD alone; p28 is ACCEPT writes `[b]`; x02 (`swapRows`) is REJECT ALIAS_STORE, AMBIGUOUS_PATH (the refused first store writes
  the slot `t` was read from). **`review/M4-T3a`**: `Paths#may` is pinned ACCEPT by the prototype with own6 (the product's entry), so the set
  keeps no list. **`review/M5-T2c`**: `PA#orNull` is ACCEPT, the arraycopy linked (6.2): its pin and its named check.
  **`review/M6-T1a`**: `expected/verdicts.txt` (26 lines: `aliasK`; Groups' `clearThenUse`, `condMove`, `nullStore`, `storeBack`, `condAlloc`,
  `copyTestParam`, `prevTestFirst`, `staleAssign`, `twoLocals`; JGroups' under javac and ECJ) and eight named checks, rewritten from
  "today" to the M6 reading as 6.2 lists it (O2 for `staleAssign`); the flag-dependent readings (`nullRet`, `clearV`, `condMove`'s
  NULLABLE_FIELD, ...) stay until M6-T1c, as 6.2 says.

### 2. My plants that the change moved, ported

Each still finds its text once and is seen: `review/M4-T2b`'s `plants2b.py`, 5 of 24 (`callNoKill`, in the gate, `callNoWrite`, `nullArgOff`,
`constArgOff`, `resultIsParam`: the write rule's one function, 5.0's boundary text, the nullable result's argument); `review/M4-T1d`'s
`plants1d.py`, 11 of 24 (`daAnyBase`, `rule5Off` and `copyNoKill` in the gate; `rule4Off`, `rule2Off`, `leftAnd`, `daUnion`, `valueReturnAlias`,
`moveWritesOwner`, `readRule1Off`, `nullFieldOff`); `review/M5-T1b`'s `Plants5.java`, 4 of 21 (a store through `S(F)` reports in `write(q)`; a
table stored into a row or a field read as a fresh move; the call's STATIC_ARRAY_WRITE, O7); `review/M4-T3a`'s fault `nomaybenull` lost its witness (`Paths#may`) and has a new
one, `NullUses` in `tools/review_cases.py` (no fixture file, so no golden: a maybe-null local stored into a row and returned unflagged,
refused, beside a tested one, accepted and run on the heap). `review/M4-T16d`'s 14 plants and M4-T15b's are untouched by the diff.
`--deep` of every set this step changed: M3-T3a, M3-T3b (412 CPU s), M3-T4a, M4-T16d, M4-T1d, M4-T2b, M4-T3a, M4-T4b, M5-T1b, M5-T1c,
M5-T2c and M6-T1a all ok; M3-T3c (every manifest golden by the v1 reading, 143 of them handed to the M6 readers by `m6Ids`, the 107 moved records among them, and every golden through `achates check` and `achates lean`: 3,089 CPU s) ok; M4-T2a's is killed at the container's memory limit on this lane (its goldens4's heap check,
whose allocations a `ulimit -v 3000000` turns into counted MemoryErrors: then 0 failures), and so is `main`'s on `main`'s tree (a
`git archive` copy): red on `main` too, not this branch's.

### 3. Every set alone, as the gate gives it

`build/rv1e/sweep.sh` (not committed): the gate's own functions (`scripts/gate.sh` sourced, `short_jvm`, the install's key); a set with
`cli loaded` through `scripts/review-loaded-run.sh` with `GATE_FRESH=1` (the whole world and its traced cut); the others `bash run.sh .`; a
scratch store (`ACHATES_CACHE`), so no pass reached `/cache/achates`; one set at a time, on lane L2 (2 cores). Before: the branch as the
builder left it (`9ee21a3d`), 98 sets with a `run.sh`, 81 ok and 17 red, 1,489.8 CPU s. After (this commit's tree): 92 ok, 6 red, each for
a recorded reason, 1,617.7 CPU s. The sets with no `run.sh`: `review/M3-T4b` (judged by `achates evidence`, above), `C1-S4-f1` and
`M5-mutdeep-f2` (nothing that this diff reads). No red set is red on `main`: each red names a moved verdict, the new binding `M(p)`, a
stale patch or a stale stored result of this branch.

| Set | Kind | Alone, before | Alone, after (CPU s) | Result |
|---|---|---|---|---|
| C1-codecache-f1 | plain | ok | ok 24.7 | ok as is |
| C1-S2-f2 | plain | ok | ok 4.1 | ok as is |
| C1-S4 | plain | ok | ok 7.1 | ok as is |
| C1-S5-f1 | plain | ok | ok 18.2 | ok as is |
| M0-T3b | plain | ok | ok 1.8 | ok as is |
| M0-T4 | plain | ok | ok 4.3 | ok as is |
| M0-T5 | plain | ok | ok 9.3 | ok as is |
| M0-T6 | plain | ok | ok 10.7 | ok as is |
| M1-S1 | plain | ok | ok 11.7 | ok as is |
| M1-S2 | plain | ok | ok 6.3 | ok as is |
| M1-T1a | plain | ok | ok 10.8 | ok as is |
| M1-T1d | plain (loaded) | ok | ok 12.5+14.0 | ok as is |
| M1-T2 | gradle | ok | ok 8.4 | ok as is |
| M1-T3 | plain | ok | ok 6.1 | ok as is |
| M1-T4b | timed | ok | ok 15.0 | ok as is |
| M1-T6 | gradle | ok | ok 18.0 | ok as is |
| M2-S1 | plain (loaded) | ok | ok 9.9+9.9 | ok as is |
| M2-T1a | gradle (loaded) | ok | ok 18.1+18.1 | ok as is |
| M2-T1c | gradle | ok | ok 5.6 | ok as is |
| M2-T1d | plain (loaded) | ok | ok 16.8+16.9 | ok as is |
| M2-T1e | plain (loaded) | ok | ok 15.1+15.1 | ok as is |
| M2-T2a | gradle | ok | ok 11.4 | ok as is |
| M2-T2b | gradle | ok | ok 21.6 | ok as is |
| M2-T3a | plain | ok | ok 7.8 | ok as is |
| M2-T3b | plain | ok | ok 19.5 | ok as is |
| M2-T6a | plain | ok | ok 12.8 | ok as is |
| M3-D2spike | plain | ok | ok 20.6 | ok as is |
| M3-R2 | gradle | ok | ok 11.3 | ok as is |
| M3-S1 | plain | ok | ok 9.4 | ok as is |
| M3-T11 | plain | ok | ok 9.6 | ok as is |
| M3-T12 | gradle | ok | ok 11.4 | ok as is |
| M3-T13a | plain | ok | ok 25.8 | ok as is |
| M3-T16b | plain | ok | ok 12.2 | ok as is |
| M3-T18 | plain | FAILED(1) | FAILED(1) 0.2 | red: B1 (stale java-patch mutants; a builder's re-base, then my re-pin) |
| M3-T1a | gradle (loaded) | ok | ok 18.4+19.8 | brought to the change (ok as is: headers or tools that read them) |
| M3-T1c | gradle | ok | ok 18.8 | brought to the change (ok as is: headers or tools that read them) |
| M3-T2 | timed | ok | ok 6.1 | ok as is |
| M3-T3a | gradle (loaded) | ok | ok 15.5+15.5 | brought to the change (ok as is: headers or tools that read them) |
| M3-T3b | gradle | FAILED(1) | ok 30.4 (57.0 before its JVM change, O5) | brought to the change |
| M3-T3c | plain (loaded) | FAILED(1) | ok 14.4+14.4 | brought to the change |
| M3-T4a | plain | FAILED(1) | ok 22.7 | brought to the change |
| M3-T6 | plain | FAILED(1) | FAILED(1) 132.9 | red until triage's `evidence --update` of the 31 results (checked: then ok) |
| M4 | plain (loaded) | ok | ok 4.2+3.4 | ok as is |
| M4-F2 | plain (loaded) | ok | ok 3.7+3.7 | ok as is |
| M4-F4 | plain (loaded) | FAILED(1) | FAILED(1) 6.0 | red: B1 (stale java-patch mutants; a builder's re-base, then my re-pin) |
| M4-T15a | plain (loaded) | ok | ok 2.8+2.8 | ok as is |
| M4-T15b | plain (loaded) | ok | ok 3.7+3.7 | ok as is |
| M4-T16b | plain (loaded) | ok | ok 2.9+2.9 | ok as is |
| M4-T16c | plain | ok | ok 7.4 | ok as is |
| M4-T16d | plain | FAILED(1) | ok 12.6 | brought to the change |
| M4-T1a | plain (loaded) | ok | ok 1.8+1.9 | ok as is |
| M4-T1c | plain (loaded) | ok | ok 4.3+3.1 | ok as is |
| M4-T1d | plain (loaded) | FAILED(1) | ok 11.6+11.1 | brought to the change |
| M4-T1e | plain | ok | ok 7.4 | ok as is |
| M4-T2a | plain (loaded) | FAILED(1) | ok 14.4+11.8 | brought to the change (through M4-T16d's judge16d, which installs own6) |
| M4-T2b | plain (loaded) | FAILED(1) | ok 46.5+31.5 | brought to the change |
| M4-T3a | plain | ok | ok 12.9 | brought to the change (ok as is: headers or tools that read them) |
| M4-T3b | plain | FAILED(1) | FAILED(1) 2.9 | red: finding F1 (ownership 6.1) |
| M4-T4a | plain | ok | ok 16.8 | brought to the change (ok as is: headers or tools that read them) |
| M4-T4b | plain | FAILED(1) | ok 21.6 | brought to the change (through M4-T4a's Reemit4 and M3-T4a's CheckerFacts) |
| M4-T6 | plain (loaded) | ok | ok 8.2+8.6 | ok as is |
| M4-T8e | plain (loaded) | ok | ok 14.5+14.3 | ok as is |
| M5-cpubudget | timed | ok | ok 27.0 | ok as is |
| M5-deeprow-f1 | plain | ok | ok 18.6 | ok as is |
| M5-diffmemo | plain | ok | ok 11.6 | ok as is |
| M5-F3a | plain | FAILED(1) | FAILED(1) 7.5 | red: B1 (stale java-patch mutants; a builder's re-base, then my re-pin) |
| M5-F3b | plain | FAILED(1) | FAILED(1) 20.2 | red: B1 (stale java-patch mutants; a builder's re-base, then my re-pin) |
| M5-F3b-f1 | plain | ok | ok 2.8 | ok as is |
| M5-F3b-f2 | plain | ok | ok 15.1 | ok as is |
| M5-F3b-f3 | plain | ok | ok 28.0 | ok as is |
| M5-F4 | plain (loaded) | ok | ok 10.4+10.0 | ok as is |
| M5-t0warm | gradle | ok | ok 1.2 | ok as is |
| M5-T1-f1 | plain | ok | ok 23.8 | ok as is |
| M5-T1-f2 | plain (loaded) | ok | ok 5.9+6.0 | ok as is |
| M5-T10a | plain | ok | ok 9.4 | ok as is |
| M5-T10b | timed | ok | ok 19.6 | ok as is |
| M5-T10b-port | plain | ok | ok 11.9 | ok as is |
| M5-T1a | plain | ok | ok 8.2 | ok as is |
| M5-T1b | plain | ok | ok 3.0 | brought to the change (ok as is: headers or tools that read them) |
| M5-T1c | plain | FAILED(1) | ok 12.4 | brought to the change |
| M5-T1d | plain | ok | ok 10.8 | ok as is |
| M5-T1d-d3 | plain | ok | ok 12.1 | ok as is |
| M5-T2-f1 | plain | ok | ok 12.3 | ok as is |
| M5-T2a | plain (loaded) | ok | ok 16.5+16.6 | ok as is |
| M5-T2b | plain | ok | ok 6.5 | ok as is |
| M5-T2c | plain | FAILED(1) | ok 32.0 | brought to the change |
| M5-T2d | plain (loaded) | ok | ok 4.0+3.4 | ok as is |
| M5-T7b | plain | ok | ok 0.1 | ok as is |
| M5-T8-f1 | plain | ok | ok 2.6 | ok as is |
| M6-F1 | plain | ok | ok 17.4 | ok as is |
| M6-flake-f1 | plain | ok | ok 1.3 | ok as is |
| M6-P1-f1 | plain | ok | ok 23.3 | ok as is |
| M6-P1-f1-mw | plain | ok | ok 0.6 | ok as is |
| M6-P1-f1-p7 | plain | ok | ok 15.7 | ok as is |
| M6-T1a | plain (loaded) | FAILED(1) | ok 22.5+21.3 | brought to the change |
| M6-T3a | plain | ok | ok 7.2 | ok as is |
| M6-T4a | plain | ok | ok 14.0 | ok as is |
| M6-T5 | plain | ok | ok 2.3 | ok as is |

CPU: the sets under the gate's cap alone; `review/M3-T6`'s 132.9 is my scratch store's (every differential result computed again; 22 CPU s
with the shared store, 27.8 in its last gate row). `review/M3-T3b` read 57.0 in the sweep and 30.4 after its JVM change (O5);
`review/M4-T2b`'s first world 46.5 in the sweep under load, 27.4 per world alone at low load.

### 4. Findings for round 1

**F1 (the text: `docs/ownership.md` 6.1).** The table's `nonnull-params` REJECT row cites `java/ownership/OwnMaybeNullUse.java` and
`kotlin/ownership/OwnMaybeNullUse.kt` (every part), and its `callee-models` REJECT row `OwnCalleeRejected.java` and `.kt` `:: g, h`; 6.1's prose
says that OwnCalleeRejected's g and h cover callee-models whereas its f covers null-elements. By sections 4 and 5.1 those parts are ACCEPT:
the test writer derived them so from the text (`0c8821ac`), and the branch gives ACCEPTED (`may`, `testedFirst`: a test of `M(p)`; `f` the
same, `g` and `h` its callers). Fixture: `review/M4-T3b` (`tools/index3b.py`: checks 6, 7, 8 and 10, 38 FAIL; its planted result "a
callee-models callee accepted" is seen by nothing, since the part it plants is accepted already). 6.1 must cite reject parts that the rules
keep (the test writer's new `OwnMaybeNullEscape` and `OwnCalleeRow` are candidates); then this set's check 10 and that plant, which name
`OwnCalleeRejected`, are ported by the reviewer. Owner: builder-trusted (the text's file, on this branch).

**B1 (a blocker outside the trusted paths).** 20 java-patch mutants of `frontend/own` no longer apply to the branch's `MethodAnalysis`,
`State` and `Binding` (`own-jdk-copyof-result-shares-source`; `own-off-alias-return-fresh-moved`, `-params-borrowed`;
`own-off-alias-store-fresh-allocations`, `-params-borrowed`; `own-off-ambiguous-path-index-assign-stale`, `-merge`, `-slot-write-stale`;
`own-off-null-elements-maybe-null-use`, `-return`, `-store`; `own-statics-array-write-allowed`, `-array-write-local-alias-missed`,
`-read-anchored-as-allocation`, `-return-allowed`, `-store-into-owned-tree-allowed`; `own-summary-drop-callee-writes`,
`-drop-receiver-writes`, `own-summary-writes-move-readonly`, `-writes-store-readonly`). `review/M3-T18`, `M4-F4`, `M5-F3a` and `M5-F3b` are red
on them alone (each set's reading of the patches by text passes); R6's planting check, a line of this task's acceptance, cannot run. The
gate's `mutation runner self-test` passes (it applies no patch). `mutation/patches/**` is a builder's path (neither builder-trusted's nor a
reviewer's): a builder step on this branch re-bases them, each keeping its entry's bug (`own-off-null-elements-maybe-null-use`'s new bug and
`caught_by` are M6-F6's, decision "M6-T1a-r1"), and then a reviewer step re-pins the four sets (M3-T18's changed-line hashes, the others'
plant tables), as at M5-T1b and M5-F3a.

### 5. Observations (no finding)

- **O1 (E3's form).** Section 9's E3 says "supply a `none` placeholder on that path"; the branch writes, in a method with an `M(p)` at any
  use, `let «#A<n>» := (_root_.Option.none : <type>)` for every kept allocation root, after the parameters' roots. Reemit4 takes that form
  (there is no other in the text); `-Dalt=e3Live` (only a root live at the body's entry) gives the same bytes on all 1,919 goldens, so no
  golden separates the readings. `docs/naming.md` does not pin it; round 1 can add a document that separates them.
- **O2 (6.2's `staleAssign`).** 6.2 predicts its NULL_ELEMENTS pin "becomes AMBIGUOUS_PATH"; the branch gives AMBIGUOUS_PATH and
  NULL_ELEMENTS (Kotlin, javac, ECJ), which is the text's own reading: in the second pass event 3 stales `y`, its test and its check report
  AMBIGUOUS_PATH and refine nothing, and the read `y[0]` keeps both reports (section 4, "Uses"; 5.0, "Order and reasons"). 6.2's line is a
  prediction ("not a measured implementation verdict"); `review/M6-T1a` pins both.
- **O3 (the second readings' reach).** The M4 prototype with own6 reads no `block`, `switch` or outline: 15 of the 107 moved records sit in
  7 such documents (`review/M3-T1a`'s `NullShapes`, `Guards`, `Nulls` under javac and ECJ, `review/M3-T1c`'s `NullIf`, `PitNullCompare`), judged
  by `achates evidence` against the hand-derived headers and handed over by M3-T3c's `m6Ids`. own6 reads no flag (none is set on this branch).
- **O4 (power the text took).** `review/M3-T3a`'s `Closure` and `DeadCall` and `review/M3-T3b`'s `Callees` were built on a callee with a
  maybe-null test, which KN4 now accepts: their closure edges (a rejected callee, a cycle with a rejected member, a callee in a dead arm or
  after a certain NPE) show in `callees` only (pinned, and the v1 prototype's verdicts are kept in `expected/m6.txt`). The verdict-level
  closure is still covered by the test writer's `OwnCalleeRow`; round 1 can give these sets a callee that the rules keep refused.
- **O5 (the checker's cost per judgement).** The branch's checker takes 2.3 to 3.5 times the CPU per statement judgement on loop nests,
  for the same number of judgements (a probe calling `MethodAnalysis.judge` with an unbounded budget on both trees: `review/M3-T3b`'s
  LimitNest 450,382 judgements, 1,934 ms against 552; PlainNest 12,582,906, 6,118 ms against 2,657): section 5's iteration is unchanged,
  as the text says, and each judgement costs more. `review/M3-T3b`, which judges both nests under javac and ECJ, cost 41.3 CPU s alone
  back to back with `main`'s 18.8 (on `main` it reads 31.6 to 37.4 in gate rows): its gate part now runs its JVMs one at a time, with one
  processor and the full JIT, 28.8 to 30.4 CPU s, every check kept. No budget or verdict moves; for round 1, the gate's `achates check`
  rows and the deep nests are where the cost shows.
- **O6 (bounds).** `whileNull`, `loopExitNull` and `whileNotNull` loop forever on an empty array; their headers bound `len(a) in 1..8`.
- **O7 (`review/M5-T1b`'s plant of the call's STATIC_ARRAY_WRITE).** Its text still applied but the plant was no longer seen: since the
  write rule, the call's `write(q)` of a static-rooted argument reports STATIC_ARRAY_WRITE too, so the call-site line is redundant (same
  code, same line). The plant now removes both.

### 6. M6-T4b's b03

`review/M6-T4b` (on branch M6-T4b, rejected after three rounds) records `b03-narrow-maybe-null` and its control `b03c-nonnull-maybe-null` as
waiting on this task: a maybe-null local (a parameter or `null`) checked by `check.nonnull` before a field read, through a narrowing in b03,
directly in b03c. This branch answers the transfer they wait for: b03c's shape written with an ordinary owned class (no sealed record,
which this branch cannot read) is ACCEPTED, reads `[a]`, by this branch's `achates check`. b03 and b03c themselves use M6-T4b's records,
`test` and `narrow`, which this branch does not have: whether they are accepted is decided on the merge of the two branches, where M6-T4b's
narrowing assignment must put its target in the copy group of its operand (section 4, "Copy groups": `assign y (load x)`) against the
group API this branch introduced. Then M6-T4b's set prints the two `M6-T1e` lines of its `expected/findings.txt` as STALE, and its next
round removes them.

### 7. What the next steps owe

- triage: `achates evidence --update` of the 31 results of the six edited sets (then `review/M3-T6` and the gate's `evidence --all` agree);
- a builder: B1's re-base of the 20 patches; then the reviewer: the re-pin of `review/M3-T18`, `M4-F4`, `M5-F3a` and `M5-F3b`;
- builder-trusted: F1 (6.1's two REJECT rows and its prose); then the reviewer: `review/M4-T3b`'s check 10 and its planted result;
- round 1, on the request above.

### 8. Part 3: the ports read against their entries, the sets re-pinned, F1's check ported (2026-10-20, lane S1 (cores 12-15); no gate)

**What it read.** The branch at `f6863790`: the builder's ports of B1 (`33906aaf`, `c12d4ad6`; `docs/notes/m6-t1e-compat.md`) and
builder-trusted's repair of F1 (`f6863790`: `docs/ownership.md` 6.1's two REJECT rows and its prose). Each port beside the patch it replaces
(`git show c12d4ad6^:mutation/patches/<id>.patch`, against `main`'s checker) and its entry in `mutation/catalog.toml` (`bug`, `spec`,
`caught_by`), read on the branch's `MethodAnalysis`, `State` and `Binding`.

**The property.** Each ported patch plants its entry's `bug` on KN4's checker, in its entry's component, and nothing else: a port that
changes what the mutant breaks is a finding for round 1. Each set keeps everything it checked, read on the ports; where KN4 moves a pinned
row, the row is derived from the text first.

**The 20 ports, each against its entry: no finding.** Each plants its entry's defect, with the same examples and the same `caught_by` parts.

| Entry | The port, on KN4's checker |
|---|---|
| `own-jdk-copyof-result-shares-source` | The result joins the source's copy group (`copy`) where the old port gave it the source's binding (`with`): the source's path either way; lifted callees keep their nullable allocation. `review/M5-F3b`'s 420 lines unchanged. |
| `own-off-alias-return-params-borrowed`, `-fresh-moved` | The `moved` flag as before (join `\|\|` / `&&`, set where the move rewrites a path), and it crosses KN4's two new transfers: the refinement keeps it, the conditional move sets it. The two conditions still split every parameter-rooted `ALIAS_RETURN` by that flag; one shape moves between them (O8). |
| `own-off-alias-store-params-borrowed`, `-fresh-allocations` | The product writes the slot before it judges the value (KN4 (a′)), so the accepting branch is `if (<condition>) return out;`, returning that written state, as the old branch wrote the slot and returned; the conditions complement over the root's kind and the moved slot as before; `movedSlots` recorded at the move and at the conditional field move. `review/M3-T18`'s `tools/Attribution.java` table (deep 3): all 10 rows hold through both, in process (`review/M4-F4`'s Plant4). |
| `own-off-ambiguous-path-index-assign-stale` | Event 1 stales no binding; the holds of the slots it names still end (O10). |
| `own-off-ambiguous-path-merge` | Context only: the changed lines and their pin are as before. |
| `own-off-ambiguous-path-slot-write-stale` | `write(q)` stales no covered binding and still ends the covered holds (O10); W and STATIC_ARRAY_WRITE kept. Every store and every callee write is `write(q)` (the reading now checks its body and its three call sites), so the one line covers the old patch's three places (a call's write, the copy, the move) and the universal writes KN4 adds (a refused or null store), which the entry's "a store of a reference into a slot ... and a write that a call makes" covers. |
| `own-off-null-elements-return` | Every return read as 5.0 reads a flagged one: `const null`, `Null` and `M` report nothing, a stale or two-path value `AMBIGUOUS_PATH` alone; `ALIAS_RETURN` is the product's independent report (section 5's return row, "Order and reasons"), so `retMaybeParam` stays `ALIAS_RETURN` under the mutant. |
| `own-off-null-elements-store` | `storeValue`'s two reports narrowed to the field store's code: a row store of `const null` or a `Null` local reports nothing; `NULLABLE_FIELD` and a maybe-null value's report at its use as before. |
| `own-statics-array-write-allowed`, `-array-write-local-alias-missed` | An element store through `S(F)` (every one, or one through a local alias or its rows) bypasses the report and keeps the invalidation; calls and fields keep theirs. Not applicable on the active fixtures (as `review/M3-T18/expected/check-patches.tsv` records); `review/M5-F3b`'s probes see them. |
| `own-statics-read-anchored-as-allocation` | A synthetic allocation root per read site, bound by KN4's `read` (a hold); no event 3 for it (O9). |
| `own-statics-return-allowed` | The frozen alternative removed from the return check (which now reads `M` too). |
| `own-statics-store-into-owned-tree-allowed` | Frozen roots admitted to the row and field fresh-move branches, the conditional move included. |
| `own-summary-drop-callee-writes`, `-drop-receiver-writes` | `write(q)` replaced by its report and its invalidation, without W: for every shape, or for position 0 of a lifted callee with a receiver. |
| `own-summary-writes-store-readonly` | A scalar store into an element or a field: `read(slot)`, the state unchanged (a scalar slot covers no binding, so it is `write(q)`'s state); frozen roots keep `write(q)`. |
| `own-summary-writes-move-readonly` | The fresh-root move, the value-class copy and the conditional move skip `write(q)` unless the slot is frozen: no W, no covered binding stale; the covered holds end (O10). |
| `own-statics-pass-writer-allowed` | The call-site report and `write(q)`'s duplicate both gone (O7), the invalidation kept. |

`own-off-null-elements-maybe-null-use` is not a port: unchanged and stale (B1-M, below).

**The sets, each brought to the ports, never loosened.** Re-pinned in their `expected/changed-lines.sha256` and `expected/patches.tsv`:
`review/M3-T18` 2, `review/M4-F4` 2, `review/M5-F3a` 8, `review/M5-F3b` 7 (all read by `review/M3-T18`'s `tools/patches.py`).
- **`review/M3-T18`** `tools/patches.py` check 5: the accepting branch `if (<condition>) return out;`, read on a patched copy of
  `MethodAnalysis.java` (the line just before storeElem's refusal; `out` there is the universal write alone; none in storeField; move()
  and storeField's conditional move record the slot); the complement check as before (the value's path is `p`). Five plants of it
  (`return st`, the move's record dropped, a condition that accepts `S(F)`, the line after the refusal, `out` re-bound), each caught.
- **`review/M4-F4`** `tools/patches4.py`: the two summary readings (the one report they may add is `write(q)`'s own, `KEPT_REPORT`), and the
  product's `write(q)` checked against the body the readings were made against (`WRITE_BODY`); five plants caught, a changed `write(q)`
  among them. `tools/power4.py`'s two receiver plants moved to the port's added test; all 12 seen (run by hand). All 57 own, 12
  static-table and 49 emit probe rows unchanged.
- **`review/M5-F3a`** `tools/patches5.py`: the eight readings; an added `rep(` only as a deleted one with its condition narrowed; `write(q)`'s
  body and its three call sites checked (plants: a new report, a widened condition, a fourth `write(` call, each caught).
  `expected/plant.tsv`, each row derived from the text before it was read off: the control's `useMaybe` and `useMaybeTested` are ACCEPT (the
  check and the test refine `M(p)`); `retMaybeParam` is `ALIAS_RETURN` and `NULL_ELEMENTS` (section 5's return row reads `p`), so
  params-borrowed's and the return's mutants show it; the null row stores' mutant writes `m` (KN4 (a′)); `staleCopy` under the reader's
  `final`-from-`nullable` gains `AMBIGUOUS_PATH` (the refused store writes its slot). New probe `rereadMoved` (on `copyMoved`'s line: no
  line moves): `REJECT ALIAS_RETURN`, accepted by fresh-moved alone (O8); with it the adjacent-only validator counts two more V-NN-1
  errors (49 to 51). `run.sh` now judges the table when a variant cannot be planted (`tools/probes5.py` skips a variant with no output, so
  its rows are expected and not seen): more is checked, nothing less. `tools/power5.py`'s three plants of ported lines moved (a
  `(text, k, n)` form takes the k-th of n equal lines); the 17 that can plant are all seen (run by hand without `w-mnu-field`, B1-M's).
- **`review/M5-F3b`**: pins only; its 420 lines unchanged.
- **`review/M4-T3b`** (F1): check 10 reads the repaired prose: `OwnCalleeRow`'s `clear` a REJECT of `null-elements` alone and `wrap`,
  `wrapTwice` REJECT parts of `callee-models`; `OwnMaybeNullEscape`'s `sameGroup` an ACCEPT; the prose's accepted `OwnMaybeNullUse` `may`,
  `testedFirst` and `OwnCalleeRejected` `f`, `g`, `h` ACCEPT parts with ACCEPTED saved results (through the set's result-plant hook), Java and
  Kotlin. The plants "mixed file without selectors" and "a callee-models callee accepted" now name `OwnCalleeRow`; a tenth result plant (a
  prose-accepted part saved as rejected) is caught. `run.sh`'s floor of compiler-method results is the repaired table's count: the two
  REJECT rows cite 9 where the old ones cited 12 (`OwnMaybeNullUse` 4 + 2, `OwnCalleeRejected` `g`, `h` 4 + 2): 585 - 12 + 9 = 582; paths
  (140) and parts (347) unchanged. All ok.
- `scripts/gate.sh --prove-reads`: `M4-F4` and `M5-F3b` pass with only what they declare; `M3-T18` and `M5-F3a` fail with only what they
  declare exactly as in the checkout (B1-M alone).

**Each set alone, as the gate gives it** (`build/rv1e/sweep.sh`, as in section 3; a scratch store; one set at a time; lane S1, 4 cores of
the host's efficiency cores, so CPU seconds here are about twice lane L2's or lane T's: O11):

| Set | Kind | Result | CPU s |
|---|---|---|---|
| M3-T18 | plain | FAILED(1): B1-M alone | 0.3 |
| M4-F4 | plain (loaded) | ok | 14.0+13.9 |
| M5-F3a | plain | FAILED(1): B1-M alone (Plant5's FAIL, its six rows expected and not seen) | 20.6 |
| M5-F3b | plain | ok | 38.6 |
| M4-T3b | plain | ok | 5.7 |
| M3-T1a | gradle (loaded) | ok | 29.2+29.3 |
| M3-T1c | gradle | ok | 23.8 |
| M3-T3a | gradle (loaded) | ok | 19.9+19.6 |
| M3-T3b | gradle | ok | 53.3 |
| M3-T3c | plain (loaded) | ok | 25.8+28.1 |
| M3-T4a | plain | ok | 38.1 |
| M4-T16d | plain | ok | 22.4 |
| M4-T1d | plain (loaded) | ok | 17.6+17.7 |
| M4-T2a | plain (loaded) | ok | 14.8+14.8 |
| M4-T2b | plain (loaded) | every check ok; OVER CAP 63.4/60 on these cores (O11) | 63.4 |
| M4-T3a | plain | ok | 20.4 |
| M4-T4a | plain | ok | 28.6 |
| M4-T4b | plain | ok | 38.9 |
| M5-T1b | plain | ok | 5.3 |
| M5-T1c | plain | ok | 21.6 |
| M5-T2c | plain | ok | 47.3 |
| M6-T1a | plain (loaded) | ok | 33.6+33.0 |
| M3-T6 | plain | FAILED(1): the 31 stored results of section 7, triage's `evidence --update` still owed | 234.5 (an empty store) |

**B1-M (the gate's blocker; owner: the architect's routing).** `own-off-null-elements-maybe-null-use` plants what KN4 makes the rule
(decision "M6-T1a-r1": its entry goes to M6-F6). Its patch no longer applies, so `review/M3-T18` (strict apply) and `review/M5-F3a` (Plant5;
its rows; `--deep`'s planting and `power5.py`) are red on it alone, and so is R6's planting check: no gate on this branch can be green, and
none of these checks may be loosened to let a stale patch through. M6-F6 runs after this branch in the plan; the entry's `bug` and
`caught_by` must be derived again (test writer), its patch written (builder) and checked (reviewer) before M6-T1e's gate, or routed
another way.

**Observations (no finding).**
- **O8 (the alias-return pair's split follows copy groups).** `rereadMoved` (`t = new int[2]; m[0] = t; u = m[0]; return u;`): before KN4,
  `u` was a row read from `m` (params-borrowed's mutant accepted it); now the re-read joins the group that holds the slot, so `u` carries
  `t`'s binding, flag included, and fresh-moved's mutant accepts it. Both entries' texts name the shape ("a row read from one" against "a
  fresh array that was moved into a slot still rejects"; "a local bound to a fresh array ... already moved"); KN4's groups decide it, every
  `caught_by` part is unchanged, and the split is still a partition. Pinned by `review/M5-F3a`'s new probe.
- **O9 (`own-statics-read-anchored-as-allocation` and event 3).** The synthetic root is bound by `read` with no event 3 for it, as the old
  port had none (there was no event 3). A static table re-read in a loop keeps the earlier binding usable; with event 3 the mutant would
  refuse more (AMBIGUOUS_PATH), never accept more. The entry's defect, the table as an owned tree, is planted; `review/M5-F3b` unchanged.
- **O10 (holds ended apart from staleness).** Three ports (both `stale` events, the move/copy `writes` entry) keep ending the slot holds
  that the product's transfer ends: KN4's partition holds a slot in one group, and a hold left in place makes the next move put the slot
  in two groups (the checker's internal error, as the builder's first ports showed). The entries name bindings and W, not holds.
- **O11 (lane S1's cores).** Cores 12-15 are the host's efficiency cores (i5-13600K, 3.9 GHz against 5.1): `review/M4-T2b` read 63.4 CPU s
  in its whole world here (27.4 per world on lane L2 at section 3's step; every check ok), `review/M3-T3b` 53.3 (30.4). Not a judgement of the
  budget: the gate runs on lane T.

**What the next steps owe (in place of section 7's list):** triage, `achates evidence --update` of the 31 results (still owed); B1-M's
entry derived again and its patch written and checked, by the route the architect gives (above); round 1, on the request above.

### 9. Part 4: the item-7 patches against their entries, the two sets re-pinned, every set alone (2026-10-20, lane L2 (cores 9, 11); no gate)

Decision "M6-T1e-B1M", item 8. **What it read.** The branch at `c04633d5`: item 7's patches (`19daa1a3`; `docs/notes/m6-t1e-item7.md`),
each beside its entry in `mutation/catalog.toml` (B1-M's as item 5 derived it, `f47d490d`) and beside its part-3 form (`git show
c12d4ad6:mutation/patches/<id>.patch`), read on the merged `MethodAnalysis`, `Binding` and `State` (item 4 (b), `51a89866`).

**The property.** Each patch plants its entry's `bug`, in its entry's component, and nothing else (decision "M3-mutkinds", item 5, the
reviewer's check). For B1-M: a maybe-null binding of one path, `M(p)`, is taken as usable at the three value uses that sections 4 and
5.0 refuse with `NULL_ELEMENTS` when the slot has no flag (an argument for a parameter that is not `nullable`, the value of a row store,
the return of a result that is not `nullable`), and at no other place: the two null tests refine as before, and a certain `Null`, a
stale or a two-path binding and the field store's `NULLABLE_FIELD` keep their reports.

**The four patches: no finding.**

| Entry | The patch, on the merged checker |
|---|---|
| `own-off-null-elements-maybe-null-use` (B1-M, written from item 5's entry) | One added line in `use()`, after V-USE-2's throw and before the binding is classified: `if (!permitsNull && b.isMaybe() && maybeNullCode.equals("NULL_ELEMENTS")) b = Binding.ref(b.path());`. A use that permits no null with the code `NULL_ELEMENTS` is one of the three unflagged uses or a default use (a heap read or store, an `alen`, a `check.index`, a receiver); V-NN-1 puts before each default use a `check.nonnull` of the same local with no assignment between, which refines `M(p)` to `Ref(p)` first (section 4), so none of them meets an `M`. `isMaybe` is section 4's `M(p)` (nullable, one path, not stale), so `Null`, stale and two-path bindings are untouched; the null tests pass `permitsNull`, the field store `NULLABLE_FIELD`. The `Ref` is the use's recorded fact and the returned binding, so an accepted row store is the move (`w=m`) and an accepted return keeps `ALIAS_RETURN`'s check (`retMaybeParam` keeps it): what an accepted value does, not another defect. |
| `own-statics-array-write-local-alias-missed`, `own-summary-writes-store-readonly`, `own-summary-writes-move-readonly` (staled by the merge) | Context alone moved (`if (!narrow) flow(...)` over the copy; `plus(step)` for `plus(PathStep.field(place.name()))`, the same step: `fieldStep` returns it): their changed lines are part 3's byte for byte, so the readings of section 8 hold and their pins are unchanged. |

**The corpus** (`bin/achates mutate --check-patches --with-waiting --keep --only <the four>`, a store of its own, then the dumps through
`review/M5-F3a`'s `tools/dumps5.py` judges): local-alias `changed 0`, as `review/M3-T18`'s `expected/check-patches.tsv` pins it since
M5-F3b (`review/M5-F3b`'s probes see it on `copyPut`, `copyRowPut` and `copyRowReplace` alone); B1-M 15 parts, 27 methods, each losing
`NULL_ELEMENTS` (or a callee's `UNKNOWN_EXTERNAL`), none accepted on both sides, the three uses all present: arguments (`OwnMaybeNullEscape`
`passMaybe`, `twoLocals`, `testWrongOne`), row stores (`storeMaybe`, Java and Kotlin; `review/M3-T3a` `NullFlow.maybeNullRowStore`, `w=m`),
returns (`returnMaybe`, `OwnNullReturn.maybe` Java and Kotlin, `PitNullDefensiveCopy.copyMaybe`, `review/M3-T1a` `Nulls.retNull`,
`review/M3-T1c` `NullTable.storeNullOneType`), and `OwnCalleeMaybe`'s `mk` with both callers; every catch that its `caught_by` names
changes, and every part it says stays (`OwnMaybeNullUse` `may`, `testedFirst`; `OwnMaybeNullEscape` `first`, `sameGroup`;
`OwnCalleeRejected`; `PitNullNotAssumedLocal`; `PitNullCompare.maybeLocal`; `OwnNullStoreRow`; `OwnCalleeRow`) stays. Store-readonly 396
parts (2,056 methods) and move-readonly 91 (164), each in its bug's direction, no `caught_by` note beyond the pinned ones (396 against item
7's 395: `--with-waiting` adds the waiting parts).

**The sets, each brought to the patches, never loosened.**
- **`review/M5-F3a`**: `expected/changed-lines.sha256` and `expected/patches.tsv` re-pinned for B1-M (3 + 0 lines to 1 + 0).
  `tools/patches5.py` reads the new line and checks its premise: its place in `use()` and `Binding.isMaybe`'s body (two plants, each
  caught). `expected/plant.tsv`: B1-M's rows derived from the entry first (header of the table) and equal to Plant5's on the first run:
  `argMaybe`, `retMaybeFresh`, `twoGroups` `REJECT NULL_ELEMENTS -> ACCEPT w=`, `storeMaybe` `-> ACCEPT w=m`, `retMaybeParam` `REJECT
  ALIAS_RETURN NULL_ELEMENTS -> REJECT ALIAS_RETURN`; no row for `useMaybe`, `useMaybeTested`, `fieldMaybe`, `mergeMaybe`, `staleMaybe`. Three
  new probes on `len`'s line (no line moves): `twoGroups` (the entry's `first(u)` for a `u` outside the tested local's copy group),
  `staleMaybe` (a stale `M` stays refused; the two patches that no longer stale it keep `NULL_ELEMENTS` alone) and `fieldAfterCheck` (a
  `check.nonnull` still refines, so a later field store is a move; move-readonly drops its `W`); the adjacent-only validator's count 51 ->
  53. `tools/power5.py`: `w-mnu-field` written again on the new line, and `w-mnu-tests` (`!permitsNull` dropped: `fieldAfterCheck` refused),
  `w-mnu-stale` and `w-mnu-paths`: 21 of 21 wrong versions seen (by hand, `--deep` 3). `tools/dumps5.py`: a `caught_by`'s segments that say
  `stay accepted` or `stay rejected` are controls, a FAIL if one changes (two plants caught: a control changed against and in the bug's
  direction); an item's `Java ` or `Kotlin ` and a `with`/`and` in parentheses no longer hide a method (`passMaybe`, `useMk` were not read).
  `own-off-ambiguous-path-merge`'s two notes (`OwnJoinIndexOnly`, `OwnSamePathJoin`, which its entry says stay accepted) left
  `expected/caught-by.txt`: on that entry's dumps (51 parts, 93 methods, all in its direction) both controls stay.
- **`review/M3-T18`**: its pins read through `PIN_SETS`; nothing of its own moves; ok.
- **`review/M6-T4b`** (section 6): both `M6-T1e` lines of `expected/findings.txt` printed STALE (the product gives the text's `ACCEPT
  reads=[a]`: the narrowing puts `x` in `s`'s copy group and the `check.nonnull` refines it; `closed_world` for b03's closed-hierarchy test
  alone). Removed, and their two lines of `expected/judge.txt` re-pinned from that answer, each read against the text; 279 expectations
  hold, 0 recorded, 0 stale. b03 is decided: accepted on the merged tree.
- `scripts/gate.sh --prove-reads`: `review/M3-T18`, `M5-F3a` and `M6-T4b` pass with only what they declare.

**Every set alone** (`build/rv1e4/sweep.sh`, section 3's driver; a scratch store; one set at a time; lane L2). 102 sets with a `run.sh`
(four more than section 3, from the merge of `main`: `M6-flake2-f1`, `M6-r12-f1`, `M6-S1-f3`, `M6-T4b`): **101 ok, 1 red**, 1,545.1 CPU s,
none above 31 CPU s per world but `review/M3-T6` (129.5 with the scratch store, as in section 3). The sets `review/M3-T4b`, `C1-S4-f1` and
`M5-mutdeep-f2` have no `run.sh` (section 3).

| Set | Result, CPU s | Set | Result, CPU s | Set | Result, CPU s |
|---|---|---|---|---|---|
| C1-codecache-f1 | ok 23.7 | C1-S2-f2 | ok 4.5 | C1-S4 | ok 6.8 |
| C1-S5-f1 | ok 17.2 | M0-T3b | ok 1.7 | M0-T4 | ok 4.1 |
| M0-T5 | ok 9.1 | M0-T6 | ok 10.6 | M1-S1 | ok 11.6 |
| M1-S2 | ok 6.3 | M1-T1a | ok 10.6 | M1-T1d | ok 11.9+13.3 |
| M1-T2 | ok 8.0 | M1-T3 | ok 5.6 | M1-T4b | ok 16.5 |
| M1-T6 | ok 16.8 | M2-S1 | ok 9.6+9.4 | M2-T1a | ok 17.2+24.1 |
| M2-T1c | ok 7.9 | M2-T1d | ok 23.7+18.3 | M2-T1e | ok 14.7+14.7 |
| M2-T2a | ok 11.2 | M2-T2b | ok 20.8 | M2-T3a | ok 7.7 |
| M2-T3b | ok 18.9 | M2-T6a | ok 12.4 | M3-D2spike | ok 20.2 |
| M3-R2 | ok 11.1 | M3-S1 | ok 9.1 | M3-T11 | ok 9.8 |
| M3-T12 | ok 11.3 | M3-T13a | ok 26.3 | M3-T16b | ok 12.2 |
| M3-T18 | ok 0.2 | M3-T1a | ok 18.6+18.5 | M3-T1c | ok 13.9 |
| M3-T2 | ok 4.1 | M3-T3a | ok 11.1+11.1 | M3-T3b | ok 30.7 |
| M3-T3c | ok 16.3+14.2 | M3-T4a | ok 23.1 | M3-T6 | FAILED(1) 129.5 |
| M4-F2 | ok 3.6+3.6 | M4-F4 | ok 6.6+6.4 | M4 | ok 4.0+3.2 |
| M4-T15a | ok 2.7+2.6 | M4-T15b | ok 3.5+3.5 | M4-T16b | ok 3.0+2.9 |
| M4-T16c | ok 7.2 | M4-T16d | ok 12.3 | M4-T1a | ok 1.8+1.8 |
| M4-T1c | ok 3.1+3.1 | M4-T1d | ok 10.0+9.9 | M4-T1e | ok 4.2 |
| M4-T2a | ok 8.6+8.9 | M4-T2b | ok 26.3+26.2 | M4-T3a | ok 12.5 |
| M4-T3b | ok 3.0 | M4-T4a | ok 16.5 | M4-T4b | ok 20.9 |
| M4-T6 | ok 8.4+8.4 | M4-T8e | ok 14.3+14.0 | M5-cpubudget | ok 23.9 |
| M5-deeprow-f1 | ok 16.1 | M5-diffmemo | ok 11.4 | M5-F3a | ok 12.3 |
| M5-F3b-f1 | ok 2.8 | M5-F3b-f2 | ok 14.9 | M5-F3b-f3 | ok 22.0 |
| M5-F3b | ok 21.0 | M5-F4 | ok 6.8+6.7 | M5-t0warm | ok 1.3 |
| M5-T10a | ok 9.4 | M5-T10b-port | ok 11.9 | M5-T10b | ok 20.8 |
| M5-T1a | ok 8.1 | M5-T1b | ok 3.0 | M5-T1c | ok 12.8 |
| M5-T1d-d3 | ok 12.1 | M5-T1d | ok 10.6 | M5-T1-f1 | ok 23.7 |
| M5-T1-f2 | ok 6.0+6.1 | M5-T2a | ok 16.6+16.5 | M5-T2b | ok 5.8 |
| M5-T2c | ok 23.5 | M5-T2d | ok 3.2+3.2 | M5-T2-f1 | ok 8.9 |
| M5-T7b | ok 0.0 | M5-T8-f1 | ok 1.8 | M6-F1 | ok 12.2 |
| M6-flake2-f1 | ok 13.1 | M6-flake-f1 | ok 1.2 | M6-P1-f1-mw | ok 0.5 |
| M6-P1-f1-p7 | ok 15.7 | M6-P1-f1 | ok 18.9 | M6-r12-f1 | ok 0.2 |
| M6-S1-f3 | ok 4.4 | M6-T1a | ok 17.6+17.7 | M6-T3a | ok 8.4 |
| M6-T4a | ok 13.8 | M6-T4b | ok 28.8 | M6-T5 | ok 2.2 |

**The red set, and its owner.** `review/M3-T6`: `OwnCalleeMaybe` (item 5's new file) has its two stored results (item 6, `53dba10c`) and
no golden: no IR, manifest or Lean under javac and ecj (`bin/achates fixtures golden` lists the six as missing, "not failing: a fixture of
M6"). `tools/results.py` judges no result without its manifest golden, so it prints four FAIL lines (two "no manifest golden", two "no
result for the active, built fixture"). **Owner: triage** (item 6: "for a new file, its goldens too, read against its header"). Checked: in
a scratch root where `fixtures golden --update` wrote the six (the manifests: `mk` `NULL_ELEMENTS` at line 30, `useMk` and `useMkTwice`
`UNKNOWN_EXTERNAL`, as the header gives them), `review/M3-T6` is all ok.

**Observations (no finding).**
- **O12 (the plan's citation).** Item 8 cites decision "M3-mutkinds", item 4 for the check of a patch against its entry; it is item 5's
  (item 4 lists the verdicts). Wording only.
- **O13 (item 7's gap).** Local-alias is `not applicable` on the corpus (item 7's "every line `ok`" is not met by it). It was so before
  KN4 (`review/M3-T18` pins it among M5-F3b's eleven), the port keeps the defect (`review/M5-F3b`'s three alias probes), and no fixture of
  its entry reaches it: a gap for the test writer (decision "M3-mutkinds", item 4), not this branch's.

**What the next steps owe:** triage, `OwnCalleeMaybe`'s six goldens (then `review/M3-T6` is ok: checked); round 1, on the request above
(item 9), with item 4's resolutions, `b03` (accepted; `review/M6-T4b` re-pinned here) and `ir-swap-arms`'s record.

### 10. Merge step (d): the reviewer's three files brought to the merged branch (2026-10-20, lane S2 (cores 16-19); no gate)

A merge note, not a round: round 2's verdict (`4a6149ad`) stands on the code. A change in the merge itself would be a finding, written
as such; none was found.

**Checked first.** Step (c) is committed: builder-trusted's merge of `main` `73f28f54` at `11dc3ec3a` (parents `78b009d7` and
`73f28f54`), its rule-5 record `9cfa0cbc` and its validation record `cc472a88`; the tree clean; `tests/fixtures/review/M4-T3b/run.sh`,
`tests/fixtures/review/M4-T3b/tools/index3b.py` and `tests/fixtures/review/M5-F3b/expected/changed-lines.sha256` at `main`'s bytes, as
step (b) (`519cd541`) left them and the merge kept them.

**What was carried, and how.** A three-way merge by hand (`git merge-file` in a scratch directory, `build/rv1e7/merge/`: the merge
base `4375df17`'s blobs `fd1eb2ef`, `43e3989f`, `5fd29718`; this branch's at `fe0a0b61`, `3d893ada`, `787d462e`, `04c043e7`; `main`'s),
one conflict region per file, the rest auto-merged and read hunk by hunk against both sides:
- `run.sh`: auto-merged, `main`'s M5-T2-f1 paragraph (the twins, the floors' reason) and this branch's "10 saved results planted ...
  since M6-T1e a part the prose says is accepted saved as rejected" and its power floor of 10 (`main`'s 9). The conflict was the floors
  line: paths and parts `main`'s 138 and 344, results 579 (below), the message naming M5-T2-f1 and M6-T1e; the floors' comment rewritten
  for the merged text; `--deep`'s floors re-pinned (below).
- `tools/index3b.py`: auto-merged, `main`'s `COMPANIONS` (`CLINIT_SIDE_EFFECT` out of a `statics` reject's), its check 10 of the scope
  paragraph's two sentences (neither twin in the table; Kotlin's `statics` cell two `MUTABLE_STATIC` references) and its planted tables 18
  and 19, beside this branch's check 10 (`OwnCalleeRow` `clear` a REJECT of null-elements alone, `wrap` and `wrapTwice` REJECT parts of
  callee-models; `OwnMaybeNullEscape` `sameGroup` an ACCEPT part; the prose's accepted parts with ACCEPTED saved results through
  `RESULT_PLANT`), its "10." result-plant filter, its prose plant and its `OwnCalleeRow` callee and mixed-file plants. The conflict was
  check 10's `ok` line, which now names both sides' readings.
- `changed-lines.sha256`: auto-merged, `main`'s re-pin of `lift-const-d4-all-fields-not-fixed` (`680d710c`, J6's step 1) beside this
  branch's seven own-patch pins (six statics, `own-jdk-copyof-result-shares-source`, part 3). The conflict was the two header comments;
  both kept, `main`'s first.
Nothing loosened: every floor and check is at or above both sides', but the three results and `--deep` floors that follow the merged
text, by name.

**The floors of `review/M4-T3b`, by name.** A scratch copy of `index3b.py` that dumps its cited files, parts and compiler-method
results (`build/rv1e7/names/`), one listing of the merged branch, the merged headers, class files and saved results, and three texts of
`docs/ownership.md`: `main`'s (`73f28f54`), this branch's before the merge (`fe0a0b61`) and the merged one.

| Count | `main`'s text | the branch's text | merged |
|---|---:|---:|---:|
| rows | 32 | 32 | 32 (the same 32) |
| cited files | 138 | 140 | 138 |
| parts | 346 (344 on `main`: `OwnMaybeNullUse` and `OwnCalleeRejected`'s headers are M6-T1e's here) | 347 | 344 |
| compiler-method results | 582 | 582 | 579 |

- The branch's text to the merged: removed exactly `kotlin/ownership/OwnStaticArrayWrite.kt` (`write`, `bump`) and
  `OwnStaticArrayWriteNested.kt` (`write`), their three `kotlinc` results; added nothing. M5-T2-f1's twins, as
  `docs/reviews/M5-T2-f1.md` ("The floors of review/M4-T3b after F1") reads them. The branch's text on the merged headers fails checks
  6 and 7 on exactly those three parts (`index: 12 checks, 6 FAIL`), nothing else.
- `main`'s text to the merged: removed `java/ownership/OwnCalleeRejected.java` and `.kt` (`g`, `h`) and `OwnMaybeNullUse.java` and
  `.kt` (`may`, `testedFirst`): 4 files, 8 parts, 12 results (4 + 2, 4 + 2); added `OwnCalleeRow.java` and `.kt` (`wrap`, `wrapTwice`)
  and `OwnMaybeNullEscape.java` (`passMaybe`), `.kt` (`storeMaybe`): 4 files, 6 parts, 9 results (4 + 2, 2 + 1). F1's repair, as part 3
  read it. `main`'s text on the merged headers fails checks 6 to 8 on exactly those 8 parts (36 FAIL), nothing else.
- The merged text: `index: 32 rows, 6 checks, 0 FAIL`, 138 paths, 344 parts, 579 results. So the floors are 138, 344, 579: the union
  of the two removals the records account for, nothing else moved.
- `--deep`, from the listing's parts of the eight files: methods judged 594 - 15 + 26 = 605 (out: `OwnCalleeRejected.java` 3 parts and
  `OwnMaybeNullUse.java` 2 under two compilers, their Kotlin twins 3 and 2 under one; in: `OwnCalleeRow.java` 3 and `OwnMaybeNullEscape.java`
  7 under two, `OwnCalleeRow.kt` 3 and `OwnMaybeNullEscape.kt` 3 under one); result files 210 - 6 + 6 = 210; the differential's ACCEPT
  methods 393 + 6 = 399 (`OwnMaybeNullEscape` `first` and `sameGroup`, ACCEPT in Java under two compilers and in Kotlin; every other part
  of the four files in is REJECT, and the four out had no ACCEPT part on `main`). Measured first under `main`'s floors (605, 210, 399
  pass "at least" 594, 210, 393, but a floor is the count of the text), then pinned at 605, 210, 399 and run again.
- `README.md` of the set states the merged floors and their reason.

**Every set alone** (`build/rv1e6/sweep.sh`, the gate's `reads` handling, a scratch memo store; `--deep` by `run.sh --deep .`):

| Set | Result | W s | CPU s |
|---|---|---:|---:|
| `review/M4-T3b` before the floor moved | FAILED on the floor alone: 579 results against 582; every other check ok | 11.8 | 8.5 |
| `review/M4-T3b` pinned | ok (19 of 19 planted tables, 10 of 10 planted results, 0 of 15 predicates weak) | | |
| `review/M4-T3b --deep` under `main`'s deep floors | ok: 605 judged, 605 pass; 210 equal; 399 methods, 73,896 rows, 0 mismatch | 103.1 | 382.7 |
| `review/M4-T3b --deep` pinned | ok, the same counts | 41.5 | 140.8 |
| `review/M5-F3b` | ok: plant6 66 variants, probes6 420 lines; the seven own pins and D4's hash as pinned | 33.1 | 42.2 |
| `review/M3-T18` | ok: 23 of 23 plants caught, 5 pins | 4.3 | 0.3 |
| `review/M4-F4` (loaded) | ok; trace exit 0, C13.4 | 31.1 | 14.5 + 13.4 |
| `review/M5-F3a` | ok: 193 lines as `plant.tsv` | 16.5 | 22.4 |
| `review/M6-T4b` | ok | 38.6 | 57.4 |

The sets parts 3 and 4 touched are `M3-T18`, `M4-F4`, `M4-T3b`, `M5-F3a`, `M5-F3b` (part 3, `cec781a2`) and `M3-T18`, `M5-F3a`,
`M6-T4b` (part 4, `ad294aec`): all ok, no red to name an owner for. No finding in the merge: round 2's verdict stands.

The required foreground warm-up before the STATUS commit, `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`: exit 0,
W4.8 s, memoized, no native-trace stop. Lane S2 (cores 16-19, `taskset` 16-19), 1-minute load 6 to 14 on the host.

Committed as `32f41e30`; its commit hook `make t0`: total ok, W11.2/60 s, limit 180 s, C14.0/f1.72, judged 8.1/240 CPU s, Q4/1, no
native-trace stop. `git merge-tree --write-tree --name-only HEAD main` after it: exit 0, names no file (tree `36e92950`).

**What the next steps owe:** item 11, the gate and the affected deep on lane T (triage); then the close.

## Builder repair of F1 (2026-10-20, lane L2; no gate)

Diff range: `main...M6-T1e`. The scoped repair changes only ownership 6.1's
two REJECT rows and their explanatory prose, implementing sections 4, 5.0
and 5.1 under PLAN.md §7. Java `OwnMaybeNullEscape::passMaybe`, Kotlin
`OwnMaybeNullEscape::storeMaybe` and both `OwnCalleeRow::wrap, wrapTwice`
replace the stale reject citations. The original guarded examples and their
callers are explicitly accepted. Verdicts were derived from the rules and
fixture sources; no fixture, patch port or other spec section changes.

Module acceptance passed (730 tests reported green). The required root
Gradle command and ordinary T0 hook precede the repair commit; their results
are recorded in `docs/notes/m6-t1e-f1.md`. Status remains requested for
`main...M6-T1e`; the reviewer's set updates are next, including M4-T3b's
coverage-index check and plant. The compatibility work and its owner
follow-ups in `docs/notes/m6-t1e-compat.md` remain as committed. No lane-T
acceptance or completed parent task is claimed by this repair.

## Round 1 (reviewer, 2026-10-20, lane S2 (cores 16-19); no gate before item 11): rejected

Decision "M6-T1e-B1M", item 9: round 1 on `main...M6-T1e` (merge base `4375df17`) at `9e1d99bd`, with item 4's resolutions, M6-T4b's
`b03` and `ir-swap-arms`'s record. The step before round 1 (sections 1 to 9 above) is kept.

**The precondition.** Triage's six goldens of `OwnCalleeMaybe` are committed after part 4 (`9e1d99bd`: IR, manifest and Lean under javac
and ECJ, nothing else). `review/M3-T6` alone on this tree (part 4's sweep driver, a scratch store): ok, W153.7 s, C228.1 CPU s (an
empty store computes every differential result again, as in section 3). No product file moved since part 4 (`git diff ad294aec HEAD`:
the six goldens and `STATUS.md`).

**What it read.** `docs/ownership.md` 1 ("Limits"), 2 (C1 to C4), 4, 5, 5.0, 5.1 and 9 as the branch writes them (F1 of the step answered
by `f6863790`), `docs/ir-spec.md` V-FLAG-1 and KN5; `git diff main...HEAD -- frontend/{ir,own,emit}` (`State`, `Binding`, `Bound`,
`SlotFlags`, `MethodAnalysis`; the validator; `Heap`, `Flow`, `Translator`); item 4 (b)'s merge `51a89866` (`git show --cc`) and its record
`docs/notes/m6-t1e-item4b.md`; the patches as part 4 read them.

**The property.** KN4 (sections 4 and 5): a maybe-null local `M(p)` is admitted at a `nullcmp` and a `check.nonnull`, which refine its
whole copy group (and, on the non-null side, the group that holds `p`), and at 5.0's flagged boundaries; every other use is refused;
every store and every callee write is `write(q)`; a new run of an allocation stales the old object (event 3). And the analysis settles:
section 5's head reaches `h(n+1) = h(n)` on every valid document, the limit of section 1 being for nests of loops and the one
non-monotone store step, which section 4 ("Copy groups": "section 5's iteration is unchanged") says KN4 leaves alone.

### Finding

**F1 (the text and the checker: KN4's refinement makes section 5's transfer non-monotone; a ten-line Java loop gets no manifest).**
Section 5's row for `if (nullcmp op x) T E` keeps the state in the null arm of a test of a `Ref` (section 4: "A `Null` or `Ref(p)`
test/check has its previous transfer"), while KN4 binds a tested `M(p)` `Null` in that arm, after which a dereference (V-NN-1's
`check.nonnull`) makes it `⊥`. `Ref(p) ⊑ M(p)`, but the null arm sends more from `Ref(p)` than from `M(p)`. A loop that goes on only
through that arm and assigns `null` in it alternates: from the head `Ref((P(0)))` the back edge is `M((P(0)))` (the assignment joined
with the `Ref`); from `M((P(0)))` it is `⊥`; `h(n+1) = h0 ⊔ body(h(n))` returns to `h0` (`MethodAnalysis.loop`, `next = in.join(back)`), and
the period-two cycle runs until the 1,000,000-judgement limit. This is the cause that item 4 (b) recorded for `ir-swap-arms`
(`docs/notes/m6-t1e-item4b.md`), and it is not the mutant's: source that javac and ECJ compile has it.
- *Fixture:* `review/M6-T1e` (new), `tools/probes/Spin.java`: `spin` (`while (a == null) { s += a.length; if (s > 5) a = null; }`),
  `whileNullSwapped` (`ir-swap-arms`'s rewrite of `review/M3-T1a`'s `Guards.whileNull`, as source), `spinElem` (`a[0]`, a `for (;;)` with
  a `break` on non-null), `spinCopy` (the dereference through a copy `b = a`), under javac and ECJ, each in a document of its own:
  **8 FAIL**, no manifest, "needs more than 1000000 statement judgements" (about 2 s each). The control `settles` (that is `whileNull`)
  is ACCEPTED. The merge base's checker gives each a manifest (REJECTED, `NULL_ELEMENTS` at the test and the dereference).
- *What it costs:* a limit refuses the document, so one such method leaves every method of its document without a manifest (section
  1); and `ir-swap-arms`'s planting line is a harness error at `diff:smoke` (item 4 (b)), so item 11's `mutate --check-planting` line
  cannot pass. No soundness loss: an iteration that stops stops at a fixpoint of a sound transfer.
- *The reading the fixture holds* (`expected/f1.txt`): with a head that settles each method is ACCEPTED (`spinCopy` reads `m`, `settles`
  reads `a`): `a` is non-null by `nonnull(a)`, so on the JVM the loop body never runs. Both monotone forms below give exactly these lines.
- *Repair (builder-trusted, the text and the checker on this branch; the route is the architect's if a verdict on record moves).*
  Make the transfer monotone, or the iteration ascending, and say so in sections 1, 4 and 5. Measured on scratch copies of the branch's
  `frontend/own` (not committed), over all 1,921 golden documents and this set:
  - (a) the null arm of a test of a `Ref` is `⊥` (C4: a `Ref` local is non-null): `expected/f1.txt` holds; **17 golden manifests move**
    (dead null arms stop reporting: `OwnNullGuardAssign` (three compilers), `PitNullDefensiveCopy`, `PitNullFieldRead`, `review/M3-T3a`
    `DeadArm`, `JoinLen`, `review/M3-T3b` `Assigned`, `Lengths` (javac and ECJ), `review/M3-T1c` `Kt`, `review/M4` `KRejects`). With flags
    the non-null arm is not monotone either: a `Ref(p)` test leaves the group that holds `p` as it is, an `M(p)` test refines it to
    `Ref(p)`; (a) must treat both alike.
  - (b) the head joined with the last one, `h(n+1) = h(n) ⊔ h0 ⊔ body(h(n))` (ascending, so it ends on the finite lattice whatever the
    transfer): `expected/f1.txt` holds and **all 1,921 golden manifests are byte for byte the same**.
  Either way `expected/verdicts.txt` (below) is unchanged. After the repair: items 6 to 8 for what it moves, the planting line
  `bin/achates mutate --check-planting --tier quick --only ir-swap-arms` again (I run it by hand in round 2), then round 2.

### Fixtures filed

`tests/fixtures/review/M6-T1e/` (new; no fixture marker, drivers and probes; `reads`: `cli`, `path lean/`; plain, no wall-clock check;
31 CPU s alone on the branch, 20 once the heads settle; `scripts/gate.sh --prove-reads M6-T1e` fails with only what it declares exactly as
in the checkout): `run.sh`, `README.md`, `tools/probes/{Spin.java, Kn4a.java, Kn4k.kt, Kn4m.kt}`, `tools/{Check1e.java, docs1e.py,
entries.txt, flags.txt, inputs.tsv}`, `expected/{f1.txt, verdicts.txt}`. Checks: 1, the probes compiled by javac, ECJ and the install's
kotlinc and lifted; the kotlinc document with the flags of each `T?` slot (`tools/flags.txt`, as KN1 to KN3 have the lifter write them)
valid by V-FLAG-1; 2, the product's `OwnChecker` over every document in one JVM; 3, F1; 4, the 38 lines of the probes that did not
break, each derived from the text before it was read off; `--deep` 5, every accepted probe through `achates lean`, `lake build`,
`achates run` against `achates jvm-run --heap-check` with the manifest's writes. On the branch: 8 FAIL (F1), the rest ok; `--deep`:
21 accepted probes, model = JVM on all 42 inputs, the monitor quiet (119 CPU s, W60.7 s, the default part included).

### Tried, no finding

- **KN4 on flagless javac documents** (`Kn4a`): a test of a copy refines the group (`copyTest`); the held slot (`heldSlot`); a write
  through the parameter covers no path of `(P(0))` (`writeOther`); together on both arms, one group (`sameNull`); a group left by
  `x = b` after the test (`leaveGroup`); a re-read joining the slot's group across passes (`reread`); a write to another field
  (`otherField`); the latest run in a loop (`loopAlloc`). Refused by their rules: `twoRuns` (event 3), `fieldStale` (the store stales the
  tested read), `indexStale` (event 1), `swapRef` (`ALIAS_STORE`, and its universal write stales `t`).
- **5.0 with flags** (`Kn4k`, `Kn4m`, kotlinc): a nullable field read, tested, cleared (`AMBIGUOUS_PATH`) or cleared by a callee's `W`
  (`AMBIGUOUS_PATH`); the conditional move, then a test of its local refining the group that holds the field, a re-read through it, a
  copy of the moved local (`moveCond`, `aliasMaybe`); a nullable parameter written and handed back (`nullParam`, `passMaybe` with `fill`);
  a nullable result tested (`useRet`), and in a loop before and after the call (event 3: `prevAfterCall` refused, `prevBeforeCall`
  accepted); a maybe-null value copied into a nullable value-class field (`makeQ`, `Q#<init>`); a constructor's conditional move with
  `DA` only for the unflagged field (`Bag#<init>`); two nullable fields of one object (`twoFields`); the null arm's refinement of a held
  slot, re-read (`clearThenTest`); E3's placeholder in a lazily allocating loop (`lazyLoop`). Every accepted one equals the JVM.
  `swapFields` (tests of two stale field reads) is refused `AMBIGUOUS_PATH` as section 4 says, though the snapshots decide them on the
  JVM: the text's choice, not a finding.
- **Item 4's resolutions** (`51a89866`): the narrowing copies its operand's group (`State.copy` for `narrow`); `Heap.access` follows a
  `Ref` or an `M` path with the closed-tree view check; `Flow` keeps a maybe store's snapshot live; `Translator`'s write-back of an `M`
  argument is guarded by the snapshot. The flagged probes above go through each of them, model = JVM. **`b03`/`b03c`**: decided at part 4
  (accepted on the merged tree, `review/M6-T4b` re-pinned); nothing moved since. **The patches** (items 4 (a), 5 and 7): part 3's and part
  4's readings stand; nothing moved since.
- **No new `assumes` word** (the moved manifests list `nonnull`, `unshared`, `in_range`, `disjoint`, `clinit_ok`, `no_stack_overflow`,
  `no_oom`); no IR golden changed (the 11 in the diff are new files); `docs/promise/**` untouched.

### Observations (no finding)

- **O14 (the cost of a join grows with the square of a copy group).** `State.join` keys each local by the pair of its two groups, and a
  group is a record whose hash and equality walk its sets, so one join costs about the sum of the squares of the group sizes. A method
  with N copies of one array and 200 `if`s after them (`build/rv1e5/gen_wide.py`, not committed): N = 2,000, 27 ms per `if` on the
  branch against 3.5 on the merge base; N = 4,000, 112 against 8.3. Section 1's limit counts judgements, not their cost, so a
  code-size-legal method with ten thousand copies would cost about 0.7 s per join; the merge base is linear per judgement there (it
  copies its bindings map at each assignment), so the claim "cannot make the checker run for hours" was already a matter of constants
  for huge methods. No person-written method has thousands of copies of one reference. A hash cached per group, or groups keyed by
  identity, would remove it; the builder's choice.
- **O5, measured over the corpus.** All 1,921 golden documents through each checker in one JVM, the second of two rounds: branch 1,755 ms
  against the merge base's 1,464 (+20%); the outliers are the nests (`review/M3-T3a` `OuterSend` 16-17 ms, `review/M3-T3b`
  `OutlineLoop` 16-17 against 7). No budget moves on the goldens; the gate's `achates check` rows and the deep nests are where it shows.
- **O15 (the limit's message).** For F1's documents the message says "a nest of loops is judged again for each pass of the loop around
  it", which is not the cause. Once the heads settle no valid document should reach it by a non-monotone step; if (b) is chosen, the
  sentence of section 1 about "a loop whose head never settles" can go.

### What the next steps owe

- builder-trusted: F1's repair (sections 1, 4 and 5 of `docs/ownership.md` and `MethodAnalysis`), with a module test of a loop of
  `Spin`'s shape; if a verdict on record moves (form (a)), the architect's route first;
- then triage (items 6) and the reviewer (item 8) for what the repair moves, if anything;
- round 2: `review/M6-T1e` all ok (and its `--deep`), the planting line of `ir-swap-arms` by hand, every set with a `run.sh` alone.


## Round 2 requested (builder-trusted, 2026-10-20, lane S2 (cores 16–19); no gate before item 11)

Diff range: `main...M6-T1e`; round-1 F1 repair: **`e42c2a411`**
(`b99ed832b..e42c2a411`). The step before round 1 and round 1 above are retained.

**F1 repaired by form (b).** `MethodAnalysis.loop` retains the previous head:
`h(n+1) = h(n) ⊔ h0 ⊔ body(h(n))`, including the body's continues. This makes
the head ascending on the finite lattice even when KN4's null refinement
removes a back edge. The final pass alone still supplies reports, summary
effects, resolution and outward sends. `docs/ownership.md` sections 1, 4, 5
and 5.1 state the convergence rule and its relation to SCC summary union;
the statement and nesting bounds are unchanged. The module regression tests
Spin's shape, both a direct and copied dereference and both back-edge forms,
within 100 statement judgements. It failed before the repair and passes now.
O14 and O5 are left as observations; no performance repair is included.

**Acceptance:** own module 445 tests pass; fixtures build 1,921 built, 0 errors;
all 1,921 IR goldens, 1,921 manifests and 9,925 Lean modules equal, none missing
or failing; `review/M6-T1e/run.sh` alone **12 ok, 0 failed**, all 10 Spin lines
and the other 38 method lines equal their unchanged expectations; root
`git apply --check` of all 103 catalog Java patches passes. No review set,
fixture or comparison changed. Details, timings and the progressing T0
wall-limit retry: `docs/notes/m6-t1e-loop-heads.md`.

**Items 6 to 8 after this repair:** item 6 (goldens and stored results),
**nothing**; item 7 (patches), **nothing**; item 8 (sets and pins), **nothing**.
The unchanged `review/M6-T1e` now settles and gives the text's verdicts.
The repair commit's ordinary hook passed T0: W22.5 s, C41.7/f1.81,
judged23.0/240 CPU s, Q4/1. Required foreground root Gradle passed, native
trace 59/59 with no known stop. The record commit also takes its required
foreground root Gradle run and ordinary hook. No gate or affected deep run;
the parent task stays in progress.

**For the reviewer in round 2:** the repaired F1 and text, `review/M6-T1e`
including `--deep`, the `ir-swap-arms` planting line by hand, and every set
with a `run.sh` alone, as round 1's next steps specify. Item 11 remains later.

## Round 2 (reviewer, 2026-10-20, lane S2 (cores 16-19); no gate before item 11): approved

Round 2 on `main...M6-T1e` at `6af1dd4b` (merge base `4375df17`): F1's repair `e42c2a41` (`b99ed832..e42c2a41`) and the request
`6af1dd4b`. The step before round 1 and round 1 above are kept. Warm-up `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`
once in the foreground before the first commit: exit 0, W4 s (up to date), no test failure, no known stop. Host load 3 to 30 during the
measurements below (lane S2 is E-cores).

**What it read.** `git diff b99ed832 HEAD`: `MethodAnalysis.loop` (one line, `next = head.join(in).join(back)`, `back` the end of the
body joined with its continues, and its comment), `LoopTest.aNullArmThatLosesItsBackEdgeKeepsTheEarlierHead`, `docs/ownership.md`
sections 1 ("Limits"), 4 ("Copy groups", the paragraph on the finite lattice), 5 ("The iteration") and 5.1 ("Strongly connected
components"), `docs/notes/m6-t1e-loop-heads.md`; `State.join` and `State.equals`, on which the new rule rests. No fixture, golden,
patch or `docs/promise/**` file moved since round 1.

**The property.** Section 5 as the repair writes it: a loop's head ascends, `h(n+1) = h(n) ⊔ h0 ⊔` the end of the body started in
`h(n)` and its continues, until `h(n+1) = h(n)`, and it settles on every valid document even where a transfer is not monotone (sections 1
and 4); only the pass judged in that head reports, records `R` and `W`, resolves and sends outward. That head contains the entry and
every back edge from itself, so the final pass is judged in an invariant of the loop and stays sound. The verdicts are the text's.

**F1's repair against round 1's statement of it.** Round 1 asked for form (b), `h(n+1) = h(n) ⊔ h0 ⊔ body(h(n))`, said in sections 1, 4
and 5. The code is that formula (`head` starts as `in`; continues included, as section 5 says). Section 1 drops the sentence about a loop
whose head never settles (O15 answered) and keeps both limits. Section 4 names the lattice's components and their joins. Section 5 states
the iteration, its two non-monotone steps (the null arm of a `Ref` against an `M`; the refused move) and that only the final pass reports.
Section 5.1 says each round's analysis uses those heads. The text, the code and the module test agree.

### Fixtures filed (no finding)

`review/M6-T1e` extended (no fixture marker; `reads` unchanged, `cli` and `path lean/`; plain, no wall-clock check): `tools/probes/Heads.java`
(javac and ECJ, one document per method, and its javac document whole for `--deep`), `expected/heads.txt` (12 lines, each derived from
the text before it was read off), check 3b in `run.sh`, 12 entries in `tools/entries.txt`, 11 inputs in `tools/inputs.tsv`, the property
in `run.sh` and `README.md` brought to the repaired text. `expected/f1.txt` and `expected/verdicts.txt` are unchanged. On the branch:
**24 ok, 0 failed** (W11.5 s, C15.8 CPU s alone in the sweep); `--deep` **50 ok** (the 10 F1 lines, the 12 Heads lines, the 38 lines, 26
accepted probes model = JVM, the monitor quiet; W57.7 s); `scripts/gate.sh --prove-reads M6-T1e`: passes with only what it declares.
Under round 1's head (a scratch copy of the checker with `next = in.join(back)`, not committed, over the same documents) 10 of check
3b's 12 lines differ: `nestedSpin`, `spinCont`, `spin2` and `recSpin` get no manifest from the limit, and `keepsArm` reads ACCEPTED.

### Round 1's owed checks

- **`review/M6-T1e`** on the branch before the extension: `--deep` 33 ok, 0 failed (W44.3 s); every F1 line holds.
- **The planting line, by hand:** `bin/achates mutate --check-planting --tier quick --only ir-swap-arms` (snapshot `aa7d2df3cc0d`):
  `planting ir-swap-arms ok: step=rewrite/diff:smoke status=caught: 174 (141.4 s)`, exit 0, W160 s. At round 1 it was a harness error at
  `diff:smoke` (the limit, no manifest for `review.Guards#whileNull`). The catalog's `caught_by` names `diff:smoke` first.
- **Every set alone** (part 4's sweep driver: `scripts/gate.sh`'s `short_jvm`, a scratch store, `cli loaded` sets through
  `review-loaded-run.sh` with `GATE_FRESH=1`): **103 sets, 102 ok**, 2,701.5 CPU s, W2,082 s. `review/M4-T2b`: every check ok,
  **OVER CAP** (C61.7/60 CPU s, W57.7 s, load about 25), as part 3 recorded on E-cores; not a failure. `review/M3-T6` ok at C226.4 CPU s
  (the scratch store is empty, so it computes every result again, as in section 3 and round 1).
- **Items 6 to 8, checked myself:** `fixtures build --out build/fixtures`: 1,921 built, 0 errors; `fixtures golden`: 1,921 IR documents,
  1,921 manifests and 9,925 Lean modules equal, none missing or failing; `git apply --check` of all 103 `mutation/patches/*.patch`: all
  apply. Nothing moved, as the request says.

### Tried, no finding

- **Another loop shape whose head does not settle.** `Heads.java`: F1's loop nested in F1's loop (`nestedSpin`), with a `continue` for
  its only back edge (`spinCont`), with two locals (`spin2`), in a method that calls itself (`recSpin`, section 5.1's rounds), and a
  `continue` of an outer loop from an inner one (`contSpin`). Each settles and is ACCEPTED with nothing read, as derived (a counting copy of the
  checker gives F1's `Spin.spin` 2 passes, 15 judgements). **The join itself:** the ascending head ends
  only if `State.join` is a semilattice join on its representation and `equals` compares that representation. A fuzzer in `achates.own`
  (`build/rv1e6/fuzz`, not committed) built random states with `State`'s own operations (`with`, `copy`, `read`, `refine`, `invalidate`,
  `assigned`, `leaves`) over five locals and five paths, DA and L included. Over 20,000 triples: idempotent, commutative, associative,
  absorbing, `⊥` the identity, `a ⊔ b` and `b ⊔ a` hashing alike; **0 failures**. Every ascending chain over random back edges reached equality
  (longest 57 steps). Paths stay finite as section 4 says: typed steps, the method's index expressions, and cyclic class types go to the
  class-flow pass, which has no paths.
- **A widening that loses a verdict the text gives.** `keepsArm` (`expected/heads.txt`): the null arm of a test of a `Ref` keeps the state
  (section 5's table), so the first pass, from `Ref((P(0)))`, runs `b = d` there. The accumulated head keeps that pass, although in the
  settled head `M((P(0)))` the arm ends at the check of a `Null`, so the use `b[0]` at the top is `AMBIGUOUS_PATH` (line 16). Round 1's
  head reads ACCEPTED, `reads=c`; on the JVM the arm never runs. This is the text's reading, not a finding: no section (11 and 12's examples,
  6.1 and 6.2's rows, the promise package, PLAN §7) promises the other verdict, the 1,921 golden manifests are unchanged, and the result
  is sound. It is a precision cost of form (b): form (a), a `⊥` null arm for a `Ref`, would accept `keepsArm` but moves 17 golden manifests.
  No other loss: a monotone transfer gives the same heads under both rules (each Kleene head already contains the last one).
- **A cost the text's bound no longer covers.** Both limits are counts, and the repair keeps them: every pass is counted, and the count
  stops each document above. The time per judgement is not counted: see O14 below.
- **Nothing else moved:** no `assumes` word, no golden, no `docs/promise/**` line (`git diff main...HEAD -- docs/promise` is empty).

### Observations (no finding)

- **O14, measured against section 1's sentence.** Section 1 says the limits bound the analysis "so that a document cannot make the checker
  run for hours". With KN4's copy groups, one join costs about the sum of the squares of the group sizes (round 1). Witness: N copies of
  one array, then a nest of D loops whose innermost body is eight `if`s (`build/rv1e6/cost/gen2.py`, not committed). At N = 4,000 and
  D = 6 the method is 19,718 bytes of code with 4,010 locals; javac compiles it. CPU per loop judgement, measured from D = 4 to D = 6:
  - **branch:** 18.2 ms. A nest deep enough to reach the 1,000,000-judgement limit (D = 17, same code size) therefore runs about 5 hours
    before the limit refuses it.
  - **merge base:** 1.5 ms (about 25 minutes); 3.45 ms at N = 8,000 (about an hour, load 30).

  On main the per-judgement cost is linear in the state, so near the class-file size limit (about 13,000 copies) the sentence was
  already true only up to a constant (round 1). On the branch the cost is quadratic, and the sentence fails at 4,000 copies (20 KB of
  code). The counts still hold, so by this round's
  instruction this stays an observation; **it is the person's to decide.** If they read "hours" as a bound, it is a finding on the
  branch, and a repair is a hash cached per group (`State.Group` is immutable) with pairs keyed by group identity, which makes one join
  linear in the state.
- **O16 (the repair's extra join).** `head.join(in)` is a no-op (`h0 ⊑ h(n)` because the head starts at `h0` and ascends), but it costs a
  full join each pass: N = 2,000, D = 6 with one `if`, 8.2 s on the branch against 6.1 s with round 1's head. `next = head.join(back)`
  gives the same heads. The text's formula with `h0` in it is equivalent and can stay.
- **O15 answered.** Section 1 no longer says a head can fail to settle. The limit's message ("a nest of loops is judged again for each
  pass of the loop around it") now names the only way to reach it.

### What the next steps owe

- Item 10 onward as `plan/M6-tasks.md` orders it; item 11's `mutate --check-planting` line can now pass for `ir-swap-arms` (above).
- The person: O14, which reading of section 1's "hours" holds.
