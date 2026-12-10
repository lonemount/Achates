# M6-P1-f1: lane T gate stopped at the Gradle read check

2026-10-14, builder, unchanged implementation head `7e8c62b3`, branch
`M6-P1-f1`, diff `main...M6-P1-f1`. This container's effective cpuset was
`0,2,4,6`, quota four cores, uid 1000 and no effective capabilities.
`ACHATES_CACHE=/cache/achates` was unchanged. No host-load wait, cache
cleaning, manual seeding, tier rerun or hook bypass.

The prior session's final acceptance is retained: the five-module command
in `m6-p1-f1-launchers.md`, "Final module acceptance and lane T work",
passed 795 tests with no failure, error or skip. Its completed plants and
direct option-route checks were not repeated just to refresh the record.

One foreground `make gate` started at 10:39:59 UTC and failed, make exit 2.
The tier's verdict was **FAILED**, W62.7/1800 s, C/f185.3/2400 CPU s,
Q4/1, f1.00. This is a functional check failure, not a budget-only result
or a wall-limit result. Start/end host load: 1.44/5.39 (one-minute values).
The full output, CPU readings, loads and exit are in
`m6-p1-f1-data/lane-t-gate.*`; the table is also in `../runs/M6.md`.

The sole red row was `gradle build`, exit 1, W52.0 s, own-process CPU2.1 s;
the table separately accounts for Gradle daemons (89.5 CPU s). The command
is `./gradlew -q build && bash scripts/gate.sh --check-gradle-reads` under
the ordinary build lock. The build reached its second command: that check
reports **322 excluded-path intersections**, 161 each for
`:frontend:jvmrun:test` and `:frontend:jvmrun:gateTest`, all on the new
`achates.launch.root` property resolving to `.`. No test exception,
CodeCache-full warning or VirtualMachineError appears in this gate.

Owner: **this task's builder**, `frontend/jvmrun/build.gradle.kts`, the
repository-root `PathProperties` declaration and its source-census tests.
The read check treats an absolute JVM-property path as a declared read
root. A declaration of `.` intersects every path that the Gradle key
leaves out, including notes, plans, governance and unrelated review sets.
`LaunchConstructionTest` actually reads the named modules' main sources;
the broad path declaration is the blocker. A continuation should express
those bounded reads in the test/build configuration. Do not weaken the
read comparison or expand the memo key to include the entire checkout.
No fix was attempted: the person's brief says to record any other red
row with its owner and stop.

Completed prefix: all 1,884 fixture variants built, zero errors, 1,810
compile entries reused and zero compiled; Lean's 66-job runtime/proof
build passed; lint, keyword guard, mutation and deep-judge self-tests,
promise check, coverage (765/765) and licenses (104/104) passed.
The gate stopped before golden comparison, review sets, generated-code
build, conformance, determinism, near-miss, quick differential and evidence.
Consequently it supplies no completed cold-extraction/evidence accounting
or total check/worker-start count; the earlier lane S measurements are
not substituted. The task remains in progress, with no Done line or
review request. The single gate was not rerun; the CodeCache warm-up
exception does not apply.

The eventual reviewer scope remains the task and round-8, round-9 and
round-10 amendments on branch `M6-P1`, decisions "M6-P1, round 7" through
"M6-P1, round 10", the round-8 reviewer's O3/O5, the round-9 second
opinion's S11/S12, and the round-10 reviewer's O5 on idmapped mounts.
Implementation, fixtures, goldens, trusted paths, promise and governance
were not edited in this continuation.

Checkpoint `make t0` on these documentation-only changes passed, exit 0:
W12.8/180 s, C/f13.8/240 CPU s, Q4/1/f1.00. Gradle tests reused their
passing T0 memo; zero fixtures and zero differential methods were
affected since HEAD. `lane-t-checkpoint-t0.log` keeps the full table.
This T0 does not replace the failed gate's read check. The checkpoint
commit also runs the ordinary pre-commit hook.
