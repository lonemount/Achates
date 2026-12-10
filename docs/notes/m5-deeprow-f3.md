# M5-deeprow-f3 — fixture length bounds

Builder, 2026-10-10, branch `M5-deeprow-f3`, base `bd1cd6a0`.
Decision: `M5-deeprow`, item 6; task: `plan/M5-tasks.md`, Follow-ups.
M5-deeprow-f1 is merged (`7880c1b4`). No fixture, trusted component,
comparison, cap, timeout, profile, memory limit or budget changes here.

## Gap on the baseline

The new fast CLI test `DiffUnitsBoundsTest.fixtureLengthBoundReachesGeneratedRows`
builds a temporary fixture, resolves its real header, extracts its model, and
asks the resulting Unit for generated inputs. With `len(a) in 1..3`, the baseline
produces `{0,1,2,3,5,8,17}` rather than `{1,2,3}`. The test fails at the final
length assertion, after all fixture construction and extraction checks pass.

Command (foreground):

```
./gradlew :frontend:cli:test --tests achates.cli.DiffUnitsBoundsTest.fixtureLengthBoundReachesGeneratedRows :frontend:cli:installDist --console=plain
```

Exit 1, Gradle wall 2m36s. The CLI gate tests pass; the sole selected fast test
fails as above. This is an intentional failing regression, prior to the fix.
`bin/achates fixtures build --out build/fixtures` subsequently passes:
1,774 built, 291 waiting parts, zero errors (1,712 compile memo hits).

## APIs and contract inspected

- `docs/fixture-format.md` 9.2: `len(p)` constrains innermost array lengths,
  including arrays nested more than once. Pins stay outside generated bounds.
- `DiffUnits.fixtureUnit` resolves every active ACCEPT part; the existing
  `addRanges` merges scalar/element ranges by hull or none. It deliberately
  omits `len`. `shapes` previously always supplied `ArrayOptions.NONE`.
- `DiffInputs.ArrayOptions.lengths` is indexed by input parameter, and admits
  null entries for unbounded parameters. A receiver is input position 0 for
  instance methods; constructors' inputs omit their new receiver.
- `ArrayInputs` already confines every innermost length to its range, retaining
  default lengths inside it and adding lo, lo+1, hi-1 and hi. Outer lengths stay
  at their established choices. No generator change is needed.
- `Diff.runMethod` already hashes `arrays.lengths` separately from element and
  scalar ranges, plus pins, profile and seed. Passing different length options
  invalidates the corresponding differential results. Unbounded shapes keep
  `ArrayOptions.NONE`, including when an unbounded part cancels another part's
  bound, preserving the prior key recipe for those methods. No cache version
  bump or unrelated key invalidation is needed.

## Before and after measurements

The six marked files with `len` bounds name 13 distinct methods, with Java and
Kotlin twins for the seven recursion methods: 20 source/method selections,
33 compiler/method combinations at each profile. Unmarked f1 probe templates
are not active fixtures and are excluded.

The exact foreground commands and per-command shell wall/user/system seconds
are in `m5-deeprow-f3/before.log` and `m5-deeprow-f3/after.log`.
`m5-deeprow-f3/measure.sh` reproduces them from the worktree root, one selected
method at a time, with `--generated 0` and the same seed 20260930 at quick and
deep. Java selections report javac and ECJ independently; Kotlin reports
kotlinc. Every command retains the ordinary differential memoization.

An initial invocation could not find `/usr/bin/time` (exit 127 before any
Achates command ran). The measurement script now uses Bash's built-in `time`.

## Implementation and module verification

`fixtureUnit` gathers a second bound map for lengths from every selected part.
`addRanges` merges the scalar/element and length targets independently using the
same hull-or-none rule. `shapes` puts effective length ranges in `ArrayOptions`,
while retaining the previous empty options for unbounded methods. The existing
three-argument helpers retain their default behaviour for generated programs
and callers that supply no length map. The comments and `docs/testing.md` now
state the length behaviour explicitly.

Fast tests cover the full fixture-to-unit path at smoke, quick and deep, pins
outside a length bound, all innermost arrays of a three-dimensional parameter,
element bounds beside lengths, another unbounded array, endpoints and their
neighbours, hull or none in either part order, named and numbered parameters,
instance receiver offsets and constructors. Shape checks also hold writes and
runner metadata unchanged and verify that cancelled bounds use the old empty
array recipe.

The first full post-change module command ran in the foreground:

```
./gradlew :frontend:cli:test :frontend:diff:test :frontend:cli:installDist --console=plain
```

Gradle wall 12m50s, exit 1. CLI gate tests and differential tests pass; 268 of
269 fast CLI tests pass. The sole failure was the new test's setup: it put a
static and an instance entry of the same method ID in one metadata map, despite
their different input arities. The corrected test clears the maps before the
independent instance case. Both integration tests and the existing element
regressions passed in this run; no product code changed in this correction.
Observed 1-minute host load reached 63.16. The test worker progressed through
JVM runner checks, mutation self-tests, and further Lean builds.

The corrected full fast-suite command is:

```
./gradlew -Pachates.t0=true :frontend:cli:test :frontend:diff:test :frontend:cli:installDist --console=plain
```

`achates.t0` omits the already-passing separate gate-tagged tests; it keeps all
ordinary fast tests and their cache inputs unchanged (JavaModulePlugin).
The task's single subsequent gate runs the gate-tagged checks on the final tree.

Corrected bounds/shape XML: all six tests pass, zero failures/errors/skips.
The corrected full fast run ends after 5m17s with 268/269 passing. Its sole
failure is unchanged `JdkClosureCommandTest.limitedBootLayerStillReadsTheImageWithoutReexecution`:
`renderer did not finish` at its fixed deadline, under observed host load
around 44. The initial full module run passed that same test. The failure is
retained; no deadline or assertion changes. Full validation continues with the
single gate and the required passing T0.

The runs use this container's unchanged CPU quota `200000/100000` (two cores)
and memory maximum `7516192768` (7 GiB). All commands run in the foreground,
sequentially. No full deep tier or input-count increase is used.

## Reviewer-owned deep plant matchers

The f1 review set's normal gate checks consume the real fixture units. Its
`--deep` plants also match source text. After this helper refactor, the exact
`no-unwrap` and `len-as-elem` substitutions in its `run.sh` each match zero times
(confirmed with those literal Perl substitutions against `DiffUnits.java`).
The set explicitly fails when a substitution changes nothing. Consequently,
those two matchers need a reviewer update before the next whole deep run; the
faults and all comparisons should be retained. This is a source-matcher issue,
not a new length-input mismatch. No reviewer file is edited here.

## Measurement results

All 66 observations pass before and all 66 pass after, zero mismatches,
timeouts or errors. Every after result is a fresh memo miss for the newly
bounded recipe. No fixture-owner finding arose at a newly requested length.
Row counts reflect canonical-input deduplication and available curated
candidates; profile random-draw counts and curated caps are unchanged.

| Method | Compiler | Profile | Before rows | After rows | Result |
|---|---|---|---:|---:|---|
| `tricky.RecursionArray#fill([III)V` | javac | quick | 160 | 160 | pass → pass |
| `tricky.RecursionArray#fill([III)V` | ecj | quick | 160 | 160 | pass → pass |
| `tricky.RecursionArray#fill([III)V` | javac | deep | 5060 | 5060 | pass → pass |
| `tricky.RecursionArray#fill([III)V` | ecj | deep | 5060 | 5060 | pass → pass |
| `tricky.RecursionArray#sumFrom([II)I` | javac | quick | 160 | 160 | pass → pass |
| `tricky.RecursionArray#sumFrom([II)I` | ecj | quick | 160 | 160 | pass → pass |
| `tricky.RecursionArray#sumFrom([II)I` | javac | deep | 5060 | 5060 | pass → pass |
| `tricky.RecursionArray#sumFrom([II)I` | ecj | deep | 5060 | 5060 | pass → pass |
| `tricky.RecursionArray#reverse([III)V` | javac | quick | 160 | 160 | pass → pass |
| `tricky.RecursionArray#reverse([III)V` | ecj | quick | 160 | 160 | pass → pass |
| `tricky.RecursionArray#reverse([III)V` | javac | deep | 5060 | 5060 | pass → pass |
| `tricky.RecursionArray#reverse([III)V` | ecj | deep | 5060 | 5060 | pass → pass |
| `tricky.RecursionArray#sumRange([III)I` | javac | quick | 160 | 160 | pass → pass |
| `tricky.RecursionArray#sumRange([III)I` | ecj | quick | 160 | 160 | pass → pass |
| `tricky.RecursionArray#sumRange([III)I` | javac | deep | 5060 | 5060 | pass → pass |
| `tricky.RecursionArray#sumRange([III)I` | ecj | deep | 5060 | 5060 | pass → pass |
| `tricky.RecursionArray#ping([II)V` | javac | quick | 160 | 160 | pass → pass |
| `tricky.RecursionArray#ping([II)V` | ecj | quick | 160 | 160 | pass → pass |
| `tricky.RecursionArray#ping([II)V` | javac | deep | 5060 | 5060 | pass → pass |
| `tricky.RecursionArray#ping([II)V` | ecj | deep | 5060 | 5060 | pass → pass |
| `tricky.RecursionArray#pong([II)V` | javac | quick | 160 | 160 | pass → pass |
| `tricky.RecursionArray#pong([II)V` | ecj | quick | 160 | 160 | pass → pass |
| `tricky.RecursionArray#pong([II)V` | javac | deep | 5060 | 5060 | pass → pass |
| `tricky.RecursionArray#pong([II)V` | ecj | deep | 5060 | 5060 | pass → pass |
| `tricky.RecursionArray#copyRec([I[II)V` | javac | quick | 160 | 160 | pass → pass |
| `tricky.RecursionArray#copyRec([I[II)V` | ecj | quick | 160 | 160 | pass → pass |
| `tricky.RecursionArray#copyRec([I[II)V` | javac | deep | 5060 | 5060 | pass → pass |
| `tricky.RecursionArray#copyRec([I[II)V` | ecj | deep | 5060 | 5060 | pass → pass |
| `tricky.RecursionArrayKt#fill([III)V` | kotlinc | quick | 160 | 160 | pass → pass |
| `tricky.RecursionArrayKt#fill([III)V` | kotlinc | deep | 5060 | 5060 | pass → pass |
| `tricky.RecursionArrayKt#sumFrom([II)I` | kotlinc | quick | 160 | 160 | pass → pass |
| `tricky.RecursionArrayKt#sumFrom([II)I` | kotlinc | deep | 5060 | 5060 | pass → pass |
| `tricky.RecursionArrayKt#reverse([III)V` | kotlinc | quick | 160 | 160 | pass → pass |
| `tricky.RecursionArrayKt#reverse([III)V` | kotlinc | deep | 5060 | 5060 | pass → pass |
| `tricky.RecursionArrayKt#sumRange([III)I` | kotlinc | quick | 160 | 160 | pass → pass |
| `tricky.RecursionArrayKt#sumRange([III)I` | kotlinc | deep | 5060 | 5060 | pass → pass |
| `tricky.RecursionArrayKt#ping([II)V` | kotlinc | quick | 160 | 160 | pass → pass |
| `tricky.RecursionArrayKt#ping([II)V` | kotlinc | deep | 5060 | 5060 | pass → pass |
| `tricky.RecursionArrayKt#pong([II)V` | kotlinc | quick | 160 | 160 | pass → pass |
| `tricky.RecursionArrayKt#pong([II)V` | kotlinc | deep | 5060 | 5060 | pass → pass |
| `tricky.RecursionArrayKt#copyRec([I[II)V` | kotlinc | quick | 160 | 160 | pass → pass |
| `tricky.RecursionArrayKt#copyRec([I[II)V` | kotlinc | deep | 5060 | 5060 | pass → pass |
| `review.Casts#rows([[I)I` | javac | quick | 110 | 110 | pass → pass |
| `review.Casts#rows([[I)I` | ecj | quick | 110 | 110 | pass → pass |
| `review.Casts#rows([[I)I` | javac | deep | 5010 | 4982 | pass → pass |
| `review.Casts#rows([[I)I` | ecj | deep | 5010 | 4982 | pass → pass |
| `review.Paths#moveThenWrite([[I)V` | javac | quick | 110 | 110 | pass → pass |
| `review.Paths#moveThenWrite([[I)V` | ecj | quick | 110 | 110 | pass → pass |
| `review.Paths#moveThenWrite([[I)V` | javac | deep | 5010 | 5010 | pass → pass |
| `review.Paths#moveThenWrite([[I)V` | ecj | deep | 5010 | 5010 | pass → pass |
| `review.Calls#fillRec([II)V` | javac | quick | 160 | 160 | pass → pass |
| `review.Calls#fillRec([II)V` | ecj | quick | 160 | 160 | pass → pass |
| `review.Calls#fillRec([II)V` | javac | deep | 5060 | 5060 | pass → pass |
| `review.Calls#fillRec([II)V` | ecj | deep | 5060 | 5060 | pass → pass |
| `review.WriteBackIndex#viaIndexLocal([[II)V` | javac | quick | 160 | 160 | pass → pass |
| `review.WriteBackIndex#viaIndexLocal([[II)V` | ecj | quick | 160 | 160 | pass → pass |
| `review.WriteBackIndex#viaIndexLocal([[II)V` | javac | deep | 5060 | 5060 | pass → pass |
| `review.WriteBackIndex#viaIndexLocal([[II)V` | ecj | deep | 5060 | 5060 | pass → pass |
| `review.WriteBackIndex#moveThenCall([[II)V` | javac | quick | 160 | 160 | pass → pass |
| `review.WriteBackIndex#moveThenCall([[II)V` | ecj | quick | 160 | 160 | pass → pass |
| `review.WriteBackIndex#moveThenCall([[II)V` | javac | deep | 5060 | 5060 | pass → pass |
| `review.WriteBackIndex#moveThenCall([[II)V` | ecj | deep | 5060 | 5060 | pass → pass |
| `review.WriteBackIndex#twoLevels([[[III)V` | javac | quick | 160 | 160 | pass → pass |
| `review.WriteBackIndex#twoLevels([[[III)V` | ecj | quick | 160 | 160 | pass → pass |
| `review.WriteBackIndex#twoLevels([[[III)V` | javac | deep | 5060 | 5060 | pass → pass |
| `review.WriteBackIndex#twoLevels([[[III)V` | ecj | deep | 5060 | 5060 | pass → pass |

Before: 171,860 rows, 33 memoized observations, total command wall 171.932s
and summed process CPU 176.971s. After: 171,804 rows, zero memoized
observations, total command wall 308.331s and summed process CPU 155.117s.
These are command/process timings, not probe-normalized tier CPU figures.
Only `review.Casts#rows([[I)I` changes row count: deep 5,010 → 4,982 under
both javac and ECJ. It remains a pass. Length filtering changes the candidates
and duplicate draws; the generator's three-times-wanted draw cap stays intact.
The other 64 observations retain their row counts.

## Single gate result

The sole foreground `make gate` fails (make exit 2), W 1,657.3 s, limit 1,800 s,
judged CPU 367.5/1,200.0 s, f 1.00, two quota cores. The unchanged emitter's
`ConstantsRunTest` hits its 300 s Lake-build deadline while progressing. Its
fresh XML excerpt is `m5-deeprow-f3/emitter-timeout.txt`; host/progress readings
are `m5-deeprow-f3/gate-load.log`; the exact final table is in `docs/runs/M5.md`.
CLI gate tests pass 13/13, but the overall Gradle build fails. No review row
ran and no full differential/evidence/conformance pass is claimed. This is an
actual test failure, so it does not count as the gate's budget/limit exception.
Not rerun, as requested. The task remains in progress for the operator's
follow-up; the implementation and its targeted measurements are complete.

## Ordinary-test warming and first T0

After the gate, the unchanged full ordinary suite was run in the foreground:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`.
The first attempt exits 1 after 10m34s, solely on the existing JDK renderer's
15 s deadline. The identical retry exits 1 after 1,027.283 s wall
(client user 1.981 s, system 0.311 s), with 267/269 CLI tests passing.
`JdkClosureCommandTest.limitedBootLayerStillReadsTheImageWithoutReexecution`
again exceeds 15 s; `JvmRunCommandTest` also receives a timeout instead of
its expected array result. Bounds/shape tests remain 6/6 passing. Host load
reaches the 70s during this retry. Raw output is retained in `warm.log` and
`warm-retry.log` in the accompanying directory. No test or deadline changes.

The first foreground `make t0` exits 2 at its wall limit: wall 180.9/180 s,
judged CPU 13.4/120.0 s, factor 1.13, host load 42.14. Lake succeeds; Gradle
ordinary tests are terminated at the tier limit without a reported assertion
failure. Exact output/table: `m5-deeprow-f3/t0-limit.log`. This busy-host
limit failure permits a retry after the one-minute host load is low, but
cannot authorize a commit. Waiting for low load before retrying.

The next identical full ordinary-suite run passes, exit 0, wall 207.458 s
(client user 1.423 s, system 0.142 s). All 269 CLI tests pass, including
bounds/shape 6/6, JDK closure 2/2 and JVM-run 5/5; the full Gradle ordinary
suite and CLI install succeed. No tests are filtered or hidden. Output:
`m5-deeprow-f3/warm-third.log`. Host load falls to 23.06 at completion.

With the passing ordinary results cached, foreground T0 retry passes:
wall 41.3/60 s, judged CPU 14.2/120.0 s, factor 1.00, unchanged two-core
quota. Load 22.79 near start, 21.41 after completion. Gradle ordinary tests,
CLI install, fixture lint/build/list, affected goldens, Lake and affected
smoke checks all pass. No fixture is affected by the extraction key; the
length-sensitive differential methods have already been measured explicitly
at quick/deep above. Exact table: `m5-deeprow-f3/t0-pass.log` and
`docs/runs/M5.md`. The task still awaits operator follow-up on the failing
single gate; T0 permits committing the completed implementation and records.

## Continuation after the reviewer's refresh (2026-10-11)

The operator supplied four priority quota cores (`cpu.max=400000 100000`,
`cpu.weight=174`) and authorized one new foreground gate, without waiting
for the host's load reading. Main `e870a9fc` merged cleanly at `c1e0ff4d`;
no source conflict was resolved. This includes M5-T10b's trusted repair,
M5-t0cost-f1's closing record, M5-cpubudget-f2's decision, and the two key
movers M5-mutdeep-f3 and M5-deeprow-f2. Rule 5's separate STATUS cleanup
is `a70437bf`: main's removed task progress, blockers and answered findings
are not restored. Only this task's progress and the reviewer's refreshed
matchers remained pending its Done line.

The reviewer's refresh `49258a59` is present. Its unchanged faults and
comparisons passed alone with `--deep` (12/12 plants); the ordinary gate
portion passes in this continuation at 16.3 judged CPU s. The six bounds
and shape fast tests pass on the merged tree. No trusted source, fixture,
golden, comparison, cap, input count, memory limit, budget or probe setting
was edited by this continuation. The diff against main still has no path
that triggers a new review request or affected deep. The earlier per-method
quick/deep measurements stand and were not repeated.

Sequential foreground commands and outcomes:

1. Rule 5: `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`
   passes, 91.486 s wall.
2. `make t0` reaches its 180 s wall limit while the smoke differential is
   still building new models: W 180.5 s, C/f 517.8/240.0 s, f 1.00, host
   load 29.44. Every completed step passes. It cannot authorize a commit.
3. The single authorized `make gate` **passes, exit 0**: W 801.2/1800 s,
   C/f 2147.3/2400.0 s, f 1.00. All 104 check rows and all 81 review rows
   pass (63 fresh, 18 memoized); no cap failure, cancellation, unstarted
   step or wall-limit termination. Wall time over 600 s does not exceed
   the CPU share (PLAN 10.3 item 8). Never rerun this gate.
4. The unchanged T0 retry reaches its limit during more fresh smoke
   builds: W 180.1 s, C/f 534.2/240.0 s, f 1.00, host load 10.26. Every
   completed step passes. This failure also cannot authorize a commit.
5. To complete the required smoke results before the hook, run the exact
   smoke command of the T0 step in the foreground:
   `bin/achates diff --method all --affected --profile smoke`.
   It passes all 14,122 methods, 676,380 rows, zero mismatches/timeouts/
   crashes/errors; 3,349 memoized results. W 723.398 s, process CPU
   2208.094 s (1687.374 user + 520.720 system), without a probe adjustment.
   A preceding invocation omitted the required `--method all` and exited
   2 with usage output before any check ran; it is not a validation result.
6. Unchanged `make t0` now **passes**: W 47.8 s, C/f 110.5/240.0 s,
   f 1.00; all 14,122 smoke results memoized. Merge hook T0 also passes:
   W 48.8 s, C/f 108.9/240.0 s. STATUS cleanup hook passes: W 11.4 s,
   C/f 11.3/240.0 s. Hooks remain enabled.

The gate's quick differential passes 14,122/14,122 methods, 2,788,065 rows,
zero mismatches/errors, 14,089 memoized. Evidence passes 12,168/12,168 and
all 1,869 stored results equal. Quick conformance passes 125/125 operations
with zero timeouts, crashes or unattempted rows. Golden IR/manifests
1,869/1,869 and Lean modules 9,657/9,657 equal; determinism holds for every
fixture. The previous emitter timeout does not recur (Gradle gate build
passes in 126.0 s).

Host load was not quiet throughout: early observed 26.69, observed peak
65.60, 11.06 after the gate. Progress samples are retained in
`m5-deeprow-f3/continuation-gate-progress.log`. The gate's official table,
probe readings, initial T0 limits, smoke summary and passing T0 tables
are in `docs/runs/M5.md`, "M5-deeprow-f3 — completion on main e870a9fc".
The gate counts normally, so the task can be Done. Operator `ops/finish`
still owns the merge to main; no push.
