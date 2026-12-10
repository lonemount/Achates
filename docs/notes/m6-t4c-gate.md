# M6-T4c: lane-T gate before round 1

2026-10-22, builder-trusted. This session is the person's gate-only
continuation, after the reviewer preparation and triage regeneration.
It leaves the task in progress for round 1, the dry run and activation.

The start checks passed: `nproc` 4, `cpuset.cpus.effective` `0,2,4,6`,
`cpu.max` `400000 100000`, `memory.max` 7516192768 (7 GiB).
The reviewer's required handoff is committed at `c81eae684`; triage's
OwnKtNothing evidence regeneration follows at `bb396f700` (starting HEAD).
Nothing else timed runs beside this session's commands; all run in the
foreground, sequentially. No implementation, fixture, rule, budget or limit
is changed in this continuation.

## Main merge and rule 5

`git merge-tree --write-tree --name-only HEAD main` returned 0, no
conflicts, tree `f0de49a100741ff2fd844fdc74306600766ec2b5`.
Main was `dae958042c21d589b09f34c9e01bda2d28363575`.
The automatic merge was committed at `35ec2080b`; its tree equals the
preview exactly. No resolution or hand edit is included in that merge.

Read `git diff main -- STATUS.md` after the merge. It adds just the
branch's four handoff lines (builder, test writer, reviewer, triage) and
one blank line. No main line is missing. Checking base lines removed by
main against the merged file finds none restored by the union driver.
There is nothing to remove. The audit and claim are recorded in their
own commit before the gate, as rule 5 requires.

Before the merge commit the foreground command
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` passed,
exit 0, W179.914 s. Its log is `m6-t4c-gate/item11-merge.log`.
The merge's ordinary pre-commit T0 passed: all steps ok, W25.7/180 s,
C49.1 / f1.00 = judged49.1/240 CPU s, Q4/1; 4,221 smoke methods pass,
zero mismatches/timeouts/crashes. Log: `m6-t4c-gate/merge-commit.log.gz`.
No MutationNativeTraceTest stop occurred.

Before the audit commit the same item-11 command ran once again,
after the STATUS edit: PASS, exit 0, W162.986 s, no native-trace stop.
Log: `m6-t4c-gate/item11-rule5.log`. The ordinary pre-commit T0 passed:
W6.5/180 s, C8.2 / f1.00 = judged8.2/240 CPU s, Q4/1, all steps ok.
The audit commit is `94481de23`; log: `m6-t4c-gate/rule5-commit.log.gz`.

## Gate: RED, stopped for the reviewer owner

One foreground `make gate` ran on
`94481de23b81363ad6600f6e2d11111a07099c11`, with main
`dae958042c21d589b09f34c9e01bda2d28363575` merged and tracked files clean.
Start 2026-10-22 19:00:02 UTC, end 19:06:12 UTC.
`make` exit 2; the failing set's exit is 1. The tier printed:

```text
review fixtures: M6-T6                       FAILED (1)         37.1   1473.1     28.0
total FAILED wall=369.8 budget=600 limit=1800.0 C=1096.5 f=1.00 judged=1096.5 Q=4/1 S=2400.0
```

Owner: **reviewer**, `tests/fixtures/review/M6-T6/run.sh`, step 9,
“F6 and F8: every m6 method can be modeled at the activations section 14
names (rounds 2 and 3)”. Each of kotlinc, javac and ECJ prints:

```text
gen.G0000#sealedIf(I)I: AMBIGUOUS_PATH (no M6 activation removes it)
gen.G0000#sealedWhen(I)I: AMBIGUOUS_PATH (no M6 activation removes it)
```

The set's summary is `M6-T6 review: 37 ok, 3 failed`; its other checks,
including R11 and F7, pass. The exact full set output is
[`review-fixture-failure.txt`](m6-t4c-gate/review-fixture-failure.txt).
This is a failed assertion: the set's raw CPU 28.0 s is below its 60 s cap,
and the tier's judged CPU 1096.5 s is below its share of 2400 s.
The gate's table has 35 check rows ok, one failed and three cancelled
(`M1-T2`, `M3-T12`, `M3-T3b`). The remaining sets were not reached.
Gradle's build emitted a stall diagnostic and ultimately passed (W326.8 s).
No item-11 command or pre-gate hook stopped in MutationNativeTraceTest.

Per the person's explicit stop rule, the red belongs to the reviewer owner;
no implementation, set, fixture, assertion or count is repaired here, and
no set or gate is rerun. The task stays in progress. Round 1 waits for the
owner's handoff and the next lane-T continuation. No activation, dry run,
affected deep or Done line is claimed.

Records (all under `m6-t4c-gate/`):

- `preflight.json`, `result.json`: exact tested heads, lane checks, exits and times.
- `gate.log.gz`: complete original output, compressed without alteration.
- `gate-table.txt`: complete table, accounting, probe readings and total.
- `load.txt`: host load readings; 1-minute load 1.11 at start, 11.06 at end.
- `run-entry.patch`: proposed T1 record for triage to apply to `docs/runs/M6.md`,
  outside this role's allowlist.

The final STATUS record was followed by the required foreground item-11
command once: PASS, exit 0, W0.468 s, no native-trace stop. Log:
`m6-t4c-gate/item11-final.log`. The ordinary pre-commit T0 decides the
record's commit; no hook is bypassed.

The full table follows. It is retained even though the gate stopped early.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.6        -        -
install the achates command                  ok                  0.1   1797.2      0.2
achates fixtures lint                        ok                  0.3   1795.7      0.5
achates fixtures build                       ok                  1.1   1795.4      2.1
achates fixtures list                        ok                  0.6   1794.2      0.7
no forbidden keyword in AchatesExec          ok                  0.0   1793.6      0.0
mutation runner self-test                    ok                 39.9   1793.5     51.4
deep verdict judge self-test                 ok                  0.6   1753.5      1.2
make check-promise                           ok                  0.0   1752.9      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.7      0.0
review fixtures: M6-T6                       FAILED (1)         37.1   1473.1     28.0
gradle build                                 ok                326.8   1795.7      3.9
review fixtures: M1-S1                       ok                 11.8   1553.8     13.0     1.08     12.0         0/0ms
review fixtures: M1-T1d                      ok                 10.6   1564.7     14.7
review fixtures: M1-T2                       cancelled             -        -        -
review fixtures: M1-T6                       ok                 21.1   1464.2     19.3     1.12     17.1       18/13ms
review fixtures: M2-T1a                      ok                  0.1   1464.5      0.1
review fixtures: M2-T1d                      ok                 16.6   1631.7     20.6
review fixtures: M2-T1e                      ok                 16.6   1651.3     19.9
review fixtures: M2-T2a                      ok                 11.4   1464.2     11.9     1.12     10.6        11/8ms
review fixtures: M2-T2b                      ok                 23.4   1468.8     23.4     1.12     20.8       26/18ms
review fixtures: M2-T3b                      ok                 20.2   1651.3     22.0     1.10     20.0        10/5ms
review fixtures: M3-T12                      cancelled             -        -        -
review fixtures: M3-T13a                     ok                 60.2   1614.9     31.4     1.04     30.2       83/46ms
review fixtures: M3-T3b                      cancelled             -        -        -
review fixtures: M3-T3c                      ok                 45.6   1510.1     23.8
review fixtures: M4-T4b                      ok                 21.1   1554.5     23.0     1.08     21.2         0/0ms
review fixtures: M5-F3b                      ok                 39.1   1512.6     25.4     1.09     23.3       44/32ms
review fixtures: M5-T2c                      ok                 24.7   1533.3     26.3     1.12     23.5         2/2ms
review fixtures: M6-G3                       ok                 29.0   1539.2     29.1     1.12     26.0         2/2ms
review fixtures: M6-G4-r                     ok                 24.6   1564.0     26.1     1.04     25.1         0/0ms
review fixtures: M6-T4b                      ok                 29.2   1541.9     33.7     1.12     30.1         2/2ms
build of generated code                      ok                 34.5   1651.3     45.4
conformance --profile quick                  ok                  2.7   1634.6      4.0
determinism check (extract, lean twice, cmp) ok                 66.6   1630.9     92.8
diff --profile quick, fixtures + generated   ok                 51.8   1616.6     88.8
evidence --all                               ok                 43.9   1508.5     70.3
coverage rule (achates coverage)             ok                  1.7   1793.6      0.9
licenses of the public fixtures (achates licenses check) ok                  5.1   1793.6      2.3
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -    338.8
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    148.6  took   0.9  cpu   0.9  factor 1.10
  at    169.6  took   1.4  cpu   0.9  factor 1.14
  at    191.0  took   1.3  cpu   0.9  factor 1.11
  at    212.4  took   2.9  cpu   1.0  factor 1.21
  at    235.3  took   0.8  cpu   0.8  factor 1.04
  at    256.1  took   0.8  cpu   0.9  factor 1.08
  at    277.0  took   1.3  cpu   0.9  factor 1.12
  at    298.4  took   4.8  cpu   0.9  factor 1.09
  at    323.2  took   2.3  cpu   0.9  factor 1.12
  at    345.6  took   1.2  cpu   0.9  factor 1.12
total FAILED wall=369.8 budget=600 limit=1800.0 C=1096.5 f=1.00 judged=1096.5 Q=4/1 S=2400.0
make: *** [Makefile:22: gate] Error 1
```
