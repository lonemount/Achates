# M5-T1-f1 step 0d: follow-up task ids

Builder, 2026-10-10, branch `M5-T1-f1`. Implements only step 0d of
`plan/M5-tasks.md`, following the decision "M5-T1-f1, the waiting lines
and the task-id grammar". The overall task remains in progress.

`docs/fixture-format.md` section 3.1 now permits a task name consisting
of nonempty alphanumeric runs joined by single hyphens. `Waiting.ID`
uses `[A-Za-z0-9]+(?:-[A-Za-z0-9]+)*` for that name. Waiting entries,
Done lines and `milestoneOf` all use this shared grammar; the milestone
prefix is unchanged. Matching the whole Done line preserves exact task
identity: a parent, a follow-up, and a sibling cannot finish each other.

Module tests cover every follow-up form named by step 0d, both directions
of parent/follow-up Done matching, sibling ids, trailing and doubled
hyphens, error line numbers and reason codes, and fixture activation
when the awaited follow-up belongs to an earlier milestone. The latter
loads a scratch fixture with an M5 header and checks it waits at M5 and
is active at M6. Only module test resources are copied to scratch;
repository fixtures are untouched.

`Fixture.waitingFor` already delegates milestone extraction to
`Waiting.milestoneOf`; no activation code needs changing. The plan's
inspection of `scripts/gate.sh` and `ops/lib.sh` remains applicable:
their delimiters read these ids whole. No governance file is changed.

Acceptance: `./gradlew :frontend:fixture:test --console=plain`.
T0: foreground `make t0`, with the normal commit hook enabled.
No gate, as step 0d prescribes. Step 0e
belongs to the architect: its six waiting entries are not added here.
No trusted path, expected fixture, ProofRegression or Aeneas bridge has
changed on this branch, so this step adds no review request.

Acceptance passes: the XMLs record **95 tests**, including **10 WaitingTest
tests**, with zero failure, error or skip (aggregate suite time 86.155 s).
A confirming foreground invocation exits 0, **BUILD SUCCESSFUL in 1s**,
all seven tasks up-to-date against those results.

Initial foreground T0 reaches its wall limit during the dependent Gradle
tests on the busy host, with no reported comparison or test failure:

```
tier t0: step                                result          seconds    limit      cpu
content hash of the checkout                 ok                  3.4        -        -
lake build AchatesExec                       ok                  0.3    173.8      0.0
gradle test (excluding deep, gate)           OVER LIMIT        169.5    169.5      0.8
Q: cpu.max=200000 100000
probe: at 0.0 s, took 2.5 s, CPU 1.8 s, quiet CPU 1.9 s, factor 1.00
total FAILED, wall-clock limit: W 186.9/180 s, C/f 45.6/120 CPU s,
Q 2, f 1.00, host-load 42.01; make exit 2.
```

This is not a commit pass. As CLAUDE.md prescribes for a busy-host T0
limit, finish the rule-5 foreground Gradle warm-up
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, wait for
lower 1-minute host load, then retry T0 with the same budgets and limits.

The foreground warm-up exits 1 after **6 m 42 s**, with **one failure
among 74 generator tests**: `M3GeneratorTest.everyMethodEndsOnEveryInputWeTry`,
line 460, reports "a call took 788 ms" against its unchanged strict
500 ms wall-time assertion. Host load sampled at 41.17 and 41.62.
This is outside the grammar change; no generator source or assertion
is changed. The fixture module's 95 tests remain green. T0 still must
pass before the normal hook can commit; its busy-host retry waits for
lower host load.

After load falls to **7.85**, the foreground T0 retry passes every
Gradle test, resolving the warm-up's generator timing failure. The cold
dependent tests take 172.7 s, leaving no time for T0's remaining steps:

```
content hash of the checkout                 ok                  2.4        -        -
gradle test (excluding deep, gate)           ok                172.7    173.2      0.9
lake build AchatesExec                       ok                  0.1    175.2      0.0
probe: at 0.0 s, took 1.9 s, CPU 1.7 s, quiet CPU 1.9 s, factor 1.00
total FAILED, wall-clock limit: W 180.1/180 s, C/f 259.6/120 CPU s,
Q 2, f 1.00, host-load 8.29; make exit 2.
```

All Gradle results are now warm. This is still not a commit pass;
the next foreground T0 must finish the remaining fixture and smoke
checks within its unchanged share and limit.

Final foreground T0: **PASS**, exit 0, at starting load **8.83**.
The passed Gradle results are memoized; every remaining step passes.
Lint reports 1,221 valid fixture files. All existing 1,869 IR/manifests
and 9,657 Lean modules equal their goldens; the six step-0b packages
are still missing and listed before activation, without failure.
Smoke: **4,244/4,244 methods, 191,713 rows**, zero mismatch/error,
all 4,244 memoized.

```
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.2        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.3    173.2      0.4
achates fixtures lint                        ok                  0.6    172.8      0.8
achates fixtures build (--affected)          ok                  2.7    172.1      3.9
achates fixtures list                        ok                  1.0    169.3      1.1
golden IR and Lean of the fixtures (--affected) ok                  3.3    168.3      4.5
lake build AchatesExec                       ok                  0.1    175.7      0.0
achates diff --affected --profile smoke      ok                 16.9    165.0     24.7
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -      6.6
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=200000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   1.8  cpu   1.8  factor 1.00
total ok wall=32.3 budget=60 limit=180.0 C=42.3 f=1.00 judged=42.3 Q=200000/100000 S=120.0
```

Step 0d is complete. The overall task stays under Tasks in progress
for the architect's step 0e, then the trusted implementation, dry run
and activation. The normal commit hook remains enabled.
