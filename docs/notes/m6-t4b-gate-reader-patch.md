# M6-T4b — lane-T gate after the static-array plant port

2026-10-19, builder-trusted, on `bc0c68e7`, with main `53511791`.
This continues `m6-t4b-gate-after-review.md` after the builder's context
port in `m6-t4b-mutation-patch-port.md`. Both reviewer-step records and
F1/F2 remain unchanged for round 1.

## Resources and result

The first checks printed `nproc` 4 and `cpuset.cpus.effective` `0,2,4,6`.
`cpu.max` was `400000 100000`, and `memory.max` was `7516192768` (7 GiB).
No other timed command ran beside the gate in this container.

The one foreground `make gate` started at `2026-10-19T18:23:42Z` and
returned **exit 2**: W480.7/600 s, limit1800 s, C1659.2, f1.00,
judged1659.2/2400 CPU s, Q4/1. This is a failed check, not a budget-only
result or a wall-limit end. There was no rerun.

The start load was `3.23 3.70 4.63`; samples reached
`13.34 9.07 6.55`, and the post-gate sample was `12.05 10.02 7.15`.
Resources and timestamped samples are in
`m6-t4b-lane-t/gate-reader-patch-resources.txt`.

The two earlier blocked rows passed: `review/M2-T1e` and `review/M5-F3b`.
The Gradle build, Lean runtime/proof/conformance build, quick conformance,
determinism, coverage and license checks passed. Of 32 reported review
rows, 31 passed and one failed. The generated-code build was cancelled;
later checks, including this task's set, quick differential and evidence,
did not finish or did not start. The complete table below limits what
this run establishes. No new MutationNativeTraceTest failure was observed.

The earlier five-module tests (1,618 regular tests, zero failures/errors/
skips) and R6 planting check (all eight paths) remain passing records in
`m6-t4b-lane-t.md`; neither was repeated in this continuation.

## Blocker: the field-reader mutation patch

The sole failed row is `review fixtures: M5-F3a`, exit 1, W19.0 s,
C12.5 s. Its text checks passed for all 21 patches; planting then reported:

```text
FAIL ir-reader-field-final-from-nullable: the patch does not apply: error: patch failed: frontend/ir/src/main/java/achates/ir/IrReader.java:58
plant5: 22 variants, 1 failure(s)
FAIL tools/Plant5.java
M5-F3a review set: 1 FAIL
```

Read-only inspection found that
`mutation/patches/ir-reader-field-final-from-nullable.patch` has one hunk.
Its defect changes a field's `final` bit to the field's `nullable` bit;
that source line is still present. The hunk's trailing context expects
`classRecord` to return the old four-argument `Ir.ClassRecord` immediately
after the field loop. The hierarchy consumer now reads `sealed` and
`permitted` there and passes both to the record constructor, as the
approved 2.6.1 record form requires. The context therefore no longer
matches; an offset alone cannot make it apply.

The mutation patch belongs to the builder's paths, and its review fixtures
and pins belong to the reviewer. This session changed neither. The next
compatibility step must port the hunk's context while preserving its
field-bit defect, the marked record members and the unchanged pins, then
check the affected set before the builder-trusted gate continuation.
No trusted source, fixture, golden, assertion, budget, cap, count, CPU
share, wall limit or hook changed here.

M6-T4b remains under Tasks in progress, with no Done line or round-1
request. The first line of `docs/reviews/M6-T4b.md` remains no request yet;
its diff range and implementing sections, both reviewer steps and F1/F2
are retained. No affected deep ran here: its affected deep is a stack's
(M6-W<n>), under decision M6-runs item 1(a).

After the STATUS edit, the required foreground
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` passed,
exit 0, W2.626 s (user0.846 s, sys0.093 s). Log:
`m6-t4b-lane-t/root-reader-patch-command.log`. An attempted external
`/usr/bin/time` wrapper was unavailable and did not start Gradle; its
diagnostic is retained in `root-reader-patch.log`. The actual Gradle
command ran once, using Bash's `time`. The normal pre-commit hook runs
`make t0` and decides the commit.

## Complete gate table

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.4        -        -
install the achates command                  ok                  1.6   1797.4      1.7
achates fixtures lint                        ok                  0.3   1794.8      0.4
achates fixtures build                       ok                  1.0   1794.4      1.8
achates fixtures list                        ok                  0.4   1793.4      0.6
no forbidden keyword in AchatesExec          ok                  0.0   1792.9      0.0
mutation runner self-test                    ok                 24.1   1792.9     49.7
deep verdict judge self-test                 ok                  0.5   1768.7      1.1
make check-promise                           ok                  0.0   1768.2      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.9      0.0
review fixtures: M5-F3a                      FAILED (1)         19.0   1344.8     12.5
gradle build                                 ok                189.7   1794.8      3.5
review fixtures: C1-S5-f1                    ok                 27.5   1375.8     20.9     1.15     18.1       16/10ms
review fixtures: C1-codecache-f1             ok                 37.3   1527.7     26.0     1.10     23.5       26/15ms
review fixtures: M0-T5                       ok                 15.1   1612.9      9.6     1.09      8.7       21/12ms
review fixtures: M0-T6                       ok                 11.7   1700.2     10.9     1.05     10.3         6/4ms
review fixtures: M1-S1                       ok                 17.5   1545.3     11.5     none     11.5        17/9ms
review fixtures: M1-T1a                      ok                 14.5   1640.3     12.5     1.12     11.2       19/10ms
review fixtures: M1-T1d                      ok                 41.6   1654.8     30.7
review fixtures: M1-T2                       ok                 10.8   1490.2     10.9     1.17      9.3        12/7ms
review fixtures: M1-T3                       ok                 14.5   1479.2      6.9     none      6.9       15/10ms
review fixtures: M1-T6                       ok                 31.3   1576.9     19.3     1.13     17.0       23/13ms
review fixtures: M2-T1a                      ok                 58.7   1597.8     41.5
review fixtures: M2-T1c                      ok                  8.3   1384.3      7.2     none      7.2         6/3ms
review fixtures: M2-T1d                      ok                 37.5   1677.9     37.6
review fixtures: M2-T1e                      ok                 33.3   1688.4     35.3
review fixtures: M2-T2a                      ok                 15.1   1575.4     12.1     1.13     10.6        10/7ms
review fixtures: M2-T2b                      ok                 27.6   1604.8     23.2     1.13     20.3       40/26ms
review fixtures: M2-T3a                      ok                 13.7   1539.0      8.7     1.11      7.8        14/7ms
review fixtures: M2-T3b                      ok                 17.9   1700.2     20.7     1.05     19.6        12/6ms
review fixtures: M3-D2spike                  ok                 31.3   1415.7     22.1     1.16     18.9       32/19ms
review fixtures: M3-T12                      ok                 45.9   1560.1     12.6     1.11     11.3       41/21ms
review fixtures: M3-T13a                     ok                 50.1   1625.6     26.8     1.09     24.4       68/40ms
review fixtures: M3-T16b                     ok                 21.9   1431.3     14.5     1.15     12.5        14/7ms
review fixtures: M3-T4a                      ok                 42.9   1431.3     25.6     1.15     22.1       40/22ms
review fixtures: M3-T6                       ok                 30.9   1376.0     22.5     1.15     19.5       20/12ms
review fixtures: M4-T3a                      ok                 23.6   1348.2     13.7     1.11     12.2       21/11ms
review fixtures: M5-F3b-f3                   ok                 29.6   1354.4     23.9     1.11     21.4       29/16ms
review fixtures: M5-F3b                      ok                 48.7   1464.6     24.2     1.14     21.2       52/29ms
review fixtures: M5-T1-f1                    ok                 53.0   1484.5     26.4     1.14     23.2       64/40ms
review fixtures: M5-T10a                     ok                 33.6   1388.2     10.8     1.16      9.3       17/10ms
review fixtures: M5-T2c                      ok                 40.4   1525.0     27.7     1.10     25.1       27/16ms
review fixtures: M6-P1-f1                    ok                 32.9   1409.1     21.1     1.16     18.1       34/20ms
build of generated code                      cancelled             -        -        -
conformance --profile quick                  ok                  3.9   1682.1      3.9
determinism check (extract, lean twice, cmp) ok                 82.5   1513.9     83.7
coverage rule (achates coverage)             ok                  0.9   1792.9      0.8
licenses of the public fixtures (achates licenses check) ok                  3.0   1792.9      2.3
gradle daemons                               accounting            -        -     91.0
the gate's own shell                         accounting            -        -    786.7
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at     99.7  took   0.9  cpu   0.8  factor 1.05
  at    120.6  took   1.4  cpu   0.9  factor 1.12
  at    142.1  took   1.6  cpu   0.9  factor 1.13
  at    163.8  took   1.9  cpu   0.9  factor 1.12
  at    185.7  took   1.2  cpu   0.9  factor 1.09
  at    207.0  took   2.3  cpu   0.9  factor 1.13
  at    229.4  took   1.7  cpu   0.9  factor 1.13
  at    251.2  took   1.6  cpu   0.9  factor 1.15
  at    272.9  took   1.4  cpu   0.9  factor 1.11
  at    294.4  took   1.2  cpu   0.9  factor 1.10
  at    315.7  took   1.7  cpu   0.9  factor 1.17
  at    337.4  took   2.2  cpu   1.0  factor 1.21
  at    359.7  took   1.5  cpu   0.9  factor 1.14
  at    381.3  took   1.4  cpu   0.9  factor 1.15
  at    402.8  took   1.4  cpu   0.9  factor 1.16
  at    424.3  took   1.4  cpu   0.9  factor 1.16
  at    445.7  took   1.8  cpu   0.9  factor 1.15
  at    467.6  took   1.3  cpu   0.9  factor 1.11
total FAILED wall=480.7 budget=600 limit=1800.0 C=1659.2 f=1.00 judged=1659.2 Q=4/1 S=2400.0
make: *** [Makefile:22: gate] Error 1
```
