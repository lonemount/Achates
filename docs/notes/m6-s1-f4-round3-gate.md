# M6-S1-f4: the lane-T gate before round 3

One foreground-equivalent `make gate` on lane T (nproc 4, cpuset.cpus.effective
`0,2,4,6`, Q4/1), on commit `4ae8209ad` (main `84b6139d4` merged at
`2faca7129`, rule 5's reading at `4ae8209ad`), 2026-10-21 21:40:13Z to
21:50:48Z. The Bash tool caps a call at 600 s, so the gate was started once,
detached (`setsid nohup make gate > /tmp/gate-r3.log`), and the session waited
for its pid in the foreground (`tail --pid`), so the session never stopped to
wait for it. Nothing else was timed beside it. 1-minute load: 2.49 at the start,
4.84 (5-minute 6.22) at about 590 s, 2.46 at the end.

Result: exit 0, `total ok`, wall 623.4 s (budget 600, limit 1800), raw CPU
1847.4 s, factor 1.00, judged 1847.4 of 2400 CPU s. The wall is over the budget
and the judged CPU is within its share, so it counts (CLAUDE.md). All 144 check
rows ok: 24 steps and 120 review sets (21 memoized), including
`review/M6-S1-f4` (wall 11.9 s, CPU 5.7 s). No set over its cap, nothing
cancelled or ended by the wall limit, no rerun. Probe factors 1.00 to 1.12.

Differential: 14,340/14,340 methods pass, 2,829,631 rows, 0 mismatches, 0 JVM
or model timeouts, 0 crashes. Evidence: 12,428/12,428 pass, 87 stops, all 1,956
stored results equal. Conformance, determinism, near-miss quick, coverage,
licenses and the generated-code build ok.

The gate's table, as printed:

```
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.5        -        -
install the achates command                  ok                  0.4   1796.7      0.3
achates fixtures lint                        ok                  0.6   1792.3      0.5
achates fixtures build                       ok                  1.7   1791.7      2.1
achates fixtures list                        ok                  0.5   1789.9      0.6
no forbidden keyword in AchatesExec          ok                  0.0   1789.4      0.0
mutation runner self-test                    ok                 22.5   1789.4     49.6
deep verdict judge self-test                 ok                  0.4   1766.8      1.1
make check-promise                           ok                  0.0   1766.3      0.0
lake build AchatesExec AchatesProof conformance ok                  7.1   1797.8     23.2
gradle build                                 ok                291.7   1792.3      3.7
golden IR and Lean of the fixtures           ok                  1.8   1302.4      2.3
JDK/Kotlin model closure (49 roots)          ok                  1.2   1293.1      1.2
make check-roles                             ok                  0.5   1337.1      0.3
review fixtures: C1-codecache-f1             ok                 19.6   1541.7     22.7     1.04     21.7         8/3ms
review fixtures: C1-N1                       ok                 23.7   1521.9     24.8     1.04     23.8        14/3ms
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok                  8.3   1304.9      7.4     none      7.4         8/2ms
review fixtures: C1-S5-f1                    ok                 25.4   1430.1     19.2     1.10     17.3       51/21ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 11.7   1606.3     13.0     none     13.0         0/0ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                 11.8   1615.9     15.4
review fixtures: M1-T2                       ok                 14.7   1454.0     10.5     none     10.5        14/6ms
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 31.6   1480.1     18.1     1.04     17.4         4/1ms
review fixtures: M2-S1                       ok                 15.0   1361.4     18.2
review fixtures: M2-T1a                      ok                  0.9   1481.1      0.1
review fixtures: M2-T1c                      ok                 13.3   1453.0      6.9     none      6.9        13/6ms
review fixtures: M2-T1d                      ok                 14.6   1659.7     19.8
review fixtures: M2-T1e                      ok                 14.3   1677.2     18.8
review fixtures: M2-T2a                      ok                 15.2   1468.2     11.2     1.04     10.7         2/0ms
review fixtures: M2-T2b                      ok                 32.1   1500.5     21.9     1.09     20.0         4/1ms
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 17.4   1677.2     20.6     1.05     19.6        15/5ms
review fixtures: M2-T6a                      ok                 15.0   1347.4     15.3     none     15.3        16/4ms
review fixtures: M3-D2spike                  ok                 17.9   1590.5     23.2     none     23.2         2/0ms
review fixtures: M3-R2                       ok                 14.3   1346.1     11.5     none     11.5        15/3ms
review fixtures: M3-S1                       ok                  9.8   1312.8     10.6     1.08      9.8        15/7ms
review fixtures: M3-T11                      ok                 11.7   1336.5     10.4     1.12      9.3         3/0ms
review fixtures: M3-T12                      ok                 70.7   1498.1     12.3     1.04     11.8       28/10ms
review fixtures: M3-T13a                     ok                 47.5   1660.1     28.0     1.01     27.7      105/45ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.1   1252.8      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                 11.7   1251.9     19.7
review fixtures: M3-T1c                      ok                 10.4   1311.7     14.3     1.08     13.2        15/7ms
review fixtures: M3-T3a                      ok                 12.1   1252.5     12.2
review fixtures: M3-T3b                      ok                 40.9   1495.2     33.5     1.04     32.1         4/1ms
review fixtures: M3-T3c                      ok                 27.7   1291.7     25.5
review fixtures: M3-T4a                      ok                 21.7   1584.2     23.9     1.09     21.8         2/0ms
review fixtures: M3-T6                       ok                 17.2   1560.4     21.5     1.04     20.5         1/0ms
review fixtures: M4-F2                       ok                  0.1   1253.0      0.1
review fixtures: M4-F4                       ok                 11.2   1255.7      9.7
review fixtures: M4                          ok                 11.6   1257.6     10.0
review fixtures: M4-T15a                     ok                  0.1   1257.8      0.1
review fixtures: M4-T15b                     ok                  4.8   1257.8      5.0
review fixtures: M4-T16b                     ok                  0.1   1258.1      0.1
review fixtures: M4-T16c                     ok                 10.0   1315.1      7.8     1.08      7.2        11/5ms
review fixtures: M4-T16d                     ok                 14.1   1366.0     13.9     none     13.9         7/1ms
review fixtures: M4-T1a                      ok                  3.1   1258.9      3.2
review fixtures: M4-T1c                      ok                  4.3   1263.3      4.2
review fixtures: M4-T1d                      ok                  0.3   1263.7      0.1
review fixtures: M4-T1e                      ok                  4.6   1300.4      4.4     none      4.4         1/0ms
review fixtures: M4-T2a                      ok                 12.0   1265.2     11.4
review fixtures: M4-T2b                      ok                  0.1   1265.4      0.1
review fixtures: M4-T3a                      ok                 14.2   1386.8     13.3     none     13.3         8/1ms
review fixtures: M4-T3b                      ok                  3.4   1301.1      3.3     none      3.3         2/0ms
review fixtures: M4-T4a                      ok                 17.8   1439.3     17.7     1.06     16.6        15/5ms
review fixtures: M4-T4b                      ok                 19.5   1603.9     22.8     1.05     21.6         1/0ms
review fixtures: M4-T6                       ok                  9.8   1267.7      9.6
review fixtures: M4-T8e                      ok                  0.1   1267.9      0.1
review fixtures: M5-deeprow-f1               ok                  9.5   1321.4      9.3     none      9.3         5/2ms
review fixtures: M5-diffmemo                 ok                 12.7   1372.5     12.3     1.06     11.5         3/0ms
review fixtures: M5-F3a                      ok                 13.1   1374.8     13.1     1.06     12.3         2/0ms
review fixtures: M5-F3b-f1                   ok                  3.2   1296.5      3.1     none      3.1         1/0ms
review fixtures: M5-F3b-f2                   ok                 14.2   1351.5     17.8     1.12     15.8        27/7ms
review fixtures: M5-F3b-f3                   ok                 20.2   1439.5     23.5     1.06     22.0        17/5ms
review fixtures: M5-F3b                      ok                 19.5   1572.4     22.4     1.09     20.5         0/0ms
review fixtures: M5-F4                       ok                 24.9   1292.9     23.2
review fixtures: M5-t0warm                   ok                  3.4   1297.6      1.3     none      1.3         1/0ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok                 12.6   1378.9     13.0     1.06     12.2         5/0ms
review fixtures: M5-T1a                      ok                 11.6   1314.0      8.4     1.08      7.8        17/7ms
review fixtures: M5-T1b                      ok                  3.1   1296.7      3.3     none      3.3         1/0ms
review fixtures: M5-T1c                      ok                 13.2   1387.1     13.1     none     13.1         8/1ms
review fixtures: M5-T1d-d3                   ok                  9.0   1324.3      8.8     none      8.8         5/2ms
review fixtures: M5-T1d                      ok                 11.9   1336.5     10.9     1.12      9.7         3/0ms
review fixtures: M5-T1-f1                    ok                 32.5   1513.8     23.8     1.04     22.9        12/2ms
review fixtures: M5-T1-f2                    ok                 10.0   1268.2      8.5
review fixtures: M5-T2a                      ok                 21.3   1289.7     19.3
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok                 20.4   1562.2     25.4     1.04     24.2         1/0ms
review fixtures: M5-T2d                      ok                  0.1   1289.9      0.1
review fixtures: M5-T2-f1                    ok                 21.0   1395.9     18.0     1.10     16.3       32/13ms
review fixtures: M5-T7b                      ok                  0.0   1290.1      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  1.9   1293.4      2.0     none      2.0         1/0ms
review fixtures: M6-F1                       ok                 11.6   1324.5     12.4     none     12.4         6/2ms
review fixtures: M6-F2                       ok                 25.2   1404.4     17.8     1.10     16.1       60/26ms
review fixtures: M6-F4                       ok                 19.4   1373.7     18.5     1.06     17.4         7/1ms
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok                 26.7   1543.1     27.7     1.04     26.4         8/3ms
review fixtures: M6-G5                       ok                  5.9   1302.8      5.6     none      5.6         3/0ms
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok                  0.5   1290.8      0.5     none      0.5         0/0ms
review fixtures: M6-P1-f1-p7                 ok                 17.5   1594.6     16.8     1.05     15.9         3/0ms
review fixtures: M6-P1-f1                    ok                 20.9   1516.2     20.1     1.04     19.3        15/4ms
review fixtures: M6-r12-f1                   ok                  0.2   1291.2      0.2     none      0.2         0/0ms
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f4                    ok                 11.9   1359.6      5.7     1.12      5.0        15/4ms
review fixtures: M6-T1a                      ok                 25.9   1291.4     27.6
review fixtures: M6-T1b                      ok                 25.0   1421.2     15.7     1.10     14.2       74/33ms
review fixtures: M6-T1d                      ok                 22.5   1552.7     24.0     1.04     22.9         5/1ms
review fixtures: M6-T1e                      ok                  8.9   1331.7      8.7     1.12      7.8         4/0ms
review fixtures: M6-T2a                      ok                 21.8   1612.4     24.8     1.05     23.6         2/1ms
review fixtures: M6-T2b                      ok                 17.4   1354.0     12.0     1.12     10.7        28/7ms
review fixtures: M6-T2d                      ok                 16.1   1530.1     18.0     1.04     17.2         7/3ms
review fixtures: M6-T2g                      ok                 18.7   1406.0     10.8     1.10      9.7       61/27ms
review fixtures: M6-T2h                      ok                  2.4   1294.0      2.5     none      2.5         1/0ms
review fixtures: M6-T3a                      ok                  8.4   1322.7      8.1     none      8.1         4/2ms
review fixtures: M6-T4a                      ok                 21.0   1427.2     15.0     1.10     13.5       44/20ms
review fixtures: M6-T4b-f1                   ok                 18.1   1448.3     16.8     1.06     15.7        21/8ms
review fixtures: M6-T4b                      ok                 38.4   1645.0     34.0     1.01     33.7      101/45ms
review fixtures: M6-T5                       ok                  2.6   1295.7      2.5     none      2.5         1/0ms
build of generated code                      ok                 29.6   1677.2     40.7
keys: the proof's reading of the reports     ok                 10.5   1332.2     10.7
conformance --profile quick                  ok                  2.4   1662.7      3.7
determinism check (extract, lean twice, cmp) ok                 16.2   1576.9     18.1
near-miss quick (11 programs, all compilers) ok                  0.7   1252.8      0.7
diff --profile quick, fixtures + generated   ok                 31.4   1647.4     78.6
evidence --all                               ok                 32.1   1419.2     66.6
coverage rule (achates coverage)             ok                  1.0   1789.4      0.9
licenses of the public fixtures (achates licenses check) ok                  2.7   1789.4      2.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok                 51.7   1229.9     22.4     none     22.4         0/0ms
gradle daemons                               accounting            -        -      8.1
the gate's own shell                         accounting            -        -    230.5
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    122.7  took   0.8  cpu   0.8  factor 1.05
  at    143.6  took   1.2  cpu   0.9  factor 1.09
  at    164.8  took   1.6  cpu   0.9  factor 1.12
  at    186.4  took   0.8  cpu   0.8  factor 1.01
  at    207.3  took   0.8  cpu   0.8  factor 1.05
  at    228.2  took   0.8  cpu   0.9  factor 1.09
  at    249.0  took   0.8  cpu   0.8  factor 1.04
  at    269.9  took   1.0  cpu   0.8  factor 1.04
  at    291.0  took   1.2  cpu   0.8  factor 1.04
  at    312.2  took   8.5  cpu   0.9  factor 1.09
  at    340.7  took   3.4  cpu   0.8  factor 1.04
  at    364.2  took   1.2  cpu   0.9  factor 1.06
  at    385.4  took   1.8  cpu   0.9  factor 1.10
  at    407.3  took   1.6  cpu   0.9  factor 1.10
  at    428.9  took   1.0  cpu   0.9  factor 1.06
  at    450.0  took   1.7  cpu   0.9  factor 1.12
  at    471.7  took   1.0  cpu   0.9  factor 1.12
  at    492.8  took   1.2  cpu   0.9  factor 1.08
  at    514.1  took   1.0  cpu   0.9  factor 1.07
  at    535.2  took   0.9  cpu   0.8  factor 1.02
  at    556.1  took   1.0  cpu   0.8  factor 1.05
total ok wall=623.4 budget=600 limit=1800.0 C=1847.4 f=1.00 judged=1847.4 Q=4/1 S=2400.0 (wall over the budget)
```
