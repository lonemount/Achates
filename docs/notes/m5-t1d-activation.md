# M5-T1d activation, step 5 (first part)

Starting head: `4f51ee2a`. The operator authorized the activation, step-5 acceptance and one foreground gate. The affected deep is deferred to the operator because M5-T2c's deep run owns the shared host. The full Done line and round-2 request follow that deep; this session leaves the task in progress.

## Interrupted-wait test: reviewer note N4

Inspected the pinned Java 21 APIs:

- [Thread.join](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/Thread.html#join()): the platform-thread implementation waits while the worker is alive. An already terminated worker needs no wait. Interrupted waiting throws InterruptedException and clears the waiting thread's interrupt status.
- [CountDownLatch](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/util/concurrent/CountDownLatch.html): await blocks until the count reaches zero; countDown releases waiters, with a happens-before edge to their successful await.

The former ConstantsTest action did nothing, so it could terminate between start and join. Pre-interrupting the caller did not guarantee an interrupted wait. The new action awaits a release latch that the caller opens only in finally, after checking the extraction call. The worker must therefore be alive when join observes the caller's interrupt, independent of scheduling. Cleanup clears the caller's interrupt, releases the worker and awaits its action's completion. The original LiftFailure assertion remains, with stronger checks for InterruptedException as its cause, the reading method's id and the restored caller interrupt flag. The fresh-thread isolation and wrapped VM-error assertions are unchanged. Production code, extraction grammar, counts and limits are unchanged.

## Activation scope

The constants' 66 waiting entries are removed: four review directories and 62 Java/Kotlin file paths (55 existing files, seven planned paths without a fixture). JDK waiting entries remain. Goldens and passing evidence results are generated from this tree, including the old results affected by D1 and the reviewer's four D3 parts. No verdict fixture is edited.

The dry-run repairs are `df518a54` (39 headers, D1) and `4f51ee2a` (six stale sets plus D3 headers). Round-1 F1's implementation is `d57c5991`; its existing standalone/deep review results remain recorded in `docs/notes/m5-t1d-round1-f1.md`.

## Validation

Run output and timings are recorded here because `docs/runs/**` is outside builder-trusted's allowlist; triage should copy this record to `docs/runs/M5.md`.

- Focused `./gradlew :frontend:lift:test --tests achates.lift.ConstantsTest --console=plain`: PASS, Gradle 32 s. Full acceptance and activation validation follow below.
- `bin/achates fixtures build --out build/fixtures`: PASS, 5.810 s wall / 8.489 s process CPU; 1,774 units built from 1,712 memoized compilations, zero errors, 291 JDK parts still waiting.
- `bin/achates fixtures golden --update`: PASS, 9.561 s wall / 10.483 s process CPU; 1,774 documents, 1,774 manifests, 8,870 Lean modules. Exactly 588 new files: 84 IR, 84 manifest, 420 Lean (84 complete packages). Every existing IR/manifest/Lean golden is unchanged. Audited every new unit's verdicts, reasons and constant shapes, its manifest's IR hash, emitted definitions and the scalar/nested-array constant form. The 45 documents with constants are those of the dry-run reading; null, shared, effectful initializer, interface/superclass and static write/return cases retain their derived refusals.
- `bin/achates evidence --all --update`: PASS, 78.301 s wall / 119.004 s process CPU; 11,204 judged, 11,204 pass, zero pending/fail, 9,091 differential results read. Exactly 84 new evidence results and 78 existing results updated (37 javac, 37 ECJ, four kotlinc; the 39 D1 fixtures plus the two D3 review fixtures). All existing IR/manifest/Lean goldens stay unchanged. The eight static-read checks pass. No result for a failing fixture is written, no existing result is removed.

### Activation pre-commit T0

PASS: wall 108.5 s, judged CPU 100.4 / 240 s share, factor 1.00, four container CPUs; every step ok. No limit or CPU setting changed.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  4.1        -        -
gradle test (excluding deep, gate)           ok                 83.7    171.1      0.9
install the achates command                  ok                  0.5     86.5      0.4
achates fixtures lint                        ok                  1.3     85.9      0.9
achates fixtures build (--affected)          ok                  4.1     84.5      2.5
achates fixtures list                        ok                  1.6     80.3      1.3
golden IR and Lean of the fixtures (--affected) ok                  3.3     78.6      2.6
lake build AchatesExec                       ok                  0.2    173.5      0.0
achates diff --affected --profile smoke      ok                  3.1     75.2      2.7
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -     88.7
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   2.2  cpu   1.8  factor 1.00
total ok wall=108.5 budget=60 limit=180.0 C=100.4 f=1.00 judged=100.4 Q=4/1 S=240.0 (wall over the budget)
```

## Committed activation and acceptance

Activation commit: `ad079ce1` (`M5: lift: activate constants fixtures and synchronize interrupt test`), 753 files. Its hook T0 passes: W 25.9 s, judged CPU 16.6 / 240 s share, f = 1.00, Q = 4. The working tree was clean before acceptance and the gate.

Every step-5 acceptance command runs from the repository root in a fresh shell, after activation:

| command | result | wall s | process CPU s |
|---|---|---:|---:|
| `./gradlew :frontend:lift:test --console=plain` | PASS, 494 fast + 8 gate tests; XML audit: zero failures/errors/skips | 3.499 | 1.521 |
| `bin/achates fixtures lint` | PASS, 1,209 valid, zero errors; only the JDK parts wait | 2.674 | 2.050 |
| `bin/achates fixtures golden` | PASS, 1,774 IR, 1,774 manifests and 8,870 Lean modules all equal | 9.441 | 9.854 |
| `bin/achates evidence --all` | PASS, 11,204/11,204 methods, 1,774 saved results equal, no stale/missing/different result | 77.999 | 120.577 |

The lifter's full-suite outputs were warmed by the passing standalone/hook T0 and the earlier gate-tagged run; acceptance reports both tasks up-to-date. The XML audit covers 43 fast suites and two gate suites, with every test selected by those tasks and no skipped test.

## One foreground gate on `ad079ce1`

One invocation, `make gate`, held in the foreground until completion. **Counts under the budget-only rule** of PLAN 10.3 item 8 and plan/M5-tasks.md: every step completed and was ok, all 74 review rows ok, no set over its cap, no cancelled step and no wall-limit stop. Raw make exit 2 is only the tier's CPU overrun: C/f = 2,435.5 / 2,400 s share (35.5 s over), f = 1.00, four CPUs; wall 1,569.3 s / fixed 1,800 s limit. No gate rerun.

- Full Gradle and Lean builds pass. Generated code: 1,320 packages, 1,244 recorded passes and 76 builds with no warning; every executable lists its registry.
- Determinism: 1,774 IR documents, 1,774 manifests and 9,240 package files identical in both runs, all 1,152 fixtures covered.
- Quick differential: 11,662 methods in 1,234 units, 2,397,496 rows, zero failures, mismatches, errors or unmodeled methods. All 11,662 differential results memoized.
- Evidence: 11,204 methods, all pass, 1,774 stored results equal; 9,091 differential results read. All six repaired reader sets and M5-T1d pass in the gate (M5-T1d: 39.7 s wall / 10.6 s judged CPU).
- Quick conformance and near-miss pass; near-miss seed 1, 11 programs under all compilers, 33 exact-code rejections and 1,143 accepted controls/support methods, zero failures.
- Host 1-minute load before the command: 34.05; observed during the run: 23.39–47.50 (sampled, not a claim about the unsampled peak); after completion: 27.52. No resource setting, budget, limit or count changed.

### Exact gate table

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  3.5        -        -
install the achates command                  ok                  0.8   1792.2      0.4
achates fixtures lint                        ok                  1.5   1789.2      0.9
achates fixtures build                       ok                  8.3   1787.4      4.2
achates fixtures list                        ok                  5.1   1779.0      1.3
no forbidden keyword in AchatesExec          ok                  0.0   1772.8      0.0
mutation runner self-test                    ok                 11.8   1772.7      5.9
make check-promise                           ok                  0.2   1760.7      0.0
lake build AchatesExec AchatesProof conformance ok                  0.3   1793.5      0.0
gradle build                                 ok                220.1   1789.2      0.9
golden IR and Lean of the fixtures           ok                 10.3    287.6      4.1
JDK model closure (35 roots)                 ok                  6.5    277.2      1.9
make check-roles                             ok                 65.9    402.2      7.2
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                118.2   1100.2     33.9     1.00     33.9         0/0ms
review fixtures: M1-S2                       ok                 41.0    409.3     18.5     1.02     18.1         0/0ms
review fixtures: M1-T1a                      ok                 74.3    640.2     23.9     1.00     23.9         0/0ms
review fixtures: M1-T1d                      ok                 68.5    692.7     23.4     1.00     23.4         0/0ms
review fixtures: M1-T2                       ok                 43.3    494.2     19.6     1.00     19.6         0/0ms
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                140.7   1241.2     43.2     1.01     42.4         0/0ms
review fixtures: M2-S1                       ok                 31.5    374.3     18.9     1.03     18.3         0/0ms
review fixtures: M2-T1a                      ok                 81.8    952.3     32.8     1.02     32.0         0/0ms
review fixtures: M2-T1c                      ok                 40.3    450.0     13.6     1.02     13.3         0/0ms
review fixtures: M2-T1d                      ok                 46.7    755.3     32.7     1.00     32.7         0/0ms
review fixtures: M2-T1e                      ok                 35.5    793.3     26.7     1.00     26.7         0/0ms
review fixtures: M2-T2a                      ok                 38.7    757.6     22.4     1.00     22.4         0/0ms
review fixtures: M2-T2b                      ok                139.0   1361.2     32.2     1.00     32.2         0/0ms
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 94.0    914.3     47.6     1.00     47.6         0/0ms
review fixtures: M2-T6a                      ok                 57.9    780.1     29.4     1.00     29.4         0/0ms
review fixtures: M3-D2spike                  ok                133.9   1000.0     45.0     1.02     44.0         0/0ms
review fixtures: M3-R2                       ok                160.8   1563.2     50.0     1.00     50.0         0/0ms
review fixtures: M3-S1                       ok                 62.5    542.8     21.7     1.03     21.0         0/0ms
review fixtures: M3-T11                      ok                 50.8    806.3     18.5     1.00     18.5         0/0ms
review fixtures: M3-T12                      ok                147.6   1221.9     19.8     1.01     19.4         0/0ms
review fixtures: M3-T13a                     ok                 74.4    854.7     27.3     1.00     27.3         0/0ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.9    269.8      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                 76.2    651.3     35.0     1.00     35.0         0/0ms
review fixtures: M3-T1c                      ok                 55.6    550.1     26.9     1.00     26.9         0/0ms
review fixtures: M3-T3a                      ok                 80.3    623.5     23.4     1.00     23.4         0/0ms
review fixtures: M3-T3b                      ok                 54.6    820.2     39.0     1.00     39.0         0/0ms
review fixtures: M3-T3c                      ok                 76.7    870.3     35.6     1.00     35.6         0/0ms
review fixtures: M3-T4a                      ok                201.5   1563.0     53.5     1.00     53.5         0/0ms
review fixtures: M3-T6                       ok                 66.8    718.4     25.9     1.00     25.9         0/0ms
review fixtures: M4-F2                       ok                 18.7    293.2      6.8     1.00      6.8         0/0ms
review fixtures: M4-F4                       ok                 51.8    426.6     12.4     1.02     12.1         0/0ms
review fixtures: M4                          ok                 30.1    319.6      7.1     1.00      7.1         0/0ms
review fixtures: M4-T15a                     ok                 33.7    321.6      6.0     1.00      6.0         0/0ms
review fixtures: M4-T15b                     ok                 20.3    342.0      7.3     1.13      6.5         0/0ms
review fixtures: M4-T16b                     ok                 19.5    289.0      6.3     1.00      6.3         0/0ms
review fixtures: M4-T16c                     ok                 55.8    513.7     16.2     1.00     16.2         0/0ms
review fixtures: M4-T16d                     ok                 62.0    755.2     25.4     1.00     25.4         0/0ms
review fixtures: M4-T1a                      ok                 14.2    279.3      3.9     1.00      3.9         0/0ms
review fixtures: M4-T1c                      ok                 19.9    313.8      6.2     1.00      6.2         0/0ms
review fixtures: M4-T1d                      ok                 64.4    708.5     21.5     1.00     21.5         0/0ms
review fixtures: M4-T1e                      ok                 24.9    344.7      9.3     1.13      8.2         0/0ms
review fixtures: M4-T2a                      ok                 60.3    574.2     17.7     1.00     17.7         0/0ms
review fixtures: M4-T2b                      ok                160.7   1402.1     35.6     1.00     35.6         0/0ms
review fixtures: M4-T3a                      ok                 59.4    865.9     25.9     1.00     25.9         0/0ms
review fixtures: M4-T3b                      ok                 25.5    370.6      7.5     1.03      7.3         0/0ms
review fixtures: M4-T4a                      ok                121.5   1074.0     41.2     1.00     41.2         0/0ms
review fixtures: M4-T4b                      ok                127.0    981.9     42.8     1.00     42.8         0/0ms
review fixtures: M4-T6                       ok                 50.8    461.1     14.4     1.02     14.1         0/0ms
review fixtures: M4-T8e                      ok                149.2   1255.3     31.7     1.02     30.9         0/0ms
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok                 51.8    479.1     15.2     1.00     15.2         0/0ms
review fixtures: M5-F3a                      ok                 81.6    721.9     23.2     1.00     23.2         0/0ms
review fixtures: M5-F4                       ok                 54.3    457.1     13.6     1.02     13.4         0/0ms
review fixtures: M5-t0warm                   ok                 21.5    336.0      2.8     1.13      2.5         0/0ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok                 64.4    565.6     17.9     1.00     17.9         0/0ms
review fixtures: M5-T1b                      ok                 16.9    296.8      5.9     1.00      5.9         0/0ms
review fixtures: M5-T1c                      ok                 92.8    643.5     26.4     1.00     26.4         0/0ms
review fixtures: M5-T1d-d3                   ok                 47.6    368.0     15.7     1.03     15.2         0/0ms
review fixtures: M5-T1d                      ok                 39.7    501.0     10.6     1.00     10.6         0/0ms
review fixtures: M5-T1-f2                    ok                 38.9    410.1     12.3     1.02     12.0         0/0ms
review fixtures: M5-T2a                      ok                105.6   1105.9     30.3     1.00     30.3         0/0ms
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2d                      ok                 23.1    320.1      6.5     1.00      6.5         0/0ms
review fixtures: M5-T7b                      ok                  0.1    270.3      0.0     1.00      0.0         0/0ms
build of generated code                      ok                416.6   1563.2    249.6
conformance --profile quick                  ok                 10.0    765.4      7.3
determinism check (extract, lean twice, cmp) ok                307.4   1563.1    149.0
near-miss quick (11 programs, all compilers) ok                 16.2    274.2      3.7
diff --profile quick, fixtures + generated   ok                119.7   1146.4    140.8
evidence --all                               ok                111.9   1026.4    112.4
coverage rule (achates coverage)             ok                  5.7   1773.1      1.7
licenses of the public fixtures (achates licenses check) ok                 19.6   1772.8      4.4
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -    369.9
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   2.7  cpu   1.8  factor 1.00
  at    236.8  took   5.4  cpu   1.9  factor 1.01
  at    262.2  took   4.2  cpu   1.8  factor 1.00
  at    286.5  took   5.7  cpu   1.8  factor 1.00
  at    312.3  took   5.4  cpu   1.9  factor 1.00
  at    337.8  took   7.6  cpu   1.9  factor 1.00
  at    365.7  took   4.7  cpu   1.8  factor 1.00
  at    390.5  took   6.4  cpu   1.9  factor 1.00
  at    416.9  took   8.6  cpu   1.9  factor 1.01
  at    445.6  took   6.7  cpu   1.9  factor 1.00
  at    472.4  took  11.2  cpu   1.9  factor 1.00
  at    503.8  took   6.2  cpu   1.8  factor 1.00
  at    530.1  took   9.4  cpu   1.9  factor 1.04
  at    559.7  took   8.7  cpu   2.0  factor 1.05
  at    588.4  took   8.5  cpu   1.9  factor 1.04
  at    617.0  took   9.1  cpu   2.0  factor 1.07
  at    646.2  took   5.9  cpu   1.9  factor 1.02
  at    672.2  took   5.0  cpu   1.9  factor 1.03
  at    697.3  took   6.4  cpu   1.9  factor 1.01
  at    723.8  took   6.4  cpu   2.0  factor 1.06
  at    750.3  took   5.0  cpu   2.0  factor 1.05
  at    775.4  took   8.9  cpu   1.9  factor 1.00
  at    804.4  took   7.7  cpu   2.0  factor 1.06
  at    832.2  took   6.4  cpu   1.9  factor 1.04
  at    858.6  took   6.6  cpu   2.0  factor 1.06
  at    885.3  took   4.8  cpu   1.9  factor 1.02
  at    910.2  took   6.1  cpu   1.9  factor 1.04
  at    936.4  took   5.5  cpu   1.9  factor 1.00
  at    961.9  took   4.2  cpu   1.9  factor 1.00
  at    986.2  took   4.2  cpu   1.8  factor 1.00
  at   1010.6  took   5.0  cpu   1.8  factor 1.00
  at   1035.6  took   4.0  cpu   1.8  factor 1.00
  at   1059.7  took   3.3  cpu   1.8  factor 1.00
  at   1083.1  took   5.7  cpu   1.7  factor 1.00
  at   1108.8  took   5.9  cpu   1.9  factor 1.01
  at   1134.8  took   5.6  cpu   1.8  factor 1.00
  at   1160.4  took   9.3  cpu   1.9  factor 1.02
  at   1190.2  took   9.7  cpu   1.9  factor 1.00
  at   1220.7  took   8.2  cpu   1.9  factor 1.02
  at   1249.1  took   5.9  cpu   1.8  factor 1.00
  at   1275.3  took  10.0  cpu   1.9  factor 1.03
  at   1305.3  took   6.7  cpu   2.1  factor 1.10
  at   1332.2  took   6.2  cpu   1.8  factor 1.00
  at   1358.5  took   8.6  cpu   2.0  factor 1.05
  at   1387.3  took   7.4  cpu   1.9  factor 1.02
  at   1414.7  took   6.8  cpu   1.9  factor 1.04
  at   1441.6  took   6.1  cpu   1.9  factor 1.03
  at   1468.9  took   8.0  cpu   2.1  factor 1.13
  at   1497.4  took   7.2  cpu   1.8  factor 1.00
  at   1524.9  took   5.1  cpu   1.8  factor 1.00
  at   1550.3  took   5.4  cpu   1.8  factor 1.00
  at   1569.3  took   4.1  cpu   2.0  factor 1.09
total FAILED, over budget wall=1569.3 budget=600 limit=1800.0 C=2435.5 f=1.00 judged=2435.5 Q=4/1 S=2400.0 (wall over the budget)
```

### Timestamped host samples

```text
2026-10-10T08:52:13+00:00 43.81 33.00 25.41 55/2149 20990
2026-10-10T08:52:53+00:00 45.02 34.67 26.29 60/2146 22840
2026-10-10T08:55:18+00:00 31.77 33.43 27.07 46/1969 35814
2026-10-10T08:57:15+00:00 30.28 32.39 27.43 46/1957 85541
2026-10-10T08:59:38+00:00 44.08 37.15 29.89 50/2073 191731
2026-10-10T09:01:23+00:00 43.81 39.98 31.74 34/2060 217619
2026-10-10T09:03:21+00:00 39.62 39.76 32.63 58/1994 227999
2026-10-10T09:05:08+00:00 41.54 40.14 33.55 52/2047 233523
2026-10-10T09:06:55+00:00 36.44 39.66 34.14 34/1990 248417
2026-10-10T09:08:43+00:00 23.39 33.96 32.70 16/1818 271694
2026-10-10T09:11:25+00:00 26.93 30.97 31.74 38/1853 292302
2026-10-10T09:13:18+00:00 34.80 32.20 32.07 34/1876 304426
2026-10-10T09:15:02+00:00 41.42 35.15 33.13 42/1978 310648
2026-10-10T09:17:00+00:00 32.83 34.79 33.29 23/1873 326239
```

## Handoff

Per the operator's explicit scope, no `AFFECTED=1 make deep` runs in this session. The operator starts that foreground run when M5-T2c releases the host, with the original counts and limits; the scale generator remains NOT RUN as planned. The task stays under Tasks in progress. Its full Done line and the round-2 request (`docs/reviews/M5-T1d.md`, `main...M5-T1d`) follow the deep result. That request should include this activation's goldens/evidence and the deterministic N4 test repair beside round-1 F1's existing repair/results. The reviewer file's rejected round-1 status is retained until that request.

## Final record pre-commit T0

PASS, W 31.6 s, judged CPU 11.7 / 240 s share, f = 1.00, four CPUs. Every step ok; no source, fixture or golden changed after the gate.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.8        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.4    165.2      0.3
achates fixtures lint                        ok                  2.8    164.8      0.9
achates fixtures build (--affected)          ok                  2.6    161.9      1.2
achates fixtures list                        ok                  2.6    159.1      1.3
golden IR and Lean of the fixtures (--affected) ok                  3.5    156.5      1.0
lake build AchatesExec                       ok                  0.5    171.4      0.0
achates diff --affected --profile smoke      ok                  3.4    152.8      0.7
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -      5.8
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   5.5  cpu   1.8  factor 1.00
total ok wall=31.6 budget=60 limit=180.0 C=11.7 f=1.00 judged=11.7 Q=4/1 S=240.0
```
