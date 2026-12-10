# M6-S1-f2: round-1 repairs on L2

Builder continuation from `d8772f1de`, 2026-10-20, cpuset `9,11`, two CPUs.
The explicit session role is builder, resolving the previous role blocker.
No fixture, review set, production runner, assertion predicate, tier budget,
CPU share, wall-clock limit or input count changes. No gate runs on L2.

## F1: observation before release

The daemon is launched and adopted before two sequential orphan sentinels
are started. Each sentinel publishes its PID and exits; the tier waits for
that PID to disappear before starting the next sentinel. `daemonSample`
reads and reaps adopted children in one pass (`GateSupervisor.java:83`).
Reaping the first sentinel can happen before the daemon's position in that
pass. Reaping the second proves that preceding pass completed while the
daemon remained alive. Only then does the tier release the worker.
The positive-CPU premise and final daemon-row comparison remain unchanged.
All sentinel/publication/release/end-report waits have nonzero failure exits
at their limits. The obsolete measurement sentence in the first note is
corrected. The one-second zombie observation remains an elapsed limit.

The review's hold now finds a daemon still alive after ten seconds. Once it
continues the supervisor, the sentinels can be reaped and the daemon can
finish. Both free and held controls pass. The reviewer must next port the
older byte pins; this session changes no review set.

## F2: independently bounded failures

`self_test_limit` forks a worker retaining the caller's shell state and a
separate watchdog. At the case limit it stops and recursively kills the
worker tree, independently of `kill_tree`, `step`, pool scheduling and the
supervisor limit. The calling assertion still runs with the failed result.
Cleanup enumerates every `/proc/<pid>/task/*/children`, because a JVM's
process-launching thread can own the tier's child. On normal completion the
worker cleans outstanding descendants and the caller ends the watchdog.
SIGINT/TERM handling ends active trees and the lock daemon registered by
its scratch PID file; the self-test's baseline is also a descendant.

Background cancellation, overlap, pool and queue cases have ten-second
limits. Handshake waits also fail nonzero after three seconds. Budget modes
have twenty-second limits; table interruption modes have seventeen-second
limits and loaded table modes twenty. These give the existing elapsed
bounds teeth. Table identity publication still requires a nonempty file.
The foreground `st_over` retains its exact invocation and checks (also read
by the reviewer's extractor). Its waiting input has a separate ten-second
GNU timeout using SIGKILL: a missing step timer yields status 137, so it
cannot impersonate the required fallback timeout's status 124 / OVER BUDGET
row. Its unchanged ten-second elapsed assertion also turns red.

Lock cases have individual limits, bounded holder readiness and bounded
release waits. The pair waits for the second caller's actual lock-wait
message before releasing the holder. The exact ordering assertions remain.
`docs/testing.md` names the three converted scripts explicitly, so it no
longer claims `gen-step.sh`'s finite stand-ins were converted.

## Development checks retained

`repair/` below means `m6-s1-f2-round2-data/repair/` beside this note.
The first focused run found an own wiring defect: a shell function was
passed to `step`'s external timeout. The executable GNU timeout above
repaired it; the focused control subsequently passed all four checks.
The first deep-review development run found that enumerating only the JVM
leader's children omitted its tier. Those two own surviving processes were
ended explicitly, and enumeration was repaired to cover all threads.
Its log is retained as `repair/review-deep-development.log`, not a pass.

On the corrected helper, unchanged `review/M6-S1-f2/run.sh --deep` ran alone
and exited 1 in W42.089/U20.120/S3.348 seconds (`repair/review-deep.log`).
F1's free/held checks and all five F2 plants passed. Its controls run five
ways concurrently on L2: `bg-two` exceeded its unchanged 2.8-second bound;
the other four passed. No comparison or resource limit was changed to make
that control pass. Sequential repetitions below exercise it alone.

| Plant | Named red check | Reported wall seconds | Independent limit |
|---|---|---:|---:|
| serial | background steps run at the same time | 4 | 10 |
| pool-one | a pool runs at most BG_MAX steps at a time, and as many | 4 | 10 |
| no-cancel | a step still running when an earlier one failed is killed and named | 10 | 10 |
| no-timer | the table names the fallback step over budget; the running step was killed when the budget ran out | 11 | 10 for the waiting input |
| no-limit | supervisor bounds reading and emits a total line | 21 | 20 |

The review's seconds include case startup and round to whole seconds; the
limits begin at the indicated run or input. Each case reaches its own check
lines, with no outer 120-second expiry. All five plants apply unchanged.

Full foreground `bash scripts/gate.sh --self-test`: 345 checks pass, two
fail, exit 1; W90.697/U48.248/S8.057 seconds (`repair/full-self-test.log`).
Only the two existing `taskset -c 0` checks fail: CPU 0 is outside L2's
`9,11` affinity. Every changed case passes. No mask or assertion was edited.
The subsequent nonempty-identity refinement is included in the repeated
table checks below.

## Sequential repetitions

`repair/isolated.sh` selects source blocks by stable textual boundaries and
runs their entire unchanged assertion blocks. Each of thirteen selections
ran three times, sequentially: foreground limit, background pair, pool,
cancellation, queue failure, early failure, background timeout, all four
lock checks, orphan reading and exit, detached accounting, reading limit,
detached limit, and the complete table/loaded-table checks.
All **222 assertions pass**, exit 0; W143.416/U45.709/S5.292 seconds.
The formerly concurrent `bg-two` control passes all three isolated runs.
Per-case timings and host load are in `repair/isolated.log`; no failed
checks, timing substitutions or altered predicates are hidden by the driver.

Interruption check (`repair/interruption.sh`): the **actual** full self-test
is launched with the background shell's inherited SIGINT-ignore disposition
reset by GNU `env --default-signal`. The driver waits for the direct infinite
baseline child, snapshots the active tree, then sends SIGINT to the self-test.
It exits **130**; the baseline and every sampled descendant are stopped, and
an immediate process listing shows no test process left. Exit 0 of the
driver; W52.975/U37.649/S9.054 seconds (`repair/interruption.log`). Races
reading already-exited `/proc` entries print benign diagnostics in that log.

Unchanged `review/M6-S1-f2/run.sh` alone: **exit 0**, free control and held
F1 control pass, W17.917/U9.029/S1.827 seconds (`repair/review.log`). The
held worker remains alive for the complete ten-second hold, then its final
CPU is retained. No reviewer file was edited.

Conformance acceptance, in the foreground:
`./gradlew -q -Pachates.t0=true :frontend:conformance:test --rerun` exits 0,
W109.710/U0.958/S0.083 seconds (wrapper times; the reused Gradle daemon's
CPU is outside those user/system readings). Log: `repair/conformance.log`;
XML totals are retained in `repair/conformance-summary.txt`.
The XML totals are **209 tests, zero failures, errors or skips**.

An additional removed-supervisor-timer plant selects the unchanged table
`substitution` case, compiling only a private supervisor copy with its test
limit set to zero. Its own `table and total arrive by L + G (substitution)`
check turns red at the independent seventeen-second limit; remaining table
checks still run. Driver exits 0; body W17.116, complete compilation/run
W17.867/U1.380/S0.079 seconds (`repair/table-plant.log`). The first driver
attempt captured the timing keyword's stderr outside its result string and
failed its own timing-presence check, after the intended case checks had
already turned red. Only that driver grouping was corrected; the earlier
output is kept in `repair/table-plant-development.log`.

Required root command after the final STATUS edit, before the first commit:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, **exit 0**,
W1.100/U0.683/S0.063 seconds (`repair/root-warm.log`). No native trace stop.
No gate on this lane. The reviewer ports the older orphan-case pins next,
then the full self-test and the gate run on lane T.

Explicit `make t0`: **PASS**, every row ok; tier W8.9/180 seconds,
C/f10.3/120 CPU seconds, f1.00, Q2/1. Wrapper W9.683/U9.800/S2.548
seconds (`repair/t0.log`). Shell syntax and `git diff --check` pass.
The commit runs the normal pre-commit hook as well.

Repair committed as **`3434e73eb`**, `Role: builder`. The normal hook's
`make t0` also passes: W7.9/180 seconds, C9.1 / f1.41 = judged6.4/120 CPU
seconds, Q2/1, every row ok. Round 2 is requested in the following records
commit, citing that repair and retaining round 1. STATUS stays in progress
with the person's requested handoff line; no gate or push on L2.
