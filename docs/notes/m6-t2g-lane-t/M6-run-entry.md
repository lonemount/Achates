## M6-T2g — lane-T gate before round 1 (2026-10-21)

On `73f9763590d8a72603ccb5dd3a4f866d95ac8b69`, after ordered steps
(1)–(4), clean merge of main `a025322ed` (`78ae6c83a`) and the
separate rule-5 STATUS reading: foreground lift acceptance PASS,
W21.398 s; once-only foreground `make gate` PASS, exit 0, total ok.
All 136 check rows / 113 review sets ok (20 memoized). Lane T, nproc 4,
cpuset `0,2,4,6`, Q4/1, 7 GiB, nothing timed beside it.
W602.2/1800 s, C1905.6/f1.00 = 1905.6/2400 CPU s; wall over 600 s,
judged CPU within its share. No cap failure, limit end, native-trace
stop or rerun. Full log, table, preflight, command records and start /
600-second / end load samples: `docs/notes/m6-t2g-lane-t/`.
Round 1 requested; affected deep follows approval, before ops/finish.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.5        -        -
install the achates command                  ok                  0.1   1797.3      0.2
achates fixtures lint                        ok                  0.3   1795.9      0.5
achates fixtures build                       ok                  1.4   1795.5      1.9
achates fixtures list                        ok                  1.0   1794.1      0.7
no forbidden keyword in AchatesExec          ok                  0.0   1793.0      0.0
mutation runner self-test                    ok                 32.8   1792.9     51.4
deep verdict judge self-test                 ok                  0.5   1760.0      1.1
make check-promise                           ok                  0.0   1759.5      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.8      0.0
gradle build                                 ok                299.6   1795.9      3.7
golden IR and Lean of the fixtures           ok                  1.7   1309.4      2.2
JDK/Kotlin model closure (49 roots)          ok                  1.2   1304.4      1.2
make check-roles                             ok                  0.4   1354.5      0.2
review fixtures: C1-codecache-f1             ok                 32.5   1601.9     25.3     1.15     22.0       26/14ms
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok                  7.4   1316.9      7.3     1.06      6.9         7/3ms
review fixtures: C1-S5-f1                    ok                 19.7   1450.9     19.7     1.15     17.0         4/2ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 12.0   1614.1     13.0     1.09     11.9         2/1ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                 20.9   1643.0     15.8
review fixtures: M1-T2                       ok                  8.7   1480.3     10.5     none     10.5        12/8ms
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 21.3   1494.3     19.3     1.16     16.5       25/14ms
review fixtures: M2-S1                       ok                 15.1   1384.1     18.1
review fixtures: M2-T1a                      ok                  0.1   1494.5      0.1
review fixtures: M2-T1c                      ok                  6.2   1474.1      7.0     none      7.0         3/0ms
review fixtures: M2-T1d                      ok                 15.0   1658.1     19.9
review fixtures: M2-T1e                      ok                 14.6   1675.7     19.0
review fixtures: M2-T2a                      ok                 11.7   1484.8     12.1     1.16     10.4       17/10ms
review fixtures: M2-T2b                      ok                 21.9   1496.1     23.5     1.16     20.2       26/15ms
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 18.2   1675.7     21.1     1.08     19.4        13/9ms
review fixtures: M2-T6a                      ok                 15.4   1368.7     15.0     1.06     14.0       22/13ms
review fixtures: M3-D2spike                  ok                 22.1   1420.6     23.9     1.07     22.2        14/8ms
review fixtures: M3-R2                       ok                 13.9   1381.8     11.2     1.09     10.2       16/11ms
review fixtures: M3-S1                       ok                  8.1   1324.2     10.6     none     10.6         7/4ms
review fixtures: M3-T11                      ok                 12.7   1353.8     10.1     none     10.1        13/6ms
review fixtures: M3-T12                      ok                 33.5   1472.8     12.5     1.11     11.3         8/6ms
review fixtures: M3-T13a                     ok                 45.6   1657.3     27.6     1.09     25.3      105/68ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.1   1268.7      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                 11.1   1266.4     19.8
review fixtures: M3-T1c                      ok                  8.8   1353.0     14.1     none     14.1        12/6ms
review fixtures: M3-T3a                      ok                 12.0   1268.2     12.4
review fixtures: M3-T3b                      ok                 33.3   1472.8     35.6     1.11     32.0         8/6ms
review fixtures: M3-T3c                      ok                 23.9   1302.9     22.6
review fixtures: M3-T4a                      ok                 27.7   1512.7     24.4     1.09     22.2        19/9ms
review fixtures: M3-T6                       ok                 18.8   1531.6     21.9     1.07     20.4         9/7ms
review fixtures: M4-F2                       ok                  0.2   1268.9      0.1
review fixtures: M4-F4                       ok                  9.9   1341.1      9.2
review fixtures: M4                          ok                 11.9   1273.3     10.7
review fixtures: M4-T15a                     ok                  0.1   1273.5      0.1
review fixtures: M4-T15b                     ok                  5.3   1273.8      5.1
review fixtures: M4-T16b                     ok                  0.1   1273.8      0.1
review fixtures: M4-T16c                     ok                  7.9   1317.5      7.6     1.06      7.2         8/5ms
review fixtures: M4-T16d                     ok                 16.2   1385.1     14.1     1.09     12.8       15/10ms
review fixtures: M4-T1a                      ok                  3.1   1277.1      3.2
review fixtures: M4-T1c                      ok                  4.4   1278.4      4.3
review fixtures: M4-T1d                      ok                  0.1   1278.6      0.1
review fixtures: M4-T1e                      ok                  4.6   1309.2      4.4     none      4.4         1/0ms
review fixtures: M4-T2a                      ok                 21.3   1334.2     19.5
review fixtures: M4-T2b                      ok                  0.1   1278.8      0.1
review fixtures: M4-T3a                      ok                 16.1   1354.0     13.3     none     13.3        14/6ms
review fixtures: M4-T3b                      ok                  3.1   1305.0      3.2     none      3.2         2/1ms
review fixtures: M4-T4a                      ok                 20.1   1438.8     18.5     1.11     16.6        12/7ms
review fixtures: M4-T4b                      ok                 23.7   1552.2     22.8     1.10     20.6       29/15ms
review fixtures: M4-T6                       ok                  9.8   1278.8      9.9
review fixtures: M4-T8e                      ok                  0.1   1279.1      0.1
review fixtures: M5-deeprow-f1               ok                 10.0   1327.0      9.2     none      9.2         9/7ms
review fixtures: M5-diffmemo                 ok                 14.8   1368.9     12.4     1.06     11.6       22/13ms
review fixtures: M5-F3a                      ok                 15.4   1360.2     13.1     1.06     12.2       24/14ms
review fixtures: M5-F3b-f1                   ok                  3.0   1307.6      3.0     none      3.0         0/0ms
review fixtures: M5-F3b-f2                   ok                 13.0   1367.6     17.2     1.06     16.2       20/12ms
review fixtures: M5-F3b-f3                   ok                 18.8   1393.5     23.3     1.09     21.2        10/7ms
review fixtures: M5-F3b                      ok                 28.6   1467.6     23.7     1.11     21.3         7/6ms
review fixtures: M5-F4                       ok                 24.5   1303.7     22.8
review fixtures: M5-t0warm                   ok                  4.1   1321.9      1.3     none      1.3         6/3ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok                 13.9   1398.2     13.0     none     13.0         4/2ms
review fixtures: M5-T1a                      ok                  8.8   1330.9      8.3     none      8.3         6/3ms
review fixtures: M5-T1b                      ok                  3.1   1306.9      3.2     none      3.2         1/0ms
review fixtures: M5-T1c                      ok                 14.8   1400.1     13.3     1.07     12.4         5/2ms
review fixtures: M5-T1d-d3                   ok                  9.6   1343.9      9.1     1.08      8.4         5/3ms
review fixtures: M5-T1d                      ok                 14.1   1374.7     10.9     none     10.9       17/10ms
review fixtures: M5-T1-f1                    ok                 24.3   1519.0     24.4     1.09     22.2        13/6ms
review fixtures: M5-T1-f2                    ok                 19.8   1279.7     16.2
review fixtures: M5-T2a                      ok                 20.7   1300.5     19.0
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok                 40.9   1593.3     27.2     1.11     24.5       86/52ms
review fixtures: M5-T2d                      ok                  0.1   1300.8      0.1
review fixtures: M5-T2-f1                    ok                 20.5   1471.5     18.3     1.11     16.5         6/5ms
review fixtures: M5-T7b                      ok                  0.0   1301.0      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  2.0   1307.3      2.0     none      2.0         0/0ms
review fixtures: M6-F1                       ok                 12.0   1344.8     12.4     1.08     11.4         6/3ms
review fixtures: M6-F2                       ok                 19.1   1401.1     17.5     1.07     16.3         7/3ms
review fixtures: M6-F4                       ok                 20.4   1414.2     18.9     1.07     17.6        12/7ms
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok                 34.0   1565.8     28.2     1.10     25.5       83/50ms
review fixtures: M6-G5                       ok                  5.8   1312.7      5.5     none      5.5         4/2ms
review fixtures: M6-P1-f1-mw                 ok                  0.6   1301.6      0.6     none      0.6         1/0ms
review fixtures: M6-P1-f1-p7                 ok                 22.6   1423.9     17.6     1.11     15.8        16/8ms
review fixtures: M6-P1-f1                    ok                 23.1   1503.7     20.8     1.16     17.8       19/10ms
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-T1a                      ok                 24.7   1301.9     26.7
review fixtures: M6-T1b                      ok                 16.6   1431.0     16.0     1.11     14.4        11/6ms
review fixtures: M6-T1d                      ok                 23.8   1543.0     24.4     1.07     22.7         8/7ms
review fixtures: M6-T1e                      ok                  8.3   1332.6      8.6     none      8.6         7/3ms
review fixtures: M6-T2a                      ok                 24.6   1528.4     25.1     1.07     23.3        12/8ms
review fixtures: M6-T2d                      ok                 18.2   1418.5     18.5     none     18.5        10/5ms
review fixtures: M6-T3a                      ok                  8.3   1315.8      8.0     1.06      7.5         8/3ms
review fixtures: M6-T4a                      ok                 15.0   1439.0     15.3     none     15.3         4/2ms
review fixtures: M6-T4b-f1                   ok                 18.6   1439.2     17.4     1.11     15.6         9/5ms
review fixtures: M6-T4b                      ok                 28.4   1621.8     33.8     1.09     31.0       22/10ms
review fixtures: M6-T5                       ok                  2.4   1304.4      2.4     none      2.4         2/1ms
build of generated code                      ok                 29.4   1675.7     41.2
keys: the proof's reading of the reports     ok                 10.5   1337.8     10.6
conformance --profile quick                  ok                  2.5   1660.8      3.8
determinism check (extract, lean twice, cmp) ok                 45.4   1611.4     85.2
near-miss quick (11 programs, all compilers) ok                  1.9   1268.5      2.0
diff --profile quick, fixtures + generated   ok                 32.1   1646.2     79.2
evidence --all                               ok                 26.0   1569.3     65.0
coverage rule (achates coverage)             ok                  1.2   1793.0      0.9
licenses of the public fixtures (achates licenses check) ok                  3.9   1793.0      2.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok                 51.7   1250.5     22.3     none     22.3         0/0ms
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -    276.0
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    124.2  took   0.8  cpu   0.9  factor 1.08
  at    145.1  took   1.1  cpu   0.9  factor 1.11
  at    166.3  took   1.5  cpu   0.9  factor 1.11
  at    187.9  took   0.8  cpu   0.9  factor 1.09
  at    208.7  took   1.9  cpu   0.9  factor 1.15
  at    230.7  took   0.9  cpu   0.9  factor 1.11
  at    251.6  took   1.5  cpu   0.9  factor 1.10
  at    273.2  took   1.1  cpu   0.9  factor 1.07
  at    294.3  took   1.0  cpu   0.9  factor 1.09
  at    315.4  took   1.0  cpu   0.9  factor 1.16
  at    336.4  took   1.1  cpu   0.9  factor 1.11
  at    357.5  took   1.1  cpu   0.9  factor 1.15
  at    378.7  took   1.2  cpu   0.9  factor 1.11
  at    400.0  took   1.0  cpu   0.9  factor 1.07
  at    421.0  took   1.1  cpu   0.9  factor 1.09
  at    442.2  took   1.1  cpu   0.9  factor 1.06
  at    463.4  took   1.0  cpu   0.9  factor 1.08
  at    484.5  took   1.1  cpu   0.8  factor 1.06
  at    505.6  took   1.0  cpu   0.9  factor 1.07
  at    526.7  took   0.9  cpu   0.9  factor 1.08
  at    547.7  took   0.5  cpu   0.8  factor 1.01
total ok wall=602.2 budget=600 limit=1800.0 C=1905.6 f=1.00 judged=1905.6 Q=4/1 S=2400.0 (wall over the budget)
```
