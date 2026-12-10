## M6-T1c — post-activation step (4), lane-T gate green (2026-10-22)

Automatic merge `808e03a4d` of main `df64c54c3` (M6-F3's fourteen cases),
then separate rule-5 audit `86fe3a2c2`. Lane T: nproc 4, cpuset `0,2,4,6`,
Q4/1, 7 GiB; each command alone in the foreground. Acceptance modules
PASS, W0.353 s, up to date. No affected deep in this scoped gate step.

R12 **PASS, exit 0**, once in the foreground on `86fe3a2c2`, W420.670 s
(04:08:43.699 to 04:15:44.370 UTC), nothing else timed beside it. Baseline:
80 methods, 139 operations, 4 packages; the prior missing-case notice is gone.
All nine plants complete with zero kept results differing from fresh runs.
The deliberately wrong arithmetic and renamed-operation build errors in the log
are the expected plants; the proof's final line confirms every retained result
matches a fresh run. Load start/end 1.05/5.62 (1-minute); lane T unchanged.

One foreground **`make gate` PASS, exit 0 (`total ok`)** on `86fe3a2c2`,
04:15:53.115 to 04:27:16.158 UTC. All **147 check rows / 124 review sets**
ok, **21 memoized** (126 fresh); no failed row, set over cap, cancellation,
reader refusal or wall-limit end. Tier **W682.5/1800 s**, budget 600 s;
**C2176.9 CPU s, f1.00, judged2176.9/S2400 CPU s, Q4/1**. Wall exceeds
600 s, judged CPU is within its share: green under CLAUDE.md / PLAN 10.3(8),
no rerun. Command W683.041 s. Probe factors 1.00–1.19 across 25 readings;
load start/end 5.57/4.46 (1-minute), 7 GiB, CPUs `0,2,4,6`, nothing else
timed beside the gate.

Conformance: 139 operations, zero failed. Differential: 14,453 methods in
1,403 units, 2,844,277 rows, zero mismatches/timeouts/crashes/errors, 14,273
memoized methods. Evidence: 12,563/12,563 pass; 1,992 saved results equal,
zero stale/missing. All three activated catalog sets and this task's review
set pass. No MutationNativeTraceTest / known native-trace stop occurred.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.6        -        -
install the achates command                  ok                  0.1   1797.2      0.2
achates fixtures lint                        ok                  0.3   1795.8      0.5
achates fixtures build                       ok                  1.0   1795.4      1.9
achates fixtures list                        ok                  0.5   1794.3      0.6
no forbidden keyword in AchatesExec          ok                  0.0   1793.8      0.0
mutation runner self-test                    ok                 33.2   1793.8     51.8
deep verdict judge self-test                 ok                  0.6   1760.5      1.1
make check-promise                           ok                  0.0   1759.8      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.7      0.0
gradle build                                 ok                302.3   1795.8      3.7
golden IR and Lean of the fixtures           ok                  1.9   1261.4      2.3
JDK/Kotlin model closure (49 roots)          ok                  1.3   1251.5      1.2
make check-roles                             ok                  3.3   1314.9      2.2
review fixtures: C1-codecache-f1             ok                 25.9   1401.2     24.3     1.13     21.4         6/6ms
review fixtures: C1-N1                       ok                 29.9   1572.8     26.2     1.08     24.1        10/6ms
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok                  9.6   1267.7      8.3     1.09      7.5         4/1ms
review fixtures: C1-S4                       ok                  9.1   1270.7      7.5     1.09      6.8         4/2ms
review fixtures: C1-S5-f1                    ok                 17.5   1513.1     18.9     1.09     17.2        11/6ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 20.3   1622.1     13.4     1.11     12.0       69/46ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                 15.9   1638.2     16.0
review fixtures: M1-T2                       ok                  8.9   1467.3     10.3     1.13      9.1         6/4ms
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 21.8   1482.4     19.1     1.08     17.5       22/13ms
review fixtures: M2-S1                       ok                 15.1   1321.9     18.3
review fixtures: M2-T1a                      ok                 20.5   1487.6     20.3
review fixtures: M2-T1c                      ok                  9.8   1458.3      7.0     none      7.0         2/0ms
review fixtures: M2-T1d                      ok                 15.5   1653.9     20.3
review fixtures: M2-T1e                      ok                 15.2   1672.0     19.3
review fixtures: M2-T2a                      ok                 10.5   1468.9     11.8     1.13     10.4         8/5ms
review fixtures: M2-T2b                      ok                 24.1   1493.3     23.1     1.08     21.2       26/16ms
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 18.9   1672.0     21.5     1.05     20.3         8/8ms
review fixtures: M2-T6a                      ok                 20.1   1349.5     15.5     1.08     14.3       51/36ms
review fixtures: M3-D2spike                  ok                 22.4   1409.0     23.4     1.13     20.7         3/3ms
review fixtures: M3-R2                       ok                 15.7   1315.2     11.3     1.07     10.5        12/6ms
review fixtures: M3-S1                       ok                  9.3   1270.9     10.8     1.09      9.8         4/2ms
review fixtures: M3-T11                      ok                 12.0   1299.2     10.2     1.08      9.5         3/3ms
review fixtures: M3-T12                      ok                 34.2   1460.4     12.4     1.11     11.2        10/6ms
review fixtures: M3-T13a                     ok                 47.7   1652.8     29.0     1.11     26.0       86/58ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2   1186.9      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                 11.2   1184.3     19.7
review fixtures: M3-T1c                      ok                  9.3   1280.1     13.9     none     13.9        10/5ms
review fixtures: M3-T3a                      ok                 11.8   1185.8     12.4
review fixtures: M3-T3b                      ok                 36.3   1466.8     34.0     1.11     30.6        12/7ms
review fixtures: M3-T3c                      ok                 24.3   1250.8     22.8
review fixtures: M3-T4a                      ok                 27.9   1495.4     24.1     1.08     22.2       30/17ms
review fixtures: M3-T6                       ok                 17.8   1590.7     22.3     1.08     20.5         0/0ms
review fixtures: M4-F2                       ok                  5.9   1192.9      5.8
review fixtures: M4-F4                       ok                 10.7   1192.9      9.9
review fixtures: M4                          ok                 15.5   1193.4     13.9
review fixtures: M4-T15a                     ok                  3.5   1196.5      3.5
review fixtures: M4-T15b                     ok                  5.3   1198.8      5.1
review fixtures: M4-T16b                     ok                  4.2   1200.9      4.2
review fixtures: M4-T16c                     ok                  9.9   1280.9      7.7     none      7.7        10/5ms
review fixtures: M4-T16d                     ok                 25.6   1358.6     14.8     1.10     13.3       91/65ms
review fixtures: M4-T1a                      ok                  3.7   1204.9      3.3
review fixtures: M4-T1c                      ok                  4.5   1209.5      4.3
review fixtures: M4-T1d                      ok                 12.8   1211.8     12.5
review fixtures: M4-T1e                      ok                  4.9   1259.3      4.5     none      4.5         0/0ms
review fixtures: M4-T2a                      ok                 22.9   1216.0     21.1
review fixtures: M4-T2b                      ok                 35.9   1221.8     33.1
review fixtures: M4-T3a                      ok                 16.0   1438.2     13.6     1.11     12.2         2/1ms
review fixtures: M4-T3b                      ok                  3.4   1254.4      3.2     none      3.2         0/0ms
review fixtures: M4-T4a                      ok                 20.7   1379.5     18.1     1.12     16.1       26/15ms
review fixtures: M4-T4b                      ok                 26.2   1422.1     23.5     1.08     21.7         4/1ms
review fixtures: M4-T6                       ok                 10.2   1222.2     10.5
review fixtures: M4-T8e                      ok                 16.4   1226.0     14.8
review fixtures: M5-deeprow-f1               ok                 10.2   1287.1      9.5     none      9.5         4/2ms
review fixtures: M5-diffmemo                 ok                 14.5   1306.7     12.4     none     12.4         2/0ms
review fixtures: M5-F3a                      ok                 14.0   1329.3     13.2     none     13.2         1/0ms
review fixtures: M5-F3b-f1                   ok                  3.2   1254.9      3.1     none      3.1         0/0ms
review fixtures: M5-F3b-f2                   ok                 13.0   1311.4     17.7     1.07     16.5        12/6ms
review fixtures: M5-F3b-f3                   ok                 18.7   1426.0     23.6     1.08     21.8         5/2ms
review fixtures: M5-F3b                      ok                 22.0   1592.3     24.5     1.08     22.5         0/0ms
review fixtures: M5-F4                       ok                 25.2   1251.5     23.1
review fixtures: M5-t0warm                   ok                  3.3   1258.0      1.3     none      1.3         0/0ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok                 15.0   1330.2     14.6     none     14.6         1/0ms
review fixtures: M5-T1a                      ok                  9.2   1287.1      8.4     none      8.4         1/0ms
review fixtures: M5-T1b                      ok                  2.8   1257.2      3.1     none      3.1         0/0ms
review fixtures: M5-T1c                      ok                 14.8   1332.9     13.3     1.08     12.3         3/1ms
review fixtures: M5-T1d-d3                   ok                  8.9   1289.2      8.9     1.08      8.2         1/2ms
review fixtures: M5-T1d                      ok                 12.3   1301.7     11.0     none     11.0         2/0ms
review fixtures: M5-T1-f1                    ok                 27.5   1428.8     24.8     1.08     23.0         5/2ms
review fixtures: M5-T1-f2                    ok                 10.1   1226.2      8.9
review fixtures: M5-T2a                      ok                 21.5   1243.5     19.1
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok                 27.5   1510.3     26.5     1.09     24.2       21/11ms
review fixtures: M5-T2d                      ok                  4.6   1248.2      4.0
review fixtures: M5-T2-f1                    ok                 19.2   1448.3     18.3     1.11     16.4         4/2ms
review fixtures: M5-T7b                      ok                  0.0   1248.5      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  1.8   1251.5      2.0     none      2.0         0/0ms
review fixtures: M6-F1                       ok                 12.0   1334.1     12.5     1.08     11.5         3/1ms
review fixtures: M6-F2                       ok                 18.8   1506.6     17.5     1.09     16.0        16/9ms
review fixtures: M6-F4                       ok                 16.1   1529.4     18.0     1.10     16.4         7/3ms
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake7                   ok                 21.2   1430.3     19.3     1.08     17.8         5/2ms
review fixtures: M6-flake8                   ok                 25.3   1375.0     17.5     1.10     15.8       68/45ms
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok                 32.2   1542.7     29.1     1.10     26.4        15/9ms
review fixtures: M6-G5                       ok                  6.3   1261.4      5.6     none      5.6         1/0ms
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok                  0.5   1249.1      0.5     none      0.5         0/0ms
review fixtures: M6-P1-f1-p7                 ok                 21.8   1407.1     17.3     1.13     15.2         3/3ms
review fixtures: M6-P1-f1                    ok                 24.8   1385.1     20.4     1.12     18.1       27/18ms
review fixtures: M6-r12-f1                   ok                  0.2   1249.5      0.2     none      0.2         0/0ms
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-T1a                      ok                 27.5   1250.0     29.0
review fixtures: M6-T1b                      ok                 17.2   1386.4     15.5     1.12     13.8         3/3ms
review fixtures: M6-T1c                      ok                 10.8   1601.7      8.8     none      8.8        15/7ms
review fixtures: M6-T1d                      ok                 23.6   1530.4     24.3     1.10     22.1         7/3ms
review fixtures: M6-T1e                      ok                 10.0   1276.7      8.7     1.09      7.9         9/4ms
review fixtures: M6-T2a                      ok                 28.7   1605.0     26.1     1.08     24.0       22/13ms
review fixtures: M6-T2b                      ok                 15.9   1317.8     11.9     1.07     11.1        12/6ms
review fixtures: M6-T2d                      ok                 29.7   1360.1     18.5     1.08     17.1       95/66ms
review fixtures: M6-T2g                      ok                 11.0   1292.0     10.4     1.08      9.7         1/2ms
review fixtures: M6-T2h                      ok                  2.5   1254.2      2.5     none      2.5         0/0ms
review fixtures: M6-T3a                      ok                  9.0   1266.4      8.3     none      8.3         2/1ms
review fixtures: M6-T3b                      ok                  9.8   1277.8      8.2     1.09      7.5        10/5ms
review fixtures: M6-T4a                      ok                 15.9   1395.6     14.7     1.13     13.0         6/6ms
review fixtures: M6-T4b-f1                   ok                 19.6   1458.1     17.4     1.11     15.6         5/2ms
review fixtures: M6-T4b                      ok                 39.6   1570.1     35.1     1.08     32.2       18/12ms
review fixtures: M6-T5                       ok                  2.7   1254.2      2.5     none      2.5         0/0ms
build of generated code                      ok                 44.4   1672.0     69.7
keys: the proof's reading of the reports     ok                 10.9   1298.2     11.0
conformance --profile quick                  ok                  2.7   1656.7      4.0
determinism check (extract, lean twice, cmp) ok                 46.4   1576.1     89.3
near-miss quick (11 programs, all compilers) ok                  2.1   1186.6      2.1
diff --profile quick, fixtures + generated   ok                 35.1   1627.6     86.0
evidence --all                               ok                 34.8   1369.1     71.3
coverage rule (achates coverage)             ok                  1.8   1793.8      0.9
licenses of the public fixtures (achates licenses check) ok                  4.2   1793.8      2.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok                 51.7   1169.9     21.8     none     21.8         0/0ms
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -    281.2
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    127.9  took   0.7  cpu   0.8  factor 1.05
  at    148.7  took   1.1  cpu   0.9  factor 1.11
  at    169.8  took   1.3  cpu   0.9  factor 1.13
  at    191.2  took   1.2  cpu   0.9  factor 1.11
  at    212.4  took   1.0  cpu   0.9  factor 1.08
  at    233.5  took   0.8  cpu   0.9  factor 1.08
  at    254.4  took   1.8  cpu   1.0  factor 1.19
  at    276.2  took   1.1  cpu   0.9  factor 1.10
  at    297.3  took   1.2  cpu   0.9  factor 1.09
  at    318.6  took   1.4  cpu   0.9  factor 1.08
  at    340.0  took   1.4  cpu   0.9  factor 1.13
  at    361.5  took   1.2  cpu   0.9  factor 1.11
  at    382.7  took   1.0  cpu   0.9  factor 1.08
  at    403.8  took   1.5  cpu   0.9  factor 1.13
  at    425.3  took   1.1  cpu   0.9  factor 1.12
  at    446.4  took   1.7  cpu   0.9  factor 1.10
  at    468.2  took   1.0  cpu   0.9  factor 1.08
  at    489.2  took   1.4  cpu   0.9  factor 1.07
  at    510.7  took   1.0  cpu   0.9  factor 1.08
  at    531.8  took   1.1  cpu   0.9  factor 1.09
  at    552.9  took   1.2  cpu   0.9  factor 1.06
  at    574.2  took   1.2  cpu   0.9  factor 1.09
  at    595.4  took   1.0  cpu   0.9  factor 1.10
  at    616.4  took   1.0  cpu   0.9  factor 1.09
total ok wall=682.5 budget=600 limit=1800.0 C=2176.9 f=1.00 judged=2176.9 Q=4/1 S=2400.0 (wall over the budget)
```

Gate step Done; requested round 2 next, `main...M6-T1c`. Exact command/log/
load/lane records: `docs/notes/m6-t1c-post-activation-step4-resume.md`.
