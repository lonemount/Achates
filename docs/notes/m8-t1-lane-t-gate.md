# M8-T1: lane T gate stopped on M8-T8b (2026-10-25)

Gate tree: `2757a54175a5f104fdd5415e5b9aec75f8820aaf` on `M8-T1`.
The recorded handoff says the code is committed and the lane T gate is next.
`nproc` is 4; `/sys/fs/cgroup/cpuset.cpus.effective` and process affinity
are `0,2,4,6`. No other timed command was started beside the gate.
`main` is `eb089f0b16fa532c708576004a22302c4357d0bb`, already the branch's
merge base with `main`; no merge or conflict check was needed.

## Acceptance and stop

`env -C lean lake build AchatesProof` passed in the foreground: 59 jobs,
130 sealed operation specifications, 259 audited theorems, one theorem-local
native dependency in the bit-level example. The gate's Lake step passed too.

`make gate > build/m8-t1-lane-t-gate.log 2>&1` ran in the foreground.
It exited 2 (`make`; the failed Gradle step exited 1), at wall 368.0 s.
This is a test failure, not a budget-only failure: judged CPU 1308.9 s is
below the 2400.0 s share; no wall-clock limit was reached.

The failure is `:frontend:conformance:test`, 210 tests completed, one failed:
`BatchProcessTest.aProcessThatNeverStartsAnswersNothingAndEveryRowIsACrash`,
line 131, `assertTrue(r.stderr().contains("oops"))`, expected true but false.
The XML report identifies this method and assertion. This is the existing
lost-stderr finding classified by M8-T8a in `STATUS.md`, "Failures under
triage"; owner **builder, M8-T8b**. No reviewer set failed. The gate cancelled
`review fixtures: M0-T5`, `review fixtures: M0-T6` and the generated-code build.

As the session brief requires, no code or tests were repaired and the gate
was not rerun. M8-T1 stays in "Tasks in progress". Resume the lane T gate after
the owner resolves the recorded failure and the required `main` integration
is clean. No M6-flake3 occurrence in this gate. No review request exists or is
required for this kernel-checked proof-support-only branch (M8-T1 acceptance).

Host load samples during the run (1 / 5 / 15 minute averages):
- 02:23:07 UTC: 11.10 / 10.71 / 11.37.
- 02:25:08 UTC: 13.88 / 11.49 / 11.56.
- 02:26:19 UTC: 22.05 / 15.48 / 13.01.

## Gate table (unchanged)

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  1.6   1797.9      1.7
achates fixtures lint                        ok                  0.3   1796.3      0.5
achates fixtures build                       ok                  1.2   1795.9      2.0
achates fixtures list                        ok                  0.5   1794.6      0.7
no forbidden keyword in AchatesExec          ok                  0.0   1794.0      0.0
mutation runner self-test                    ok                 48.6   1794.0     56.4
deep verdict judge self-test                 ok                  1.0   1745.3      1.3
make check-promise                           ok                  0.0   1744.3      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1798.3      0.0
gradle build                                 FAILED (1)        360.0   1796.3      0.7
review fixtures: M0-T5                       cancelled             -        -        -
review fixtures: M0-T6                       cancelled             -        -        -
review fixtures: M1-T1d                      ok                  0.2   1454.7      0.1
review fixtures: M2-T1d                      ok                  0.2   1507.7      0.1
review fixtures: M2-T1e                      ok                  0.3   1513.0      0.1
review fixtures: M2-T3b                      ok                 48.9   1562.0     24.1     1.01     23.7       53/33ms
review fixtures: M3-T13a                     ok                 76.0   1638.2     30.5     1.13     26.8      115/77ms
review fixtures: M6-T4b                      ok                 52.3   1507.3     39.6     1.11     35.6       53/36ms
review fixtures: M6-T4c                      ok                 34.8   1476.2     24.2     1.18     20.4       34/26ms
review fixtures: M6-T4e                      ok                 76.4   1595.6     33.0     1.01     32.4      111/77ms
review fixtures: M6-T6                       ok                 42.5   1518.9     29.9     1.11     26.8       53/40ms
build of generated code                      cancelled             -        -        -
conformance --profile quick                  ok                  4.5   1512.4      4.1
determinism check (extract, lean twice, cmp) ok                 42.5   1638.1     21.7
coverage rule (achates coverage)             ok                  1.1   1794.0      0.9
licenses of the public fixtures (achates licenses check) ok                  3.1   1794.0      2.3
gradle daemons                               accounting            -        -    618.1
the gate's own shell                         accounting            -        -    436.7
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.01
  at    161.8  took   1.6  cpu   0.9  factor 1.16
  at    183.4  took   1.5  cpu   0.9  factor 1.13
  at    205.0  took   2.6  cpu   0.9  factor 1.15
  at    227.7  took   2.1  cpu   1.0  factor 1.21
  at    249.9  took   2.0  cpu   1.0  factor 1.22
  at    272.0  took   3.8  cpu   0.8  factor 1.01
  at    295.8  took   1.3  cpu   0.9  factor 1.11
  at    317.2  took   1.4  cpu   1.0  factor 1.22
  at    338.7  took   1.5  cpu   1.0  factor 1.18
  at    360.2  took   1.8  cpu   1.0  factor 1.18
total FAILED wall=368.0 budget=600 limit=1800.0 C=1329.9 f=1.01 judged=1308.9 Q=4/1 S=2400.0
```

## Local evidence

- `build/m8-t1-lane-t-gate.log`: 298,334 bytes; SHA-256 `edd1426ff33b8b3b87259f14c7026f42b707c60ef538943cddd20245be19f104`.
- `build/m8-t1-lane-t-acceptance.log`: 30,088 bytes; SHA-256 `6493f9f28914593d40ece821b1fa4cade712d11c0485a67844119b12488be5f2`.
- `build/m8-t1-lane-t-gate-BatchProcessTest.xml`: 3,334 bytes; SHA-256 `bb38ad92d25ea45656f0fe390b8a13191e298a980951ec126b8fee945ff947d9`.

The logs and XML stay under `build/`. The commands above reproduce the checks;
the lost-stderr race is intermittent, so a rerun need not repeat the failure.
The load samples are in `build/m8-t1-lane-t-gate-load.log`.

## Record validation

Before committing this stop record, the required foreground command
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` passed
(`build/m8-t1-lane-t-root-gradle.log`). Explicit `make t0` passed too
(`build/m8-t1-lane-t-record-t0.log`):

```text
total ok wall=5.8 budget=60 limit=180.0 C=6.8 f=1.01 judged=6.7 Q=4/1 S=240.0
```

No M6-flake3 occurrence. `git diff --check` passed. The commit hook runs
`make t0` again and decides whether the record can be committed.
