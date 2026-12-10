# M6-T4b lane-T continuation

2026-10-19, builder-trusted. This continues `m6-t4b-consumers.md` after
the reviewer step at `925b9560`. Findings F1 and F2 and the reviewer's
fixtures remain for round 1, as the person's continuation requires.

## Merge and rule 5

The first resource check printed `nproc=4` and
`cpuset.cpus.effective=0,2,4,6`. No other timed command runs beside these
checks in this session.

`git merge-tree --write-tree main HEAD` reported no conflict. `git merge main`
merged `53511791` (Merge M6-flake-f1) at `8ca7f0fb`, without a resolution.
Reading `git diff main -- STATUS.md` after the merge found one addition-only
hunk: this branch's own task and reviewer-step lines. No line removed by
main was restored by the union driver; nothing needs removing. The header,
task list, completed tasks and waiting lines are main's.

This separate record commit is rule 5's reading. The continuation's STATUS
line now follows decision M6-runs item 1(a) and plan/M6-tasks.md,
M6-W<n>, Members: its affected deep is a stack's (M6-W<n>), with another
approved member. No affected deep runs on this branch in this session.

The root Gradle command runs once in the foreground before this STATUS
commit; the hook's normal make t0 decides the commit.

`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` passed,
exit 0, wall 156.783 s; no MutationNativeTraceTest stop. Foreground log:
`build/m6-t4b-lane-t-root-rule5.log`.

The separate rule-5 commit is `d174735c`. Its hook passed: total ok,
W8.1/60 s (limit 180), C/f9.8/240 CPU s, f1.00, Q4/1.

## Acceptance commands

After that commit, in the requested order, each command ran once in the
foreground from the repository root. No source, fixture, golden, budget,
count, CPU share or hook changed in this continuation.

| Command | Exit | Wall s | Result |
|---|---:|---:|---|
| `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` | 0 | 0.487 | PASS |
| `./gradlew -q :frontend:ir:test :frontend:own:test :frontend:emit:test :frontend:lift:test :frontend:structure:test` | 0 | 0.750 | PASS (incremental) |
| `bin/achates mutate --check-planting --one-per-path --tier quick` | 0 | 174.532 | PASS, all eight paths |
| `make gate` | 2 | 111.5 | FAILED: reviewer helper does not compile |

Regular module test records have 177 (ir), 427 (own), 123 (emit), 579
(lift) and 312 (structure) tests: 1,618 total, zero failures, errors or
skips. The 24 gateTest cases from the earlier lane-S record remain present;
the gate below cancelled its Gradle build, so this record does not claim
that the gate reran or completed them.

R6 snapshot: `72139b0259a2ca4c23a1e7f5f787a6f0fc87b5b90223b023636162857629de0a`.
The runtime and JDK replacements and the IR/Lean rewrites were caught by
their smoke suites. The four Java patches applied, compiled and changed
their dump (lift 648, own 17, emit 111, ir 141). Their `status=survived`
lines are successful planting checks, not whole-catalog mutation scores.
The complete output is `m6-t4b-lane-t/planting.log`.

## Gate blocker and hand-off

The sole foreground gate ran on `d174735c`, with main still `53511791`,
starting at 2026-10-19T17:30:02Z. Resources: nproc 4, cores 0,2,4,6,
cpu.max 400000/100000, memory.max 7516192768. Start load: 11.66 6.75 5.14;
after the run: 4.94 6.75 5.44. It was not rerun.

The failing row is **review fixtures: M2-T1e**, exit 1. Its normal reads
check and whole-tree check both report:

```text
tests/fixtures/review/M2-T1d/tools/Blocks.java:419: error: the switch expression does not cover all possible input values
        return switch (e) {
               ^
```

Inspection of `Blocks.expr(Ir.Expr)` confirms that its exhaustive switch
has no `Ir.Test` arm. Adding `Ir.Test` to the sealed IR expression family
therefore prevents this shared reviewer helper from compiling, even though
no producer emits the new expression yet. This was outside the three sets
run by the preliminary reviewer step. No verdict pin is implicated.

The builder's role cannot edit anything in `tests/fixtures/review/`.
The next reviewer step must extend this helper to the new expression under
the approved contract and check its dependent sets. F1 and F2 and all the
reviewer's recorded step stay as they were for round 1. This is a separate
fixture-compatibility blocker, not a repair of either finding.

The tier stopped after the failed row. Gradle build, review/M2-T3b and
generated-code build were cancelled, and the later steps were not started.
W111.5/600 s, C236.1, f1.02, judged229.6/2400 CPU s, Q4/1: a real failure,
not the allowed budget-only case, a wall-limit stop or a
MutationNativeTraceTest occurrence. No new flake occurrence was observed.

The task stays under Tasks in progress; no Done line or round-1 request
claims successful acceptance. No affected deep ran here: its affected deep
is a stack's (M6-W<n>), with another approved member, per the person's brief
and M6-runs item 1(a). Full gate output: `m6-t4b-lane-t/gate.log.gz`.

After the final STATUS edit, the foreground root Gradle command passed
once, exit 0, wall 0.451 s (`m6-t4b-lane-t/root-blocker.log`). No
MutationNativeTraceTest occurrence. The unchanged pre-commit hook decides
the record commit.

## Complete gate table

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  6.0        -        -
install the achates command                  ok                  0.4   1792.0      0.3
achates fixtures lint                        ok                  0.8   1788.2      0.5
achates fixtures build                       ok                  1.7   1787.3      1.8
achates fixtures list                        ok                  0.5   1785.5      0.6
no forbidden keyword in AchatesExec          ok                  0.0   1784.9      0.0
mutation runner self-test                    ok                 24.9   1784.9     52.0
deep verdict judge self-test                 ok                  0.7   1759.9      1.2
make check-promise                           ok                  0.0   1759.2      0.0
lake build AchatesExec AchatesProof conformance ok                  8.0   1793.3     24.7
review fixtures: M2-T1e                      FAILED (1)          4.0   1696.3      3.5
gradle build                                 cancelled             -        -        -
review fixtures: M2-T3b                      cancelled             -        -        -
build of generated code                      cancelled             -        -        -
coverage rule (achates coverage)             ok                  1.3   1785.0      0.9
licenses of the public fixtures (achates licenses check) ok                  3.5   1784.9      2.3
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -    147.8
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.02
  at    103.6  took   0.8  cpu   0.8  factor 1.02
total FAILED wall=111.5 budget=600 limit=1800.0 C=236.1 f=1.02 judged=229.6 Q=4/1 S=2400.0
make: *** [Makefile:22: gate] Error 1

real	1m52.087s
user	2m34.509s
sys	0m25.972s
```
