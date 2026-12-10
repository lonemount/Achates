# M6-T1c — lane-T gate before round 3 (2026-10-22)

Append this T1 entry to docs/runs/M6.md through triage's allowed path.
Builder-trusted cannot edit docs/runs/**. This scoped gate follows the
reviewer activation update at 005329c44; earlier deep and gate records
remain historical.

One foreground `make gate` on `005329c44b6af41fad2e94f9cf57b00f76b4d603`,
main `248b7a665` an unchanged ancestor; nproc 4, cpuset `0,2,4,6`,
Q4/1, 7 GiB, nothing else timed beside it. PASS, exit 0, total ok,
153 check rows / 130 review sets all ok (23 memoized, 130 fresh).
Tier W679.9/1800 s, C2116.9/f1.00 = judged2116.9/S2400 CPU s;
wall over the 600 s budget, CPU within share. No set over cap,
cancellation, limit end or rerun. Command W680.542 s, 10:55:33.768
to 11:06:54.336 UTC. Load start/end 0.52/2.77; factors 1.00–1.17.

Differential 14,517 methods / 2,859,663 rows, zero mismatches/timeouts/
crashes; evidence 12,792/12,792 pass, 2,023 saved results equal,
zero stale/missing. The repaired M6-F5 and M4-T2a review rows are ok;
M3-T4a and M6-T1c also ok. Round 3 next; the request remains
`status: requested`, `main...M6-T1c`. No affected-deep rerun here.
Full metadata/log and commit checks: docs/notes/m6-t1c-round3-gate.md
and its data directory.

```
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.6        -        -
install the achates command                  ok                  1.6   1797.2      1.7
achates fixtures lint                        ok                  0.3   1794.3      0.5
achates fixtures build                       ok                  1.1   1793.9      2.1
achates fixtures list                        ok                  0.5   1792.7      0.7
no forbidden keyword in AchatesExec          ok                  0.0   1792.2      0.0
mutation runner self-test                    ok                 19.1   1792.2     47.3
deep verdict judge self-test                 ok                  0.3   1773.0      1.0
make check-promise                           ok                  0.0   1772.6      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.7      0.0
gradle build                                 ok                  8.4   1794.3      3.7
golden IR and Lean of the fixtures           ok                  1.8   1271.4      2.3
JDK/Kotlin model closure (49 roots)          ok                  1.3   1264.3      1.2
make check-roles                             ok                  3.8   1318.6      2.7
review fixtures: C1-codecache-f1             ok                 25.6   1436.0     24.1     1.05     22.8       28/23ms
review fixtures: C1-N1                       ok                 27.8   1414.6     25.7     1.08     23.6       32/26ms
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok                  7.9   1278.3      8.1     none      8.1         8/9ms
review fixtures: C1-S4                       ok                  7.7   1285.4      7.4     none      7.4         8/6ms
review fixtures: C1-S5-f1                    ok                 33.5   1560.2     20.1     1.12     17.9       76/46ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 14.7   1591.9     13.2     1.10     11.9       29/24ms
review fixtures: M1-S2                       ok                  6.0   1416.3      7.7     1.09      7.0        11/9ms
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.2   1644.2      0.1
review fixtures: M1-T2                       ok                 11.2   1526.5     10.8     1.13      9.5        12/8ms
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 21.7   1670.7     18.9     1.08     17.5       21/16ms
review fixtures: M2-S1                       ok                 15.6   1334.3     18.3
review fixtures: M2-T1a                      ok                 25.1   1670.8     21.9
review fixtures: M2-T1c                      ok                  5.9   1485.0      6.8     none      6.8         7/5ms
review fixtures: M2-T1d                      ok                  0.2   1645.5      0.1
review fixtures: M2-T1e                      ok                  0.1   1648.8      0.1
review fixtures: M2-T2a                      ok                 12.7   1646.3     12.3     none     12.3         5/2ms
review fixtures: M2-T2b                      ok                 24.2   1670.8     23.3     1.08     21.6       22/16ms
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok                 16.8   1343.3     14.9     1.07     13.9       13/10ms
review fixtures: M3-D2spike                  ok                 23.1   1386.6     23.3     1.10     21.1       19/14ms
review fixtures: M3-R2                       ok                 13.5   1327.3     11.0     none     11.0        13/7ms
review fixtures: M3-S1                       ok                  8.2   1302.0     10.7     none     10.7         9/6ms
review fixtures: M3-T11                      ok                 13.6   1314.1     10.2     1.09      9.4       20/15ms
review fixtures: M3-T12                      ok                 49.8   1562.7     12.7     1.12     11.3       91/57ms
review fixtures: M3-T13a                     ok                 45.7   1608.7     30.9     1.04     29.6      103/88ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2   1196.5      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                 10.5   1193.5     19.7
review fixtures: M3-T1c                      ok                  8.8   1343.3     13.9     none     13.9         9/8ms
review fixtures: M3-T3a                      ok                 11.9   1196.1     12.4
review fixtures: M3-T3b                      ok                 52.9   1645.0     36.1     1.10     32.6     136/110ms
review fixtures: M3-T3c                      ok                 43.4   1262.4     41.5
review fixtures: M3-T4a                      ok                 26.5   1442.9     24.3     1.05     23.0       20/15ms
review fixtures: M3-T6                       ok                 24.7   1389.1     23.0     1.10     20.8       19/13ms
review fixtures: M4-F2                       ok                  5.8   1199.4      5.8
review fixtures: M4-F4                       ok                 10.4   1200.9     10.0
review fixtures: M4                          ok                 12.0   1202.0     11.1
review fixtures: M4-T15a                     ok                  4.1   1206.2      3.6
review fixtures: M4-T15b                     ok                  5.3   1206.4      5.1
review fixtures: M4-T16b                     ok                  4.3   1210.6      4.2
review fixtures: M4-T16c                     ok                  8.0   1286.6      7.6     none      7.6         9/7ms
review fixtures: M4-T16d                     ok                 14.6   1361.3     14.0     1.10     12.7         8/7ms
review fixtures: M4-T1a                      ok                  3.4   1214.1      3.3
review fixtures: M4-T1c                      ok                  4.5   1218.7      4.3
review fixtures: M4-T1d                      ok                 12.3   1219.0     12.4
review fixtures: M4-T1e                      ok                  4.9   1270.8      4.4     1.01      4.3         7/5ms
review fixtures: M4-T2a                      ok                 21.9   1221.5     20.9
review fixtures: M4-T2b                      ok                 35.2   1231.9     33.1
review fixtures: M4-T3a                      ok                 28.9   1515.1     14.3     1.17     12.2       29/22ms
review fixtures: M4-T3b                      ok                  3.3   1275.6      3.2     none      3.2         4/6ms
review fixtures: M4-T4a                      ok                 16.8   1394.2     17.6     1.08     16.2       15/11ms
review fixtures: M4-T4b                      ok                 25.2   1486.0     23.0     1.07     21.4       29/24ms
review fixtures: M4-T6                       ok                 10.5   1232.2     10.4
review fixtures: M4-T8e                      ok                 16.3   1235.5     14.7
review fixtures: M5-deeprow-f1               ok                  9.6   1280.6      9.3     none      9.3       10/11ms
review fixtures: M5-diffmemo                 ok                 15.3   1333.6     12.2     1.07     11.4        15/9ms
review fixtures: M5-F3a                      ok                 14.8   1305.2     13.2     none     13.2       18/16ms
review fixtures: M5-F3b-f1                   ok                  3.6   1265.5      3.4     none      3.4         1/0ms
review fixtures: M5-F3b-f2                   ok                 12.6   1314.7     17.7     1.09     16.3       18/14ms
review fixtures: M5-F3b-f3                   ok                 38.0   1526.0     26.0     1.13     22.9       40/30ms
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                 24.4   1270.4     23.1
review fixtures: M5-t0warm                   ok                  4.5   1300.4      1.3     none      1.3         7/5ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok                 19.2   1346.6     14.7     1.07     13.7       16/13ms
review fixtures: M5-T1a                      ok                  9.4   1290.2      8.4     1.14      7.3        13/8ms
review fixtures: M5-T1b                      ok                  3.1   1265.8      3.2     none      3.2         1/0ms
review fixtures: M5-T1c                      ok                 17.5   1351.3     13.2     1.10     11.9       14/11ms
review fixtures: M5-T1d-d3                   ok                  8.9   1293.7      9.0     1.14      7.8        11/6ms
review fixtures: M5-T1d                      ok                 12.9   1318.2     10.9     1.09     10.0        14/7ms
review fixtures: M5-T1-f1                    ok                 24.8   1449.9     24.6     1.05     23.2       20/14ms
review fixtures: M5-T1-f2                    ok                 10.0   1245.7      8.7
review fixtures: M5-T2a                      ok                 21.2   1253.5     19.1
review fixtures: M5-T2b                      ok                  6.5   1272.1      5.7     1.01      5.6         7/5ms
review fixtures: M5-T2c                      ok                 44.5   1633.4     27.7     1.10     25.0     143/117ms
review fixtures: M5-T2d                      ok                  4.5   1258.1      4.0
review fixtures: M5-T2-f1                    ok                 18.8   1398.7     17.7     1.08     16.3       17/14ms
review fixtures: M5-T7b                      ok                  0.0   1258.3      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  2.1   1266.6      2.0     1.01      2.0         2/1ms
review fixtures: M6-F1                       ok                 13.0   1424.9     12.4     1.09     11.3       15/13ms
review fixtures: M6-F2                       ok                 18.5   1361.9     17.6     1.10     15.9        12/9ms
review fixtures: M6-F4                       ok                 19.9   1363.4     18.6     1.10     16.9       13/10ms
review fixtures: M6-F5                       ok                 34.8   1643.7     22.7     1.14     19.7       77/60ms
review fixtures: M6-F7                       ok                 13.2   1313.6     10.9     1.09     10.0       20/15ms
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok (memoized)       0.0        -        -
review fixtures: M6-flake7                   ok                 19.7   1453.1     19.1     1.05     18.1       15/11ms
review fixtures: M6-flake8                   ok                 23.6   1577.0     18.8     1.04     17.9       33/24ms
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok                 31.8   1487.9     29.1     1.04     27.9       36/30ms
review fixtures: M6-G4-r                     ok                 29.1   1479.1     26.4     1.04     25.2       35/31ms
review fixtures: M6-G4                       ok                 18.4   1433.3     16.5     1.09     15.0       14/10ms
review fixtures: M6-G5                       ok                  5.9   1277.5      5.6     none      5.6         7/8ms
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok                  0.6   1258.9      0.5     none      0.5         0/0ms
review fixtures: M6-P1-f1-p7                 ok                 20.0   1456.0     16.8     1.05     15.9       14/11ms
review fixtures: M6-P1-f1                    ok                 21.0   1410.2     20.3     1.08     18.7       22/18ms
review fixtures: M6-r12-f1                   ok                  0.2   1259.4      0.2     none      0.2         0/0ms
review fixtures: M6-S1-f2                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-T1a                      ok                 28.2   1260.2     29.7
review fixtures: M6-T1b                      ok                 17.5   1379.6     15.6     1.10     14.1        14/9ms
review fixtures: M6-T1c                      ok                 14.5   1300.2     12.9     1.14     11.3       18/11ms
review fixtures: M6-T1d                      ok                 25.5   1588.8     24.7     1.04     23.5       34/30ms
review fixtures: M6-T1e                      ok                  8.7   1284.6      8.6     none      8.6        11/8ms
review fixtures: M6-T2a                      ok                 27.1   1587.6     26.1     1.04     24.9       32/27ms
review fixtures: M6-T2b                      ok                 12.8   1364.2     11.7     1.10     10.6         9/8ms
review fixtures: M6-T2d                      ok                 17.6   1460.7     17.8     1.04     17.0       17/15ms
review fixtures: M6-T2g                      ok                 11.3   1410.2     10.4     none     10.4        12/9ms
review fixtures: M6-T2h                      ok                  2.3   1262.8      2.4     none      2.4         4/2ms
review fixtures: M6-T3a                      ok                 14.3   1467.7     14.0     1.04     13.4       18/18ms
review fixtures: M6-T3b                      ok                  8.8   1295.6      8.2     1.14      7.2         9/4ms
review fixtures: M6-T4a                      ok                 15.8   1377.1     15.0     1.10     13.6        14/9ms
review fixtures: M6-T4b-f1                   ok                 17.3   1411.7     16.9     1.08     15.5       15/12ms
review fixtures: M6-T4b                      ok                 44.7   1512.6     35.1     1.07     32.6       48/36ms
review fixtures: M6-T5                       ok                  2.7   1269.5      2.5     1.01      2.5         4/3ms
build of generated code                      ok                 40.1   1670.8     45.4
keys: the proof's reading of the reports     ok                 12.3   1326.4     10.9
conformance --profile quick                  ok                  4.3   1648.6      3.9
determinism check (extract, lean twice, cmp) ok                 68.1   1553.2     92.2
near-miss quick (11 programs, all compilers) ok                  2.2   1261.7      2.1
diff --profile quick, fixtures + generated   ok                 42.9   1630.6     85.7
evidence --all                               ok                 36.9   1563.2     72.0
coverage rule (achates coverage)             ok                  1.1   1792.2      0.9
licenses of the public fixtures (achates licenses check) ok                  2.5   1792.2      2.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok                 51.8   1173.6     22.5     none     22.5         0/0ms
gradle daemons                               accounting            -        -     21.7
the gate's own shell                         accounting            -        -    199.0
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    129.1  took   0.9  cpu   0.9  factor 1.08
  at    150.1  took   1.0  cpu   0.9  factor 1.12
  at    171.1  took   1.1  cpu   0.9  factor 1.14
  at    192.3  took   1.6  cpu   0.9  factor 1.10
  at    214.0  took   1.0  cpu   0.9  factor 1.10
  at    235.1  took   1.1  cpu   0.8  factor 1.04
  at    256.2  took   1.7  cpu   0.9  factor 1.12
  at    277.9  took   1.3  cpu   0.9  factor 1.13
  at    299.3  took   1.6  cpu   0.9  factor 1.17
  at    321.0  took   1.0  cpu   0.9  factor 1.07
  at    342.1  took   1.2  cpu   0.8  factor 1.04
  at    363.3  took   0.9  cpu   0.8  factor 1.05
  at    384.2  took   1.3  cpu   0.9  factor 1.09
  at    405.5  took   1.0  cpu   0.9  factor 1.08
  at    426.6  took   1.6  cpu   0.9  factor 1.10
  at    448.3  took   1.2  cpu   0.9  factor 1.10
  at    469.6  took   1.1  cpu   0.9  factor 1.07
  at    490.7  took   1.0  cpu   0.9  factor 1.09
  at    511.8  took   1.0  cpu   0.9  factor 1.14
  at    532.9  took   0.9  cpu   0.8  factor 1.01
  at    553.8  took   1.3  cpu   0.9  factor 1.09
  at    575.1  took   1.1  cpu   0.9  factor 1.10
  at    596.3  took   1.0  cpu   0.9  factor 1.08
  at    617.3  took   0.6  cpu   0.8  factor 1.03
total ok wall=679.9 budget=600 limit=1800.0 C=2116.9 f=1.00 judged=2116.9 Q=4/1 S=2400.0 (wall over the budget)
```
