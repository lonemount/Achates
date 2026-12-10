status: approved

Diff range: `main...M4-T2a`. Calls/index implementation: `7f81454f..M4-T2a`;
current main merge: `28e634ee` (main `d9594d82`). The step-1 default/golden
commit is `38b68236`. M4-T1c's inherited commits were approved through
round 5 and are not requested again, except the explicit fix of finding 13.

## Activation round 2 (reviewer, 2026-10-08): approved

Scope (`plan/M4-tasks.md`, M4-T2a "Round 2"): the activation commit `bddadedf` and the fixes since round 4's approval (`c327de5b`). The
fixes are A2 `b2844288` (`frontend/cli` `DiffUnits`), A17/A18 `e1da6fbd` (`frontend/structure` test code: `FixtureTreeTest`, `Interp`,
`InterpCallsTest`) and the main merge `28e634ee` (it touches no `frontend/` or `lean/` file). Since `c327de5b` no file of
`frontend/{ir,lift,structure/src/main,own,emit,kotlin,fixture}`, `lean/AchatesExec*` or `frontend/cli/src/main` changed except
`DiffUnits`. **Approved.**

**Property** (`docs/fixture-format.md` 3.1, 6.2, 12.1; PLAN 9.2; the round-2 list of the plan). The activation:
- adds exactly the outputs of the approved code for the (fixture, compiler) pairs that the two Done lines make active;
- changes no output that existed;
- leaves every saved evidence result following its header.

The fixes keep every comparison of the module tests, and every set that derives goldens on its own agrees with the new ones.

### What I checked, each against the activated tree

1. **Add-only.** `git diff --name-status e1da6fbd bddadedf`: 3,338 added (3,336 under `tests/fixtures/expected/`, the two step notes),
   `STATUS.md` modified, nothing deleted or modified under `expected/`. In `STATUS.md`, 258 waiting lines are removed, each naming
   exactly the ten tasks. 23 remain: `review/M4/` (M4-R2) and the 22 that name M4-T16e. M4-T2a's Done line is new. M4-T1c already had
   lines under "Done this milestone", and the tool reads any `- M4-T1c · ` line, so only M4-T2a's line changed what is active.
2. **The pairs, read again** (`build/rv2a7/pairs.py`: sections 1, 2, 3.1, 4 and 5 of the fixture format from the text, on `STATUS.md`
   before and after). The active pairs go from 992 to 1,409: 417 new (144 javac, 144 ECJ, 122 kotlinc, 7 assembler), none lost, 1,274
   newly active (file, part)s. The IR goldens added are exactly those 417 pairs. Each has its manifest, its evidence result and five
   Lean modules (2,085).
3. **The approved code's output.** `fixtures build --no-cache` into scratch, then `fixtures golden --no-cache --built` on it: 1,409 IR
   documents, 1,409 manifests and 7,045 Lean modules, all equal.
4. **Evidence.** The 417 new results hold 2,201 methods. Each verdict agrees with the manifest's status, and every check passes: 1,659
   `diff+monitor`, 353 `none`, 132 `monitor`, 29 `shared-vs-copied`, 28 `static-write`. I ran `achates evidence` again on the 273 newly
   active files with inputs nobody had run before:
   - `--seed 1`: 299,198 rows;
   - `--profile deep --seed 7`: 6,737,188 rows, 1,976 s.

   Both runs: 417 results equal to the saved ones, 2,201 pass, 0 mismatches.
5. **Every set that derives goldens on its own, `--deep`, alone, on the activated tree** (`build/rv2a7/deepsweep.sh`; the builder's
   affected deep skipped "review fixtures, left-out paths and --deep"). All rc 0: M2-T6a (1,409 goldens judged, 528,884 JVM runs), M1-S1,
   M3-T3c (`achates check` and `achates lean --manifest` on every golden byte for byte, 21 min), M3-T6, M2-S1, M3-S1, M3-T4a, M4-T4a,
   M4-T4b, M3-D2spike and M4-T2a. M2-T6a's and M3-T3c's activation-gated plants now run on the new goldens.
6. **The M4 entries of the manifests, read again (new: `review/M4-T2a` section 6, `tools/goldens4.py`).** M3-T3c writes the M3 entries
   again and takes the M4 ones as they stand ("1,809 of M4"), so I fed the manifest goldens to the M4 checker's second readings:
   - the leaf rule (M4-T16c's `leaf16.py` with M4-T16d's walker) agrees on `closed_world` for all 8,663 accepted methods (52 list it);
   - every open parameter, result, local or constant type is an `UNSUPPORTED_TYPE`;
   - the 15 other `UNSUPPORTED_TYPE`s are class flows (ownership section 3: a `Sub` into a `Base` place, a reason with a line);
   - the M4-T3a prototype gives the manifest's line on 8,419 entries, with 3 standing N1 differences (194 documents it cannot read:
     blocks, switches, outlines);
   - eight manifests planted in memory are each reported;
   - under `--deep`, the heap against the value model with the manifests' write-backs, on 8,663 accepted methods: no failure, 0 runs
     that met an outside object without `closed_world`, 1,392 methods the interpreters cannot run (long operations, blocks), counted.

   The 34 pairs that M4-T16e will activate (`--with-waiting` into scratch, `achates check`) agree as well: 199 accepted, 189 with
   `closed_world`, 4 class flows.
7. **A17/A18 and A2.**
   - A18 binds a call's I value to a Z parameter only in 0/1 and throws outside it: stricter than before, so it cannot hide a lifter
     that links an argument out of range (L19 (d)).
   - A17 skips a fixture that `Fixture.active(3)` does not select, which is the test's declared scope (it builds at `MILESTONE = 3`).
     The resolve, header, reason, JVM and inconclusive comparisons of every selected part are unchanged.
   - A2 skips the shapes of a manifest-rejected method. The judge still reports an ACCEPT header against REJECTED (`EvidenceCommandTest`),
     and a rejected method has no model to run.

### Fixtures filed

No check fails against the branch. I filed none for a finding.
- `review/M4-T2a`: section 6 above (`tools/goldens4.py`, run after the JVM). `want` is 80 (70 + 10); `reads` declares the manifests,
  the prototype and the three tool directories it imports, and `scripts/gate.sh --prove-reads M4-T2a` passes with only those. The
  README and `run.sh` now say that the set is active and that `LeafRule4.java` is judged (its six results pass).
- `review/M3-T18`: its deep reader brought to M4's field stores (`docs/reviews/M3-T18.md`, last section; four plants). This closes the
  STATUS.md blocker "needs a reviewer update". `run.sh --deep` is all ok on the activation; it had 33 `FAIL` lines, the same as at round
  4, which the activation did not cause.

### What I tried that did not break it

Fresh seeds, quick and deep, on every newly active accepted method; a no-cache rebuild against every golden; the prototype, the leaf
reading and the heap model on all 1,409 manifests (and on the 34 waiting pairs); every golden-deriving set's `--deep`. Before I counted
them as findings, the differences I met were:
- duplicate reasons: the manifest has one per instruction (`at`), the prototype a set (3.2 compares sets);
- the 15 class flows;
- interpreter gaps of the prototype (`lshr`, `lcmp`, `block`, `switch`), counted, not judged.

None is a product finding.

### The gate

`make gate` once on the working tree with the set changes, detached and waited for in the foreground: **ok, 261.4 of 600 s**, every
row ok, nothing over cap or cancelled. The rows that ran fresh (the rest memoized):

```text
review fixtures: M1-S1                       ok                 53.5    425.3     29.0     1.02     28.2       25/13ms
review fixtures: M2-S1                       ok                 12.5    371.6     17.7     none     17.7         5/1ms
review fixtures: M2-T6a                      ok                 39.5    415.7     25.7     1.02     24.9       19/10ms
review fixtures: M3-D2spike                  ok                 54.6    470.6     37.3     1.05     35.4       42/16ms
review fixtures: M3-S1                       ok                 18.3    373.7     19.6     none     19.6         6/3ms
review fixtures: M3-T12                      ok                 44.2    515.2     17.1     1.02     16.6         2/0ms
review fixtures: M3-T18                      ok                  0.1    355.9      0.0     none      0.0         0/0ms
review fixtures: M3-T1c                      ok                 22.4    391.2     26.0     1.02     25.3        11/5ms
review fixtures: M3-T3b                      ok                 45.1    470.7     37.6     1.05     35.8       37/13ms
review fixtures: M3-T3c                      ok                 36.9    509.6     30.9     1.09     28.2         0/0ms
review fixtures: M3-T6                       ok                 33.8    425.2     24.4     1.05     23.2        15/9ms
review fixtures: M4-T2a                      ok                 21.2    376.1     14.5     1.00     14.5         8/4ms
review fixtures: M4-T3a                      ok                 46.7    472.3     25.1     1.05     23.9       37/13ms
build of generated code                      ok                 45.7    515.3     58.1
determinism check (extract, lean twice, cmp) ok                 44.4    515.3     28.2
diff --profile quick, fixtures + generated   ok                 48.2    469.3     83.8
evidence --all                               ok                 47.0    420.9     83.1
total                                        ok                261.4    600.0
```

`--deep` CPU of the sets (cgroup, alone): M2-T6a 418, M1-S1 102, M3-T3c 3,084, M3-T6 95, M2-S1 30, M3-S1 30, M3-T4a 278, M4-T4a 124,
M4-T4b 565, M3-D2spike 390, M4-T2a 341, M3-T18 244 CPU s.

## Activation round 2 requested (builder-trusted, 2026-10-08)

Diff range: `main...M4-T2a`. Activation commit **bddadedf**;
prerequisite A17/A18 commit **e1da6fbd**; activation baseline e1da6fbd.
Main d9594d82 is already merged at 28e634ee; the step's conflict-free
merge-tree check and git merge main require no new merge commit.
Round 4 approved the calls/index code at c327de5b. M4-T1c's object
lifter was approved through round 5. This request covers the activation
and the fixes since that approval, including the module-test repairs;
it does not reopen those approved implementations.

### Sections implemented

- PLAN sections 3, 4 D10, 6.1-6.4, 7, 8, 9.2 and 10.4;
  plan/M4-tasks.md M4-T2a step 5 and its round-2 confirmation.
- docs/ir-spec.md 2.6, 3.2.1, 3.2.3 form 6, 3.3, L19, L30-L39
  and 7.1 (objects, calls, class index and closure).
- docs/ownership.md 3, 5.1 and 6 (object types, borrowed paths,
  calls and writeback); docs/naming.md objects, calls and overloads.
- docs/fixture-format.md 3.1/3.2 and 12.1 (activation, exact verdicts,
  reasons and evidence); PLAN D10/6.1/8 and IR 3.2.3/3.3 for A18's
  interpreter descriptor binding; fixture-format 3.1 for A17's selection.

No promise vocabulary, same-behavior rule, fixture/header, comparison,
bound, limit or sample count is changed.

### Activation inventory and acceptance

Removed exactly 258 waiting lines whose tasks are the ten pipeline
tasks, with their obsolete M4-plan comment. Kept the waiting heading,
first comment, M4-R2 line and all 22 M4-T16e lines. M4-T1c and
M4-T2a have final Done lines; completed task progress entries move out
of Tasks in progress, with their history retained in notes and reviews.

| Check | Count/result |
|---|---:|
| Newly active parts | 1,274 |
| Newly active compiler/fixture pairs | 417 (144 javac, 144 ECJ, 122 kotlinc, 7 assembler) |
| Newly active judged entries | 2,201 |
| New IR documents / manifests / evidence files | 417 each |
| New Lean modules | 2,085 |
| All additions | 3,336, every file byte-equal to reviewer scratch |
| Existing outputs | 7,936, every original SHA-256 unchanged |
| Remaining waiting parts | 151, only M4-R2/M4-T16e paths |
| Golden comparison | 1,409 IR documents and manifests, 7,045 Lean modules, all equal |
| Evidence comparison | 1,409 saved results equal; 9,866 methods pass, zero pending/fail |
| Lint | 965 valid, zero errors |

Every new pair has all eight outputs. Audited every new IR, manifest,
evidence result and Lean byte; IR digests, selected ids, header verdicts
and manifest status agree. New evidence checks: 1,659 diff+monitor,
353 none, 132 monitor, 29 shared-vs-copied, 28 static-write; all pass.
No previously active pair changes its selected entries. Re-audit after
deep confirms the same counts and bytes.

Acceptance command `./gradlew :frontend:lift:test :frontend:structure:test
--console=plain` passes (40.256 s). Fixture build, golden update,
evidence update, full golden/evidence comparisons and lint pass.
Exact command timings and audit/JUnit inventories are in
`docs/notes/m4-t2a-step5-eighth-results.json`; narrative and tables in
`docs/notes/m4-t2a-step5-eighth.md`.

### A17/A18 prerequisite

Both structured and block interpreter parameter bindings convert the
call's in-range I value 0/1 to the callee's Boolean Z parameter. Existing
Boolean entries and Eval's widened B/S/C representations stay as they
were. Call traces, order and all interpreter limits are unchanged; an
Integer outside 0/1 for Z is an error, not silently narrowed. The new
fast regression compares chained Boolean calls and Boolean entries
with the JVM and both interpreters' complete traces/outcomes.

The fixture-tree resolution checks Fixture.active(MILESTONE), exactly
as its build does. All applicable-part/reason/JVM comparisons and the
unchanged inconclusive threshold remain. The one standalone foreground
FixtureTreeTest passes **79.118 s**, one test / zero failures, 2,209
parts / 577,389 completed runs / unchanged 111 bounded inconclusive.
Foreground T0 passes 44.5/60 s; the prerequisite is committed before
activation. Its exact output and inspected JVMS contract are in
`docs/notes/m4-t2a-a18.md` and its result JSON.

### One foreground gate: green

`make gate` once passes **231.9/600 s**, command wall 231.982 s.
Every row green; no failure, cap overrun, cancellation or budget overrun.
No waiting-state exemption is needed and no cancelled-step follow-up
or tier retry occurs. Quick differential: 9,862 methods / 1,124 units /
2,083,650 rows, zero mismatches/not-modeled/errors; all memoized.

```text
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.4        -        -
install the achates command                  ok                  0.2    598.0      0.3
achates fixtures lint                        ok                  0.5    597.1      0.7
achates fixtures build                       ok                  1.4    596.6      2.8
achates fixtures list                        ok                  0.6    595.1      0.9
no forbidden keyword in AchatesExec          ok                  0.0    594.4      0.0
mutation runner self-test                    ok                  1.7    594.4      4.5
make check-promise                           ok                  0.0    592.6      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    598.5      0.0
gradle build                                 ok                  1.1    597.1      0.7
golden IR and Lean of the fixtures           ok                  4.2    377.2      3.5
make check-roles                             ok                 10.9    382.2      5.8
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok (memoized)       0.0        -        -
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok (memoized)       0.0        -        -
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 48.2    476.4     37.2     1.05     35.4        24/7ms
review fixtures: M2-S1                       ok (memoized)       0.0        -        -
review fixtures: M2-T1a                      ok (memoized)       0.0        -        -
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok (memoized)       0.0        -        -
review fixtures: M2-T1e                      ok                 23.1    518.3     25.7     1.04     24.6         8/2ms
review fixtures: M2-T2a                      ok                 22.3    494.9     22.2     1.04     21.2         1/0ms
review fixtures: M2-T2b                      ok                 41.6    518.3     30.1     1.04     28.8         9/2ms
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok (memoized)       0.0        -        -
review fixtures: M3-D2spike                  ok (memoized)       0.0        -        -
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok (memoized)       0.0        -        -
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok                 62.2    467.0     17.5     1.05     16.5        29/9ms
review fixtures: M3-T13a                     ok                 47.8    420.4     21.8     1.06     20.4       23/10ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok (memoized)       0.0        -        -
review fixtures: M3-T1a                      ok (memoized)       0.0        -        -
review fixtures: M3-T1c                      ok                 27.1    404.5     26.5     1.06     24.8        17/7ms
review fixtures: M3-T3a                      ok (memoized)       0.0        -        -
review fixtures: M3-T3b                      ok                 45.5    427.9     37.7     1.05     35.6        18/8ms
review fixtures: M3-T3c                      ok (memoized)       0.0        -        -
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok (memoized)       0.0        -        -
review fixtures: M4-T15a                     ok (memoized)       0.0        -        -
review fixtures: M4-T15b                     ok (memoized)       0.0        -        -
review fixtures: M4-T16b                     ok (memoized)       0.0        -        -
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok (memoized)       0.0        -        -
review fixtures: M4-T1c                      ok (memoized)       0.0        -        -
review fixtures: M4-T1d                      ok (memoized)       0.0        -        -
review fixtures: M4-T1e                      ok (memoized)       0.0        -        -
review fixtures: M4-T2a                      ok (memoized)       0.0        -        -
review fixtures: M4-T2b                      ok (memoized)       0.0        -        -
review fixtures: M4-T3a                      ok                 45.5    466.2     25.6     1.05     24.2        27/8ms
review fixtures: M4-T4a                      ok (memoized)       0.0        -        -
review fixtures: M4-T4b                      ok (memoized)       0.0        -        -
review fixtures: M4-T6                       ok (memoized)       0.0        -        -
review fixtures: M4-T8e                      ok (memoized)       0.0        -        -
build of generated code                      ok                 51.2    518.4     58.4
conformance --profile quick                  ok                  6.0    472.4      6.6
determinism check (extract, lean twice, cmp) ok                 51.0    518.2     29.0
diff --profile quick, fixtures + generated   ok                 46.3    467.0     86.6
evidence --all                               ok                 48.7    420.5     83.0
coverage rule (achates coverage)             ok                  1.3    594.4      1.4
licenses of the public fixtures (achates licenses check) ok                  0.3    594.4      0.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     81.6  took   2.1  cpu   2.1  factor 1.04
  at    103.7  took   2.3  cpu   2.1  factor 1.04
  at    126.0  took   3.2  cpu   2.1  factor 1.05
  at    149.2  took   3.1  cpu   2.1  factor 1.06
  at    172.4  took   3.0  cpu   2.1  factor 1.05
  at    195.4  took   3.6  cpu   2.1  factor 1.06
  at    219.0  took   2.9  cpu   2.1  factor 1.08
total                                        ok                231.9    600.0
```

### One foreground affected deep: all required rows green

`AFFECTED=1 make deep` runs once, command wall **4,021.875 s**.
The fresh gate portion passes. All 83 module deep tests pass (CLI 7,
emit 8, lift 4, own 3, structure 61), zero failures/errors/skips.
FixtureTreeTest also passes in the full suite (76.014 s), with the same
2,209 parts / 577,389 completed runs / 111 bounded inconclusive.
Deep conformance completes: zero affected operations out of 91.
Deep differential: **3,201 methods / 300 units / 14,392,369 fresh rows,
zero mismatches, not-modeled methods or errors**.

**The raw tier exits 2 solely at the explicit scale exclusion.** Step
5.6 assigns the 9,999-program scale generator to the person. The existing
ignored task CLI wrapper, via gen-step's documented ACHATES_CLI override,
reports NOT RUN and exits 125 before launching Achates for that call.
It delegates every other call unchanged. The table retains its honest
FAILED (125) scale row and FAILED total; no whole-deep green result is
claimed. Every row required by this step is green. No scale program is
generated or compared, no freshness flag is cleared, and no tier,
module, test, set or differential is retried.

```text
tier deep: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.4        -        -
install the achates command                  ok                  0.2     none      0.5
achates fixtures lint                        ok                  0.5     none      1.5
achates fixtures build                       ok                  1.8     none      5.8
achates fixtures list                        ok                  0.8     none      2.5
no forbidden keyword in AchatesExec          ok                  0.0     none      0.0
mutation runner self-test                    ok (memoized)       0.0        -        -
make check-promise                           ok                  0.0     none      0.0
lake build AchatesExec AchatesProof conformance ok (memoized)       0.0        -        -
gradle build                                 ok (memoized)       0.0        -        -
golden IR and Lean of the fixtures           ok (memoized)       0.0        -        -
make check-roles                             ok (memoized)       0.0        -        -
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok (memoized)       0.0        -        -
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok (memoized)       0.0        -        -
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok (memoized)       0.0        -        -
review fixtures: M2-T1a                      ok (memoized)       0.0        -        -
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok (memoized)       0.0        -        -
review fixtures: M2-T1e                      ok (memoized)       0.0        -        -
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok (memoized)       0.0        -        -
review fixtures: M3-D2spike                  ok (memoized)       0.0        -        -
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok (memoized)       0.0        -        -
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok (memoized)       0.0        -        -
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok (memoized)       0.0        -        -
review fixtures: M3-T1a                      ok (memoized)       0.0        -        -
review fixtures: M3-T1c                      ok (memoized)       0.0        -        -
review fixtures: M3-T3a                      ok (memoized)       0.0        -        -
review fixtures: M3-T3b                      ok (memoized)       0.0        -        -
review fixtures: M3-T3c                      ok (memoized)       0.0        -        -
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok (memoized)       0.0        -        -
review fixtures: M4-T15a                     ok (memoized)       0.0        -        -
review fixtures: M4-T15b                     ok (memoized)       0.0        -        -
review fixtures: M4-T16b                     ok (memoized)       0.0        -        -
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok (memoized)       0.0        -        -
review fixtures: M4-T1c                      ok (memoized)       0.0        -        -
review fixtures: M4-T1d                      ok (memoized)       0.0        -        -
review fixtures: M4-T1e                      ok (memoized)       0.0        -        -
review fixtures: M4-T2a                      ok (memoized)       0.0        -        -
review fixtures: M4-T2b                      ok (memoized)       0.0        -        -
review fixtures: M4-T3a                      ok (memoized)       0.0        -        -
review fixtures: M4-T4a                      ok (memoized)       0.0        -        -
review fixtures: M4-T4b                      ok (memoized)       0.0        -        -
review fixtures: M4-T6                       ok (memoized)       0.0        -        -
review fixtures: M4-T8e                      ok (memoized)       0.0        -        -
build of generated code                      ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  5.2     none      8.6
determinism check (extract, lean twice, cmp) ok                102.8     none    192.0
diff --profile quick, fixtures + generated   ok                 33.1     none     94.7
evidence --all                               ok                 68.8     none     99.3
coverage rule (achates coverage)             ok (memoized)       0.0        -        -
licenses of the public fixtures (achates licenses check) ok (memoized)       0.0        -        -
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
gradle deepTest (affected since main)        ok               2233.4     none      3.9
conformance --profile deep --affected        ok                  0.4     none      1.0
diff --profile deep --affected               ok               1597.4     none   5500.9
generator at scale (9999 programs, fresh seed) FAILED (125)        0.0     none      0.0
review fixtures, left-out paths and --deep   skipped (AFFECTED)        -        -        -
near-miss suite                              skipped (M4)          -        -        -
mutation analysis                            skipped (M5)          -        -        -
real-world corpora                           skipped (M7)          -        -        -
proof regression (make proofs)               skipped (M8)          -        -        -
total                                        FAILED           4021.8     none
```

### Commit checks and next review

Activation commit bddadedf uses the step's specified message, Role:
builder-trusted, and normal hooks. Foreground T0 passes 29.0/60 s;
normal pre-commit T0 passes 15.6/60 s. The review-record foreground T0 passes 5.5/60 s (5.617 s wall),
and make check-roles passes. Its commit uses the normal staged-role
and T0 hooks. No hook bypass or push.

Round 2 should confirm add-only outputs, pair/name/count agreement,
approved-code generation, exact header evidence and the A17/A18 repairs.
The person's scale task and the waiting M4-R2/M4-T16e fixtures remain
outside this activation. Prior requests/findings below are historical.

## A17 prerequisite stopped before eighth activation (2026-10-08)

Diff range: `main...M4-T2a`; session baseline `84ad5334`.
This records the **builder-trusted owner prerequisite A18**, not an
activation round-2 request. No new trusted code or activation is committed.
The review file's first line remains `status: requested`.

The temporary Fixture.active(MILESTONE) selection fix implements
`docs/fixture-format.md` 3.1 and PLAN 6.4 / 9.2. The required one
standalone foreground test fails (83.048 s) on three CallStatic.callPick
comparisons, Integer-to-Boolean cast in the test interpreter, after
reaching 2,209 parts and 576,489 successful runs. All fixture, reason,
JVM and bounded-inconclusive comparisons are preserved. The selection
candidate is fully restored; A17 remains pending validation after A18.

The next owner step follows PLAN 4 D10 / 6.1 / 8 and IR 3.2.1, 3.2.3
form 6, 3.3 and L19(d): the interpreter's caller reads a Boolean return
as Integer 0/1, but its callee entry expects a Boolean for ofBool.
The unchanged ACCEPT headers stand. No product finding is established.
Exact output, source inspection and pending selection change:
`docs/notes/m4-t2a-a17.md`, `docs/notes/m4-t2a-a17-findings.json`.

No test retry, activation, new gate, affected deep, Done line or waiting
removal. Expected-file porcelain is empty; all 7,936 baseline hashes
hold. This is a stopped owner's findings/handoff, with normal T0 and
role checks before commit; the seventh activation's gate/deep outcomes
remain historical and are not reused as validation of this candidate.

## Step-5 seventh attempt stopped: builder-trusted prerequisite A17 (2026-10-08)

Diff range: `main...M4-T2a`; attempt baseline `85cb1dbb`.
**Request: the builder-trusted module-test owner step for A17. Activation
round 2 is not ready. No activation or product change is committed.**

The existing implementation follows PLAN §§3, 6.1–6.3, 7, 8, 9.2 and
10.4; IR 2.6, L19/L30–L39, 7.1; ownership 3/5.1/6 and naming's M4
calls and overloads. This stop concerns `docs/fixture-format.md` 3.1
and the declared scope of the `frontend/structure` deep test.

After A16 closure, acceptance passes: 1,274 newly active parts,
417 pairs, 2,201 entries, 3,336 add-only outputs, all 7,936 old outputs
unchanged and every addition byte-equal to reviewer scratch. Full
activation golden/evidence/lint passes: 9,866 evidence methods pass,
zero pending/fail; remaining 151 waiting parts only M4-R2/M4-T16e.

The single foreground `make gate` is **green, 292.6/600 s**, every row
ok, no cancellation/OVER CAP; M1-S1 28.3 judged CPU s. Quick differential
passes 9,862 methods / 2,083,650 rows, zero mismatches/errors.

The single foreground `AFFECTED=1 make deep` **fails, 2,527.4 s**, on
`:frontend:structure:deepTest` alone: FixtureTreeTest's
`everyFixtureOfTheJavaAndKotlinTreesIsLiftedAndStructuredAsItsHeaderSays`,
line 311. Exact assertion:

```text
java/ownership/OwnAmbigTernary.java resolves ==> expected: <[]> but was: <[tests/fixtures/java/ownership/OwnAmbigTernary.java:1: no-primary-class: the build has no class 'ownership.OwnAmbigTernary']>
```

**A17 owner: builder-trusted, module test.** It builds at `MILESTONE=3`
and then resolves every loaded fixture before checking the part's
milestone. OwnAmbigTernary has only M4 parts, so that test build correctly
has no class for it. `FixtureSet.load(..., true)` removes task waiting,
not milestone deferral; `Resolver` asks for the primary class before
filtering parts. No verdict or IR/JVM comparison is reached. Preserve
the declared test scope and all applicable comparisons when repairing
selection; no fixture, interpreter bound, sample count or rule change.
No owner repair or isolated test retry is made in this stop session.

JUnit totals: CLI 7, emit 8, lift 4, own 3 all pass; structure 61 / one
failure. Overall 83 tests, 82 pass, one failure, zero errors/skips.
Deep's fresh gate portion passes. Deep conformance/differential and
scale are unstarted. The excluded generator wrapper is never reached.
The JVM code-cache warning is recorded, with no setting changed.

All 3,336 additions and provisional Done/waiting edits are restored;
all 7,936 old hashes hold. No gate/tier/module/test rerun. M4-T2a stays
in progress at step 5.6; final Done and activation request remain.

Full gate/deep tables, timings, restoration and API reading:
`docs/notes/m4-t2a-step5-seventh.md`. Exact stack and module inventory:
`docs/notes/m4-t2a-step5-seventh-findings.json`. T1/T2 readings are there
for triage to transfer to `docs/runs/M4.md` under its allowlist.

Restored golden/evidence/lint acceptance passes (992 pairs, 7,665 evidence
methods, all original 1,425 waiting parts). Final foreground T0 passes
5.5/60 s; the findings/handoff commit uses the normal hooks.

## Step-5 sixth attempt: the reviewer's owner step A16 (reviewer, 2026-10-08)

Scope (the person's request): review/M1-S1 read 62.5 CPU s in the sixth attempt's gate (factor 1.02, 61.0 judged, cap 60) on the
reserved machine, and its cost grows with the active fixtures (992 to 1,409 pairs; M4-T16e activates more). As decisions "M2-plan2"
item 5 and "M3-S4" item 5 say, move checks behind `run.sh --deep` so that the gate part fits the cap with room for that growth, keep
the set's planted faults caught in the gate, and keep the full checks in `--deep`. Measure the gate part once alone on the scratch
activation and run `--deep` once. The activation itself is not judged here, and the status line stays `requested`. **The set and its
tools are the reviewer's. There is no finding for another owner. No product, fixture, golden, script or governance file changed, and
the cap is not raised.**

**Where the CPU went.** These are the set's pieces one at a time on the scratch activation `build/rv2a5/root` (510 javac goldens; the
container's quota was two cores, where the sixth gate had four). This is diagnosis, not the measurement:

| Piece | CPU s | Wall s |
|---|---:|---:|
| tools' javac (default JVM) | 3.4 | 1.7 |
| Goldens, the judge (default JVM) | 35.8 | 18.8 |
| ObjectsBlocks' javac | 3.7 | 1.9 |
| objdocs.py | 0.2 | 0.2 |
| ObjectsBlocks (C1 JVM) | 4.1 | 3.6 |

- **JIT and collector threads.** The judge's JVM ran them beside its main thread: 36.4 CPU s in 20.1 s of wall, even with
  `-XX:ActiveProcessorCount=1`. On C1 with the serial collector the same work read 27.2 CPU s in 25.9 s. The sixth gate's four cores
  give the default JVM more of those threads.
- **The main thread (JFR samples, C2).** 46 % went to javac's `--release 21` platform file manager, which reopens and indexes
  `lib/ct.sym` on every in-process compile (JDK 21.0.12; about 13 ms a compile, 18 on C1). A third went to Canon's section-4 check:
  the interpreter, and the JVM by reflection.
- **A second compile.** Canon compiled each of the 175 goldens with an M1 record again: the same source, Relift's flags but
  `-proc:none`. 173 of those compiles gave the same bytes as Relift's. The other two (`RefArgument`, `RefJoin`) differ only in a
  SourceFile of `Src.java`, Canon's name for the copy of a source with no public class.

**What changed.** Every check still runs in both modes:

1. `review/M1-S1/tools/Goldens.java`: check 2 runs the class files Relift compiled, for javac as already for ECJ
   (`Canon.classesOverride`). On the activation the judge's output is the same byte for byte (C1, no cap, against the old tools on
   the default JVM).
2. `review/M1-S1/run.sh` gate part: every JVM of the set runs on the gate's short flags: `-XX:ActiveProcessorCount=1
   -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData`, and javac gets them through `-J`. `-Xss64m` is set in both modes,
   because javac's recursion over `review/M1-T2/Deep.java` overflows the default stack under C1 (a first C1 run failed there).
   `--deep` keeps the JVM's defaults.
3. **Moved behind `--deep`: the size of check 2's JVM sample.**
   - In the gate, `-Dcanon.cap=4096` (`review/M1-T1a/tools/Canon.java`, a new optional property) runs at most 4,096 tuples of a
     method's edge product. The step is the least one from total/4,096 up whose tuples give every parameter each of its edge
     values (`Canon.everyValue`, a dry pass over the indices; a method with no such step fails).
   - `--deep`, and every other caller of Canon, run the old 120,000 tuples with the old step.
   - On the activation the gate's sample is 401,731 runs, against 2,989,007. Checks 1 and 3 (Relift's records byte for byte,
     Reemit's Lean) and check 2's canonical-bytes and section-10 checks run in full in both modes.
   - Two simpler rules fail. A plain stride of the same cap would hold 40 methods to some edge values of a parameter: step 6 over
     `(III)` tries the even indices of the last parameter only. A step that only shares no factor with 28, 24 and 2 gives
     `LeanNames#many(IJZIJZIJZIJZ)J` 1 and 2 values of two middle parameters, because the step's digit at the seventh parameter is a
     multiple of 28. There the least covering step is the 443rd one tried.

**The plant: check 2's sample keeps its fault caught in the gate.**
- After the judge, `run.sh` judges a copy of `DivKept.java` beside its committed golden. In the copy, `twoDead(III)I` returns
  `a + ((((c ^ 7) | -(c ^ 7)) >>> 31) ^ 1)`, a straight-line term that is 1 at `c = 7` alone.
- So the JVM differs from the golden's record at the runs with `c = 7` only: index 7 (odd) of the last parameter's 28 values.
- The set requires check 2's `N of M runs disagree` line for the method and a mismatch line at `c = 7`. Check 1 fails on the copy too,
  because Relift reads the copy; the requirement is check 2's line.
- Power (`build/rv2a16/power.sh`):

| Sample | Result |
|---|---|
| the gate's (step 9) | 84 of 2,440 runs disagree |
| `--deep`'s (step 1) | 756 of 21,952 disagree |
| a copy of Canon with the old stride at the same cap (step 6) | 3,659 runs, all agree: missed |

The other plants on these tools are M1-S2's (one per golden of the four M1-S1 fixtures) and M2-S1's (ECJ). They run the judge on its
default sample and catch as before.

**Measured once on a fresh scratch activation.** The root is `build/rv2a5/a16`, built by `mkroot.sh` from `3f048d63` with the candidate
STATUS and the install. Its 11,272 expected files equal `build/rv2a5/root`'s, which the sixth attempt found equal to the activation's
3,336 additions. The set's changed files were laid over the root. It was run as `scripts/gate.sh` runs a plain set: `scripts/gradle-env.sh`
sourced, `short_jvm`'s `JAVA_OPTS`, `ACHATES_NO_REBUILD=1`, `bash run.sh .`, with CPU from bash `times` (`cpu_record`), and the quota
two cores (`cpu.max 200000 100000`).

| Run | Result | CPU s | Wall s | Throttled | Load |
|---|---|---:|---:|---:|---|
| gate part, final set | all ok | **25.5** (24.3 user + 1.3 sys) | 21.8 | 3 periods / 17 ms | 0.6 to 1.0 |
| `run.sh --deep` once | all ok | 48.1 | 26.6 | 194 / 7.1 s | 1.7 to 2.1 |

- Both runs: 5,541 checks ok, 2,901 skips, 0 failures; the plant caught; the object forms 142 judged, all the same.
- A first gate-part reading, with the factor-only step rule above, read 25.1. The final rule runs only under `-Dcanon.cap`, so the one
  `--deep` run holds for the final set.
- The old set's pieces summed to 47.2 under the same quota.
- Room for growth: about 0.03 CPU s per javac golden in the gate part.

On the branch (worktree, 366 javac goldens), M1-S1 (gate part), M1-S2, M2-S1, M1-T1a and M1-T1d each pass alone with the changed
tools. Their memo keys change with these files, so the next gate reruns every set that reads `review/M1-S1` or `review/M1-T1a`.

**Found in passing: two declarations the deep tier's proof fails.** These are older than A16. `scripts/gate.sh --prove-reads` runs a
set in a copy that holds only what its `reads` names.
- `review/M1-S1` failed 57 Funs heads of goldens with rejected methods. The judge has read the manifest goldens since M3-T4b
  (`9d219099`, `Goldens.manifestOf`), after M3-R1 wrote the declaration (`6bef4a22`). It now declares
  `path tests/fixtures/expected/manifest/javac`.
- `review/M2-S1` failed 41 lines of "ECJ golden … has no fixture that lists ecj": the ECJ goldens of review/M3-T1a, M3-T1c, M3-T3a,
  M3-T3b and M3-T4b, whose fixtures it did not declare. It now declares `path tests/fixtures/review`, as M1-S1 does.

Both proofs pass on the branch, and so does M1-S2's. A key only grows: the sets rerun on more changes, never on fewer. Before the fix
both proofs failed on the branch already, and the activation's deep tier would have met both.

**Notes (no check fails for them).**
- N1: Canon's old stride holds some parameters to part of their values at the 120,000 too. On the activation, 15 methods of four or
  five parameters try a quarter to a half of the last parameter's edge values (step 6 over `(IIII)`), and so do `(IIIIII)` and
  `(IIIIIII)`. `--deep` keeps that sample at its old size, as the cap's rule asks. A later reviewer step can move it to the covering
  rule.
- N2: M2-S1 alone read 48.2 s of cgroup CPU against 17.2 by `times` in the sixth gate. It runs four JVMs side by side, the inflation
  pattern of M3-T4b's finding 5. It is not over the cap; recorded for its next reviewer.

Scratch: `build/rv2a16/` (`pieces.sh`, `gold.sh`, `measure.sh`, `power.sh`, the JFR samples and the readings) and `build/rv2a5/a16`.

## Step-5 sixth attempt stopped: reviewer prerequisite A16 (2026-10-08)

Diff range: `main...M4-T2a`; continuation baseline `ba83ce6c`. Implements
PLAN sections 3, 4, 6, 7 and 8; IR 2.6 / rule 4, L19, L29, L30-L39 and
7.1; ownership sections 3, 5.1 and 6; naming's M4 generated code;
fixture evidence under fixture-format sections 6.2, 10 and 12.1.
Round-4 approval, the named result refresh and A14/A15 closures remain
committed. **Prerequisite handoff; no activation commit or activation
round-2 request.** First-line status stays requested.

Activation acceptance passes: 417 new pairs, 2,201 entries, exactly
3,336 add-only outputs; all 7,936 existing hashes hold and every new
file equals the reviewer's checked scratch output. Golden/evidence/lint
all pass (9,866 pass, zero pending/fail). One foreground gate fails at
316.6/600 s solely on **review/M1-S1 OVER CAP: 62.5 raw CPU s /
factor 1.02 = 61.0 judged / 60.0**, throttle 23 periods / 4 ms,
all assertions pass. It is disallowed red at step 5.5, so activation
is restored. No gate/set rerun or affected deep. Determinism/evidence
cancelled, 22 sets without gate outcomes. Quick differential passes
9,862 methods / 2,083,650 rows, zero mismatches/errors.

**A16 owner step, reviewer:** the set's cost under the fixed 60-second
cap on the reserved 4-CPU/10-GB machine. Preserve comparisons and
plants; any slow checks moved behind `--deep` must remain there. No
product, fixture, golden, cap, probe, input count or JVM-setting change
is made by this continuation. Previous A14/A15 remain closed.

All 3,336 additions and provisional Done/waiting edits are removed;
all 7,936 old outputs unchanged. M4-T2a remains in progress. Full gate
table, timings and unreported steps: `docs/notes/m4-t2a-step5-sixth.md`;
exact printed finding: `docs/notes/m4-t2a-step5-sixth-findings.json`.
The next builder-trusted continuation restarts step 5 after A16 closes.

## Step-5 fifth attempt: the reviewer's owner steps A14 and A15 (reviewer, 2026-10-08)

Scope (the person's request): A14, isolate review/M3-T13a's determinism scenarios from the deep tier's `GATE_FRESH=1`, keeping the
explicit fresh-mode checks and the changed-jar invalidation, never clearing freshness for the real tier; A15, measure review/M2-T3b
once alone on the scratch activation as the gate runs it and, over 60 CPU s, move checks behind `run.sh --deep` (decision "M2-plan2"
item 5) keeping its planted faults caught. The activation itself is not judged here; the status line stays `requested`. **Both are
the reviewer's sets; no finding for another owner; no product, fixture, golden, script or governance file changed; the cap is not
raised.**

**A14 (review/M3-T13a check 6).** `tier_deep` runs `GATE_FRESH=1 tier_gate`, the set inherits the flag, and `scripts/determinism.sh`
reads no record under it. So in the deep tier `tools/det-tools.sh`'s control failed (run 4 eight calls for four, run 5 twelve for
eight), its runs 1 and 2 (finding 15) held whatever the key, and `tools/det-pack.sh`'s memoized run read no record, so finding 5's
last check held whatever the key too (it passed, with no power). Both tools now name each run's mode on its command line:
`GATE_FRESH=0` for the runs that ask what a record is kept under (`docs/testing.md` section 8, "Keys": a pass is kept under its key;
a key that cannot be computed is a miss), `GATE_FRESH=1` for the explicit fresh runs: det-pack's fresh run of the same tree, and a
new run 6 of det-tools (make deep's mode on the jar of run 5: the record is read by no one and the fixture is checked again). The
scratch root, stub CLI and cache are the scenarios' own; the tier's determinism step keeps `GATE_FRESH=1`, and no file outside the
set changed. Run 5 (the changed jar) is unchanged. Check 6's failure message now names the scenario and the control instead of
saying "a pass recorded under a key that holds no jar" for both.

| Run, under an inherited `GATE_FRESH=1` | Result |
|---|---|
| `det-tools.sh` / `det-pack.sh`, branch `determinism.sh` | all ok (also with `GATE_FRESH=0` and unset) |
| `det-tools.sh` vs `determinism.sh` of `dd64f08f` (before finding 15's fix) | run 2 FAIL, control ok; the tool at `83857963` passed runs 1-2 and failed runs 4-5 there |
| `det-tools.sh` vs a plant where `GATE_FRESH=1` no longer ignores records | run 6 FAIL (eight calls) |
| `det-pack.sh` vs round 1's `determinism.sh` (`92a4d2a`) | "B added" and memoized-vs-fresh FAIL; the tool at `83857963` passed all four there |
| `GATE_FRESH=1 bash run.sh .` (the whole set, branch) | all ok, 18.7 CPU s, 21.3 s wall |

**A15 (review/M2-T3b).** Triage's 291.6 CPU s alone built `lean/` (AchatesExec, AchatesProof) and the four jars cold in its copy: the
`.olean` files and the jars of `build/rv2a5/triage` are dated after its evidence run, by the set's own `lake build`. Measured once in
that scratch activation as the gate runs a gradle-kind set: the jars up to date and the root's Gradle daemon warm (the set's own
`./gradlew` command run once before), `lean/` built (`lake build AchatesExec AchatesProof conformance`, the gate's lake step),
`scripts/gradle-env.sh` sourced as gate.sh does, `short_jvm`'s `JAVA_OPTS`, `ACHATES_NO_REBUILD=1`, `bash run.sh .`, CPU = user + sys
of the step's children from bash `times` (gate.sh's `cpu_record`), throttling from `cpu.stat`: **75.2 CPU s** (63.6 user + 11.6
sys; cgroup usage 75.9), 40.1 s wall, load 1.8, 324 throttled periods / 40.1 s; all ok. Over the cap, so not the host's reading.
Its pieces one at a time in a copy (diagnosis, not the measurement): gradlew 0.7, lake 0.1, lint 0.6, tools' javac 2.0, the Java
fixtures 18.1, `ir/` as one package 6.5, 3 RandJava 6.1, 4 Gen 4.8, the fixpoint plant 3.5, the fuel plant 3.4, check 5 5.4: 51.2.
The two driver JVMs that ran at once (the fixtures beside `Emit multi`) accounted half as much again (the container's two-core
quota, throttled). The gate part now runs them one at a time, and moves the Gen programs and the fuel-mode plant of
`ir/ContOuter.json` (both named in "M2-plan2" item 5) behind `--deep`, which already ran both at full size. The gate keeps the
fixpoint-mode plant, caught, and section 4 now also counts the plants that ran (1 in the gate, 2 with `--deep`). A copy of that
check rejects a missing, failed or extra plant. Measured once again the same way: **39.0 CPU s** (33.7 + 5.4), 24.6 s wall, load
0.6 to 1.2, 99 throttled periods, all ok; on the branch (worktree) 39.9 CPU s by `time`, all ok. `run.sh --deep` once on the
scratch activation: all ok (fixtures 8,782 rows in each mode, Long.java, `ir/` 10 packages, 160 RandJava, 48 Gen, ContOuter's two
plants and Exits.java's six caught, ten M4-T4a documents), 16 min 13 s wall at host load up to 11.

Scratch: `build/rv2a14/` (A14 power roots and plants), `build/rv2a15/` (`measure.sh`, `pieces.sh`, the readings and logs).

## Step-5 fifth attempt stopped at affected deep (builder-trusted, 2026-10-08)

Diff range: `main...M4-T2a`. **Prerequisite handoff; no activation commit
and no round-2 activation request.** Implements the same approved PLAN
sections 3/4/6/7/8; activation/stop protocol is plan/M4-tasks.md M4-T2a
step 5; memo-control contract is docs/testing.md section 8 (PLAN 10.3/10.4).

Lift/structure and full activation golden/evidence/lint acceptance pass:
417 pairs / 2,201 new entries / 3,336 add-only outputs; all 7,936 old files
unchanged; 9,866 methods pass with zero pending/fail. All additions match
the reviewer's scratch output. One foreground gate is only over budget,
604.1/600 s, all completed steps ok; all five cancelled steps pass once alone.

Required affected deep fails in its gate portion, 1,956.7 s:
A14 (reviewer), M3-T13a check 6's isolated reuse control inherits
GATE_FRESH=1 and expects memo reuse; check 8 passes on the actual branch.
The unchanged failed tool alone reproduces with the inherited flag
(exit 1, twelve total stub calls), passes with its control in normal
memo mode (exit 0, eight). Its own stub CLI overrides the task's wrapper.
Preserve the fresh-mode and changed-jar tests and real deep freshness.
A15 (triage/operator), M1-S1/M2-T3b/M3-T3b/M4-T2b OVER CAP with all
assertions passing. No retry or rule/limit change.

Quick conformance/differential pass (9,862 methods / 2,083,650 rows,
zero mismatches/errors); affected module/deep conformance/deep differential
steps never start. **All activation edits restored; no expected-tree diff.**
M4-T2a remains in progress. Resume step 5 only after these findings close.
Full original gate and deep tables, cancelled/unstarted checks, timings,
source diagnosis and exact failures: [fifth-attempt note](../notes/m4-t2a-step5-fifth.md)
and [findings](../notes/m4-t2a-step5-fifth-findings.json).

## Step-5 fourth attempt: the reviewer's owner steps A11 to A13, and every review set on the activation (reviewer, 2026-10-08)

Scope (the person's request): fix A11 to A13 in `review/M2-T6a`'s readers judging nothing more loosely; then rebuild the activation in
a scratch copy and run every review set against it, each alone, fixing every failure in a reviewer-owned set and listing any other as a
finding for its owner. The activation itself is not judged here; the status line stays `requested`. **Every failure was a reviewer's
reader; no finding for builder-trusted, test-writer, triage or the architect; no fixture, golden or product file changed.**

**The scratch activation.** `git archive HEAD` into `build/rv2a5/root`; `STATUS.md` = this branch's STATUS with the builder's
fourth-attempt candidate edits merged in (`git merge-file` against `build/m4-t2a-s5-fourth/status-before.md`: the Done lines of M4-T1c
and M4-T2a, the 258 waiting lines and their comment removed); the installed CLI and `lean/.lake` copied in; then `fixtures build`
(1,409 built, 0 errors), `fixtures golden --update` (2,919 written: 11,272 expected files = 7,936 + 3,336 with the evidence) and
`evidence --all --update` (9,866 judged, 9,866 pass). Each set then ran alone, in name order, as the gate runs it (`bash run.sh .` in the
root, the gate's C1 JVM options, `ACHATES_NO_REBUILD=1`); M3-T4b has no `run.sh` (its fixtures are the pipeline's, which passed).

**Sweep 1 (the readers at HEAD, 54 sets): 50 ok, 4 red.**

| Set | What failed | Reading of the text, and the repair (what it still judges) |
|---|---|---|
| M2-T6a, A11 (3 pairs) | OwnIdentityHashCode (javac, ECJ, kotlinc): Relift2's `UNKNOWN_EXTERNAL:java.lang.System#identityHashCode(...)` against the golden's `IDENTITY` | L37 and section 7: such a call is `IDENTITY` at the instruction and gets no `UNKNOWN_EXTERNAL`. `M4Scope.m4Key` translates the M2 reason into `IDENTITY` at the same offset, which the trusted record must hold; a trusted record with that `UNKNOWN_EXTERNAL` fails (`M4Scope.forbiddenKey`). Same in M2-T2a's `Structure` copy |
| M2-T6a, A12 (6 pairs) | OwnRecord{Equals,HashCode,ToString} (javac, ECJ): the extra record `Pair#equals` etc. refused with `INVOKEDYNAMIC` (and the descriptor's platform types) was not in the scope | 7.1 records L33's and L34's callee whether or not the caller is refused, and L39 refuses a record's `invokedynamic` method "as a method with the same code": no row of M4 needed. A refused extra record is M4's by its id (`M4Scope.instanceCallee`: an instance method or constructor with code of a class of the run); a lifted extra record still needs M4 content; `Linked.m4Callees` (named by an instance call, not of the platform) is unchanged |
| M2-T6a, A13 (1 pair) | KtWhenManyRanges (kotlinc): Reemit2 wrote `bucket40.outline1` before `outline0` | naming, "Recursion and the order of definitions": a local join point's body is walked after everything that follows its definition in its block, the last defined first; a join function is met where it is jumped to. Reemit2 walked the body at its definition and met a join function at its definition point. `calleeOrder` now walks the text's way (the definition-point markers are gone). The join-function half changes no golden: with the old one and the new local-join walk, all 1,409 are equal too |
| M1-S1 (31 records) | 27 `ldc` reasons M4 does not give (`new E("x")`, `new Error("x")`, `new IOException("x")`), 3 `INVOKEDYNAMIC` at a record call, 1 `goto` type row (`ExnShapes#ternary`) | L29 as M4 amends it (text entry before an `(Ljava/lang/String;)V` constructor of an exception class, the same block: read as a throwable class, superclasses from the class files then the JDK's); L39's row at an instance call; a type row of step 3 at an instruction M2 translates with no step-1 row. `laterReason(x, reader)`, `m3Row(x, reader)`, `withoutM3Rows`; `Relift.insnAt`, `Relift.blockLabels`. A probe of nine shapes (`build/rv2a5/probe-m1`): five text entries, four `ldc` M4 still refuses |
| M3-T6 (1 plant) | "static-write declared beside static-write" not reported | the first mixed part on the activation (OwnMutableStaticCounter, ECJ) has `static-write` already, so the plant changed nothing. It adds the first kind the part lacks (here `shared-vs-copied`) |
| M3-T13a (check 8) | `gradle_tree`/`install_key` hold no script | the scratch root is under the worktree's ignored `build/`, so `git ls-files` lists nothing: an artifact of the copy. The set passes on the branch (the activation changes no script or build file) |

**Sweep 2 (the repaired readers).** Scratch activation: 53 of 54 ok, M3-T13a the same artifact. This branch, unactivated: 54 of 54
ok; M1-S1's summary on the branch is the HEAD reader's to the digit (366 judged, 1,831 outside it, 4,530 checks, 0 failures), M2-T6a
judges the 992 goldens with 0 failures and its four new plants wait (a note each). On the activation M2-T6a judges 1,409 goldens, 34
missing (the waiting parts), 0 failures; M1-S1 510 fixtures, 2,566 methods outside it, 0 failures; M3-T6 1,409 files, 9,866 methods,
8 plants, 0 failures. Cgroup CPU alone (factor not taken out): M1-S1 50, M2-T6a 38, M3-T6 22 s; the other sets as in sweep 1.

**Power.** Check 3 of M2-T6a has four plants more, active where the activation's goldens exist: `IDENTITY` written as the M2
`UNKNOWN_EXTERNAL` (OwnIdentityHashCode, javac: "the second reading's reason IDENTITY:null@1 is not in the trusted record"); an
`UNKNOWN_EXTERNAL` beside `IDENTITY` (ECJ: "which L37 forbids"); `Pair#equals` renamed to a method that does not exist (OwnRecordEquals,
javac: "the ids differ", and the run-set check), its untouched ECJ golden a passing control; `outline0` moved after `outline1`
(KtWhenManyRanges, kotlinc: byte for byte the old Reemit2's text). All four reported on the scratch activation; the old readers fail
the unplanted goldens as the gate did (sweep 1).

**Left to the others.** builder-trusted's activation, resumed at step 5. Not a gate part: `review/M3-T18 --deep` stays red on the
standing M4 field-store reading (round 4 note); `AFFECTED=1 make deep` skips the review sets' `--deep` parts.

## Step-5 fourth attempt stopped: reviewer prerequisites A11-A13 (2026-10-08)

Diff range: `main...M4-T2a`; continuation baseline `377c7f49`, main
merged cleanly in `28e634ee`. Relevant sections: PLAN 6.1, 7, 9.2,
9.4, 9.6, 10.4 and 11.8; IR 2.6, L19/L34/L37/L39, section 7 and
7.1; ownership 4, 5.1 and 8; naming "Control flow (M2)",
"Recursion and the order of definitions", and "Objects, calls and
exceptions (M4)"; fixture-format 4, 8 and 12.1.

Activation acceptance is green: 417 new pairs, 2,201 new method
entries, exactly 3,336 add-only outputs, all 7,936 old files unchanged;
full goldens equal, evidence 9,866/9,866 pass and lint has only the
permitted waiting parts. The one foreground gate fails only over its
budget at 602.8/600 s. M3-T3c's repaired readers pass all six checks.
Cancelled checks alone: M3-T4a passes all 1,409 Lean packages;
generated-code build passes 903 packages (JOBS=3); **M2-T6a fails ten
golden comparisons**, outside the permitted waiting-state checks.

- **A11 (reviewer, three pairs):** OwnIdentityHashCode under javac,
  ECJ and kotlinc. IR L37 requires IDENTITY with no UNKNOWN_EXTERNAL;
  the M2 second reading's old UNKNOWN_EXTERNAL remains in the scoped
  comparison. M4Scope.secondReason does not route this obsolete reason.
- **A12 (reviewer, six pairs):** OwnRecordEquals/HashCode/ToString under
  javac/ECJ. IR L39/7.1 require the refused record callee's record;
  Linked.compareScoped requires the additional instance callee in its
  M4 scope, but M4Scope.trustedRow misses these refused record methods.
- **A13 (reviewer, one pair):** KtWhenManyRanges under kotlinc. Only
  difference is bucket40.outline0's definition order. Naming visits
  jp32's body after the following code, which names outline0 before
  its body's outline1. Reemit2.calleeOrder visits the local join body
  immediately; the golden's outline0-first order is the text's order.

Scoped diagnostic on only the newly active 417 pairs reproduces all
10, with no JVM runs. A reviewer step on this branch derives the
routing and walk again while keeping exact comparisons and planted
faults. No product finding established; no reviewer or fixture file
changed by this session. All activation additions and provisional
Done/waiting edits restored. The expected-file diff is empty. Restored full golden/evidence/lint
acceptance passes (992 results equal, 7,665 methods pass); final
foreground T0 passes 5.4/60 s and check-roles passes.

This is a prerequisite handoff; round-2 activation remains unrequested.
M4-T4b's cancelled follow-up and affected deep remain unrun because
step 5.5 requires stopping at M2-T6a. Gate not repeated. Resume step 5
after A11-A13. Full table, timings and restoration:
[the fourth-attempt note](../notes/m4-t2a-step5-fourth.md).
[Exact failures and records](../notes/m4-t2a-step5-fourth-findings.json).

## Step-5 third attempt: the reviewer's owner steps A9 and A10 (reviewer, 2026-10-08)

Scope (the person's request): bring `review/M3-T3c`'s two readers to M4's manifests and selectors, judging nothing more loosely than
before, and check them on the activation in a scratch copy. The activation itself is not judged here; the status line stays `requested`.
**Both findings were the set's readers; no finding for builder-trusted, no fixture or golden changed.**

**Reproduced.** `git archive HEAD` into `build/rv3t3c-a9/root`, `STATUS.md` replaced by the builder's saved candidate
(`build/m4-t2a-s5-third/status-candidate.md`: Done lines for M4-T1c and M4-T2a, 258 waiting lines removed), the installed CLI copied in,
then `fixtures build` (1,409 built, 0 errors) and `fixtures golden --update` (2,919 written, the note's count). The set unchanged on that
root: exactly the gate's failure (256 documents; 13 selectors in three pairs). The full list of the 256: 213
`NullPointerException` and 37 `IllegalStateException: statement throw` from the prototype, and 6 that the note could not see behind them.

| Finding | What the text gives | Reader change (what it still judges) |
|---|---|---|
| A9 | The prototype (`docs/notes/ownership-v1`) is the M3 text's reading; M4's entries are the M4 readers' (`m4Ids`, step 3). It has no rule for a field place (`OwnCheck.store` reads `place.array`) or a `throw` statement | `judge` gives the prototype the document without the `m4Ids` methods. Its rules are per method and its closure follows the callees; every caller of an M4 method is one, so each M3 entry is the one it gave on the whole document. On HEAD's 992 goldens the old and new judges print the same lines but the accepted counts of RefArgument and RefJoin (M4 entries now counted by the golden's status). An M4 method with no golden entry is a failure of its own (before, the prototype's text failed the bytes). On the activation, 35 of the 256 documents hold 89 M3 entries the prototype judges again; 221 are all M4's |
| A9 (behind it) | docs/naming.md "Overloads": `r.O#f([IJ)V` is `r.O.«f_[IJ_V»`: a component the suffix makes other than `[A-Za-z][A-Za-z0-9_]*` is quoted (rule 2), and a constructor counts under the name `new` | The plain-name check quoted nothing, so `spec.NamesOverloadVoid.«clear_[I_V»` (and `«sum_[B_I»` of NamesOverloadArray, javac/ECJ/kotlinc) failed: my reading, not the emitter's. It now quotes such a component and counts `<init>` as `new`. The suffix of an entry it writes has no class name (one makes the entry M4's), so rule 1 finds none of the four words there |
| A10 | fixture-format 8: `Class` in a selector or witness is a simple name in the file's package; 12: a listing's package is its first `.class` line's | `primary_class` returns the listing's package (`review.` for `.class final review/CtorChainBefore 61`); `resolve` and `witnesses` use it. The harness-id comparison stays exact |

**Checked.** On the scratch activation: check 2 `1409 documents, 10020 entries (8663 accepted, 1357 rejected; 1809 of M4 taken as they
stand…), 0 failures`; check 3 `9866 entries judged (8557 ACCEPT, 1309 REJECT), 0 selectors matching no entry, 1409 pairs cross-checked
with the harness, 0 failures` (9,866 is the evidence count); all six checks ok, about 29 CPU s alone (cap 60). On this branch's tree: all
ok, the same 992/7,748 and 992/7,665 as before. **Power** (new in check 4): a hazard invented in `RefArgument#plain(I)I` (the one M3
entry of a document of M4 entries) and RefJoin's M4 entry `useThing` dropped: reported (twelve plants now); a bare
`spec.NamesOverloadVoid.clear_[I_V` in both the manifest and `Funs.lean`, so only the naming rule can see it: reported, its unplanted
control passes (the plant waits for that golden until the activation writes it; checked on the scratch root); a scratch listing whose
second part selects `Box#<init>(I)V` of `review.Box`: judged with the entry's verdict, a contradiction with the other. The new run.sh with
the HEAD readers on the scratch activation fails checks 2 and 3 as the gate did and both new plants (the naming control fails, the
listing plant reports nothing).

**Left to the others.** builder-trusted's activation, resumed at step 5 (the set is not in `TIMED_REVIEW_SETS`; it has no wall-clock limit).

## Step-5 third attempt stopped: reviewer prerequisites A9/A10 (2026-10-08)

Diff range: `main...M4-T2a`; continuation baseline `7e9901b6`.
Relevant sections: PLAN 6.1, 7, 9.4, 9.6 and 11.8; ownership 4, 5.1
and 8; IR field places/L32 and class/call rules; fixture-format 4 and 8.
The previous 48 owner findings are closed; the approved product code is
unchanged. This is a reviewer-reader prerequisite handoff, **not a
round-2 activation request**.

The working-tree activation adds exactly 417 pairs' 3,336 outputs,
with all 7,936 old expected files unchanged. Full golden comparison,
evidence (9,866 methods all pass; 1,409 results equal) and lint pass.
One foreground gate then fails `review/M3-T3c` at 191.3/600 s:

- **A9:** manifest reader reports 256 failed document judgments. First
  12 printed errors are NullPointerException; `Manifests3c.judge` calls
  its M3 prototype on all M4 methods before applying M4 routing. The
  FieldOps field store reaches `OwnCheck.store`'s array-only reader.
- **A10:** header reader loses the .asm package, so simple class names
  in 13 constructor selectors resolve without `review.`. Three failed
  pairs: CtorChainBefore, ValueCtorOther, ValueFinalWrites (4/2/7).

Both belong to a reviewer step on this branch. Derive the readers again
from their contracts while preserving exact comparisons and planted
faults. No fixture, product, comparison or prototype change here.
These failures do not pin waiting state, so step 5.5 requires a stop.
All activation outputs and provisional Done/waiting edits are restored;
the expected-file diff is empty. Gate not repeated; cancelled checks,
affected deep, activation commit and final Done/round-2 request remain.

The full table, completed/cancelled/unstarted checks, restoration and
command timings are in [the third-attempt note](../notes/m4-t2a-step5-third.md).
[Exact printed failures](../notes/m4-t2a-step5-third-findings.json) retain
the diagnostic limit (244 manifest failures were not printed by the set).
Resume activation after A9/A10; no new activation approval is requested.

## Step-5 retry: the reviewer's owner steps A3 to A6, A7 (Calls) and A8 (reviewer, 2026-10-08, commit `c331ff67`)

Scope (the person's request): the 27 entries of
[the failure list](../notes/m4-t2a-step5-retry-failures.json) whose owner is the reviewer. Each expectation is derived again from the
text alone (`docs/ownership.md` 3, 4, 5.1, 8; `docs/ir-spec.md` L22, L30, L35, L36, section 7; `docs/fixture-format.md` 3.2, 5, 6.2,
9.1). Where the fixture was wrong I repaired it so that it keeps the check it was written for; where the text and the tool agreed against
the fixture, no verdict was moved to the tool's without that derivation. **In all 27 the fixture was wrong and the manifest is the
text's: no finding for builder-trusted.** The activation itself is not judged here; the status line stays `requested`.

| Finding | Entries | What the text gives | Repair (the check it keeps) |
|---|---|---|---|
| A3 | `review/M4-T1c/Casts.java` `up(I)I`, `iface(I)I`, javac and ECJ (4) | L36 keeps the analysis' type, so the locals are `Lreview/Sub;`; `Sub`'s `super` is `Base` (and a record names `Base` as `super`), so both are open (ownership 3: a leaf's `super` is `java.lang.Object`). A local of an open class is `UNSUPPORTED_TYPE:Lreview/Sub;`, one reason, no line. A method with a reason of its own is not in `S`, so no `UNKNOWN_EXTERNAL` for the rejected `Sub#<init>()V` (section 8, "Callees") | Header: `REJECT`, `reason: UNSUPPORTED_TYPE:Lreview/Sub;`, `evidence: none`; `rows` and `nul` stay accepts (their IR names `[[I` and no local). 24 header lines as before, so the L36 IR pins and their `line`s are unchanged |
| A4 | `review/M4-T1e/FieldOps.asm`, ten callers of `FieldOps#<init>()V` (10) | The constructor returns with `fA [I` unset: `NULLABLE_FIELD` (section 4, definite assignment, rule 3); its callers are in `S` but not in `S*`: `UNKNOWN_EXTERNAL:review.FieldOps#<init>()V` (no line: a listing has none) | The constructor stores `new int[0]` into `fA` (a move into the receiver's field: `fA` joins `DA`), so the 15 methods keep their `ACCEPT` and their differential, which is the fixture's purpose (hand-made narrowing stores). `fresh` now reads a non-null `fA`: 1000. The set's `run.sh` pins `fx fresh => 1000` and `tools/Runtime.lean` answers it with `fxFresh`; the null field of a new object stays check 1's `fresh`/`arrNull` on the probe class `X` |
| A5 | `review/M4-T3a/CtorFields.java` `Box#<init>(I)V`, ECJ (1) | ECJ drops the dead `int[] t = this.w` (no `getfield` in its class file), so its `ACCEPT` is right for that file; fixture-format 5 wants one verdict under every compiler | `Box(int n) { int[] t = this.w; this.x = t.length; this.w = new int[n]; }`: `t` is used, so both compilers keep the read (javap of the ECJ class: `getfield w` at 5); rule 1 alone (`t`'s binding is usable, `this.x = …` is a scalar store, `w` joins `DA` before the return). Mirror in `tools/review_cases.py` follows; `OWN_MUT=noctorread` still turns it into an accept, its only changed line |
| A6 | `review/M4-T1c/ExnShapes.java` `stored()V`, javac and ECJ (2) | Three type rows, each firing on its own (section 7): `astore` of an exception entry (L35), `aload` of a slot whose type is a throwable class, another reference (L22, L30), `athrow` of a local (L35). A detailed `reason` must list every detail of its code (fixture-format 3.2, rule 3) | `reason: UNSUPPORTED_INSN:astore, UNSUPPORTED_INSN:aload, UNSUPPORTED_INSN:athrow` (one line; the lifter pin already had the three) |
| A7 (Calls) | `review/M4-T3a/Calls.java` `callEvenSame`, `callTri1Same`, `callTri2Same`, `callTri3Same`, javac and ECJ (8) | `ALIAS_ARGS` is right (5.1 rule 3a against the summaries of the cycles). But `a[0] = b[0]` with one array passed twice is a self-copy: no input changes a cell, and check (5) (fixture-format 6.2: a shared object whose own cells differ at return) cannot fire | `oddPair` and `tri1` write `a[0] = b[0] + 1` (same lines): summaries, pins and the prototype's faults (`nowrittenclause`, `nosccfix`) unchanged; the witness now changes the shared array in each activation |
| A8 | `review/M4-T3a/ValueInitOrder.kt` `Pt#<init>(Lreview/Wrap;)V`, `Late#<init>(Lreview/Wrap;)V`, kotlinc (2) | Fixture-format 9.1: every class reached through a field of an input needs a `gen` hook or a constructor with no parameters; `Pt` and `Late` had neither | `constructor() : this(0)` in `Pt`, `constructor() : this(Wrap())` in `Late` (not judged, not mirrored; no companion, so no static and no `<clinit>` is added) |

**Checked.** `achates fixtures lint --with-waiting` on the six files: 6 valid, 0 errors. A scratch build and judgement with the product,
the waiting entries left in place: `fixtures build --with-waiting --out build/rv-s5/fixtures <six files>` (10 pairs), then
`evidence --with-waiting --built build/rv-s5/fixtures --cache build/rv-s5/cache <six files>`: **92 judged, 92 pass, 0 fail**, 52
differential results, the eight Calls monitors pass on check (5), 32 s wall (nothing written under `tests/fixtures/expected`). The same
commands on the six files as committed at `b6c35d55`: 92 judged, 65 pass, **27 fail, exactly the 27 entries above** (the power of the
scratch run). The sets: `review/M4-T1c` 124 ok; `review/M4-T1e` 7 ok (`fx fresh => 1000` pinned); `review/M4-T3a` all ok (eight faults
in the gate part; `noctorread`, `noctorexit` and `daunion` are seen by CtorFields, `nowrittenclause` and `nosccfix` by Calls, run by
hand). No committed golden or result names these fixtures (they wait), so the repairs change no expected file.

**Left to the others.** The test writer's 21 `ALIAS_ARGS` witnesses of A7 (not judged here), then builder-trusted's activation retry.

## Step-5 retry stopped: owner steps requested (2026-10-07–08)

Diff range: `main...M4-T2a`; this session starts after A1 `6dab07ad`,
A2 `b2844288` and the nine-file refresh `b15dce5c`. Main's M4-S2
continuation merges cleanly at `8edce99d`, with explicit and hook T0
each passing 5.5/60 s. The approved trusted code is unchanged.
Relevant sections: PLAN 9.4 and 11.8; ownership 3, 4 (definite
assignment) and 5.1; IR L35/L36 and section 7; fixture-format 3.2,
5, 6.2 and 9.1. Prior calls/index implementation sections remain
PLAN 3, 4/D5, 6.1, 7, 8 and IR 2.6/rule 4, L19/L34/7.1.

**Activation stopped at step 5.3; no activation verdict requested.**
The exact module acceptance passes (Gradle 3 s). Working-tree activation
adds the 417 newly active pairs' 2,919 goldens with no old output change.
Evidence judges all 9,866 methods, 9,818 pass / zero pending / **48 fail**
(741.93 s); A1/A2 do not abort it. Only the 16 failing files were then
run with --verbose (3.665 s) to preserve the command's truncated details.

Owner steps on this branch: reviewer for Casts' four verdicts, FieldOps'
ten verdicts, ECJ CtorFields' one verdict, ExnShapes' two reason-detail
sets, Calls' eight ALIAS_ARGS witnesses, and ValueInitOrder's two input
builders; test writer for 21 ALIAS_ARGS witnesses in the ten Java/Kotlin
files listed in the note. Each expectation is derived independently
from the spec; no fixture, monitor, comparison or product code changed.

Restored all provisional Done/waiting edits and removed exactly 3,312
additions (2,919 goldens and 393 results). All 7,936 old expected files
match their saved hashes; expected-tree diff empty. Restored acceptance
passes: 992 IR/manifests, 4,960 Lean modules and 992 evidence files equal;
all 7,665 methods pass; lint zero errors. Activation gate, affected deep,
activation commit and its round-2 request remain unstarted. The scale
generator was not run. Request the owning fixture steps and confirmation
of the earlier committed refresh/A2; preserve prior round-4 approval.

All 48 failed ids and owners:
[failure entries](../notes/m4-t2a-step5-retry-failures.json).
Spec derivations, timings and the single restored-tree handoff gate:
[retry stop note](../notes/m4-t2a-step5-retry-stop.md).
The restored-tree handoff gate fails only over budget, 603.2/600 s,
all completed steps ok and no assertion failure or OVER CAP. Quick diff
passes 8,203 methods / 1,784,377 rows; M3-T6 confirms the earlier refresh.
Each of the four cancelled sets passes once alone. M2-T1d takes 62.39
raw CPU seconds without a standalone probe factor; the merge gate
judges its normalized cap. The 33 unreported sets and other steps are
listed in the note with the full table. No second gate. Final explicit
foreground T0 passes 5.5/60 s; check-roles and diff/JSON checks pass.
The normal pre-commit hook stays enabled. No activation output is staged.

## Activation-stop prerequisite A2 (builder, 2026-10-07)

Diff range: `main...M4-T2a`; this prerequisite is after `6dab07ad`.
Implements PLAN 9.4 and docs/fixture-format.md 3.2 and 6.2.
`DiffUnits.shapes` skips manifest-rejected methods before preparing their
input shapes, retaining their ids for the existing evidence judgment.
The unit regression reproduces the old exception, then confirms the
exact ACCEPT/REJECTED diagnostic, a failed method and continued judging
and result writing for the subsequent passing fixture. All ten focused
tests pass; foreground T0 retry passes 6.6/60 s after a budget-only run.
A1 is done at reviewer commit `6dab07ad`. Notes:
`docs/notes/m4-t2a-a2.md`; the single foreground gate's table and result:
`docs/runs/M4.md`, activation-stop A2: budget-only failure, 603.1/600 s,
every completed step ok, no assertion failure or OVER CAP; not rerun.
Final explicit foreground T0 passes 5.8/60 s.
This closes only the diagnostic
prerequisite; activation/Done/deep remain for builder-trusted.

## Step-5 continuation: named refresh for review; activation stopped

Diff range: main...M4-T2a. This session's refresh is
c327de5b..b15dce5c; the activation candidate was completely restored.
Implements existing PLAN 9.4 and docs/fixture-format.md 3.2, 6.2, 12.1.
The trusted implementation remains the approved round-4 code (PLAN 3,
4/D5, 6.1, 7, 8; IR 2.6/rule 4, L19/L34/7.1; ownership 3 and 5.1).

The person requested step 5 with the nine-file refresh first. Exactly
those nine files and 14 pending methods changed; all other fields and
methods are unchanged. The two instance differentials and twelve
shared-versus-copied checks pass. Named update: 82 pass / zero fail.
Unchanged M3-T6: 992 files / 7,665 methods, all pass, no missing pair,
eight plants, zero failures (17.510 s). Explicit T0 12.7/60 s and normal
refresh-commit hook 5.8/60 s pass. Review the committed refresh; no reader,
header or product code changed. Details: docs/notes/m4-t2a-step5-refresh.md.

**Activation is stopped at step 5.3, not ready for its round 2.** Module
acceptance passes (Gradle 2 s). Provisional STATUS removed exactly 258
ten-task lines, leaving 22 M4-T16e lines and M4-R2. Build: 1,409 pairs /
151 waiting parts, zero errors. Golden update: 417 newly active pairs,
2,919 new golden files; all 7,936 existing expected files unchanged.

evidence --all --update aborts in 16.971 s with unsupported-type:
review.Shadow is not in the codec table. No result file or evidence
summary is written. FieldRules#both(Lreview/Shadow;)I declares ACCEPT,
but both javac/ECJ manifests reject UNSUPPORTED_TYPE:Lreview/Shadow;,
consistent with ownership section 3 (Shadow extends Plain). The
lifter's field-resolution pin may stand while ownership rejects.
**Reviewer prerequisite A1:** derive that header again from the spec.
**Builder prerequisite A2 (frontend/cli):** DiffUnits prepares the
declared-ACCEPT method's unsupported shape despite its rejected manifest,
so the unchecked exception prevents evidence's exact disagreement
report. Preserve the refusal and comparison when repairing that diagnostic.

Restored all provisional activation edits and removed the 2,919 new
goldens. The committed refresh is retained; M4-T2a stays in progress.
Activation checks 4-8, activation gate/deep and Done are unstarted. The
scale generator is not run. Findings and exact source/log/artifact
locations: docs/notes/m4-t2a-step5-stop.md. Restored-tree acceptance passes: 992 IR / 992 manifests / 4,960 Lean
modules and all 992 evidence files equal; 7,665 methods pass, lint zero
errors / 1,425 waiting parts. One foreground restored-tree handoff gate
fails at 603.7/600 s, exit 2, **not budget-only**: M1-S1 OVER CAP (63.2
judged CPU s) and M3-T4a OVER CAP (91.2), with all assertions passing.
Quick differential: 8,203 pass / 1,784,377 rows / zero mismatches/errors.
Four sets cut, M3-T3a zero time, 35 sets and golden/roles/conformance/
determinism/evidence steps unstarted. Complete table/lists:
[the stop note](../notes/m4-t2a-step5-stop.md#restored-tree-acceptance-and-single-handoff-gate).
Gate not rerun. Final T0 7.1/60 s and check-roles pass.

| Restored handoff check | Result |
|---|---|
| M1-S1 | OVER CAP: 131.6 CPU s / 2.08 = 63.2 judged; all 4,530 checks pass |
| M3-T4a | OVER CAP: 91.2 CPU s / 1.00 = 91.2 judged; all checks pass |
| Other completed assertions | pass |
| Gate total | failed 603.7/600 s, exit 2; two cap failures |
This requests the refresh review and prerequisites, not an activation
verdict. Prior round-4 approval remains below.

## Round 4 (reviewer, 2026-10-07): approved, F13 only

Scope (the person, after round 3's rejection): the repair of F13 alone, `6f788112..2f974abf` (`ClassPath.moduleDescriptor`, `World.index`,
`World.analysed`, `World.analysedClasses`, `Dispatch`'s concrete classes), and the builder's separate refresh of two mutation patches,
`3c79bcd1`. Nothing else of the branch was judged again. **F13 is fixed. Approved within that scope.**

**Property** (as round 3: `docs/ir-spec.md` 2.6 with rule 4, L34; `docs/ownership.md` section 3). A file declares a module, and no class,
when it has the flag `ACC_MODULE` and its major version is 53 or above; below that it is a class whatever it is called, and an analysed
class when it was read from the run's class path. So no record of kind `class` is a false leaf, and L34's selections cover every concrete
analysed class.

**The repair.** Each of the four places now asks the major version: `ClassReader.readUnsignedShort(6)` (offset 6 is `major_version`) in
`ClassPath`, `node.version & 0xffff` in `World` and `Dispatch` (ASM's `ClassNode.version` is `minor << 16 | major`). That is HotSpot's
test (its class-file parser keeps `JVM_ACC_MODULE` by `_major_version >= JAVA_9_VERSION` and accepts any minor below 56.0). No other
product file reads `ACC_MODULE` (grep of `frontend/`; `achates scan`'s `Scanner` skips `module-info.class` by name, outside the lifter and
this round).

### Fixtures filed and brought to the repair

- `review/M4-T2a/`: S32, S33, S34 and D20 are plain checks (`// F13, fixed in round 4`); the documents of S32 to S34 are pinned
  (`expected/S32-…`, `S33-…`, `S34-…`) and read against the text: the 52.0 class is a record (`p.Sub` kind `class`, `p.module-info` and
  `module-info` kind `final`, each `super p.Base`), and `get` is `REJECTED [UNSUPPORTED_TYPE:Lp/Base;]`. `--write` left every other pin
  byte for byte.
- New, around the repair: **S36** (`p/Sub` at 52.1 with the bit, a directory), **S37** (`p/module-info` at 52.1 with the bit, a jar) and
  **D21** (D20 with B at 45.3). The JVM's loader loads and makes each class (`note` lines); a test of the whole version word takes 52.1
  (65588) and 45.3 (196653) for 53.0 or above. S36 and S37 are pinned (S36's document is S32's byte for byte).
- `want` is 70; no finding is open. About 8 CPU s, unchanged.

**Power.** The version word compared without the mask in `World` and `Dispatch` (`build/rv2a4/plant`, ahead of the lib): 67 ok, 12 FAIL
(S36, S37: the class set twice, the false leaf, the checker's status and the pin each; D21: the verdict and the JVM's value). In
`Dispatch` alone (`build/rv2a4/plantD`): 69 ok, D21's two lines. Round 3's version-blind test gave 14 `FAIL FINDING` lines (S32 to S34,
D20). The branch: **70 ok, 0 FAIL**.

### What I tried that did not break it

Scratch `build/rv2a4/probe` (Probe4, over the set's tools), each judged against the pinned JVM's loader:
- `p/Sub` (directory), `p/module-info` (jar) and the root `module-info` (jar) with the bit at 52.65535 (`ClassNode.version` negative),
  45.3, 49.0, 53.1, 53.65535 and 61.0, and D20's shape at each version. Below 53 the product counts the class wherever the JVM makes
  one; from 53 on it leaves it out and the JVM refuses it ("is not a class because access_flag ACC_MODULE is set"); D20's shape gives
  `UNRESOLVED_DISPATCH@1` below 53 and `cha p.A#m()I` from 53 (the JVM cannot make a B). At 45.3 the JVM refuses `p/module-info` and the
  root `module-info` ("Illegal class name"), and the product counts them: an extra class, the sound direction (round 3 saw it too).
- A 52.0 class with the bit in the middle of a chain (`p.Leaf` 61.0 extends `p.Mid` 52.0 extends `p.Base`): all three classes, `get` open.
- A static method of a 52.0 class with the bit that the entry calls: `call p.S#f()I` lifted with the callee's record (7; the JVM 7). At
  53.0: `UNKNOWN_EXTERNAL p.S#f()I` (the JVM: `NoClassDefFoundError`).
- An interface at 52.0 with the bit and a default `m` (5), a 61.0 class implementing it: `cha p.I#m()I`, the JVM 5.

### The builder's patch refresh (`3c79bcd1`)

The two `own-off-alias-store-*` patches change one context line each (the `MethodAnalysis` constructor gains the existing
`boolean classFlowsOnly`); their added and removed lines are unchanged. `review/M3-T18/run.sh` (the gate part) passes: four patches,
strict apply, changed-line hashes and counts. Its `--deep` part (262 s) fails in `tools/dumps.py`, 33 lines: one for
`lift-drop-check-index-store` (169 parts with a `store` that did not change: M4's field stores, which that mutant does not touch) and 32
for the own mutants (methods of `ownership/OwnStore*`, `OwnMoveTwice`, `pitfall/PitObjDefensiveCopy` and `review/M4-T3a/CtorReceiver`,
field stores of M4, whose `ALIAS_STORE` neither mutant drops). Both rules of the reader ("every part with a store changes", "every
`ALIAS_STORE` is dropped by exactly one mutant") date from M3's arrays; this is the deep reader not yet brought to M4's forms, the
blocker STATUS.md has carried since M4-T2b ("needs a reviewer update"; then 42 lines, from missing mutant manifests). The refresh moves
no added or removed line, the mutants apply and compile, and the attribution part (ten rows) passes. Not judged further in this round.

### Outside the scope, before the merge

- `review/M3-T6/run.sh` is red on the branch: check 1 finds the 14 `pending` results in nine committed evidence files that predate the
  merged M4-T6 (the builder's own finding in STATUS.md, a named refresh before step 5). It came with the main merge `6f788112`, not with
  the repair. The merge gate stays red until that refresh; a reviewer confirms it.
- I did not run `make gate`: it would stop at `review/M3-T6`. The builder's one gate on the repair (604.5 of 600 s, every finished step
  ok) stands. Alone on the branch: `review/M4-T2a` 70 ok; `review/M3-T18` gate part ok.

## Round 4 request: F13 only (builder-trusted, 2026-10-07)

Repair range: `6f788112..M4-T2a`; full range: `main...M4-T2a`.
The person authorized round 4 after the third rejection. Implements
`docs/ir-spec.md` 2.6 / rule 4 and L34, `docs/ownership.md` section 3,
and PLAN 3.1, 4 (D5), 6.1 and 7.

**F13:** `ACC_MODULE` excludes a file only at major version >= 53, in
all four named groups: `ClassPath.moduleDescriptor`, `World.index`,
`World.analysed` / `analysedClasses`, and Dispatch's concrete receivers.
ASM node versions are masked to their low 16 major bits. Older classes
and their overrides remain analysed; the version-53 boundary stays
excluded. Only the three lifter source files change for the repair.

**Authorized separate builder refresh:** `3c79bcd1` rebases the two
`own-off-alias-store-*` mutation patches' constructor context onto the
existing `classFlowsOnly` argument. All mutant changed lines and pins
are unchanged; unedited M3-T18 passes four patches / zero failures.

**Validation:** unedited M4-T2a **67 ok, zero FAIL/FINDING** (S32–S35 and
D20 hold); **1,164 module tests pass**; **992 IR documents, 992 manifests
and 4,960 Lean modules equal**; lint valid. Final T0 passes **19.1/60 s**,
smoke **1,305 methods / 76,992 rows**, zero mismatches/errors. The mutation
commit's normal T0 hook passes **12.7/60 s**; `make check-roles` passes.

**One foreground gate:** budget-only **604.5/600 s**, exit 2; every
completed step ok, no assertion failure or OVER CAP. Gradle and generated
code builds pass. Not rerun. Full table and cancelled/unstarted lists:
[round-4 note](../notes/m4-t2a-round4.md).

**Pre-activation result prerequisite:** merged M4-T6 now judges all
**7,665 evidence methods pass, zero pending/fail**, but nine saved
files still contain the old 14 pending results (**983 files equal,
nine differ**). Their exact paths are in the round-4 note. This F13-only
repair leaves existing results unchanged; a named refresh and reviewer
confirmation remain before activation/merge. No fixture, golden, result,
waiting-line or Done/activation edit accompanies this request. Step 5
and its deep run follow approval. The merge gate must be green.

## Round 3 request: fixes of rejected round 2 (builder-trusted, 2026-10-07)

Repair range: `ceef5ea3..M4-T2a`; full range `main...M4-T2a`.
Implements PLAN sections 3, 4, 6, 7 and 8; `docs/ir-spec.md` 2.6 / rule 4;
`docs/scan.md` 2; `docs/ownership.md` 1 and 3.

**F11/F12:** enumeration excludes module-info files only when the first-hit
bytes carry `ACC_MODULE`; real classes of that name remain in rule 4.
The JDK's module descriptor no longer classifies an application class
`module-info` as a JDK class. Four module regressions cover directory/jar,
root/package, actual Kotlin output, first-hit collisions and malformed files.
No fixture or expected output changed; activation remains step 5.

**Validation:** unchanged M4-T2a suite **62 ok / zero FAIL**, all six
`LeafRule4` evidence checks pass, **1,164 module tests pass**, all goldens
and evidence equal, lint valid. T0 passes **17.3/60 s**; affected smoke
**1,305 methods / 76,992 rows**, zero mismatches/errors. **One foreground
gate fails only over budget, 604.2/600 s; every completed step ok, no
assertion failure or OVER CAP.** Not rerun. Table, cancelled/unstarted
checks and API/spec evidence: [round-3 note](../notes/m4-t2a-round3.md).

**Separate builder prerequisite before merge:** the two M3-T18 mutation
patches still have the round-2 stale constructor context. `mutation/patches/`
is outside builder-trusted's allowlist, so the exact context-only refresh
is prepared as [a patch](../notes/m4-t2a-round3-mutant-context.patch) and
recorded under `STATUS.md` "Needs a human". The unchanged M3-T18 judge
passes on a scratch copy with it (four patches, zero failures; mutant
changed-line pins unchanged). Scope authorization was requested but has
not been received; the real mutation paths are unchanged. This gate did
not reach M3-T18. The merge gate must be green.

## Round 3 (reviewer, 2026-10-07): rejected

Reviewed: the repair `ceef5ea3..60d437c3` (`ClassPath.classes` and its new `moduleDescriptor`, `World.jdkClass`, `ClassIndexTest`),
with rounds 1 and 2's reading of `main...ceef5ea3` as the base, and the index of M4-T2a (`World.index`, `analysed`, `analysedClasses`,
`927b7e4e`; `Dispatch`'s concrete classes) that the repair's flag test joins. **F11 and F12 are fixed. Rejected on one new finding, F13,
a set of 14 `FAIL FINDING` lines of `tests/fixtures/review/M4-T2a/run.sh`.** This is the third round on M4-T2a, so it goes to the person
(`ops/finish` stops at round 3). `review/M3-T18` is still red on the branch: its two stale `java-patch` contexts are the builder's
prepared refresh under "Needs a human" in `STATUS.md`, not applied.

**Property** (`docs/ir-spec.md` 2.6 with rule 4 and "What a reader takes from rule 4"; `docs/promise/assumptions.md` section 1, "Analysed
classes" and "Leaf class"; `docs/ownership.md` section 3). An analysed class is any class whose class file is on the run's class path and
that is not a platform class. A file that declares a module is no class. So no record of kind `class` is a false leaf, and L34's
selections cover every concrete analysed class.

### Findings

- **F13 (lifter, 2.6 and L34; `World.index`, `World.analysed`, `World.analysedClasses` since `927b7e4e`, `Dispatch`'s concrete classes,
  and round 3's `ClassPath.moduleDescriptor`).** The product takes every class file with the flag `ACC_MODULE` (0x8000) for a module,
  whatever its version. JVMS 4.1 gives that flag to the class file of a module, and such a file must be version 53.0 or above (Java SE 9
  assigned the flag). The pinned JDK's HotSpot (Temurin 21.0.12.1) keeps the bit only from major version 53 on and masks it in older class
  files. So the JVM's application loader loads a version-52.0 file with the bit as an ordinary class and makes objects of it. Such a file
  declares a class: it is an analysed class, and rule 4 adds it. The product leaves it out, and its superclass looks like a leaf.
  - **S32:** `p/Sub.class`, version 52.0, `public`, `ACC_SUPER` and the bit, `super p/Base`, in a directory. The JVM loads `p.Sub` and makes one.
    The document has `classes [p.Base]`, and `get(Base)` is **ACCEPTED with `closed_world`**. The text gives `[p.Base, p.Sub]` and
    `REJECTED [UNSUPPORTED_TYPE:Lp/Base;]`. Four lines: the class set against the text and against Index2a, the false leaf, and the checker's status.
  - **S33:** the class `p.module-info` with the bit at 52.0, in a jar. Round 3's own test (`ClassPath.moduleDescriptor` reads the flag
    alone) leaves it out. Four lines.
  - **S34:** the root class `module-info` with the bit at 52.0. The `jdkClass` repair holds for it, but the flag test does not. Four lines.
  - **D20:** D2's shape (`A.m` returns 1; `B extends A` overrides `m`, returns 2; nothing references `B`), with `B`'s class file at 52.0
    with the bit. The text gives two selections, so `UNRESOLVED_DISPATCH@1`. The product lifts `call` as `cha p.A#m()I`, and the checker
    **accepts** it (`closed_world`). The model returns 1, and the JVM's `call` on a `B` returns 2. Two lines. With the index alone
    repaired (planted), D20 still fails: `Dispatch` leaves the class out of its concrete receivers by the same flag, so it needs the
    same repair.
  - **S35, the boundary, holds:** `p/Sub` with the bit at 53.0. The JVM derives no class (`NoClassDefFoundError`: "p/Sub is not a class
    because access_flag ACC_MODULE is set"), and the product leaves it out: `[p.Base]`, accepted. It is pinned.

  The repair the text gives: a file declares a module only when the flag is set and its version is 53.0 or above. Below that the file is
  a class, wherever and whatever it is called. Stopping the run on such a file would also be sound, but the lifter can parse it, so 2.6
  does not call it a failure.

**Power.** I planted the bit read as a module's only at major version 53 or above, in `ClassPath.moduleDescriptor`, `World` (index,
`analysed`, `analysedClasses`) and `Dispatch`'s concrete classes, all ahead of the lib (`build/rv2a3/plant`). With it the set gives
**67 ok, 0 FAIL**. Without the `Dispatch` part it gives 66 ok, with D20's two lines. On the branch it gives **63 ok and 14 `FAIL FINDING`
lines** (S32, S33, S34: four each; D20: two), and the rest of the set does not move.

### Notes (no check fails for them)

- N1, N5, N6 and N7 stand as rounds 1 and 2 wrote them.

### Fixtures filed and brought to the repairs

- `review/M4-T2a/`: S32 to S35 and D20 in `tools/Scenarios.java`, each with the JVM's loader as witness (a `note` line). `Build2a.begin`
  now takes a class-file version. `tools/Index2a.java` now takes the flag as a module's only at 53.0 or above, by what the file declares
  and whatever it is called. My round-2 reading still keyed on the file name and so could not see F13. It also took S35's `p/Sub` (53.0, the
  bit) for a class, which the JVM refuses. F11 and F12 are plain checks now, and their documents are pinned
  (`expected/S29-…`, `S30-…`, `S31-…`), as is S35's. `--write` left every other pin byte for byte. `want` is 63 with F13 open and 67 when
  it is fixed: about 9 CPU s with javac, one JVM. Red on the branch by design.

### What I tried that did not break it

- **F11/F12:** S29 (directory), S30 (jar) and S31 (root) pass, and the JVM's loader makes each class. The pins match the text: `p.module-info` /
  `module-info` are kind `final` with `super p.Base`, and `get` is `REJECTED [UNSUPPORTED_TYPE:Lp/Base;]`. I3 and I5 (descriptors at the root
  and at `META-INF/versions/9/` of a directory) pass.
- **First hit (scratch `build/rv2a3/probe`, Probe3):** a descriptor `p/module-info.class` first (in a jar) with the class second, then
  the reverse. The JVM refuses the first order (`NoClassDefFoundError`) and loads the class in the second. The product agrees each time:
  `[p.Base]` accepted, then `[p.Base, p.module-info]` rejected.
- **Failures:** a `p/module-info.class` that is no class file, and a root descriptor at major version 80 (beyond ASM 9.10.1 and the JDK),
  each stop the run with the name, as 2.6 says for a class file that cannot be parsed. The JVM cannot load either. Round 2 skipped both
  by name; the stop is the sound direction. A descriptor in a dotted directory (`x.y/module-info.class`) stops the run, as any class file
  there does (`x.y/Foo.class`, I4's failure). The JVM finds neither.
- **`jdkClass` by name:** I listed every `.class` resource of the run-time image (`jrt:/`). The only root-level names are the 69 modules'
  `module-info.class`, so `module-info` is the one root name that the resource lookup could take for the JDK's. The only other name with a
  `-` is `java/net/package-info`, which the JVM loads from `java.base` for any loader (a `java.*` package), so calling it the JDK's is right.
  The launcher adds no `--add-modules`, so the tool's boot layer resolves the default modules, as the program's does.
- **Older versions, the other way:** below 49.0 HotSpot applies stricter name rules (`p/module-info` at 45.3, with the bit, is a
  `ClassFormatError`, "Illegal class name"). There the product counts a class the JVM refuses: an extra class, the sound direction.
  `p/Sub` at 45.3 with the bit is F13 again (the JVM loads it).
- The rest of the set (rule 4 on 31 earlier class paths, L34 against the JVM on 20 class sets, 3.2.3 and the fuzz, the index failures,
  K1, Checker2a) is unchanged and ok on the branch.

### The gate and the sets

**`make gate` once, on `c267dc8c` (the verdict's commit; detached, waited on from the foreground): FAILED over budget, 604.3 of 600 s,
exit 2.** Every step that finished is ok. The host was busy (one-minute load 5.7; probe factor 3.0 to 4.0 all through), so the pool cut
M3-T4a, M4-T4b, M3-T3c and M2-T2b over budget, and M3-R2 got no time. M1-S1 and M3-T12 are ok at 52.3 and 18.7 judged CPU s. The other
46 review sets (M4-T2a among them, red by design), the golden comparison, `make check-roles`, determinism, quick conformance and
`achates evidence --all` were not started. Not rerun.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.1        -        -
install the achates command                  ok                  0.2    598.4      0.3
achates fixtures lint                        ok                  2.0    597.7      2.0
achates fixtures build                       ok                  1.8    595.6      2.5
achates fixtures list                        ok                  0.7    593.8      1.0
no forbidden keyword in AchatesExec          ok                  0.0    593.0      0.0
mutation runner self-test                    ok                 10.1    593.0     13.0
make check-promise                           ok                  0.0    582.8      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    598.8      0.0
review fixtures: M3-T4a                      OVER BUDGET       525.4    524.9    160.3
review fixtures: M4-T4b                      OVER BUDGET       192.4    191.9     71.1
review fixtures: M3-T3c                      OVER BUDGET       160.7    160.4     55.9
review fixtures: M2-T2b                      OVER BUDGET       107.8    107.5     25.3
gradle build                                 ok                  2.6    597.7      1.7
review fixtures: M1-S1                       ok                363.9    525.2    185.6     3.54     52.3 3637/681094ms
review fixtures: M3-R2                       OVER BUDGET         0.0      0.0      0.0
review fixtures: M3-T12                      ok                414.1    523.3     66.6     3.54     18.7 4140/772569ms
build of generated code                      ok                234.3    525.3     98.4
diff --profile quick, fixtures + generated   ok                 97.8    290.2     44.7
coverage rule (achates coverage)             ok                  9.1    593.0      5.7
licenses of the public fixtures (achates licenses check) ok                  0.9    593.0      0.6
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     74.8  took  20.2  cpu   7.0  factor 3.54
  at    115.0  took  23.2  cpu   7.9  factor 4.03
  at    158.3  took  21.4  cpu   7.2  factor 3.66
  at    199.7  took  19.3  cpu   7.3  factor 3.72
  at    239.1  took  21.0  cpu   7.8  factor 3.94
  at    280.1  took  23.8  cpu   7.4  factor 3.74
  at    323.9  took  20.9  cpu   7.5  factor 3.83
  at    364.8  took  22.0  cpu   7.4  factor 3.78
  at    406.8  took  16.9  cpu   7.5  factor 3.79
  at    443.7  took  20.2  cpu   7.8  factor 3.97
  at    483.9  took  16.9  cpu   7.1  factor 3.62
  at    520.8  took  16.9  cpu   7.1  factor 3.59
  at    557.7  took  16.3  cpu   6.5  factor 3.31
  at    594.0  took   8.8  cpu   5.9  factor 3.01
total                                        FAILED, over budget    604.3    600.0
```

**Afterwards.** No review set but M4-T2a reads `module-info` or `ACC_MODULE` (grep over `tests/fixtures/review/`). Round 3's diff changes
the index only for a file of that name, and `jdkClass` only for that name, so the round-2 sweep (on `8b0e0182`: 39 of 40 sets ok) stands for
the others. Alone, `review/M3-T18` is still red for the same reason as in round 2: `own-off-alias-store-params-borrowed` and
`own-off-alias-store-fresh-allocations` do not apply at `MethodAnalysis.java:120`. The builder's prepared refresh
(`docs/notes/m4-t2a-round3-mutant-context.patch`) is not applied; it is outside builder-trusted's paths and waits under "Needs a human".
M4-T2a alone: 63 ok, 14 `FAIL FINDING F13`, about 9 CPU s.

### For the person (three rounds; `ops/finish` stops here, RUNBOOK section 6)

F2 to F12 are repaired. F13 is left: a class file below version 53.0 that carries the flag `ACC_MODULE` is loaded as a class by the pinned
JVM, but the lifter leaves it out. Its superclass then looks like a leaf, and a method on it is accepted with a wrong model (S32 to S34),
or an accepted `cha` call misses its override (D20). No pinned compiler writes the flag on a class: javac and ECJ write it only on a `module-info.class`,
which is 53.0 or above, and kotlinc writes no module descriptor. Such a file is hand-made, or comes from a tool that sets reserved bits, on the class path of the run. The
flag test is version-blind in four places (`ClassPath.moduleDescriptor`, `World.index`, `World.analysed`/`analysedClasses`,
`Dispatch`'s concrete classes). The planted repair, which adds a version test of `>= 53` in each, passes the whole set (67 ok, 0 FAIL).
Options:
- a round 4 for F13 only;
- the merge with F13 open, recorded as a known false leaf on hand-made class files.

Either way, `review/M3-T18` needs the builder's prepared refresh of the two mutation patches (outside builder-trusted's paths, under
"Needs a human") before the merge gate can be green.

## Round 2 (reviewer, 2026-10-07): rejected

Reviewed: the repairs `5f546a1c..8b0e0182` (`ClassPath.classes`, `MethodAnalysis.classFlowReasons`, `OwnChecker.run` and their tests), with
round 1's reading of `main...8b0e0182` as the base, and the index of M4-T2a (`World.index`, `927b7e4e`) that the module-info repair feeds.
**F8, F9 and F10 are fixed. Rejected on two new findings, each a set of `FAIL FINDING` lines of `tests/fixtures/review/M4-T2a/run.sh`:**
F11 (the F9 repair leaves out a class whose file is called `module-info.class`: a false leaf, accepted) and F12 (a class `module-info` at
the root is taken for a class of the JDK: the same false leaf). Also red on the branch: `review/M3-T18`, whose two `java-patch` mutants
of `MethodAnalysis` no longer apply since the F10 repair ("The gate and the sets"; a builder's refresh).

**Property** (`docs/ir-spec.md` 2.6 with rule 4 and "What a reader takes from rule 4"; `docs/scan.md` section 2; `docs/ownership.md`
sections 1 and 3). An analysed class is any class file on the run's class path that is not a platform class, and a platform class is
decided by where it was read from, never by its name. A file that declares a module (`module-info.class`, wherever a build puts it) is no
class; a multi-release jar (manifest `Multi-Release: true`) is read as its root entries, and any other jar whole. So no record of kind
`class` is a false leaf. The checker gives every class flow of a method of an open class its reason, and ends within section 1's limits.

### Findings

- **F11 (lifter, 2.6; `ClassPath.addClass`, the F9 repair).** The repair skips every file whose name is `module-info.class`, at any depth,
  by its name. 2.6 leaves out `module-info.class` because it "declares a module and no class". The pinned kotlinc 2.4.20 compiles
  `package p; class `module-info` : Base()` to `p/module-info.class`: a public final class, `super p/Base`, without `ACC_MODULE`. It is a legal
  binary name (JVMS 4.2.1), and 2.2 writes it: before round 2 the index read it (`classes [p.Base, p.module-info]`, `get` open). The JVM's
  application loader (`java -cp`) loads `p.module-info` from a directory or a jar and makes one. On the branch the class is left out, so
  `classes: [p.Base]`, `Base` is a false leaf, and `get(Base)` is ACCEPTED with `closed_world` where the text gives
  `REJECTED [UNSUPPORTED_TYPE:Lp/Base;]`. S29 (directory) and S30 (jar): four `FAIL FINDING F11` lines each (the class set against the text
  and against Index2a, the false leaf, the checker's status). This is the mistake that 2.6's "What a reader takes from rule 4" names, and
  `closed_world` does not cover it. `ClassPath.find` still reads the file by name, so `classes()` and `find` disagree on it again.
- **F12 (lifter, 2.6 "platform class"; `World.index` via `World.jdkClass`).** The class `module-info` of the unnamed package, at the root of
  a directory. kotlinc writes it for `class `module-info` : p.Base()` in a file with no package (no `ACC_MODULE`). The JVM's application
  loader loads it from the class path and makes one, and the JDK has no class of that name: its `module-info.class` files are module
  descriptors. The index drops every name that `jdkClass` accepts. `jdkClass` asks the system loader for the resource `module-info.class`,
  finds `java.base`'s descriptor in the run-time image (`jrt`) and so calls the class the JDK's, by its name. Since round 2 the index also
  skips it by name. The result is F11's false leaf: S31, four `FAIL FINDING F12` lines. This one is older than round 2 (I missed it in
  round 1): round 1's `ClassPath` with the branch's `World` gives the same document.

**Power.** I planted a repair ahead of the lib. It skips a `module-info.class` only when its bytes declare a module (`ACC_MODULE`, read with
ASM), and `World.jdkClass` answers false for `module-info`. With it the set gives **62 ok, 0 FAIL**, I3 and I5 included. On the branch it
gives **59 ok and 12 `FAIL FINDING` lines**, and the rest of the set does not move.

### Notes (no check fails for them)

- **N7:** since the F8 repair `ClassPath.classes` reads each jar's manifest. A manifest that Java cannot parse stops the run with "the class
  path cannot be read", where round 1 lifted the jar. I tried three such manifests: an invalid header name, a line over 512 bytes, and
  `Multi-Release:true` with no space. The JVM's loader loads no class of a named package from such a jar either (`ClassNotFoundException`). This is
  the failure direction, and the text does not say what such a jar is.
- N1, N5 and N6 stand as round 1 wrote them.

### Fixtures filed and brought to the repairs

- `review/M4-T2a/`: S29, S30 (F11) and S31 (F12) in `tools/Scenarios.java`, each with the JVM's loader as witness (a note). `tools/Index2a.java`
  now leaves out a file because it declares a module (`ACC_MODULE`), at any place, and no longer because of its name. My round-1 reading
  skipped `module-info` by name like the product, which is why the step-3 and round-1 sets could not see F11. F8 and F9 are plain checks
  now, and their documents are pinned (`expected/S27-versioned-path-plain-jar.ir.json`, `expected/I5-versioned-module-info.ir.json`).
  `--write` rewrote every other pin byte for byte. F10's check in `tools/Checker2a.java` is plain too (still the last check). `want` is 59
  with F11 and F12 open, and 62 when both are fixed (about 8 CPU s, one JVM).

### What I tried that did not break it

- **F8:** S27 (plain jar: the versioned path's class read, `Base` open) and S28 (multi-release jar: root entries only). I compared the
  manifest reading with the JDK's own. The attribute value is case-insensitive in both, a per-entry attribute counts in neither, and a jar
  with no manifest is plain in both. The JDK's quick check (a byte match of `\nMulti-Release: true`) differs only for a first-line or folded
  attribute, and N5 makes that moot: the JVM loads `META-INF.versions.*` names from any jar. A version directory below 9, or one that is not
  a number, is left out in a multi-release jar. That is also how the JDK's own versioned view (`JarFile.versionedStream`) treats every name
  under `META-INF/versions/`. Directories are never multi-release, as the JVM reads them flat.
- **F9:** I5 (a directory's `META-INF/versions/9/module-info.class`) and I3 (the root descriptor) pass. I6 (a misplaced versioned class)
  still stops the run, which is N6.
- **F10:** first I read `classFlowStmt` against the full transfer function by function. The flows are the same, since `flow` compares only
  two class types, so the extra scalar comparisons are no-ops. Pruning is the same too. Only `isNull` prunes (`nullcmp`, `check.nonnull`,
  `check.index`). In both passes `const null` and copies of it are the only null bindings: field loads, rows, `new` and call results never
  are, and the stale marks and kills that the diagnostic pass drops never change `isNull`. Then I ran a random differential (scratch
  `build/rv2a2/probe`: `Gen2`, `Chk`). It generates Java methods over `Base`, `Sub extends Base`, a `Node` list and a holder, with
  flows in assignments, arguments, results, stores and returns, null tests, `while`/`for` with `break`/`continue`, `switch` and calls, one
  document each with the closure. Each document is checked by round 1's `OwnChecker` (`5f546a1c`, compiled ahead of the lib) and by the
  branch's. Family A has no self-field walk in a loop: 1,900 documents, 7,350 method lines (constructors of the open classes included) and
  1,522 lined class-flow reasons, **identical**. Family B has walks (`n = n.next`, `b = b.f`) anywhere: on 200 documents the branch ends on
  all of them in about 1 s. Round 1's checker passes its 20 CPU-s budget on 5 of them and is **identical on the other 195** (724 lines).
  Checker2a's list walk gets its manifest in 0.0 CPU s.
- The rest of the set (rule 4 on 28 earlier class paths, L34 against the JVM on 20 class sets, 3.2.3 and the fuzz, the index failures, K1)
  is unchanged and ok on the branch.

### The gate and the sets

**`make gate` once, on `ed23a998` (the verdict's commit; detached, waited on from the foreground): FAILED over budget, 602.9 of 600 s,
exit 2.** One step that finished is not ok: `review fixtures: M1-S1`, OVER CAP at 76.8 CPU s with 1,342 throttled periods (203 s). The gate
judged it at factor 1.00, the lowest reading over its run; the readings before 150 s were 2.7 to 3.3. Alone right after, on a quiet host, it is **ok at about 45 CPU s** (4,530 checks), so the reading is the
host's. M2-T3b, M2-T1a, M4-T2b, M4-T8e and M4-T3a were cut by the budget. M4-T2a (red by design) and 35 other sets were not started,
nor were the golden comparison, `make check-roles`, quick conformance and `achates evidence --all`. Not rerun.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.1        -        -
install the achates command                  ok                  0.2    598.4      0.3
achates fixtures lint                        ok                  1.0    597.7      1.1
achates fixtures build                       ok                  2.6    596.6      3.2
achates fixtures list                        ok                  0.7    594.0      1.0
no forbidden keyword in AchatesExec          ok                  0.0    593.2      0.0
mutation runner self-test                    ok                  8.7    593.2     11.6
make check-promise                           ok                  0.0    584.3      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    598.8      0.0
review fixtures: M2-T3b                      OVER BUDGET        50.2     49.9     12.9
review fixtures: M2-T1a                      OVER BUDGET        79.6     79.3     42.9
review fixtures: M4-T2b                      OVER BUDGET       146.8    146.5     40.2
gradle build                                 ok                  2.4    597.7      0.9
review fixtures: M1-S1                       OVER CAP          135.4    525.6     76.8     1.00     76.8 1342/202984ms
review fixtures: M1-T2                       ok                 49.2     99.8     28.3     1.00     28.3   448/63854ms
review fixtures: M1-T6                       ok                117.1    217.2     36.2     1.00     36.2   614/66247ms
review fixtures: M2-T2b                      ok                 90.7    389.2     29.7     1.00     29.7   662/73459ms
review fixtures: M3-D2spike                  ok                 93.6    392.3     40.5     1.00     40.5   690/76952ms
review fixtures: M3-R2                       ok                118.1    369.9     38.1     1.00     38.1   512/52465ms
review fixtures: M3-T12                      ok                153.4    523.5     23.4     1.00     23.4 1523/223513ms
review fixtures: M3-T3c                      ok                132.5    525.2     43.8     1.00     43.8 1313/199368ms
review fixtures: M3-T4a                      ok                157.0    389.7     45.7     1.00     45.7   762/78530ms
review fixtures: M4-T16d                     ok                 80.9    298.3     25.1     1.00     25.1    109/4864ms
review fixtures: M4-T3a                      OVER BUDGET         0.0      0.0      0.0
review fixtures: M4-T4a                      ok                103.3    250.7     35.5     1.00     35.5   427/44353ms
review fixtures: M4-T4b                      ok                137.4    232.3     39.4     1.00     39.4   651/68408ms
review fixtures: M4-T8e                      OVER BUDGET        95.5     94.8     27.5
build of generated code                      ok                115.5    525.7     43.6
determinism check (extract, lean twice, cmp) ok                218.5    298.1     89.7
diff --profile quick, fixtures + generated   ok                 20.1    409.9     11.1
coverage rule (achates coverage)             ok                  7.3    593.2      4.8
licenses of the public fixtures (achates licenses check) ok                  1.5    593.2      0.9
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     74.4  took  17.5  cpu   6.5  factor 3.31
  at    111.9  took  16.1  cpu   6.2  factor 3.17
  at    148.0  took  15.1  cpu   5.3  factor 2.68
  at    183.2  took   6.7  cpu   1.9  factor 1.00
  at    209.9  took   4.2  cpu   1.9  factor 1.00
  at    234.0  took   4.3  cpu   1.9  factor 1.00
  at    258.4  took   7.3  cpu   1.9  factor 1.00
  at    285.7  took   4.2  cpu   1.8  factor 1.00
  at    310.0  took   5.5  cpu   2.0  factor 1.00
  at    335.6  took  10.3  cpu   2.0  factor 1.00
  at    366.0  took   5.3  cpu   1.9  factor 1.00
  at    391.3  took   5.9  cpu   1.8  factor 1.00
  at    417.2  took   7.1  cpu   1.8  factor 1.00
  at    444.4  took   7.8  cpu   1.9  factor 1.00
  at    472.2  took   9.3  cpu   2.0  factor 1.00
  at    501.6  took   5.9  cpu   1.9  factor 1.00
  at    527.6  took  13.7  cpu   5.5  factor 2.77
  at    561.2  took  26.2  cpu   6.8  factor 3.43
total                                        FAILED, over budget    602.9    600.0
```

**Afterwards, one set at a time** (`build/review-logs/sweep.sh`): I ran the 40 sets that this gate did not finish, other than M4-T2a,
because the builder's round-2 gate finished none of them either. **39 are ok. `review/M3-T18` is red:** its judge applies every
`java-patch` mutant strictly, and `mutation/patches/own-off-alias-store-params-borrowed.patch` and
`own-off-alias-store-fresh-allocations.patch` no longer apply to `MethodAnalysis.java` at line 120. The F10 repair changed the
constructor line that their first hunk quotes as context (`boolean classFlowsOnly`). With two lines of context both apply, and their
`+`/`-` lines are unchanged, so a context-only refresh by a builder (`mutation/patches/` is a builder's path) keeps the set's
changed-line pin. The merge gate runs this set, so the refresh is part of round 3. M4-T2a gives 59 ok and 12 `FAIL FINDING` lines, as
above. `make check-roles` is ok.

## Round 2 request: fixes of rejected round 1 (builder-trusted, 2026-10-07)

Repair range: `5f546a1c..M4-T2a`; full range `main...M4-T2a`, step-1 merge range `20da4245..M4-T2a`. Implements PLAN sections 3, 4, 6, 7 and 8; `docs/ir-spec.md` 2.6 / rule 4; `docs/scan.md` 2; `docs/ownership.md` 1, 3, 5 and 5.1. Activation remains step 5 after approval.

**F8/F9:** versioned entries are excluded only when the manifest's main `Multi-Release` attribute is true; module descriptors are skipped at every directory/archive depth. **F10:** already rejected open methods use finite nullness states for class-flow diagnostics, preserving reachability and descriptor reasons without building ownership paths. Accepted-method analysis and the existing limits stay intact. Seven module regressions cover the repairs; fixtures, goldens and evidence results are unchanged.

**Validation:** unchanged reviewer set **59 ok / zero FAIL**, list-walk manifest **0.0 CPU seconds**; **1,160 module tests pass**; **T0 passes 20.1/60 seconds**, affected smoke 1,305 methods / 76,992 rows with zero mismatches/errors; all **992 IR/manifests, 4,960 Lean modules and 992 evidence files equal**, evidence **7,651 pass / 14 known pending / zero fail**, lint valid. **One foreground gate ended only over budget at 602.7/600 seconds, exit 2; every completed step ok, no assertion failure or OVER CAP.** Not rerun. The merge gate must be green. Full table, interrupted/unstarted checks, timings and API/spec evidence: [round-2 note](../notes/m4-t2a-round2.md).

## Round 1 (reviewer, 2026-10-07): rejected

Reviewed: `main...4e37fa10`, the step-4 repairs above all (`867cd9f0..4e37fa10` in `frontend/lift`, `frontend/own` and L29 of
`docs/ir-spec.md`), with rule 4 of the class set as the request asks. **Rejected on three findings, each a `FAIL FINDING` line of
`tests/fixtures/review/M4-T2a/run.sh`:** F8 (a lifter repair leaves an analysed subclass out: a false leaf, accepted), F9 (a run that the
text completes stops) and F10 (the checker's repair of F1 does not end on a method that walks a list). F2 to F7 are fixed as the text says.

**Property** (`docs/ir-spec.md` 2.6 with rule 4, L19, L29, L34, 7.1; `docs/ownership.md` sections 1, 3, 5.1 and 7; `docs/scan.md` section 2).
The class set holds a record for every analysed class whose `super` is a member that is an object class of kind `class`, where an analysed
class is any class file on the run's class path, outside the platform. A multi-release jar alone is read as its root entries. A
`module-info.class` is no class. A class that cannot be written is counted and refused, never failed. A call names the method JVMS 5.4.6
selects for each concrete analysed receiver, or is refused. L29 is the pinned library's `Intrinsics` alone, by where its class was read from.
The closure adds constructors of object classes only. The checker reports each class flow, open class or not, and gives every document a
manifest unless a method passes section 1's limits, which the text says source a person writes does not reach.

### Findings

- **F8 (lifter, 2.6 rule 4; `ClassPath.classes`, the F4 repair).** The repair leaves out the `META-INF/versions/` entries of *every* jar.
  `docs/scan.md` section 2 reads "a multi-release jar" as its root entries, and a jar without `Multi-Release: true` in its manifest is none:
  the JDK reads it whole. Scenario S27: `p.Base` in a directory, and a plain jar whose entry `META-INF/versions/9/p/Sub.class` declares
  `META-INF/versions/9/p/Sub extends p/Base`. That is a legal binary name, which 2.2 writes, like S23's `META-INF.x.Sub`. The JVM's class-path
  loader loads `META-INF.versions.9.p.Sub` from that jar and makes one. The document has `classes: [p.Base]` only, `Base` is a false leaf, and
  `get(Base)` is ACCEPTED with `closed_world` where the text gives `REJECTED [UNSUPPORTED_TYPE:Lp/Base;]`. These are four `FAIL FINDING F8`
  lines: the class set against the text and against Index2a, the false leaf, and the checker's status. This is the mistake that 2.6, "What a
  reader takes from rule 4", names, and `closed_world` does not cover it. `ClassPath.find` reads the same entry by name, so `classes()` and
  `find` disagree on it.
- **F9 (lifter, 2.6 "module-info"; `ClassPath.classes`, the F4 repair).** A directory root that holds `META-INF/versions/9/module-info.class`
  is the output directory of a multi-release build, or an unpacked multi-release jar. Since the repair the index takes that file for the
  class `META-INF.versions.9.module-info`, and the run stops: `LiftFailure: … the class file says it is module-info` (I5). 2.6 says
  "`module-info.class` declares a module and no class, so it is no analysed class", and `docs/scan.md` says it is skipped, so the text's
  run is I3's: `classes: [p.Base]`, `get` accepted. Before the repair the directory's `META-INF/` was skipped and the run went on. This is the
  failure direction, never a wrong model. A repair of F8 that reads a plain jar's versioned entries needs this too, since a plain jar can
  hold the same file (today it is left out with every versioned entry).
- **F10 (checker, `docs/ownership.md` sections 1 and 3; `OwnChecker.run`, the F1 repair).** The repair runs section 5's analysis on every
  method that names an open class, so that a class flow there gets its reason. Section 3 makes a class on a cycle of field types open because
  "no finite tree has a non-null field of its own type". In `while (h != null) { c++; h = h.next; }` the binding of `h` gains a `.next` step
  on each pass, and the loop's head never settles. `tools/Checker2a.java` checks a document of three methods: `count(Node)` (that loop),
  `build(int)` (builds a list and sums it) and `plain(int)`. With `867cd9f0`'s `OwnChecker` first on the class path the manifest comes in
  0.1 s: `count` and `build` `REJECTED [UNSUPPORTED_TYPE:Lp/Lst$Node;]` (no flow: `h = h.next` takes a `Node` into a `Node`), and `plain`
  ACCEPTED. That is what section 3 gives. On the branch the checker has not ended after the set's budget of 10 CPU s (the thread dump: the
  new loop at `OwnChecker.java:136` → `MethodAnalysis.loop` → `State.join` → `Binding.join`). Alone (`-Xmx2g`), it had not ended after 604 CPU s (10 minutes), with 1.26 GB resident and growing, and I stopped it.
  Section 1's "Limits" says that the only loop head that is expected never to settle is the fresh-array store, and that the limits are "far
  above what a compiler writes for source that a person wrote". A five-line list walk now holds back every verdict of its document, or
  leaves it with no manifest at all. A document with no such loop is unaffected: the gate and the goldens hold none, which is why no set saw
  it. Every other open-method shape I tried ends in 0.1 s with the text's reasons (below).

### Notes (no check fails for them)

- **N5 (S28):** the JDK versions no entry name under `META-INF/`, so the JVM's loader loads `META-INF.versions.9.p.Sub` from a multi-release
  jar too, where the text reads the root entries only. S28 pins the text's reading (`Base` a leaf; the product agrees). This is a question for
  the text, beside N1.
- **N6 (I6):** a multi-release build's output directory (`META-INF/versions/9/p/Sub.class` that says `p/Sub`) stops the run since the F4
  repair (I4's failure: "the class file says it is p.Sub"), where `META-INF/` was skipped before. The JVM never loads such a file. 2.6 does not
  say what a class file at another place than its name is for the lifter (`docs/scan.md` says it for a scan: a failure, "and the rest is
  scanned"). A question for the text. It weighs more now that a Maven `multiReleaseOutput` directory meets it.

### Fixtures filed and brought to the repairs

- `review/M4-T2a/`: S27 (F8) and S28 (N5's pin); I5 (F9) and I6 (N6, a note); D18 (an `invokevirtual` that resolves to an interface method,
  selected as a package-private override in another package: JVMS 5.4.5 for a public method, `cha q.C#m()I`, the JVM 3) and D19 (D7 one level
  further down: a public `q.B.m` between the package-private resolved `A.m` and `q.C.m`; `cha p.A#m()I`, the JVM 1 for both); section 5,
  `tools/Checker2a.java` (F10: the last check, a budget of 10 process CPU s, then the text's manifest). `tools/Index2a.java` now reads only a
  multi-release jar's versioned entries as outside the class path (the step-3 reading was as loose as the product, which is how F8 got
  past step 3). F2 to F7 are plain checks now, and their documents are pinned (`expected/S23-…`, `S26-…`, `E1-…`, plus `S28-…`). `want` is 56
  with the three findings open (19 s wall, about 18 CPU s, since F10's check spends its budget). It is 59 when they are fixed.
- `review/M3-T1c/`: the pin `expected/assembler/Refusals.ir.json`, re-derived for F7: exactly the six records of the listing's own
  `Intrinsics` changed, with the codes of the six headers of `f850cc13`, and nothing else. The README row and a round-1 paragraph are
  updated. The set: all ok.
- `review/M4-T1c/`: the eight F6 pins (`--write`, then `git diff`: 16 constructor records removed and nothing else). Each removed record is a
  constructor of a class that extends `java.lang.RuntimeException` (`PrivCtor`; `E`, `F`; `q.Prot`, `StaticFill`; `$Cov`, `$Inner` twice;
  `Stackless`, `Mid`, `Leaf` twice; `q.Pub`). `CtorF5` and `P`, the object classes, stay. The README has a round-1 paragraph. The set: 124
  ok.

**Power.** I put a repair of `ClassPath` (the jar's manifest asked for `Multi-Release`, `module-info.class` skipped at any place) ahead of
the lib, plus `867cd9f0`'s `OwnChecker`. With them the set gives 59 ok and 0 FAIL. On the branch it gives 56 ok and 6 `FAIL FINDING` lines.
The rest of the set does not move with the plant.

### What I tried that did not break it

- **F2:** D7, D18, D19 and the step-3 L34 sets against the JVM. The new condition drops only class declarations above the earlier one, and
  an interface's declaration still yields to any class's.
- **F3:** D14, D15, and an unwritable abstract class or interface between owner and receiver (read by `chain` and `maximal`).
- **Unwritable callees** (no finding): a static call into `p.Bad#X` gives `UNSUPPORTED_INSN:invokestatic`, an exact call on a final
  `p.Fin#X` gives `UNSUPPORTED_INSN:invokevirtual`, and a `new` gives `UNSUPPORTED_INSN:new` with `:invokespecial`. These are section 7's
  rows.
- **F4 and F5:** S23, and S26 in a jar. A backslash in a directory's file name is literal on this host (the separator is `/`).
- **F6:** E1 and the M4-T1c pins. The closure asks `objectClass` of the instruction's owner, so `this(...)` and super constructors of object
  classes stay in, and `Object`/`Record` stay out as before.
- **F7:** K1, and the Refusals listing. The pinned standard library later on the path than the user's `Intrinsics` gives an ordinary call,
  and earlier gives the intrinsic, as the JVM's first hit does. `World.m3()` (no class path) no longer recognises L29, but it serves only the
  M1 subset (`Lifter.lift`), which refuses every call anyway, and the M3 dialect's `World` reads the class path.
- **F1** on open methods that end: a `Sub` into a `Base` parameter twice (two reasons, lines 14 and 15), a `Sub` returned as a `Base`
  (line 11), stores to an open class's fields, `new` of a subclass, a loop over an open receiver, a null join, a holder of a leaf class, and
  recursion. Each gives the open classes' reasons and its flows' lines, in 0.1 s.
- **The index:** a jar's `module-info` under `META-INF/versions/9/` is left out today (with every versioned entry), and a plain jar's
  misplaced versioned class is left out too.

### The gate and the sets

**`make gate` once, on `b8b731f9` (the verdict's first commit; detached, waited on from the foreground): FAILED, 450.1 of 600 s, exit 2,
on `review/M4-T2a` alone.** That set is red by design: exactly the six `FAIL FINDING` lines of F8 to F10, at 19.7 CPU s, no OVER CAP. Every
other step that finished is ok. The red set stopped the pool, which cancelled M0-T5, M2-T6a, M3-T11 and M3-T3a. Not started: the golden IR
and Lean comparison, `make check-roles` and `achates evidence --all`. Not rerun.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.1        -        -
install the achates command                  ok                  0.2    598.4      0.3
achates fixtures lint                        ok                  1.1    597.7      1.2
achates fixtures build                       ok                  2.9    596.5      3.4
achates fixtures list                        ok                  0.7    593.5      1.0
no forbidden keyword in AchatesExec          ok                  0.0    592.7      0.0
mutation runner self-test                    ok                  3.9    592.7      4.4
make check-promise                           ok                  0.0    588.7      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    598.8      0.0
review fixtures: M4-T2a                      FAILED (1)         67.6    223.0     19.7
gradle build                                 ok                  2.8    597.7      1.0
review fixtures: M0-T5                       cancelled             -        -        -
review fixtures: M1-S1                       ok                108.6    419.1     51.7     1.00     51.7 1079/137254ms
review fixtures: M1-T1d                      ok                 52.2    348.0     21.1     1.00     21.1   507/53631ms
review fixtures: M2-T1d                      ok                 55.3    361.1     31.1     1.00     31.1   550/61005ms
review fixtures: M2-T1e                      ok                 66.1    414.4     33.7     1.00     33.7   656/92938ms
review fixtures: M2-T2a                      ok                 49.0    374.0     21.7     1.00     21.7   488/55449ms
review fixtures: M2-T6a                      cancelled             -        -        -
review fixtures: M3-D2spike                  ok                149.1    528.0     56.9     1.00     56.9 1482/209820ms
review fixtures: M3-T11                      cancelled             -        -        -
review fixtures: M3-T12                      ok                154.9    529.1     25.5     1.00     25.5 1536/216312ms
review fixtures: M3-T13a                     ok                 71.7    295.3     22.9     1.00     22.9   668/73156ms
review fixtures: M3-T3a                      cancelled             -        -        -
review fixtures: M3-T3b                      ok                 60.9    324.4     37.4     1.00     37.4   549/50588ms
review fixtures: M3-T3c                      ok                109.4    529.0     41.1     1.00     41.1 1087/149894ms
review fixtures: M3-T6                       ok                 76.3    263.2     26.5     1.00     26.5   707/84056ms
review fixtures: M4-T3a                      ok                 70.3    305.5     26.7     1.00     26.7   641/65371ms
build of generated code                      ok                 87.3    529.2     41.0
conformance --profile quick                  ok                 16.9    378.6      6.1
determinism check (extract, lean twice, cmp) ok                151.2    310.1     98.3
diff --profile quick, fixtures + generated   ok                 26.8    441.5     11.6
coverage rule (achates coverage)             ok                  3.5    592.8      2.3
licenses of the public fixtures (achates licenses check) ok                  1.6    592.7      1.0
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     70.8  took  10.3  cpu   4.7  factor 2.38
  at    101.1  took  17.1  cpu   7.1  factor 3.61
  at    138.3  took   5.2  cpu   2.0  factor 1.00
  at    163.5  took   4.6  cpu   1.9  factor 1.00
  at    188.1  took  13.8  cpu   5.0  factor 2.56
  at    221.9  took   4.6  cpu   1.8  factor 1.00
  at    246.6  took   6.4  cpu   2.0  factor 1.00
  at    273.0  took   7.4  cpu   1.9  factor 1.00
  at    300.3  took   4.9  cpu   1.8  factor 1.00
  at    325.2  took   5.5  cpu   1.9  factor 1.00
  at    350.8  took   3.8  cpu   1.9  factor 1.00
  at    374.5  took   6.4  cpu   1.9  factor 1.00
  at    401.0  took   6.9  cpu   1.9  factor 1.00
  at    427.8  took   5.2  cpu   1.8  factor 1.00
total                                        FAILED            450.1    600.0
```

**Afterwards, one set at a time:**
- M0-T5, M3-T11 and M3-T3a are ok.
- **M2-T6a was red** on the step-4 goldens, a set that neither of the builder's step-4 gates reached. Its judge reads the goldens through
  `review/M2-T1e/tools/Linked.java`, whose `l29` still read L29 by name. So the F7 golden of `review/M3-T1c/Refusals.asm` failed twice: the run
  set lacked the listing's three `Intrinsics` records, and the six records that call them differed. I brought `Linked.l29` to F7: the three
  functions count only when `kotlin/jvm/internal/Intrinsics` is no analysed class of the class map (absent, or in `PLATFORM`). Now M2-T6a
  (992 goldens judged, 0 failures), M2-T1e, M2-T1d, M2-T2a and M2-T2b are all ok. The READMEs of M2-T1e and M2-T6a say so.
- **The 21 sets that no step-4 gate started** are all ok: M0-T3b, M0-T4, M0-T6, M1-S2, M1-T3, M1-T4b, M2-S1, M2-T1c, M2-T3a, M3-S1,
  M3-T16b, M3-T18, M3-T1a, M3-T2, M4-T15a, M4-T15b, M4-T16b, M4-T16c, M4-T1a, M4-T1d and M4-T1e. So is `make check-roles`.

With the builder's two step-4 gates, every review set has run on the step-4 product, and only `review/M4-T2a` is red.

## Formal round-1 request after step 4 (builder-trusted, 2026-10-07)

**Round 1 requested.** Diff range: `main...M4-T2a`; step-1 current-main merge range **`20da4245..M4-T2a`** (the original merge is `7f81454f`, scanner/main repair merge `20da4245`). Approved inherited M4-T1c commits are not reviewed again; finding 13 and the step-4 repairs are in scope. Implements PLAN sections 3, 4, 6, 7 and 8; `docs/ir-spec.md` 2.6 / rule 4, L19, L29, L30–L39 and 7.1; `docs/ownership.md` sections 3, 5.1 rule 2 and 7; generated output under `docs/naming.md`; evidence under `docs/fixture-format.md` 6.2, 10 and 12.1.

The two preserved patches are now applied unchanged. F1 retains reachable class-flow refusal reasons on open methods without accepting them or adding their effects to summaries. F2 restricts the transitive overriding chain to declarations below the resolved class while retaining inherited public interface implementations. F3 asks the writability of each concrete CHA receiver. F4/F5 retain ordinary META-INF packages and literal backslash names in enumeration/lookup, retaining refusals for unwritable classes and their ancestors. F6 puts only object constructors in the closure. F7 first clarifies L29's pinned-library origin, then checks it in refusal/text recognition, translation and closure; a user's shadow Intrinsics is an ordinary call. The repaired regression comparisons remain exact. No promise vocabulary, same-behavior rule, fixture, comparison, budget or input count changed.

**Goldens and results:** `git diff 20da4245 -- tests/fixtures/expected/` gives 251 existing files in the same 49 active pairs: 49 IR, 49 manifests, 105 Lean modules and 48 evidence results. The step-1 pair/construct list is `docs/notes/lift-m4-calls.md`. This step's seven golden changes are RefArgument's manifest/Funs (F1) and Refusals' IR/manifest/Funs/Bridge/Main (F7). The 38 named fixtures, all 48 changed evidence files and their changed methods, the output inspection and timings are in `docs/notes/m4-t2a-step4-final.md`. Regeneration confirms all 55 saved output files byte for byte. No new or newly active golden/result.

**Steps 2 and 3:** the test writer's 21 files are `09e5032e..4018ac05` under java/kotlin; the reviewer's 16 header files are `4018ac05..23124022`, plus the six F7 headers in `f850cc13`; named evidence adds AbsentRef.asm (unchanged header). The exact union is listed in the final note. The twelve red sets brought to M4 are M1-S1, M1-S2, M1-T1a, M2-T1d, M2-T1e, M2-T2a, M2-T2b, M2-T6a, M3-T1c, M3-T3c, M3-T6 and M4-T1c, using shared M4Scope in M2-T1a; M3-T1a's platform reading also changed. The full per-file and per-set derivations remain below under "Reviewer step 3". `867cd9f0` repairs M3-T6's mixed-none and pending-detail reader; its full unchanged set now passes, including all plants.

**Acceptance:** 1,153 module tests pass (453 lift / 305 structure / 395 own). Named evidence: 418 methods, 404 pass, 14 pending, zero fail. Full fixture acceptance: all 992 IR/manifests and 4,960 Lean modules equal, all 992 evidence files equal (7,651 pass, 14 pending, zero fail), lint has 965 valid files / zero errors / 1,425 waiting parts. Unedited M4-T2a: 53 checks pass; M3-T6 and M3-T3c pass. The pending checks still wait for M4-T6 to join this branch: two instance entries, twelve shared-vs-copied checks.

**Review focus: rule 4 of the class set.** The index must include every analysed class file on the run's class path outside the platform, whatever the entries and closure. Missing a subclass can make its superclass look like a leaf, accepting a wrong model from M4-T16d on; `closed_world` does not excuse a subclass that the analysis missed. The step-1 index regressions cover nested/anonymous/Kotlin subclasses, another root, an unreachable subclass, a missing intermediate superclass, unreadable bytes, unwritable names and an unwritable dispatch override; F4/F5 add META-INF and literal backslashes. Please check the rule-4 records, writability propagation and each CHA receiver selection.

**Known pins for this round:** the scoped prerequisite leaves `review/M3-T1c`'s Refusals pin and README row for round 1. Its six judged-method differences are F7's ordinary shadow-Intrinsics calls. The eight waiting M4-T1c pins to re-derive for F6 are ExnCtorLink/assembler, ExnMembers/javac and ecj, FillIn/javac and ecj, HiddenExn/javac, Itf/assembler and Members/assembler. No reviewer-owned file was edited here.

**Single foreground gate:** **FAILED only over budget, 603.1/600 seconds, exit 2; every completed step ok, no OVER CAP or assertion failure.** Not rerun. Cut at remaining slices: M2-T1e, M1-T1d, M2-T2a and M2-T1d; M3-T3b received no time. Generated Lean builds and quick conformance pass. Quick differential: **8,203 methods / 1,784,377 rows, zero mismatches, failures, not-modeled results or errors; all 8,203 method results memoized.** Host load was 7.99 at the start and 2.95 at the end; a mid-run sample reached 12.78. The probe factor rose to 3.92 (see table), explaining long review wall times without any judged CPU-cap failure. The gate counts under the budget-only rule; the merge gate must still be green.

Unstarted non-review checks: full goldens, `make check-roles`, determinism and `evidence --all`. Full goldens and evidence passed separately before this gate; role-path scope was also inspected, with no out-of-role edit. The **39 unstarted review sets** are:

`M0-T3b`, `M0-T4`, `M0-T5`, `M0-T6`, `M1-S2`, `M1-T3`, `M1-T4b`, `M1-T6`, `M2-S1`, `M2-T1a`, `M2-T1c`, `M2-T2b`, `M2-T3a`, `M2-T6a`, `M3-R2`, `M3-S1`, `M3-T11`, `M3-T13a`, `M3-T16b`, `M3-T18`, `M3-T1a`, `M3-T1c`, `M3-T2`, `M3-T3a`, `M3-T4a`, `M3-T6`, `M4-T15a`, `M4-T15b`, `M4-T16b`, `M4-T16c`, `M4-T1a`, `M4-T1c`, `M4-T1d`, `M4-T1e`, `M4-T2a`, `M4-T2b`, `M4-T3a`, `M4-T4b`, `M4-T8e`.

M3-T6, M4-T2a and M3-T3c were also run separately above and pass. The gate itself never reached the known Refusals pin or the eight waiting M4-T1c pins reserved for round 1. No new reviewer-owned blocker was found.


```
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.4        -        -
install the achates command                  ok                  0.4    597.9      0.3
achates fixtures lint                        ok                  1.1    596.8      0.9
achates fixtures build                       ok                  2.8    595.7      2.4
achates fixtures list                        ok                  0.9    592.8      1.0
no forbidden keyword in AchatesExec          ok                  0.0    591.8      0.0
mutation runner self-test                    ok                  7.7    591.8     10.2
make check-promise                           ok                  0.1    584.0      0.1
lake build AchatesExec AchatesProof conformance ok                  0.2    598.5      0.0
review fixtures: M2-T1e                      OVER BUDGET       127.3    127.0     38.3
review fixtures: M1-T1d                      OVER BUDGET         3.6      3.4      0.0
review fixtures: M2-T2a                      OVER BUDGET        36.3     35.9     21.2
review fixtures: M2-T1d                      OVER BUDGET        28.4     28.2      2.6
gradle build                                 ok                  4.7    596.8      0.7
review fixtures: M1-S1                       ok                 94.3    519.5     48.2     1.01     47.7   901/88396ms
review fixtures: M1-T1a                      ok                113.8    117.9     50.4     1.84     27.3 1127/169599ms
review fixtures: M1-T2                       ok                 84.4    113.0     20.4     1.84     11.0  834/120830ms
review fixtures: M2-T3b                      ok                263.5    391.0    170.4     3.22     52.9 2635/446775ms
review fixtures: M3-D2spike                  ok                127.6    518.8     47.5     1.01     47.0 1232/138627ms
review fixtures: M3-T12                      ok                363.5    424.9     57.8     3.22     17.9 3634/603815ms
review fixtures: M3-T3b                      OVER BUDGET         0.0      0.0      0.0
review fixtures: M3-T3c                      ok                307.9    421.6     96.7     3.22     30.0 3080/518430ms
review fixtures: M4-T16d                     ok                277.4    396.1     90.0     3.22     27.9 2774/469997ms
review fixtures: M4-T4a                      ok                 97.2    519.2     36.1     1.01     35.7   929/90906ms
build of generated code                      ok                 85.4    519.6     40.3
conformance --profile quick                  ok                 24.4     60.8      8.1
diff --profile quick, fixtures + generated   ok                 36.6    433.7     18.6
coverage rule (achates coverage)             ok                  6.7    591.8      4.6
licenses of the public fixtures (achates licenses check) ok                  0.6    591.8      0.4
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     80.5  took   5.2  cpu   2.0  factor 1.02
  at    105.7  took   5.5  cpu   2.0  factor 1.01
  at    131.2  took   5.6  cpu   2.0  factor 1.02
  at    156.8  took   7.8  cpu   2.0  factor 1.02
  at    184.6  took  18.1  cpu   7.3  factor 3.69
  at    222.7  took  15.7  cpu   6.6  factor 3.35
  at    258.4  took  22.0  cpu   6.7  factor 3.38
  at    300.4  took  23.1  cpu   7.3  factor 3.69
  at    343.5  took  25.8  cpu   6.9  factor 3.49
  at    389.4  took  19.7  cpu   6.3  factor 3.22
  at    429.2  took  18.9  cpu   7.7  factor 3.92
  at    468.2  took  16.5  cpu   6.9  factor 3.49
  at    504.7  took  16.0  cpu   7.4  factor 3.77
  at    540.8  took  14.1  cpu   3.6  factor 1.84
  at    574.9  took  19.8  cpu   5.8  factor 2.97
total                                        FAILED, over budget    603.1    600.0
```

**Commit check:** foreground `make t0` passes, 14.7/60 seconds; affected smoke passes 1,309 methods / 77,156 rows, zero mismatches/errors. Its initial budget-only Gradle attempt was completed once in the foreground, then T0 retried at host load 1.80; both tables are in the final note. The normal commit hook is required.

Done lines, waiting-line removal, newly active goldens/results and affected deep are step 5, after round-1 approval. The scale generator is not run by this task. Tables are in the builder-trusted-allowed notes path for triage to transfer to `docs/runs/M4.md`.

## Reviewer prerequisite of step 4 (2): the reader of `review/M3-T6` (reviewer, 2026-10-07)

Not a round and no verdict: the builder retries step 4 and then requests round 1. Scope, the person's: the reader of the set
reads M4's evidence forms and judges nothing more loosely than before; nothing else in the set changed.

**Property** (`docs/fixture-format.md` sections 3, 6.2, 10 and 12.1; `docs/notes/evidence.md`). A part's evidence is exactly the
set 6.1 gives for its codes, with `none` only when every code is `none`, because `none` is never combined with another kind. A
result file holds nothing that depends on the profile, the seed, a count of rows or the machine. A check is `pending` only where
12.1 allows it (`static-write`, `shared-vs-copied`, an instance method's `diff+monitor`, until M4-T6). Its detail may only say why
it is pending.

**The two readings the retry hit** (`tests/fixtures/review/M3-T6/tools/results.py`):
- `derived_kinds` took the union of 6.1's kinds with `none` in it, so the step-2 headers of `UnsupClassLiteral` (javac, ECJ,
  kotlinc) and kotlin `UnsupTryCatch` (`UNSUPPORTED_INSN:ldc` or `EXCEPTION_HANDLER` with `IDENTITY`, evidence `shared-vs-copied`)
  were said to want `none, shared-vs-copied`. That misread 6.2. It also judged too loosely: a header that declared `none,
  shared-vs-copied` for such a part equalled the union and passed. Now `none` is dropped beside any other kind, and that header
  fails.
- Every detail on `diff+monitor` was forbidden, while a pending `static-write` or `shared-vs-copied` could carry any detail. Now each
  pending kind may carry exactly one text, `PENDING_DETAIL`. These are the texts `tools/attribution.txt` already pins for `--verbose`
  on the probes `Instance` and `Pending`: `an instance method: the differential compares static methods (M4)` and `checked by
  M4-T6`. Any other detail on a pending check fails. So does a pinned text on a passing check, and so does any detail on a passing
  `diff+monitor` or on `none`, as before. The one form newly admitted is the fixed text on an instance method's pending
  differential (`Mixed#inst`, `Refuse#inst`). It names no profile, seed, row or machine. The product's detail stands, and there is
  no product finding.

**Power.** The seven plants are kept, unchanged and all reported. `--plant` adds the derivation on nine literal reason sets and eight
plants. Each plant is judged against an unchanged control, by its own message:
- On the first mixed part (`ecj/java/spec/UnsupClassLiteral`), its header's `evidence` set to `none, shared-vs-copied`, to `none`,
  and with `static-write` added.
- On the first result's first method: a row count after the instance text of a pending differential; that text on a passing
  differential; a static method's pending differential; a seed after `checked by M4-T6`; the instance text on a pending
  `shared-vs-copied`.

Six loosenings, each put into a copy of the reader, fail: the old union (4 derivations and the first header plant), stripping any
pending detail (3 plants), any pinned text for any kind (1), stripping on a passing check (1), no rule for pending details (2), and
a static method's pending differential allowed (1).

**Checked in a scratch copy** (`git archive HEAD`, then `docs/notes/m4-t2a-step4-candidate.patch` and
`docs/notes/m4-t2a-step4-results-candidate.patch` applied with `GIT_CEILING_DIRECTORIES`, the CLI installed there, `fixtures
build`). `review/M3-T6/run.sh`: all ok, 0 failed. Check 1: 992 files, 7,665 methods (6,898 `diff+monitor`, 697 `none`, 58
`monitor`, 12 `shared-vs-copied`; 7,651 pass, 14 pending), 0 failures, 7 plants reported. The readings: 9 of 9 derivations, 8 of 8
plants. The probes: 100 lines. 18 s wall. On the branch without the patches, the old and the new reader both fail the same 48
stale result files, which the retry rewrites.

**Merge with `main`.** `main` has M4-T6, whose review read this set again: no check may be `pending`, plus an eighth plant.
`results.py` and `README.md` merge with it without conflict (`git merge-file` against `a63290b6`). The merged reader still reports
all 8 new plants and main's 8. `tools/attribution.txt` already conflicts with `main` on the `Instance`/`Pending` lines (step 3
against M4-T6), so that merge needs a reviewer.

**For the builder's retry.** Nothing changes in the continuation of `docs/notes/m4-t2a-step4-retry.md`: reapply the source
candidate, regenerate the seven goldens and the 38 named results, run acceptance, review/M3-T6 included, and one gate, then
request round 1. The Refusals pin and the README row of `review/M3-T1c`, and the eight F6 pins of `review/M4-T1c`, wait for round 1
as before.

## Builder step-4 retry: M3-T6 prerequisite requested (2026-10-07)

**Not the formal round-1 readiness request.** Diff range: `main...M4-T2a`; calls/index range `7f81454f..M4-T2a`, current main merge `20da4245`. The person's continuation reapplied the saved F1–F7 candidate unchanged after the six F7 headers of `f850cc13`. It implements PLAN sections 3, 4, 6, 7 and 8; IR 2.6 / rule 4, L19, L29, L34 and 7.1; ownership sections 3, 5.1 rule 2 and 7. M4-T1c's approved implementation is not requested again. The candidate and tested output diffs are restored under the task's stop rule and preserved in the two patches named below.

The retry's acceptance passes 1,153 module tests (453 lift, 305 structure, 395 own). Named evidence over the 21 step-2 files of `09e5032e..4018ac05`, 16 step-3 files of `4018ac05..23124022`, and AbsentRef.asm passes: 418 methods, 404 pass, 14 pending, zero fail, 48 existing results updated and read method by method. The 38-file list and each change are in `docs/notes/m4-t2a-step4-retry.md` and the previous step-4 note. F1 and F7 regenerate seven existing goldens in the two allowed pairs; all 992 IR/manifest and 4,960 Lean goldens then compare equal, all 992 evidence results compare equal (7,651 pass, 14 pending, zero fail), lint has zero errors. M4-T2a's unchanged set passes 53 checks with no FAIL FINDING; M3-T3c passes in the gate.

**New reviewer prerequisite, active review/M3-T6:** its results reader fails six files / eleven method checks after the named update. Four files (javac/ecj UnsupClassLiteral, Kotlin UnsupClassLiteral and UnsupTryCatch) are required to carry both none and shared-vs-copied by the reader, though fixture-format section 2 forbids combining none with another kind and 6.2 says none only if every code is none. Two files (Mixed and Refuse, javac) have fixed pending-instance details that the reader forbids indiscriminately, though 12.1 forbids data depending on profile, seed, row count or machine. Please derive these checks again from sections 2, 6.2, 10 and 12.1, preserving all seven plants and the prohibition on varying run data. If the reviewer upholds the detail check, its product repair is a builder step in frontend/cli or frontend/evidence. Exact failure lines and source inspection are in the retry note. No header, witness, comparison or harness was changed here.

The known Refusals pin/README still waits for round 1, as the person's F7 prerequisite scope left it; the common judged methods differ in exactly the six updated headers. M4-T1c's waiting set gives 116 ok, eight F6 constructor-pin discrepancies, zero OPEN (the eight names are in the notes). These do not justify altering constructors' closure or recognizing a user's Intrinsics by name.

**Single foreground gate:** FAILED only over budget, 603.5/600 s, exit 2; all completed steps ok, no OVER CAP or assertion failure. Cut M4-T16d, M2-T3b, M4-T4a and M3-T3b. Generated Lean and quick differential pass (8,203 methods / 1,784,377 rows, zero mismatches/errors). Goldens, roles, quick conformance, determinism, evidence and 38 sets unstarted; the retry note lists them. M3-T6's new red was found by the separate affected check, not this gate. The gate counts under the budget-only rule and was not repeated; the merge gate must be green.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.2        -        -
install the achates command                  ok                  0.2    598.3      0.4
achates fixtures lint                        ok                  0.9    597.5      0.9
achates fixtures build                       ok                  3.2    596.6      2.4
achates fixtures list                        ok                  1.5    593.4      1.1
no forbidden keyword in AchatesExec          ok                  0.0    591.7      0.0
mutation runner self-test                    ok                  5.0    591.6      3.8
make check-promise                           ok                  0.1    586.5      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    598.7      0.0
review fixtures: M4-T16d                     OVER BUDGET        76.6     76.5     20.2
review fixtures: M2-T3b                      OVER BUDGET        85.5     85.3     42.1
review fixtures: M4-T4a                      OVER BUDGET        20.0     19.9      5.9
review fixtures: M3-T3b                      OVER BUDGET        74.8     74.6     24.6
gradle build                                 ok                211.3    597.5      1.0
review fixtures: M1-T6                       ok                 72.0    157.7     34.0     1.00     34.0   592/30170ms
review fixtures: M2-T1a                      ok                 87.4    107.6     29.1     1.00     29.1   552/31624ms
review fixtures: M2-T2b                      ok                 86.1    280.7     29.0     1.00     29.0   787/82174ms
review fixtures: M3-D2spike                  ok                 96.7    244.0     38.9     1.00     38.9   890/97669ms
review fixtures: M3-R2                       ok                130.8    298.9     38.2     1.00     38.2 1209/124592ms
review fixtures: M3-T12                      ok                104.5    385.7     16.5     1.00     16.5   939/90178ms
review fixtures: M3-T3c                      ok                 72.0    147.0     27.1     1.00     27.1   665/34583ms
review fixtures: M3-T4a                      ok                147.6    392.0     44.3     1.00     44.3 1295/121216ms
review fixtures: M4-T2b                      ok                 86.7    194.4     32.4     1.00     32.4   746/57034ms
review fixtures: M4-T4b                      ok                 91.1    167.7     37.0     1.00     37.0   777/45410ms
review fixtures: M4-T8e                      ok                 92.5    391.6     28.9     1.00     28.9   844/81738ms
build of generated code                      ok                191.5    392.2    149.6
diff --profile quick, fixtures + generated   ok                 42.1    200.5     21.7
coverage rule (achates coverage)             ok                  4.1    591.7      1.5
licenses of the public fixtures (achates licenses check) ok                  0.9    591.7      0.3
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    207.9  took   4.3  cpu   1.8  factor 1.00
  at    232.2  took   4.1  cpu   1.9  factor 1.00
  at    256.4  took   5.5  cpu   1.8  factor 1.00
  at    281.8  took   7.0  cpu   1.9  factor 1.00
  at    308.8  took   6.3  cpu   1.9  factor 1.00
  at    335.2  took   7.1  cpu   1.8  factor 1.00
  at    362.2  took   7.3  cpu   1.9  factor 1.00
  at    389.5  took   5.7  cpu   1.9  factor 1.00
  at    415.3  took   4.3  cpu   1.8  factor 1.00
  at    439.6  took   4.8  cpu   1.9  factor 1.00
  at    464.4  took   4.3  cpu   1.8  factor 1.00
  at    488.7  took   4.9  cpu   1.9  factor 1.00
  at    513.7  took   4.5  cpu   1.8  factor 1.00
  at    538.2  took   8.3  cpu   1.9  factor 1.00
  at    566.5  took   7.3  cpu   1.9  factor 1.00
  at    593.9  took   5.9  cpu   1.9  factor 1.00
total                                        FAILED, over budget    603.5    600.0
```

Following "A stop", restored all step-4 source/spec/unit-test and 55 expected-file edits. `docs/notes/m4-t2a-step4-candidate.patch` is still the tested source candidate; `docs/notes/m4-t2a-step4-results-candidate.patch` preserves the seven regenerated goldens and 48 named evidence results against `f850cc13`. Both apply cleanly after restoration. Product changes, Done lines, waiting-line removal, activation and deep remain uncommitted. Restored-tree foreground `make t0` passes in 7.1/60 s; the commit uses the normal hook. The new prerequisite and a retry precede the formal round-1 request; step 5 follows its approval. Rule 4 remains a review focus: a missed analysed subclass can cause a false leaf and a wrong accepted model; closed_world does not hide that mistake.

## Reviewer prerequisite of step 4: six headers of `review/M3-T1c/Refusals.asm` (reviewer, 2026-10-07)

Not a round and no verdict: the builder requests round 1 after step 4. The person's scope: the six headers that stood against
F7's text, and nothing else in the set.

**Property** (F7; `docs/ir-spec.md` 2.6, the candidate's L29 "The library", 7.1 "The platform"). Where a class was read from
decides whether a call is one of L29's, never its name. The listing's own `kotlin/jvm/internal/Intrinsics` is an analysed class.
So each call of it is an ordinary call (L19), and its callee, which has an `Object` parameter, has no model (`UNKNOWN_EXTERNAL`,
7.1). No `String` before such a call is a text entry (`UNSUPPORTED_INSN:ldc`).

**Headers.** Each part is marked `milestone: M4`, as step 3 marked every part whose verdict moved at M4:
`ldcBeforeCheckNotNull`, `ldcBeforeNop` and `ldcAtTarget` are `UNSUPPORTED_INSN:ldc, UNKNOWN_EXTERNAL`; `textEntry` and
`expressionValue` are REJECT with `UNSUPPORTED_INSN:ldc, UNKNOWN_EXTERNAL`; `checkNotNullBare` is REJECT with `UNKNOWN_EXTERNAL`.
The listing's comment now says the same (before, it said that the IR was the same with or without the class). No other line of
the set changed. The line count of an `.asm` header reaches no golden, because the documents have no `line`.

**Checked in a scratch copy:** `git archive` of `bad450b0`, plus these headers, plus
`docs/notes/m4-t2a-step4-candidate.patch`, applied with `GIT_CEILING_DIRECTORIES` (a plain `git apply` under the worktree skips
every path), with the CLI installed there.
- `achates evidence` on `Refusals.asm`: 29 judged, 28 pass, 1 pending (`acmp`, `shared-vs-copied`, M4-T6), 0 fail. The committed
  result is stale in these six methods and, since step 3, in `acmp` and `deadAfterReturn`; the builder's retry writes it.
- `review/M3-T1c`: 1 FAIL, the set's pin `expected/assembler/Refusals.ir.json`. It differs from the product's document in
  exactly the six records, with the codes the headers give: the `ldc`s where they were, and the call's `UNKNOWN_EXTERNAL` at its
  instruction. The kit's readings already leave the six out (Judge's `m4Ids`: 16 records of M4), and the JVM comparison has 0
  mismatches. Re-pinning this file and the README row ("lifted: … the three Kotlin tests") is left for round 1, as the person asked.
- `review/M4-T2a`: 53 ok, 0 FAIL, K1 included.
- `review/M3-T3c`: on the branch, its header check lists these six, because the goldens are still the old ones, beside F1's
  `RefArgument`. In the scratch copy, with `Refusals`' goldens regenerated (`fixtures golden --update` on the file changes its IR,
  manifest, `Funs`, `Bridge` and `Main`), the check lists `RefArgument` alone; the scratch copy did not regenerate F1's golden.

## Builder step 4 stopped at named evidence (2026-10-07)

**Reviewer prerequisite requested; not the formal round-1 readiness request.**
Diff range: `main...M4-T2a`; the step-1 merge/range remains
`7f81454f..M4-T2a` (current main merge `20da4245`). The tested,
unapplied candidate against `989d538d` is
`docs/notes/m4-t2a-step4-candidate.patch`; it clarifies L29's origin
condition first, then repairs F1 to F7. It implements PLAN sections 3,
4, 6, 7 and 8; IR 2.6/rule 4, L29, L34 and 7.1; ownership sections 3,
5.1 rule 2 and 7. No promise vocabulary or same-behavior rule changes.
M4-T1c's approved implementation is not requested again.

Final acceptance: 453 lift + 305 structure + 395 own tests, zero failures;
the task's lift/structure acceptance is included. The unchanged
M4-T2a set passes 53 checks, zero FAIL FINDING. F6 removes non-object
constructor records from eight unchanged M4-T1c pins: 116 ok, 8 FAIL,
0 OPEN (the waiting M4 set is permitted red in step 4).

The next required command, `bin/achates evidence --update` over exactly
38 named files (step-2/3 lists plus AbsentRef.asm), exits 1: 418 methods,
398 pass, 14 pending, six failures, all in active
`review/M3-T1c/Refusals.asm`. The listing defines its own analysed
Intrinsics class (lines 101–105 explain the old name-only reading).
Under 2.6 and candidate L29, its calls are ordinary calls, and Object
parameters prevent their models. Please derive these headers and the
set's independent readings/pins again from that text:

- `ldcBeforeCheckNotNull`, `ldcBeforeNop`, `ldcAtTarget`: the
  ordinary call also has UNKNOWN_EXTERNAL beside the existing ldc refusal.
- `textEntry`, `expressionValue`: REJECT, UNSUPPORTED_INSN:ldc and UNKNOWN_EXTERNAL.
- `checkNotNullBare`: REJECT, UNKNOWN_EXTERNAL.

Do not turn the user's Intrinsics bytes into platform bytes. Any positive
pinned-library test must actually read that library. The F6 pins for
round 1 are ExnCtorLink/assembler, ExnMembers/javac+ecj, FillIn/javac+ecj,
HiddenExn/javac, Itf/assembler and Members/assembler, each losing only
the non-object constructor records named by 7.1.

Under the task's "A stop" rule, all candidate source, spec, tests and 47
attempted existing evidence-result changes are restored; no golden was
updated. The candidate patch applies cleanly to the restored branch.
**No step-4 gate was run after this earlier evidence stop.** No formal
round-1 claim, Done, activation, waiting-line or deep change is made.
Full timings/results, the exact 38-file command list, every changed
result and the continuation are in `docs/notes/m4-t2a-step4.md`.
Restored-tree foreground `make t0` passes, 6.7/60 s; the handoff commit
also uses the ordinary hook.

The reviewer prerequisite comes next, then the builder reapplies the
candidate, regenerates/inspects allowed goldens, reruns named evidence,
acceptance and one foreground gate, and submits the formal round-1
request. From rule 4, a missed analysed subclass would make the checker
accept a false leaf; closed_world never hides that lifter mistake.

## Reviewer step 3 (reviewer, 2026-10-07)

`plan/M4-tasks.md`, M4-T2a step 3. Not a round: no verdict on the diff yet. Three parts: the reviewer fixtures that pin an M3 refusal of an
M4 construct, derived again from the text; every set that was red for the change (the step's sweep: 12 sets) brought to the M4 text; and
this task's set, `review/M4-T2a/`, which waits under its line and is red on the branch for findings F2 to F7.

**Property** (`docs/ir-spec.md` 2.6, L19, L33, L34, 3.2.3, 7.1; `docs/ownership.md` section 3): the class set holds a record for every
analysed direct subclass of a member that is an object class of kind `class`, read from every class file of the run's class path, so that
no record of kind `class` that no record names as `super` has an analysed subclass; a class that cannot be written is counted and refused,
never failed and never left out; an instance call names the method JVMS 5.4.6 selects for every concrete analysed receiver, or is refused;
a narrow argument is linked exactly when 3.2.3 shows it in range; and the document holds the run set of 7.1.

### Headers derived again (commit `23124022`)

The twenty reviewer pairs of step 1, in 17 files; each `.java`/`.kt` file keeps its line count (`fixtures golden`: 20 of 20 equal), and
`achates evidence` passes on every edited part but F1's: `review/M1-S1/Mixed#inst` and `review/M1-T1a/Refuse#inst` ACCEPT (instance methods
of leaf value classes, L30); `review/M2-T1a/Calls2#useZ` ACCEPT (`zp(a > 0)`: a stack variable of 1 and 0, in range of `Z`), `#zArgJdk`
`UNKNOWN_EXTERNAL` alone; `Refusals#deadNotReported` `UNSUPPORTED_INSN:iload` (an `athrow` of a null entry is a type row from M4, L35, so
step 2 reports the dead code); `review/M2-T1e/Closure#callsVoid` ACCEPT, `IrreducibleCaller#voidCallee` `IRREDUCIBLE_CFG`, `#deadAndVoid`
`UNSUPPORTED_INSN`, `Shape`'s seven callers of `nothing()V`, `r()[I`, `c(I)C` `IRREDUCIBLE_CFG` and `#reducibleVoid` ACCEPT (with
`emptyBlockThreads`'s bound), `RefJoin#joinSame` `AMBIGUOUS_PATH` (two `Thing`s join to a `Thing`, L30; two allocation sites, merge-paths),
`RefArgument#subToBase` the two reasons of F1; `review/M2-T2b/NopCallee#nopHeadedShape` `IRREDUCIBLE_CFG`; `review/M3-T1a/Calls#caller1`
to `caller4`, `caller6` ACCEPT (`caller2` with `mk`'s bound), `Intrinsics#callPriv` ACCEPT, `Refusals#ident` `IDENTITY` (with the witness
`RefusalsDriver#run`), `#cast` `UNSUPPORTED_TYPE:Ljava/lang/Object;` alone (L36's `checkcast` is a type row, not asked after step 1);
`review/M3-T1c/Deferred`'s four callers ACCEPT (`callsArr` with `arr`'s bound), `Refusals#acmp` `IDENTITY` (witness
`RefusalsDriver#identity`), `#deadAfterReturn` `UNSUPPORTED_INSN:nop`, `Shapes`' three cycles `IRREDUCIBLE_CFG` and `#arrayArgReducible`
ACCEPT. The comments say what changed. **For step 4:** `bin/achates evidence --update` naming these 17 files (and `review/M2-T1e/AbsentRef.asm`,
whose result differs with an unchanged header); `RefArgument.java` keeps no result until F1 is fixed.

### The sets brought to M4 (commit `d25a2684`)

The step's sweep (every set alone, one after another, on `38b68236` + step 2) had 12 red: M1-S1, M1-S2, M1-T1a, M2-T1d, M2-T1e, M2-T2a,
M2-T2b, M2-T6a, M3-T1c, M3-T3c, M3-T6, M4-T1c. Each is scoped, not rewritten, and its README says what is left to the M4 readers:

- `review/M2-T1a/tools/M4Scope.java`: the scope of the M2 readings at M4 (M4's instructions, analysed class types, codes, and L19's `Z` row
  that M4's linking (d) replaces; the records of M4 by their content; an `UNKNOWN_EXTERNAL` of a scoped callee undecided in a record both
  refuse). Read by M2-T1e's `Linked` (also: the platform's classes leave the run set; the instance callees of L33 and L34 checked by name;
  `null` for a reference parameter in `linkage`), M2-T1d's `Blocks`, M2-T2a's `Structure.M3`, M2-T6a's `M2Goldens` (the stdlib's classes as
  `Linked.PLATFORM`) and M2-T2b's `Nop`.
- M1-S1's `Goldens` (M4's instructions and class types are later reasons, M4's rows and codes are not M1's; a record with a code of M4 stays
  out of Canon's document); M1-S2's pinned summary counts `Mixed#inst`; M1-T1a's `Canon golden` names the part's milestone.
- M3-T1c's `Judge`: the product against the kit's two lifters record by record, the records of M4 out (and out of the kit's interpreter);
  the random programs of `Lift2Fuzz` meet M4's narrow linking there. M3-T3c's `Manifests3c`: the M4 entries taken as they stand (42).
  M3-T6: the `Instance` probe is accepted from M4 (its contradiction line dropped; `Wrong.java` has the seven).
- Pins derived from the text first, then compared with the product: M2-T1e (seven documents), M2-T2a (`IrreducibleCallee`: `boolArg` and
  `voidInLoop` modeled), M2-T2b (`NopCallee`), M3-T1c (`Deferred` and its `Funs.lean`, `Refusals`, `Shapes`), M4-T1c (`NullField5`:
  `callVirt5` is `UNKNOWN_EXTERNAL:review.VirtF5#m()I`, L34 exact on the final class and `m` refused by L32; `TypeDup` and `TwoX` pinned
  now that finding 13 is fixed: `UNSUPPORTED_TYPE:Lreview/DupT;`, and `new`, `UNKNOWN_EXTERNAL:review.TwoXC#<init>()V`, `getfield`; `want`
  124).

Red after this step by design: `achates evidence` and review/M3-T6 check 1 until step 4 updates the named results; review/M3-T3c and the
`RefArgument` result until F1 is fixed; review/M4-T2a until F2 to F7 are fixed.

### Findings

Each is a `FAIL FINDING` line of `review/M4-T2a/run.sh` (F1: the header of `review/M2-T1e/RefArgument.java`), derived from the text first.

- **F1 (checker; `docs/ownership.md` 5.1 rule 2, section 7).** `RefArgument#subToBase` passes a `Sub` (local `t1`) to `useBase(Base)`: an
  argument of a class type whose descriptor is not its parameter's, `UNSUPPORTED_TYPE:Lreview/RefArgument$Base;` (the place's descriptor)
  with the line, beside `UNSUPPORTED_TYPE:Lreview/RefArgument$Sub;` (an open class). The manifest has the second only. The method is rejected
  either way (a flow at an argument always comes with an open class or a rejected callee), so this is the reason list, not the verdict.
- **F2 (lifter, L34; `Dispatch.selection`).** The selection walks the chain from `Object` down and lets every declaration it meets join its
  "overriding" list, those above the resolved method's class too: with `p.S` (public `m`) above `p.A` (abstract, package-private `m`, the
  resolved method) and `q.C extends A` (public `m`), `S.m` is in the list and `C.m` is taken as overriding `A.m`. JVMS 5.4.5 says it does
  not (another run-time package, no method between them), and HotSpot runs `A.m`: the IR says `cha q.C#m()I` (3), the JVM returns 1
  (`review/M4-T2a`, D7). No method that the checker accepts reaches it in M4 (the receiver's class is `A` or below, open), so the IR states
  a false target; `plan/M6.md`'s classes with subclasses would.
- **F3 (lifter, L34 step 2).** "If such a class ... cannot be written, the instruction is refused: `UNRESOLVED_DISPATCH`": the concrete
  receiver class itself is never asked (only the classes `Search.read` reads after it, and the propagation of 2.6 goes up superclasses, not
  interfaces). The one implementation of an interface is `p/Bad#X` (a `#` in its name): the document is invalid (`UNKNOWN_EXTERNAL` with
  the detail `p.Bad#X#m()I`, V-RSN-4), a failure of the whole run, "a bug of the lifter" (D14); with two fields of one name instead, the
  call is `UNKNOWN_EXTERNAL:p.Dup#m()I` where the text gives `UNRESOLVED_DISPATCH` (D15). One such class anywhere on a class path fails
  every run that calls the interface.
- **F4 (lifter, 2.6 rule 4; `ClassPath.classes`).** The index leaves out every file under `META-INF/` of a directory and of a jar; the text
  (`docs/scan.md` section 2) leaves out a multi-release jar's versioned entries only. `META-INF/x/Sub.class extends p.Base` in a directory
  root (a legal binary name, JVMS 4.2.1; the JVM's class-path loader loads it and makes objects of it) is an analysed class that the
  document misses: `Base` looks like a leaf class and `get(Base)` is accepted with `closed_world` (S23). The leaf rule's own example of a
  mistake of trusted code (2.6, "What a reader takes from rule 4").
- **F5 (lifter, 2.6; `ClassPath.find`).** A class whose binary name holds a backslash (JVMS 4.2.1 allows it) in a jar entry `p\Sub.class`,
  which the JVM's loader loads: `relativeName` refuses the name, and the index stops the run ("an enumerated class file cannot be read")
  where the text has an analysed class that cannot be written, its superclass `Base` that cannot be written, and refusals (S26).
- **F6 (lifter, 7.1).** The closure puts the constructor of every analysed class into the run set; 7.1 puts there "the constructor of an
  `invokespecial` of an `<init>` of an object class (L33)" only. A `new` of `Ä` or `1E` (throwable classes that the value format cannot
  spell: not modeled, so `UNSUPPORTED_TYPE` and the constructor's `UNKNOWN_EXTERNAL`, both right) adds refused records of `Ä#<init>` and
  `1E#<init>` (E1). The pins of `review/M4-T1c` hold such records too, constructors of throwable classes (`FillIn`'s `Stackless`, `Mid` and
  `Leaf`, `ExnMembers$Cov` and `$Inner`, `Itf`'s `E` and `F`, `Members`' `StaticFill`, `HiddenExn`'s `q.Pub`, and `ExnCtorLink`'s
  `PrivCtor`): when F6 is fixed they move, and round 1 re-pins them (the constructors of object classes there, `CtorF5`, `P`, stay).
- **F7 (the text first, then the lifter; L29 against 2.6).** L29 recognises the three `Intrinsics` functions by owner, name and descriptor,
  and its soundness is the pinned library's ("checked on the stdlib that the pin names"); 2.6 says that where a class was read from decides
  it, never its name. A class of the user's called `kotlin.jvm.internal.Intrinsics` on the class path (an analysed class), whose
  `checkNotNull` writes 42 into the array it gets: `f([I)I` is lifted with a `check.nonnull`, accepted with `writes: []`, and its model
  returns 7 where the JVM returns 42 and writes the array (K1). An accepted method whose model is wrong, on inputs its `assumes` admit. The
  sound reading, which K1 expects: for a class that is not the platform's, the call is an ordinary call (`UNKNOWN_EXTERNAL`, its callee's
  parameter is an `Object`). For the architect: L29 should name the pinned library, as 7.1's platform does.

### Notes (no check fails for them)

- **N1 (S22): a multi-release jar.** The text reads a jar's root entries only (`docs/scan.md` section 2, "as the lifter reads it"); the JVM's
  class-path loader loads `META-INF/versions/21/p/Sub` when the manifest says `Multi-Release: true` (the probe prints it on every run). So
  the lifter can model a class (and miss a subclass) that the JVM does not run. Pre-existing on `main`; a question for the text.
- **N2 (D17).** An `invokeinterface` whose selection is package-private: the JVM throws `IllegalAccessError` (JVMS 6.5). L34's linking (a)
  to (e) all hold; the product refuses the call (`Linking.linkedInstance`), the sound direction, and D17 pins it. L34 (c) should say it.
- **N3: the index of a large class path.** `ClassPath.find` and `platform` open each jar again for every name (`indexOf`): the CLI's own 35
  jars (32,313 classes) take 101 s in `classes()` and about 2.4 ms a `find`, some three minutes a run before any method is lifted.
- **N4.** `ExtractionMemo.classPathHash` walks a directory without following links, where the index does: a subclass behind a linked
  directory changes no memo key of `fixtures`/`diff` (not of `extract`, which has none). A JVM class path's manifest `Class-Path` adds jars
  that the index does not read; by the text they are outside the analysed classes, `closed_world`'s case.

### What I tried that did not break it

Rule 4 on 22 more class paths (a subclass that nothing references in the same root, nested, anonymous, local, in another directory or jar,
shadowed by an earlier root (no record: the JVM loads the earlier file) and shadowing a later one, behind a chain, abstract, of a member of
rule 2 and of rule 3, in another package with a package-private superclass, an enum's constant body; one that cannot be written by a `#`, a
space, two fields of one name, two levels down, and one below an unrelated class; one beyond a class that is not on the path; an abstract
member and an interface member, which get no rule 4): the product, `Index2a` and the text agree, and the checker's status is the text's.
L34 on 15 more class sets against the JVM (exact, cha, overrides in the same and in another package, transitive overriding, defaults,
an abstract and a default maximally specific, two defaults, a static and a private method in the subclass, an unwritable subclass of the
owner, an interface receiver that (e) refuses). 3.2.3: 31 hand-made methods, 360 random methods in the gate (4,800 with `-Dfuzz=40`: 1,552
in range and linked, 3,248 not and `UNKNOWN_EXTERNAL`) against Range2a, and the 10 narrow arguments of the goldens. The index: a class
file that cannot be parsed stops the run (directory, jar), `module-info` is no class, a superclass cycle ends with refusals, the M4-S2
item 13 names (`Ä`, `1E` refused, the ASCII `B extends Ä` modeled). Power: a plant in `CallRanges` (`i2b` in range of `C`) is caught by the
fuzz; a plant in `ClassPath.classes` (the first element only) by S6, S7 and S9.

### The step's sweep and gate

**Every review set alone**, one after another with the step's final tools (the tree of `277a4901` but two README and STATUS sentences) (54 sets, `bash run.sh .`, user+sys CPU s): all green but the three red
by design: M3-T3c (F1, the header check), M3-T6 (check 1: the 48 stale evidence results, which step 4 rewrites; F1), M4-T2a (F2 to F7,
11 `FAIL FINDING` lines). The four sets that the gate cut below: M3-T4a 39.9, M3-R2 35.4, M2-T2b 26.3, M3-D2spike 38.9 CPU s, all ok.

```
M0-T3b rc=0 wall=3573ms cpu=2.002 1.276
M0-T4 rc=0 wall=7664ms cpu=7.519 0.865
M0-T5 rc=0 wall=21806ms cpu=20.609 0.775
M0-T6 rc=0 wall=22061ms cpu=17.852 3.248
M1-S1 rc=0 wall=32131ms cpu=41.894 1.612
M1-S2 rc=0 wall=9109ms cpu=12.070 0.428
M1-T1a rc=0 wall=16861ms cpu=18.917 1.070
M1-T1d rc=0 wall=18587ms cpu=22.192 1.803
M1-T2 rc=0 wall=10886ms cpu=15.213 0.751
M1-T3 rc=0 wall=10406ms cpu=9.781 1.376
M1-T4b rc=0 wall=31910ms cpu=28.680 2.590
M1-T6 rc=0 wall=28811ms cpu=25.507 7.718
M2-S1 rc=0 wall=10807ms cpu=14.746 1.812
M2-T1a rc=0 wall=24152ms cpu=24.990 3.125
M2-T1c rc=0 wall=7689ms cpu=9.510 0.597
M2-T1d rc=0 wall=20871ms cpu=26.596 2.580
M2-T1e rc=0 wall=17604ms cpu=21.461 2.532
M2-T2a rc=0 wall=14012ms cpu=18.317 2.093
M2-T2b rc=0 wall=23988ms cpu=26.250 2.147
M2-T3a rc=0 wall=15168ms cpu=12.255 2.431
M2-T3b rc=0 wall=30409ms cpu=39.520 6.610
M2-T6a rc=0 wall=17645ms cpu=20.006 1.547
M3-D2spike rc=0 wall=35035ms cpu=38.914 9.314
M3-R2 rc=0 wall=39699ms cpu=35.437 0.683
M3-S1 rc=0 wall=14849ms cpu=13.874 4.400
M3-T11 rc=0 wall=19881ms cpu=15.458 1.611
M3-T12 rc=0 wall=32425ms cpu=21.697 2.733
M3-T13a rc=0 wall=23096ms cpu=12.969 6.825
M3-T16b rc=0 wall=22875ms cpu=23.298 4.154
M3-T18 rc=0 wall=54ms cpu=0.035 0.017
M3-T1a rc=0 wall=18422ms cpu=30.999 1.373
M3-T1c rc=0 wall=13890ms cpu=23.072 1.451
M3-T2 rc=0 wall=8710ms cpu=8.626 0.394
M3-T3a rc=0 wall=15061ms cpu=19.975 1.391
M3-T3b rc=0 wall=21015ms cpu=34.280 1.189
M3-T3c rc=1 wall=19573ms cpu=21.029 4.679
M3-T4a rc=0 wall=35899ms cpu=39.854 2.069
M3-T6 rc=1 wall=15266ms cpu=19.753 2.305
M4-T15a rc=0 wall=4646ms cpu=5.392 0.378
M4-T15b rc=0 wall=5128ms cpu=6.115 0.646
M4-T16b rc=0 wall=4530ms cpu=5.451 0.274
M4-T16c rc=0 wall=12982ms cpu=13.733 0.689
M4-T16d rc=0 wall=17104ms cpu=21.263 1.460
M4-T1a rc=0 wall=2245ms cpu=3.332 0.226
M4-T1c rc=0 wall=3854ms cpu=5.083 0.358
M4-T1d rc=0 wall=10505ms cpu=16.047 1.133
M4-T1e rc=0 wall=6953ms cpu=7.934 0.506
M4-T2a rc=1 wall=5875ms cpu=7.206 0.540
M4-T2b rc=0 wall=23941ms cpu=28.486 0.894
M4-T3a rc=0 wall=17186ms cpu=19.113 1.770
M4-T4a rc=0 wall=25321ms cpu=30.811 7.924
M4-T4b rc=0 wall=27410ms cpu=30.285 4.026
M4-T8e rc=0 wall=23152ms cpu=22.948 1.995
```

**`make gate` once, in the foreground (detached, waited on), on `277a4901`: FAILED over budget, 605.2 of 600 s, every step that finished
ok.** The host was busy (the probe read 3.0 to 3.9 times its quiet CPU); not rerun (CLAUDE.md: a run that fails only over its budget
counts). Cut over budget: review/M3-T4a, review/M3-R2, review/M2-T2b, review/M3-D2spike (each green alone, above) and the build of
generated code. Not started: the golden IR and Lean comparison, `make check-roles`, the determinism check, quick conformance, the quick
differential, `achates evidence --all` (red by design until step 4: stale results and F1) and the other 50 review sets (the sweep above).

```
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.1        -        -
install the achates command                  ok                  0.2    598.4      0.3
achates fixtures lint                        ok                  1.7    597.7      1.8
achates fixtures build                       ok                 12.2    595.9      9.5
achates fixtures list                        ok                  5.5    583.6      3.8
no forbidden keyword in AchatesExec          ok                  0.1    577.8      0.0
mutation runner self-test                    ok                 18.5    577.4     14.4
make check-promise                           ok                  0.2    558.8      0.1
lake build AchatesExec AchatesProof conformance ok                  0.1    598.8      0.0
review fixtures: M3-T4a                      OVER BUDGET       284.1    283.9     64.6
build of generated code                      OVER BUDGET       284.2    284.0    146.5
review fixtures: M3-R2                       OVER BUDGET       283.6    283.4      8.4
review fixtures: M2-T2b                      OVER BUDGET       282.2    281.9     84.1
gradle build                                 ok                292.2    597.7      2.0
review fixtures: M3-D2spike                  OVER BUDGET         0.0      0.0      0.0
coverage rule (achates coverage)             ok                 15.1    578.0      6.4
licenses of the public fixtures (achates licenses check) ok                  3.7    577.8      1.6
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    316.1  took  18.1  cpu   6.8  factor 3.44
  at    354.2  took  17.9  cpu   7.5  factor 3.81
  at    392.1  took  19.4  cpu   7.7  factor 3.92
  at    431.6  took  17.4  cpu   7.4  factor 3.74
  at    469.0  took  20.7  cpu   7.6  factor 3.88
  at    509.7  took  21.9  cpu   7.1  factor 3.61
  at    551.6  took  23.0  cpu   7.4  factor 3.75
  at    594.6  took   9.4  cpu   6.0  factor 3.03
total                                        FAILED, over budget    605.2    600.0
```

## Step 1 completed; independent steps 2 and 3 requested (2026-10-07)

Implements PLAN sections 3, 4, 6, 7 and 8; `docs/ir-spec.md` 2.6,
3.2.3, L19(d), L33, L34, L37, L39 and 7.1. The step-1 retry additionally
implements 2.6's modeled-exception name condition (M4-S2 item 13,
`docs/value-format.md` section 7 and `Bridge.isClassName`), makes both
no-dialect lifter overloads M4, and repairs the ownership golden unit
test under `docs/ownership.md` section 8's primitive/reference and
constructor-result/receiver rules. No checker or promise rule changes.

The scanner prerequisite is fixed in `28c04395`. Regenerated active
goldens: 201 changed tracked files in 49 pairs (49 IR, 49 manifest, 103
Lean); no new golden or evidence result. The complete final pair, method
and construct list is in `docs/notes/lift-m4-calls.md`, the 49-row table
confirmed by "Step-1 retry after scanner repair". All regenerated files
match the preserved candidate blobs exactly; all other pairs are
unchanged. Review the golden diff with
`git diff 20da4245..M4-T2a -- tests/fixtures/expected/`.

Validation: lift/structure acceptance passes (446 + 305 tests); the
complete fast suite passes after the M3 scalar predicate repair. The
existing ownership golden test retains every primitive-only comparison
and explicitly checks two accepted constructors' `fresh` result and
receiver exclusion. The cancelled smoke check completed once alone:
1,508 affected methods, 86,195 rows, zero mismatches/not-modeled/errors.
Explicit T0 passes 13.0/60s; the step-1 commit's normal hook passes
15.8/60s. Final documentation-only T0 passes 5.4/60s (zero methods
affected since the committed step 1).

Fixture acceptance: golden comparison passes 992 IR documents, 992
manifests and 4,960 Lean modules; `evidence --all` exits 1 with 109
header disagreements and 48 stale/changed evidence results. The final
lint of its `&&` chain is not reached; T0 and gate lint both pass.
These findings belong to the independent steps; no header, reviewer
pin or evidence result was edited by this builder.

**Next:** test-writer step 2 for the 29 changed pairs in 21 Java/Kotlin
files; reviewer step 3 for the 20 reviewer pairs and the independent
sets M1-S1, M1-T1a, M2-T1a, M2-T1e, M2-T2b, M3-T1a and M3-T1c, plus
M4-T1c's NullField5/TypeDup/TwoX pins and any other set red for the
change. Write the waiting `review/M4-T2a/` set. Derive every header and
pin from the specs and JVMS. Then builder-trusted step 4 fixes findings,
updates only named evidence results, runs its gate and requests formal
round 1.

For that review, attack rule 4 of the complete class set especially:
a missed/unwritable unreachable subclass must not make a non-leaf class
look like a leaf. See `docs/ir-spec.md` 2.6 and the calls/index notes.

## Single foreground gate on the step-1 commit

`make gate`: FAILED, 250.1/600s, exit 2, M2-T2b alone. Its
`NopCallee.asm` pin and second reading still expect the void callee to be
external beside `IRREDUCIBLE_CFG`; M4 L19/7.1 models that void callee,
leaving `IRREDUCIBLE_CFG` at 9 alone. This is one of step 3's explicitly
named updates. The set's other checks pass; no OVER CAP. All other
completed gate checks pass.

Cancelled: `review/M1-T6`, `review/M4-T8e`, generated-code build and determinism.
Unstarted non-review checks: golden IR/Lean, `make check-roles`, quick
conformance, quick differential and `evidence --all`. Unstarted sets
(48): `M0-T3b`, `M0-T4`, `M0-T5`, `M0-T6`, `M1-S1`, `M1-S2`, `M1-T1a`, `M1-T1d`, `M1-T2`, `M1-T3`, `M1-T4b`, `M2-S1`, `M2-T1c`, `M2-T1d`, `M2-T1e`, `M2-T2a`, `M2-T3a`, `M2-T3b`, `M2-T6a`, `M3-D2spike`, `M3-R2`, `M3-S1`, `M3-T11`, `M3-T12`, `M3-T13a`, `M3-T16b`, `M3-T18`, `M3-T1a`, `M3-T1c`, `M3-T2`, `M3-T3a`, `M3-T3b`, `M3-T3c`, `M3-T4a`, `M3-T6`, `M4-T15a`, `M4-T15b`, `M4-T16b`, `M4-T16c`, `M4-T16d`, `M4-T1a`, `M4-T1c`, `M4-T1d`, `M4-T1e`, `M4-T2b`, `M4-T3a`, `M4-T4a`, `M4-T4b`.
This is a substantive failure; no gate or cancelled-step rerun. Full
acceptance details and T0 tables: `docs/notes/lift-m4-calls.md`.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.4        -        -
install the achates command                  ok                  0.3    598.0      0.3
achates fixtures lint                        ok                  1.1    597.0      0.9
achates fixtures build                       ok                  3.2    595.9      2.5
achates fixtures list                        ok                  1.7    592.6      1.1
no forbidden keyword in AchatesExec          ok                  0.0    590.8      0.0
mutation runner self-test                    ok                  4.7    590.7      3.7
make check-promise                           ok                  0.1    585.9      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    598.5      0.0
review fixtures: M2-T2b                      FAILED (1)         87.1    445.3     30.4
gradle build                                 ok                149.8    597.0      0.9
review fixtures: M1-T6                       cancelled             -        -        -
review fixtures: M2-T1a                      ok                 74.3    445.8     30.6     1.00     30.6   567/62492ms
review fixtures: M4-T8e                      cancelled             -        -        -
build of generated code                      cancelled             -        -        -
determinism check (extract, lean twice, cmp) cancelled             -        -        -
coverage rule (achates coverage)             ok                  3.6    590.8      1.5
licenses of the public fixtures (achates licenses check) ok                  1.0    590.8      0.4
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    154.2  took   4.8  cpu   2.0  factor 1.00
  at    179.1  took   4.8  cpu   2.0  factor 1.01
  at    203.9  took   6.5  cpu   1.9  factor 1.00
  at    230.4  took  10.2  cpu   1.9  factor 1.00
total                                        FAILED            250.1    600.0
```

M4-T2a remains in progress. This is the independent-step handoff, not
step 4's formal round-1 readiness request. Done lines, waiting-line
removal, activation and affected deep remain step 5 after round-1
approval. No new activation or deep run.

## Historical handoffs

## Scanner repair handoff (builder, 2026-10-07)

Diff range: `main...M4-T2a`; scanner repair follows main merge
`20da4245` (`a63290b6`). Implements `docs/scan.md` section 2 and the
M4-T2a step-1 complete-index consumer contract (`docs/ir-spec.md` 2.6,
rule 4; PLAN 6.5). The scanner now enumerates and searches its filtered
application inventory, retaining all unselected classes and pinned
Kotlin platform lookup. It reuses this path during class retries.

The unchanged junk/misplacement regression reproduces the exact failure
with the preserved step-1 candidate and old scanner call in a scratch
copy. With the scanner repair, the full 16-test scanner suite passes
there and on the branch. The two new tests exercise the real M4 index's
unselected subclass in another root and its platform-library lookup.
Details: `docs/notes/m4-t2a-scanner-repair.md`; gate/T0 tables:
`docs/runs/M4.md`, "M4-T2a scanner inventory repair".

This closes the scanner blocker only. The branch's default remains M3;
the preserved candidate has not been applied as product changes.
Builder-trusted must repeat step 1 before the independent test-writer
and reviewer steps. This is still not step 4's formal round-1 readiness
request, and no activation or Done/waiting-line change is requested.

One foreground gate failed at 603.4/600 s, also with M2-T1a and M2-T2b
OVER CAP (95.1 and 84.1 judged CPU s, factor 1.00), so this is not the
budget-only exception. Both sets' assertions pass; Gradle, generated
packages and all 8,169 quick differential methods pass, zero mismatches
or errors. The cancelled/unstarted checks and full table are in the run
record linked above. Not rerun; merge still requires a green gate.

## Prior scanner-blocked handoff (2026-10-07)

**Blocked at step 1's mandatory t0; owner: builder on this branch for
`frontend/cli`.** This is not step 4's formal round-1 readiness request.
The reviewer main merge `20678e0a` (main `01a7e8ba`) and prior notes
`69467403` are committed; the prior merge/role-hook blocker is closed.

The candidate switched M4 defaults, implemented M4-S2 item 13 and
changed 201 golden files in 49 allowed active pairs. The exact
lift/structure acceptance passed in 41s (446 + 305 tests, including 13
new JVM-backed exception-name tests). Mandatory t0 reported a completed
scanner assertion failure before its budget expired (60.4/60s): the
scanner diagnoses and excludes junk/misplaced files in its inventory,
but M4 indexes the raw class path and discovers the excluded junk again.
`docs/scan.md` section 2 and the unchanged scanner test agree; this is a
consumer bug, not a reason to change the test or trusted index.

All attempted step-1 product/spec/test/golden changes were restored, as
the task requires. Restored-tree t0 passes in 6.7/60s. Default remains M3. The unapplied candidate is
`docs/notes/m4-t2a-step1-candidate.patch`, against `69467403`;
`git apply --check` passes. Exact source inspection, t0 table and
continuation: `docs/notes/m4-t2a-step1-scan.md`. The attempted pair list
is in `docs/notes/lift-m4-calls.md`; the item-13 source inspection is in
`docs/notes/m4-exception-names.md`.

A builder fixes the scanner on this branch, then builder-trusted repeats
step 1, including regeneration/inspection and t0. Independent
test-writer step 2 and reviewer step 3 remain required before step 4 and
activation. No new gate/deep, Done or waiting-line change at this stop.
Diff range: `main...M4-T2a`; the inherited implemented sections are
listed below. The preserved candidate additionally implements IR 2.6's
exception-name condition (M4-S2 item 13; value format section 7).

## Previous handoff (2026-10-06)

This is the **blocked step-1 handoff**, not step 4's formal round-1
readiness claim. The missing checker prerequisite is resolved, but the
attempted default/golden update now stops at the missing emitter consumer
M4-T4b. The independent test-writer step 2 and reviewer step 3 have not run.
M4-T2a remains in Tasks in progress; no activation or Done lines.

Implemented sections: PLAN sections 3, 4, 6, 7 and 8;
`docs/ir-spec.md` 2.6 (whole class-path index, rule 4, unwritable-class
propagation and duplicate instance field names), 3.2.3, L19(d), L33,
L34, L37, L39 and 7.1 (call signatures, instance resolution/selection,
range links, selected-target closure and platform boundaries). Sources
and decisions: `docs/notes/lift-m4-calls.md` and decision M4-T2a.

Read the complete class-path index especially carefully: an unreachable
subclass still belongs to rule 4; omitting it would falsely make its
superclass a leaf. An unwritable class counts for leaf closure and CHA.
Module tests cover nested/anonymous/Kotlin object classes, multiple
roots, outside-chain gaps, unreadable files and unwritable overrides.

The resumed step ran both default overloads as M4 and the exact fixture
build and golden-update commands. Build: 992 built, 1,031 waiting,
0 errors. Golden update stopped without writing a file:

```
achates.ir.NodeNotHandled: the emitter does not handle a call of spec.CallStatic#pick(ZII)I, whose descriptor has an array, a narrow type or V in spec.CallStatic#callPick(II)I yet: M4-T4b handles it (decision "M4-plan", item 3; docs/ir-spec.md, M4 subset)
```

The guard is `M4Nodes.requireNone` from `LeanEmitter.emit`. Main has no
M4-T4b implementation. Following the task's stop rule, both overloads
were restored to M3; their diff and the golden directory's status are
empty. **Changed active golden pairs and evidence results: none.** No
fixture, pin, promise, comparison or budget was edited. The M4 code
remains explicit.

Finding 13's product fix holds in the unedited M4-T1c set: TypeDup and
TwoX each produce a valid refused document with no class records and
no OPEN line. Their expected documents remain to be pinned by the
reviewer. The aggregate set result is **121 ok, 1 FAIL, 0 OPEN**: the
separate failure is NullField5's old `UNSUPPORTED_INSN:invokevirtual`
at offset 7 versus the resolved-call closure's
`UNKNOWN_EXTERNAL:review.VirtF5#m()I`. Step 3 must derive that call result
again under L34/7.1 and update the pin. No reviewer file was changed.

Resume after M4-T4b merges: finish the default switch and active-golden
update, read/list every changed pair; implement newly merged decision
M4-S2 item 13 (an exception name the value format cannot spell is not
modeled). Then the independent steps 2 and 3, scoped evidence update,
and step 4's gate/formal round-1 request. The reviewer-step list includes
M1-S1, M1-T1a, M2-T1a, M2-T1e, M2-T2b, M3-T1a, M3-T1c and now the
NullField5 pin of M4-T1c, plus any other set red for the default change.
The changed-pair list will decide the exact test-writer step-2 files;
none is available at this stop.

Validation: exact task acceptance
`./gradlew :frontend:lift:test :frontend:structure:test --console=plain`
passed (Gradle 1s, exact-source results reused). The merge's full fast
suite passed in 1m35s. The cancelled smoke step alone passed 8,169/8,169
methods, 413,049 rows, 0 mismatches/errors in 445s; the normal merge hook
then passed t0 in 26.4s. The current single foreground gate failed only
over budget, **610.3/600s**, with every completed step ok; quick diff
passed all 8,169 methods, 1,777,166 rows, 0 mismatches/errors. Five review
slices cancelled, 25 sets and golden/check-roles/evidence unreached.
M4-T1c was unreached; its standalone failure above remains explicit.
The tier was not rerun. Activation/deep and the generator step did not run.

Gate table:

```
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.3        -        -
install the achates command                  ok                  0.2    598.2      0.3
achates fixtures lint                        ok                  0.8    597.4      0.9
achates fixtures build                       ok                  2.4    596.5      2.4
achates fixtures list                        ok                  0.9    594.0      1.0
no forbidden keyword in AchatesExec          ok                  0.0    593.0      0.0
mutation runner self-test                    ok                  3.8    592.9      4.0
make check-promise                           ok                  0.0    589.1      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    598.6      0.0
review fixtures: M2-T1e                      OVER BUDGET        46.3     46.1     20.6
review fixtures: M2-T2a                      OVER BUDGET        19.2     19.1      8.8
review fixtures: M4-T1d                      OVER BUDGET        53.1     53.0     12.1
gradle build                                 ok                  6.6    597.4      0.7
review fixtures: M0-T5                       ok                 71.3    296.7     22.6     1.00     22.6   388/34946ms
review fixtures: M1-S1                       ok                 72.0    233.5     38.6     1.00     38.6   226/11732ms
review fixtures: M1-T1d                      OVER BUDGET         0.0      0.0      0.0
review fixtures: M1-T6                       ok                 82.5    448.4     36.3     1.00     36.3   349/22568ms
review fixtures: M2-T1a                      ok                 74.7    300.5     30.9     1.00     30.9   404/35654ms
review fixtures: M2-T1d                      ok                 51.5    296.2     30.9     1.00     30.9   323/31699ms
review fixtures: M2-T2b                      ok                 81.3    445.4     30.1     1.00     30.1   339/22003ms
review fixtures: M2-T3b                      ok                 68.5    365.4     43.6     1.00     43.6   326/22614ms
review fixtures: M3-D2spike                  ok                106.0    406.8     37.0     1.00     37.0   540/38776ms
review fixtures: M3-R2                       ok                115.8    526.3     37.9     1.00     37.9   455/22270ms
review fixtures: M3-T12                      ok                130.0    363.9     17.2     1.00     17.2   684/56557ms
review fixtures: M3-T13a                     OVER BUDGET        62.4     62.0     11.5
review fixtures: M3-T1a                      ok                 68.2    114.5     33.8     1.00     33.8   311/19102ms
review fixtures: M3-T3a                      ok                 86.8    133.1     23.4     1.00     23.4   432/28216ms
review fixtures: M3-T3b                      ok                 91.7    225.4     38.2     1.00     38.2   355/23858ms
review fixtures: M3-T3c                      ok                110.2    225.0     28.6     1.00     28.6   480/33231ms
review fixtures: M3-T4a                      ok                121.1    528.6     37.4     1.00     37.4   460/22314ms
review fixtures: M4-T2b                      ok                113.8    410.3     34.4     1.00     34.4   563/39779ms
review fixtures: M4-T3a                      ok                106.9    160.3     25.3     1.00     25.3   580/41164ms
review fixtures: M4-T4a                      ok                 81.5    527.5     35.2     1.00     35.2   354/17364ms
build of generated code                      ok                 57.2    528.9     22.4
conformance --profile quick                  ok                 26.3     45.9      6.3
determinism check (extract, lean twice, cmp) ok                182.5    244.6     86.3
diff --profile quick, fixtures + generated   ok                 22.2    470.8     10.5
coverage rule (achates coverage)             ok                  3.2    593.0      1.8
licenses of the public fixtures (achates licenses check) ok                  1.5    593.0      0.7
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     71.5  took   5.4  cpu   2.0  factor 1.01
  at     96.9  took   4.4  cpu   1.9  factor 1.00
  at    121.3  took   5.8  cpu   1.9  factor 1.00
  at    147.1  took   5.8  cpu   2.0  factor 1.01
  at    173.1  took   6.0  cpu   1.9  factor 1.00
  at    199.3  took   4.4  cpu   2.0  factor 1.01
  at    223.7  took   5.7  cpu   2.1  factor 1.07
  at    249.4  took   7.4  cpu   1.9  factor 1.00
  at    276.8  took   9.4  cpu   2.0  factor 1.00
  at    306.2  took   4.6  cpu   1.9  factor 1.00
  at    330.8  took   7.4  cpu   2.0  factor 1.00
  at    358.2  took   5.0  cpu   2.0  factor 1.01
  at    383.2  took   5.7  cpu   1.9  factor 1.00
  at    408.9  took   6.9  cpu   2.0  factor 1.01
  at    435.8  took   7.4  cpu   2.1  factor 1.06
  at    463.2  took   7.2  cpu   1.9  factor 1.00
  at    490.4  took   7.7  cpu   2.0  factor 1.03
  at    518.2  took   4.9  cpu   2.0  factor 1.03
  at    543.3  took   7.1  cpu   1.9  factor 1.00
  at    570.4  took  10.6  cpu   1.9  factor 1.00
  at    601.1  took   4.8  cpu   2.0  factor 1.00
total                                        FAILED, over budget    610.3    600.0
```

Final explicit `make t0` before this handoff commit: **passed, 7.9/60s**,
all steps ok (documentation-only affected selection: no fixture/golden
or smoke result affected). The commit also runs the normal hook. Full
tables, cancelled/unreached lists and diagnostics are in
`docs/notes/lift-m4-calls.md`.

## Set change (M5-F4 reviewer step, 2026-10-09): the plant "a flow reason on a class that is not open" takes a lifted method

On branch `M5-F4` (the goldens of M4's open coverage asks) `review/M4-T2a` failed one power check and nothing else: `tools/goldens4.py`'s
plant "a flow reason on a class that is not open" took the first REJECTED manifest entry of a document with an owned record, which is
now `assembler/java/spec/FieldSameNameTypes`'s `passTwo(Lspec/FsTwo;)I`. The lifter refuses that method (its parameter's class cannot be
written, `docs/ir-spec.md` 2.6), and section 1 of the judge reads the reasons of lifted methods only, so the planted reason was seen by
the prototype's comparison (section 2) and not by the class-flow rule the plant is for: `FAIL plant ...: not reported`. The golden is
right (`review/M5-F4`'s second reading gives its refusal byte for byte); the plant's choice was too wide. The selector now also asks that
the method have a body in the IR golden (a method the checker rejected, not the lifter), and the plant now lands on
`assembler/review/M4-T16c/LeafRecordSuper`'s `useR(Lreview/R;)I`, reported as "no class flow". Alone on the branch: all ok (80 checks),
16.0 CPU s. No other check, file or `reads` entry of the set changed.

Item 3.2 of decision "M5-F4, review round 1: F1 and F2" (same day): `README.md`'s property 2 (L34) said "a class that the selection
reads cannot be written"; it now says what the text says since that decision (a class whose selection is computed, or any superclass or
superinterface of one, cannot be written). Only the README: the scenarios D14 to D16 have the class that cannot be written as the
candidate itself, which both texts refuse.
