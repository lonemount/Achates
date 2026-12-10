# M5-deeprow-f2: rows a batch never ran

## Main reproduction (2026-10-10)

Base: `1e1ac40c` (main's code). Before any implementation change,
`BatchProcessTest.fourSeparatedFailuresStopMainAtTheFourthFailure` passed:
`./gradlew :frontend:conformance:test --tests achates.conformance.BatchProcessTest.fourSeparatedFailuresStopMainAtTheFourthFailure --console=plain`
exited 0 in 35 s. The stand-in reads twenty rows and fails at rows 2, 5,
9 and 14, first with `exit 3`, then with a hanging call. Each run reports
ten failures: rows 2, 5, 9 and 14–20 all carry the crash or timeout line.
Successful intervening rows do not reset the counter. Rows 15–20 never run.
The fourth failure is row 14; three earlier failures plus seven rows at
and after the stop account for the ten reported failures.

The code uses `failures > MAX_FAILURES`, with `MAX_FAILURES = 3`.
`achates run` passes `Integer.MAX_VALUE`; that remains unchanged.

## Initial T0

The claim's first T0 hit its fixed wall limit during cold Gradle tests:
181.3/180 s wall, C/f 120.0/120.0 CPU s, f 1.00, Q 200000/100000,
host load 16.35 at the limit. Checkout hash passed (2.7 s); Lean passed
(21.3 s, 10.6 CPU s); Gradle was ended at 105.7 s (80.7 CPU s).
This busy-host attempt is retained; T0 must pass before the claim commits.

The next T0 passed: 92.5 s wall, judged CPU 69.7/120.0 s, f 1.00.
The claim hook passed in 18.2 s wall, judged CPU 11.0/120.0 s, f 1.03.
Claim commit: `8706c5df`.

## N1–N4

`BatchProcess.Result` records the unattempted suffix (`notRun`) and the
failures at the cap's stop (`stoppedAfterFailures`). The fourth failing
row retains its outcome; later entries are the plain report marker
`not run`. This is not an encoded outcome. `Verdict.of` is unchanged:
the marker is unreadable and therefore a mismatch, even on both sides.
No new `Outcome.FailCode` or comparison case was added.

`Sides.Real` carries that accounting into each differential result.
Conformance carries it on both sides, including the original error paths
where a JVM crash prevents the model from starting, or a dead model
answers no row. A side never started is shown as not run too, with zero
failures at a cap stop. The existing FAIL/ERROR distinctions remain.
Per-method, grouped-unit, per-operation, mismatch, evidence and total
reports retain those counts apart from actual timeouts and crashes.
The table's legacy `timeouts` column sums actual timeouts and crashes;
the detailed totals separate them. `stop fail` sums only the failures
that stopped batches, not all failure outcomes in the run.

The serialized comparison records have version 2 and round-trip these
counts, including when marked cached. Results with unattempted rows are
never memoized. The failure cap, per-call/startup timeouts, generated
counts, outcome format, and uncapped `achates run` are unchanged.

## Memo keys and first-gate cost

`Diff.toolHash` hashes the whole code locations of `Diff`, `Verdict`,
the value codec, JVM runner, heap monitor and input generator.
Changing differential or conformance code therefore changes every
differential comparison key, since `Verdict` shares the conformance jar.
The separate differential JVM ground-truth keys use
`HeapMonitor.codeHash` (the JVM runner/monitor, codec and verify code),
which does not read the differential or conformance code: those entries
remain reusable. All model comparisons execute once on the changed tree.
Object-input hooks still run before comparison lookup: `Diff.run` hashes
their actual input lines because the hooks can read worker state and the
environment. A memoized comparison can therefore still start JVM workers
to build its inputs. That existing behavior is unchanged; cache reuse
does not eliminate this part of an affected smoke run.

`Harness.harnessCode` hashes the whole code location of `Harness`, the
codec and ASM. `BatchProcess` and `OpResult` share that location, so both
conformance comparison keys and its `ground-truth/1` keys move. Every
operation reruns both sides once, including both JVM modes for JDK rows.
Runtime sources and generated package contents stay unchanged. Lake builds
incrementally from those contents; `LeanBuild.prepare` runs only when a
comparison needs execution. Existing generated builds remain reusable,
but cold packages in a new worktree still need their first native build.
The first gate after this merge therefore recomputes the full quick
differential's model side and all quick conformance, while reusing
unchanged differential JVM outputs and available generated builds. Whole-tree gate
step keys also move; declared-module review sets reuse a result only
where their declared inputs are unchanged. No stale comparison result
can satisfy the new record reader.

The foreground gate table and measured timings are recorded in
`docs/runs/M5.md`; no second gate was run. It failed in an unchanged
trusted emitter gate test's fixed 300 s Lake build timeout, before the
queued quick comparison and review results were collected. The first
full quick recomputation's cost therefore remains unmeasured. Task and
trusted builder/operator handoff are recorded in `STATUS.md`; it is not
listed as Done this milestone.

The foreground smoke preparation confirms the comparison-key movement:
all 11,509 methods recomputed (zero memoized comparisons), with all
574,893 rows passing. The cold worktree built 750 fixture executables.
That preparation took 4,838.58 s wall, 1,986.68 s user and 745.01 s
system CPU under sampled host load approximately 5–49. This is preparation
outside the tiers, recorded separately from T0 and the single gate.
The successful implementation T0 reused all 11,509 comparison results;
its affected smoke step still took 75.4 s wall and 91.2 s CPU with the
input hooks. The tier passed at 106.5/120.0 judged CPU s (93.8 s wall).
The commit hook also passed, 104.6/120.0 judged CPU s (104.3 s wall).

## First implementation acceptance

The full acceptance command exited 1 in 18m39s. Conformance and
differential passed, including `BatchProcessTest` 14/14, `HarnessTest`
14/14, `DiffTest` 26/26 and CLI `ConformanceCommandTest` 9/9; none of
those suites has a skip or error. CLI gate tests passed. CLI's remaining
265 tests had two failures: unchanged
`JdkClosureCommandTest.limitedBootLayerStillReadsTheImageWithoutReexecution`
exceeded its fixed 15 s renderer wait, and unchanged
`JvmRunCommandTest.writesNamesTheParametersWhoseArraysComeBackInPost`
received a JVM timeout instead of `ok:2, post:[["6"]]`. The host's sampled
1-minute load was 47.86–54.39 when these failures appeared. They are
retained as failures, with no timeout or assertion change. Final-source
acceptance remains required: while this first run was progressing, the
conformance error-path accounting was refined to keep the existing
JVM-crash stop before the model starts, and the twenty-row conformance
accounting test gained the timeout variant on both sides.

The second acceptance exited 1 in 12m31s: two original conformance
assertions encountered JVM timeouts at sampled load 51.22 (compiled
`jdk_arraycopy_j`, and the JVM value 3 for `iadd(1,2)`). All fifteen batch
tests and the differential engine passed; full details remain in
`docs/runs/M5.md`.

The third full acceptance passes on final source in 8m11s, started at
load 10.22 after waiting for the host and ended at 14.64. Batch 15/15,
harness 14/14, differential 26/26, CLI reporting 9/9 and the original
renderer/JVM-run suites all pass, with zero failures/errors/skips in the
selected XML. Nothing was loosened to clear the two earlier attempts.

## Authorized continuation (2026-10-10)

The user authorized one foreground gate retry after the first gate's
trusted emitter timeout. `main` at `7880c1b4` has a content conflict in
`docs/testing.md` in a read-only merge-tree check; under the user's
clean-merge condition, no merge was started. Existing module acceptance
and smoke results stand; no implementation change or rerun of those tests.

The unchanged `ConstantsRunTest` now passes both cases; the formerly failing
width/dimensions case takes 166.771 s. The retry instead fails quick
conformance `jdk_long_rotl`: one compiled-JVM timeout, zero crashes,
12,300 model rows never started, correctly reported apart as not run.
The operation remains ERROR with 12,300 mismatches; both cap-stop failure
counts are zero, and 124/125 operations pass. The displayed first five rows
are unstarted model rows, not identification of the JVM timeout's row.
Triage must classify that timeout; the report logs no exact timeout time
or load. No classification as host load or a product defect is inferred.

The gate exits 2, W 1,193.2/1,800 s, C/f 1,618.0/1,200.0 s, f 1.00,
Q 200000/100000. Sixteen completed review sets and every other completed
step pass, none over cap; quick differential and M3-T3c are cancelled,
evidence and uncollected reviews have no passing result claimed. No tier
wall-limit stop. Sampled execution load 15.07–36.79, 18.04 after cleanup.
This is an actual failure plus CPU overrun; it does not count. The task
stays in progress, with the timeout classification and documentation merge
conflict handed off in STATUS.md. Full table, probe readings and load
timestamps: docs/runs/M5.md, "M5-deeprow-f2 — authorized gate retry".
No further gate or conformance run; no trusted test, fixture or limit edit.

## Completion after merging main (2026-10-10)

The user's next continuation explicitly authorizes the documentation conflict
resolution and one foreground gate, retaining a green, budget-only, or busy-host
timed-call/wall-limit result with every other completed step ok. This supersedes
the preceding handoff's stop. Merged main `bd1cd6a0` into this worktree;
`docs/testing.md` keeps this branch's batch-stop/report text and main's corrected
memory measurements and input-bound text. Reading `git diff main -- STATUS.md`
shows no lines that main removed and the union driver revived. Removed this
branch's obsolete human handoff and updated its claim.

Rule 5's foreground command
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` passes (exit 0,
approximately 3m30s). The previously recorded final-source acceptance stands;
the new gate's full Gradle build also passes, including the emitter gate tests.
No implementation, test, fixture, comparison, cap, count or timeout is changed.

The one foreground gate reaches its wall-clock limit: make exit 2,
W 1801.4/1800 s, C/f 1137.2/1200.0 CPU s, f 1.00,
Q 200000/100000. Every completed step passes, 26 review rows pass,
and none is over its cap. Host load is 9.68 immediately before the start,
peaks at the sampled 64.38, and is 25.23 at the limit (25.45 after cleanup).
The limit ends quick differential and reviews M4-T8e, M4-T4b and M3-R2.
The differential starts new JVM workers at 16:15:32 and new Lake/model
processes at 16:17:30; M4-T4b starts near the end and its javac process is
active 30 seconds later. M3-R2 advances through probes and corpus checks to
fuzzing; its last output is at the fuzzing stage. M4-T8e is quiet; its row
accounts for 28.2 CPU seconds during 236.7 wall seconds. No step is observed
to stall; quiet output alone does not establish a stall. Preserve those limits
as limits, and do not claim any unfinished or unstarted step passed.

The full table, readings, sampled loads, incomplete queue and progress evidence
are in `docs/runs/M5.md`, "M5-deeprow-f2 — completion after merging main".
This records the merged tree's first gate cost: generated-code build passes in
310.4 wall / 82.8 CPU seconds; quick differential consumes 1301.1 wall /
157.7 CPU seconds before the limit. Quick conformance and evidence never
start, so a complete comparison-recomputation cost remains unmeasured.
The gate is retained without rerun under the user's busy-host rule. The task
moves to Done; the operator's merge gate at four CPUs with priority must be
green. This branch's diff against main changes no trusted/reviewer-trigger path,
so no new trusted review request is required.

The merged tree's first final T0 reaches its wall limit at busy host load
25.94: W 180.6/180 s, judged CPU 74.0/120.0 s. All preceding checks pass;
smoke selects all 11662 methods in 1234 units before its 137 s remainder
ends. The gate is not rerun. While waiting for lower load for the required
T0 retry, run the same affected smoke command in the foreground with T0's
existing `JAVA_OPTS` (`-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData`)
to complete the merged tree's memo preparation. It passes: 11662/11662 methods,
579707 rows, zero mismatches/timeouts/crashes/unrun rows/cap stops, 1681
memoized comparisons and 9981 computed. No count, timeout, tier share or
limit changes. Start 16:24:38 UTC (process start time), finish observed by
17:09:07 UTC, approximately 44m29s; sampled load about 25–69. This is
preparation outside the tiers, not a passing T0 or a second gate.

A read-only JDK `jcmd Thread.print` snapshot at 16:38:10 UTC explains the
quiet report: `Diff.run` waits for its unit futures; one worker is in
`BatchProcess.attempt` polling a row and another is reading Lake output in
`LeanBuild.lake`. Subsequent new worker processes and 35 native executable
builds (mtime since preparation began) confirm progress. Quiet reporting
alone is not a stopped job. The completed smoke report, rather than this
snapshot, supplies the final verdict. These observations do not alter an
API or the task's implementation.

The first T0 retry after smoke preparation also ends at the wall limit:
W 180.9/180 s, judged CPU 19.6/120.0 s, official load 29.77. Started when
load fell to 20.95; load rose again. Every completed step passes, goldens
end at the limit and smoke is never reached. Its quiet boundary reading
needs 20.9 wall seconds for 1.9 CPU seconds; fixture build needs 49.1 wall
seconds for 4.6 CPU seconds. Preserve this busy-host attempt and wait for
a quieter host before another T0, retaining all fixed limits.

At 17:28:49 UTC, while waiting for the final T0 window, cgroup resource
readings show cpu.weight 35 (unchanged), CPU-pressure some/full avg10
19.74/19.74, memory/IO-pressure avg10 zero, and memory.current 1577410560
bytes against memory.max 7516192768 bytes. These are observed resource
readings, not changes to the resource policy. The staged role-path check
passes; wait for a passing T0 before committing.

The next T0 at stable load around 18–19 and CPU-pressure avg10 5.51 also
hits its wall limit after the load rises: W 181.5/180 s, judged CPU 32.4/120.0 s,
official load 26.91. Every preceding check passes, including goldens; smoke
ends in the remaining 56.4 s (12.8 CPU s). Preserve the attempt and wait
for a quieter host, with no gate rerun or limit changes.

Read docs/notes/probe.md and the probe's direct interface, then ran the
unchanged `time bash scripts/gate-probe.sh` once for scheduling diagnosis:
PASS, real 3.541 s, user 1.612 s, sys 0.166 s, load 16.54. This is not a
quiet-CPU recalibration; all fixed programs, flags, environment and the
quiet-CPU value remain unchanged. The following T0 has a fast initial
probe (W 2.9/C 1.9 s) but again ends at the wall limit after load rises:
W 180.9/180 s, C 80.0 s, f 1.02, judged 77.9/120.0 s, official load 32.19.
All completed steps pass; smoke ends after W 130.6/C 60.5 s. A brief fast
probe does not establish a sustained quiet T0 window. Keep this attempt
and wait for that window, without another gate or any policy change.

## Final commit and passing T0

After waiting until the host's 1-minute load falls to 8.81, the normal
merge-completion commit hook runs the full T0 and passes: W 124.0 s,
C 112.8 s, f 1.06, judged 105.5/120.0 CPU s, Q 200000/100000,
fixed 180 s limit. Smoke passes all 11662 methods and 579707 rows,
all 11662 comparisons memoized, zero mismatches/timeouts/crashes/unrun
rows/cap stops. The smoke step takes 84.0 wall/92.6 CPU seconds.
Commit `1fff96a0` completes the merge, the documentation conflict
resolution, the run records and the Done entry. No hook bypass or resource
change. The completed branch's `main...HEAD` diff has only this task's
17 untrusted/documentation paths; no trusted review request is needed.
The busy-host gate is retained exactly as recorded; no rerun. Final
record-only T0 and commit-hook results are appended in docs/runs/M5.md.

The final record-only foreground T0 passes too: W 21.2 s, C 11.8 s,
f 1.01, judged 11.6/120.0 s; no affected method after the merge commit.
Its exact table is appended in docs/runs/M5.md. The final record update
uses the normal commit hook; no gate is rerun.
