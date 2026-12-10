# M5-mutdeep-f3: preserve conformance rows while indexing array pools

Base: `4522a122` (main when this worktree started), claim `84673c5d`.
Implements `plan/M5-tasks.md`, Follow-ups, M5-mutdeep-f3, and
`docs/conformance-format.md` section 7. No cases, verdicts, counts, seeds,
limits or comparison rules change.

## Baseline and equality contract

The 124 real `conformance/cases/*.case` files are the test inputs. The
module's existing `/cases/all` test resources differ from those files;
they are not a substitute for this regression. The real directory is
declared as a Gradle test input with relative path sensitivity.

`RowsSnapshot` records, in case-name order, smoke, quick and deep with
`Rows.DEFAULT_SEED`. Each committed TSV line contains the profile, case
name, contributed counts, and three `Hashes.lines` SHA-256 values:

- ordered raw row indexes (`Arrays.toString`);
- ordered pools (one `ValueCodec.encodeInput` line per axis, including
  empty scalar pools);
- ordered harness inputs (`Harness.inputLine`), exactly the bytes hashed
  for conformance keys.

The snapshot test only compares with the committed TSV. Capturing the
baseline is an explicit standalone Java command before changing `Rows`;
the test never updates its expectations. It is gate-tagged because it
generates all deep rows, rather than adding that work to T0.

Baseline capture completed successfully before any production change:
372 lines, 2,676.886 s wall, 1,800.636 s user and 8.486 s system CPU.
The TSV's SHA-256 is
`5ad0c8314ba2f5138bf7faf9da61c94b78c8a54135c32745a4ce9bbf0b812c04`.
The subsequent requested module test regenerates those hashes from the
unchanged compiled modules and compares them with this fixed file.

The initial `:frontend:conformance:test` finished with exit 1 after
4,734.634 s wall. The new gate regression passed (1 test, zero
failures/errors/skips, 4,408.834 s); all gate-tagged tests passed. The
ordinary task had 93 tests, one failure: the existing
`HarnessTest.everyOperationPassesOnTheSmokeRowsAndTheSecondRunIsMemoized`
reported a JVM timeout on `lcmp`, row 30, arguments `-1, -2`; the model
returned `1`. This is an actual failed comparison, retained as such,
with production code unchanged. Host load rose above 70 during the
regression and was about 25 at the ordinary task's end. No timeout,
comparison, fixture or verdict is changed to accommodate it.
`Harness.runOne` does not store a result with any JVM/model timeout,
crash or error; `compute` likewise stores JVM ground truth only without
timeouts or crashes. A retry recomputes the failed comparison under
the same limits rather than accepting a failed cached result.

The exact module command was repeated with production code still
unchanged after the before measurement: exit 0, 164.870 s wall, all
93 ordinary tests passing with zero failures/errors/skips. Gradle
reused the successful gate tests, including all 372 row fingerprints,
under unchanged inputs. The initial timeout remains recorded above
and in `docs/runs/M5.md`; no rule or expected result was adjusted.

The snapshot T0 attempt hit only the busy-host wall limit: 180.5 s at
180 s, C=59.9 s, factor 1.00, judged CPU 59.9 s against a 120 s share;
host load 22.20. All earlier steps were ok. The affected smoke diff
selected 11,509 methods in 1,189 units and was active until its remaining
61.5 s ended (25.6 s CPU). No test error, mismatch or over-cap set was
reported. T0 still must pass: wait for low one-minute load, then retry
without changing the staged tests, selector, limits or comparisons.

`Datum.Arr` copies its element list and uses record equality and hashing;
nested arrays and `Datum.Null` compare structurally. An index can therefore
use the same equality as `List.indexOf`. A pool's first occurrence must
win, and its list remains the source of position and iteration order.
`indexPools` seeds one `HashMap<Datum, Integer>` beside each pool with
`putIfAbsent`, preserving the first occurrence of any duplicate. `Rows.of`
creates these indexes once and passes them through every random chunk.
A drawn value either reuses its first position or is appended to both
the list and index. The map is never iterated; the list still owns order.
This preserves each draw inductively, including the unused suffix of
the final chunk that already adds arrays in the original code. The
existing four-argument `random` entry point builds its indexes once for
that call; `Rows.of` uses the private overload to reuse them across chunks.

The after-change regression passes all 372 fixed fingerprints (JUnit
1/1, zero failures/errors/skips, 232.182 s). All three gate tests pass,
including the two JDK compilation tests. The ordinary suite's initial
after run is red: 93 tests, one existing smoke-test JVM timeout,
`lshl(-2,64)`, row 37; the model returns `-2`. This is retained as a
failed comparison, with the same limits and expectations. Retry the
exact module command when the host is quieter; the gate tests remain
cached under the unchanged input/code hashes.

The first indexed quick CLI run is also red: 110/125 pass, five failed
comparisons containing a timeout and ten compiled-JVM errors containing
timeouts (including the compiled `jdk_arraycopy_j` batch). No non-timeout
semantic mismatch was reported. Wall 914.501 s; bash user/system
206.275/27.337 s (the launcher also rebuilt the CLI; existing Gradle
daemon CPU is not part of those figures). Host load started at 19.42,
ended at 20.33 and rose above 40 while it ran. The new installed
conformance jar SHA-256 is
`757dcb096207cfb79f62ddb732c373805ca9d215bcd5df946e354d478b4b4625`.
The code key moved as expected; successful results were computed and
stored under it, while timeout/error results were not. The exact quick
acceptance command still needs to pass on retry. Full failures are
retained in `docs/runs/M5.md`; no cache entries or verdicts are rewritten.

The build convention (`JavaModulePlugin`) excludes `gate` and `deep`
tags from ordinary `test`; normal `test` depends on `gateTest` unless
`-Pachates.t0=true`. `gateTest` includes `gate` and excludes `deep`.
Thus this one all-profile snapshot test runs with the requested module
command and the gate, while T0 checks the ordinary tests.

During the unchanged-code capture, `jcmd Thread.print` showed the main
thread in `Datum.Arr.equals`, `ArrayList.indexOfRange`,
`ArrayList.indexOf`, `Rows.randomGeneral:142`, and `Rows.of:67`.
This confirms the same scan reported in decision "M5-mutdeep" on this
session's actual inputs. The regression's single 512 MB worker uses the
default compiler for this long run; the existing short test JVM's C1
flags and all tier limits remain unchanged.

## Measurements

The before run uses the unchanged installed `conformance-0.1.0.jar`,
SHA-256 `fbae594c70f207f94f3c2e9bba7001d1eefac8004a62cc3fe2f399a5c2c8c3a9`.
`ACHATES_NO_REBUILD=1` uses that installed build without including a
launcher rebuild in the measurement; production source was unchanged.

One fully memoized
`bin/achates conformance --ops all --profile deep --jobs 1` runs before
and after. Each runs alone in the foreground. This container has two quota
cores (`cpu.max = 200000 100000`) on the shared four-core host.
The memory ceiling is 7 GiB and the existing CPU weight is 21; neither
is changed. Other sessions have priority.
Wall, user and system CPU are collected with bash's `time`; `/usr/bin/time`
is absent. The results must all report memoized; filling the changed
keys is preparation, not the after measurement.

| Build | Wall s | User CPU s | System CPU s | Total CPU s | Pass / memoized | Rows |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Original | 8,951.341 | 1,916.966 | 11.228 | 1,928.194 | 125 / 125 | 12,896,947 |
| Indexed | 279.872 | 87.331 | 3.444 | 90.775 | 125 / 125 | 12,896,947 |

The original run exited 0 with no mismatch or timeout. Host one-minute
load was 20.15 at the start and 25.83 at the end; sampled load exceeded
70 while it ran. No model or instruction JVM ran: every operation result,
including value vectors, was read by key. The table's CPU and wall times
are the current command's; its printed JVM/model times belong to the
stored results. The 125 results cover 124 case files and value vectors.
Full output is in `docs/runs/M5.md`.

The new-key deep preparation (one worker, unchanged defaults) is not a
measurement: 123/125 pass, with two timeout failures retained as red.
`jdk_integer_rotl` reports one compiled-JVM timeout; `jdk_integer_rotr`
reports one JVM timeout at row 19,128 (`1431655765, 287224`). No crash
or non-timeout semantic mismatch was reported. Wall 1,667.416 s,
user/system CPU 1,338.986/166.767 s; host load 11.30 at start, 12.07
at end. Retry just those two operations with the same deep profile,
seed, one worker and limits to fill their missing keys before the
single memoized after measurement.

Both missing operations passed on retry in 87.738 s wall, with zero
mismatch/timeout/crash; their results were computed and stored normally.
The single indexed after measurement then exited 0: all 125 results
memoized, 12,896,947 rows, zero mismatch/timeout/crash. Host one-minute
load was 13.89 at start and 17.60 at end. The installed jar still has
SHA-256 `757dcb096207cfb79f62ddb732c373805ca9d215bcd5df946e354d478b4b4625`.
Observed CPU time fell 95.3% (21.2 times less), from 1,928.194 s to
90.775 s. Wall time fell from 8,951.341 s to 279.872 s; the host load
differed, so the CPU comparison is the clearer measure of the change.
Every fingerprint and row count stays unchanged. No old records were
copied or rewritten under new keys, and no model/instruction JVM ran
in either measurement.

## Cache consequences and the first gate after merge

`Harness` hashes the whole conformance jar (`Hashes.code(Harness.class,
ValueCodec.class, ClassWriter.class)`), along with values and ASM code.
It hashes generated input lines before looking up the comparison key.
Both comparison and JVM ground-truth keys contain this harness hash;
the vector comparison does too. Changing `Rows` moves these keys once
even though every row and result is unchanged. The new hashes must not
be substituted into old records or bypassed for the measurements.

`Diff.toolHash` includes `Verdict.class` and thus the same conformance
jar. The first gate on the new jar also recomputes quick differential
comparisons, unless
the builder's accepted runs have already populated the shared store.
Differential JVM ground truth keeps its keys (worker code, method,
classpath, shape, input bytes and limits are unchanged).
The affected selector treats `frontend/conformance/` as both a
conformance-tool and differential-tool change. Review sets that depend
on that module rerun under their changed module keys. The mutation
verdict key includes `frontend/`, so mutation verdicts invalidate too;
the ordinary gate does not run the mutation catalog. Unchanged Lean
runtime/package results retain their keys. No key dependency is removed.

## Required smoke differential preparation

The conformance jar changes `Diff.toolHash`, so the unchanged T0 smoke
step initially needs new comparison records for all 11,509 methods.
Run its exact command alone in the foreground before retrying T0:
`bin/achates diff --method all --affected --profile smoke`.
It exits 0: 11,509/11,509 methods pass in 1,189 units, 574,893 rows,
zero mismatches/errors, zero comparison records memoized. The results
are computed and stored normally; no key is copied or weakened.
Wall 3,509.673 s, user/system CPU 2,464.274/790.396 s. Host one-minute
load falls from 17.23 to 2.08. JVM checks and Lean package builds remain
active throughout. This preparation changes neither T0's selection nor
its limits. Full output and timings are in `docs/runs/M5.md`.

The exact indexed module acceptance retry
`./gradlew :frontend:conformance:test --console=plain` exits 0 in
83.312 s wall (host load 1.76 at start, 2.22 at end). All 93 ordinary
tests pass with zero failures/errors/skips. The successful 3/3 gate
tests, including all 372 fixed snapshot lines, are up-to-date under
the same inputs. Initial timeout failures remain recorded above.

The exact quick acceptance retry
`bin/achates conformance --ops all --profile quick` exits 0: all 125
operations pass, zero failed. Wall 34.704 s, user/system CPU
61.163/6.081 s; host load 1.88 at start, 3.51 at end. The 110 earlier
successes are memoized; the 15 previously timed-out operations are
computed successfully with unchanged profiles, inputs and limits.

Indexed T0 attempt reaches its unchanged wall limit during smoke diff:
wall 180.2/180 s, C 316.6, factor 1.00, judged 316.6/120.0 s,
host load 3.00. All completed steps pass; ordinary tests take 107.8 s
and now have their successful memo record. Smoke diff is active for
60.6 s (116.1 step CPU s) when the tier ends it. The jar hash is still
`757dcb096207cfb79f62ddb732c373805ca9d215bcd5df946e354d478b4b4625`.
Retain the failure and retry at the current lower host load; no tier
limit, input count, cache dependency or resource setting changes.

Indexed T0 retry completes every step, including 11,509 memoized smoke
comparisons, with zero mismatches/errors, but fails only over CPU budget:
wall 95.5 s, C 180.2, factor 1.00, judged 180.2/120.0 s. Smoke diff
alone uses 165.1 CPU s / 85.4 wall s. Host load is 2.44 at completion.
The remaining cost is outside random conformance arrays: this command
reads differential units and keys, all 11,509 records already memoized.
No actual comparison or test fails. T0 must still pass before any commit.

A further unchanged T0 starts at host load 0.99 and completes every
step, all 11,509 smoke results memoized and zero mismatches/errors.
It still fails only over budget: wall 73.5 s, C 132.0, factor 1.00,
judged 132.0/120.0 s; smoke CPU 117.7 s. Host load ends at 3.37.
One read-only `jcmd Thread.print` during this run shows both differential
workers in `Diff.inputs -> Sides.Real.objectInput -> JvmRunner.objectInput
-> Worker.generate/request`, waiting for hook/default object candidates.
`Diff.runMethod` intentionally generates actual object input bytes before
cache lookup because hooks may read worker state/environment. These
calls cannot simply be omitted or memoized by recipe without weakening
the key. This is separate from `Rows.randomGeneral`, which this task
optimizes. T0's mandatory passing hook remains a blocker; no hook bypass,
resource increase, governance edit or reduced selection is used.

The repeated lower-load retry also fails only over CPU budget: wall
90.7 s, C 168.5, factor 1.00, judged 168.5/120.0 s; smoke CPU 153.1 s.
All steps pass, all 11,509 methods memoized, zero mismatches/errors.
Repeated quiet starts do not produce a passing mandatory T0. Stop
retrying unchanged work; a separate object-input generation performance
fix or human-directed follow-up is needed. Run the task's single gate
for concrete acceptance evidence, retaining its actual outcome. The
implementation cannot be committed while the mandatory T0 hook is red.

## Single gate and session stop

The task's single `make gate` exits 2 at the unchanged 1,800-second
wall limit. Table: wall 1,800.2 s, C 3,257.9, factor 1.00, judged
3,257.9/1,200.0 s; host load 2.85 at start and 9.21 at the limit.
Shell wall 1,801.493 s, user/system CPU 2,557.110/539.551 s.
Gradle build, runtime/proof/conformance Lake build, mutation self-test,
promise check, quick conformance, quick differential, evidence and
determinism all complete successfully. The gate's stdout prints their
step results rather than the CLI's individual comparison summaries.

Three review sets exceed their fixed 60-second CPU caps: M3-T3b
72.2 judged CPU s, M3-R2 61.1 s and M2-T3b 65.8 s. Four review steps
end at the remaining tier limit: M5-t0warm, M5-T2d, M4-T16b and
M4-T15b. Goldens, JDK closure, near-miss and six review steps never
start. The queue continues advancing until the limit (M5-t0warm starts
with 53.4 s left); the quick differential completes after creating new
worker processes throughout its run. The gate remains RED: cap failures
exclude both the budget-only and busy-host-limit acceptance exceptions.
It is not rerun. Complete stdout, table and timings are in `docs/runs/M5.md`.

Stop with the index and its pinned regression complete, before the
implementation commit / Done entry. The claim is committed at
`84673c5d`; the implementation and evidence are staged. Required module
acceptance before and after, every quick operation, both single deep
measurements and every pinned fingerprint pass. Mandatory T0 still
exceeds its fixed two-core CPU share even at quiet starts (best recorded
132.0/120.0 s); a passing T0 is required for the commit hook. No hook
bypass, resource/budget/probe change, selection reduction or fixture edit
is used. `STATUS.md` retains the task under Tasks in progress and records
the two blockers under Needs a human. Resumption needs a separate fix
for object-input generation cost without omitting state/environment,
and a decision on the three capped review failures; do not repeat the
single gate or either measurement. No push or merge.

## Continuation under M5-t0cost and M5-t0cost-f1, the reading (2026-10-11)

The operator authorized the amended continuation on four quota cores,
with the host's heavy slot and no merge gate or long run beside steps 6
and 8. `cpu.max` is `400000 100000`; no resource setting is changed by
this session. The earlier failed gate stays red. This continuation's
single gate is separately required by the amendment. Neither deep
measurement is repeated.

The eight staged paths were saved to
`build/m5-mutdeep-f3-staged.patch` before resetting. Its binary bytes
matched the staged diff, its path/count listing matched the index, and
there was no unstaged task change or untracked task file outside build.
After reset to `84673c5d`, `git apply --check --index` passed. Main
`921bac58` was merged through the hook at `e24b6271`; the required
foreground Gradle preparation passed, and T0 passed with every one of
14,122 smoke results memoized (105.3/240.0 judged CPU s, 41.5 s wall).
`3c9efb5b` removed progress lines restored by the union merge, through a
passing T0 (10.4/240.0 CPU s, 9.0 s wall). The saved work was reapplied
with `--index --3way`; the historical run records and main's records
were both retained. The patch was then deleted. Reapplication also
restored three historical progress lines; they were removed again
before committing the work.

Step 6a adds the SHA-256 of each case file's original bytes, read with
`git show 4522a122:conformance/cases/<name>`, beside every pinned line.
The six original columns have SHA-256
`5ad0c8314ba2f5138bf7faf9da61c94b78c8a54135c32745a4ce9bbf0b812c04`,
exactly as originally captured. The seven-column resource has SHA-256
`becc9a8fa83e1ef3d6784bc454f41acb9afd7ae1033ec184d81bbbdd8c3ac2f7`.
No fingerprint was recorded again. The snapshot selects the recorded
lines whose case file still has its original bytes, prints names outside
that scope (new, changed or gone), and fails if the selection is empty.
The worker generates only that selection in recorded order, then every
line is compared with its original fingerprint. Small selection tests
exercise unchanged bytes, multiple profiles, changed/new/gone files,
and the empty-selection failure using temporary files.

On the merged tree, the first gate after merge still moves conformance
comparison and JVM ground-truth keys once because Rows changes the
conformance jar. The differential tool hash includes that jar through
Verdict; its smoke and quick comparisons move, but its JVM ground-truth
keys retain their dependencies. Step 6 prepares the complete affected
smoke selection (now 14,122 methods in 1,310 units). The gate computes
quick comparisons and any missing conformance results normally; old
records are never rewritten under new keys. Module/review keys that
include the changed jar invalidate; mutation verdicts include frontend
and invalidate too. The unchanged Lean runtime retains its keys. F1's
record-only merge introduces no code or key move: its performance
change was closed unmerged. F2's bounded review walks are on main.

Merged acceptance: the exact module command exits 0, 117.416 s wall;
95 ordinary tests and three gate tests pass, zero failures/errors/skips.
The snapshot's 372 preserved lines pass (68.338 s for its test). The
ordinary suite includes both new selection tests. The exact quick
conformance command exits 0, all 125 operations pass, 5.636 s wall,
8.720 user plus 0.526 system CPU s; every result is memoized. Complete
output and timing lines are in `docs/runs/M5.md`. The module command's
bash user/system timing excludes its Gradle daemon; it is not presented
as whole-build CPU.

Step 6 exits 0: 14,122/14,122 methods in 1,310 units pass, 676,380
rows, zero mismatches/errors; 8,744 comparisons were memoized and the
other 5,378 computed normally. Wall 294.880 s, user/system CPU
731.252/147.430 s (878.682 total process CPU s). This one foreground
preparation had no merge gate or long run beside it. No result key,
object-input generation, comparison, profile, seed or limit is weakened.

The first implementation hook completes every T0 step successfully but
is over its CPU share by 1.0 s: 241.0/240.0 judged CPU s, f 1.00,
116.0 s wall of the fixed 180 s limit. It commits nothing. The ordinary
Gradle tests completed and now have their normal memo entry; the smoke
step reads every comparison successfully. This budget-only T0 is
retained; T0 must pass, so retry the whole staged work through the hook
without changing any test, key, selection, limit or resource setting.

The unchanged implementation hook retry passes: 47.1 s wall,
104.1/240.0 judged CPU s, f 1.00; every step ok, all 14,122 smoke
comparisons memoized, zero mismatches/errors. Implementation committed
at `7f56c1e8` with `Role: builder`.

Step 8 is one foreground `make gate` on that commit, no merge gate or
other long run beside it. **PASS, exit 0:** every step ok, all 81 review
rows ok, no cap failure, no wall-limit cancellation. Its final line is
`total ok wall=698.3 budget=600 limit=1800.0 C=2096.2 f=1.00 judged=2096.2 Q=4/1 S=2400.0 (wall over the budget)`.
The gate is within its CPU share despite wall time exceeding the budget.
The former cap failures now pass: M3-T3b 37.9, M3-R2 21.4 and M2-T3b
42.7 judged CPU s, each against 60 s; M3-T4a passes at 46.9 s.
Start host load was 8.16; the reading after collecting its completed
output was 4.55. Shell timings: 699.417 s wall, 1427.539 user plus
461.496 system CPU s; the tier's own reported C includes all container
work and is authoritative. The complete table, output and readings are
in `docs/runs/M5.md`. This successful continuation does not alter the
historical failed gate. No gate rerun or deep measurement repeat.

Step 9 moves the task to Done, citing the merged acceptance, the
case-byte-scoped snapshots, the two original measurements and this gate.
The first-gate cache consequences above describe the merged tree;
every changed key was filled by normal computation or read normally,
never copied across keys. Only the untrusted conformance module and
records differ from main, so the conditional trusted-path review
request is not needed. No push or merge to main is performed.
