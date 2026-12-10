# M8-T4c — the gate's table (builder, 2026-10-26, lane T cores 0,2,4,6)

`make gate` on branch `M8-T4c` at `fc85891cb` (`main` `050613b47`, `Merge M8-T5d`), one foreground run; the harness moved the command to the background at 10 minutes and it ran to its end (exit 2: the verdict "over budget" only). Full output `build/gate.log` (not committed), 23846 lines, sha256 `65a044693ed75ed1`. The table below is the gate's own, from `tier gate: step` to the total line.

```
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  0.1   1798.1      0.2
achates fixtures lint                        ok                  0.3   1797.9      0.5
achates fixtures build                       ok                  1.6   1797.5      2.0
achates fixtures list                        ok                  1.0   1795.9      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.1   1794.9      0.0
mutation runner self-test                    ok                 47.7   1794.7     53.1
deep verdict judge self-test                 ok                  1.2   1746.9      1.2
make check-promise                           ok                  0.0   1745.6      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1798.6      0.0
gradle build                                 ok                640.6   1797.9      2.9
golden IR and Lean of the fixtures           ok                  2.1    996.5      2.6
JDK/Kotlin model closure (49 roots)          ok                  2.5    985.8      2.2
make check-roles                             ok                  0.0   1035.8      0.0
proofs                                       ok                  0.1   1352.6      0.1
review fixtures: C1-codecache-f1             ok                 26.3   1300.4     24.2     1.10     21.9        37/9ms
review fixtures: C1-N1                       ok                 27.7   1331.1     26.6     1.08     24.6        23/8ms
review fixtures: C1-S2-f2                    ok                  4.7    989.3      4.1     1.07      3.8         5/1ms
review fixtures: C1-S4-f1                    ok                  8.4   1011.9      8.2     1.03      7.9         6/2ms
review fixtures: C1-S4                       ok                  7.4    993.4      7.4     1.07      6.9         6/1ms
review fixtures: C1-S5-f1                    ok                 18.9   1192.1     19.4     1.11     17.3        19/4ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok                  9.7   1303.3      9.4     1.11      8.4        11/3ms
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 19.3   1287.5     14.3     1.10     12.9        33/8ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                 16.4   1386.0     15.6
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 16.2   1156.1     18.6     1.08     17.2        12/3ms
review fixtures: M2-S1                       ok                 17.2   1053.2     18.8
review fixtures: M2-T1a                      ok                 17.1   1157.2     20.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                 19.7   1463.4     19.7
review fixtures: M2-T1e                      ok                 17.2   1480.8     19.5
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 39.1   1570.4     22.1     1.14     19.4      137/58ms
review fixtures: M2-T6a                      ok                 17.4   1211.8     16.9     1.06     15.8        18/8ms
review fixtures: M3-D2spike                  ok                 23.8   1215.5     23.5     1.06     22.0        22/9ms
review fixtures: M3-R2                       ok                 13.2   1013.2     10.8     1.03     10.4        18/8ms
review fixtures: M3-S1                       ok                  8.4   1068.8     10.6     none     10.6        11/3ms
review fixtures: M3-T11                      ok                 11.2   1087.5     10.3     none     10.3         7/1ms
review fixtures: M3-T12                      ok                 26.7   1148.7     10.8     1.08      9.9        10/2ms
review fixtures: M3-T13a                     ok                 72.5   1590.8     29.9     1.09     27.4      218/93ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2    920.5      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                 10.8    918.5     19.6
review fixtures: M3-T1c                      ok                  9.0   1005.6     13.8     none     13.8        22/8ms
review fixtures: M3-T3a                      ok                 11.5    920.0     12.3
review fixtures: M3-T3b                      ok                 37.1   1139.8     34.2     1.08     31.5        19/6ms
review fixtures: M3-T3c                      ok                 24.5    989.6     23.7
review fixtures: M3-T4a                      ok                 53.8   1525.0     32.1     1.10     29.0      126/53ms
review fixtures: M3-T6                       ok                 22.1   1322.7     23.3     1.11     20.9        22/6ms
review fixtures: M4-F2                       ok                  6.2    926.8      5.8
review fixtures: M4-F4                       ok                 10.5    929.3     10.1
review fixtures: M4                          ok                 11.3    930.0     10.7
review fixtures: M4-T15a                     ok                  3.5    930.4      3.5
review fixtures: M4-T15b                     ok                  5.2    934.6      5.1
review fixtures: M4-T16b                     ok                  4.3    934.8      4.2
review fixtures: M4-T16c                     ok                  9.5   1007.1      7.6     1.03      7.4        21/8ms
review fixtures: M4-T16d                     ok                 16.9   1054.7     13.9     1.07     13.0        21/9ms
review fixtures: M4-T1a                      ok                  3.4    938.2      3.3
review fixtures: M4-T1c                      ok                  4.5    939.5      4.3
review fixtures: M4-T1d                      ok                 13.0    943.3     12.7
review fixtures: M4-T1e                      ok                  4.5    994.2      4.3     none      4.3         4/0ms
review fixtures: M4-T2a                      ok                 14.0    978.7     12.8
review fixtures: M4-T2b                      ok                 36.2    947.9     33.4
review fixtures: M4-T3a                      ok                 15.2   1230.9     13.3     1.07     12.4        15/3ms
review fixtures: M4-T3b                      ok                  3.4    983.0      3.2     none      3.2         3/0ms
review fixtures: M4-T4a                      ok                 17.0   1173.2     17.9     none     17.9        12/3ms
review fixtures: M4-T4b                      ok                 28.0   1369.4     23.3     1.09     21.3       48/19ms
review fixtures: M4-T6                       ok                 10.4    948.7     10.5
review fixtures: M4-T8e                      ok                 15.5    955.2     14.5
review fixtures: M5-deeprow-f1               ok                 10.1   1017.4      9.3     none      9.3        10/3ms
review fixtures: M5-diffmemo                 ok                 13.1   1031.0     12.3     1.08     11.3        12/3ms
review fixtures: M5-F3a                      ok                 14.2   1133.9     13.5     1.08     12.4         9/2ms
review fixtures: M5-F3b-f1                   ok                  3.7    984.5      3.5     none      3.5         2/0ms
review fixtures: M5-F3b-f2                   ok                 11.1   1035.6     17.7     1.08     16.3         8/3ms
review fixtures: M5-F3b-f3                   ok                 25.7   1293.4     30.2     1.10     27.3       42/10ms
review fixtures: M5-F3b                      ok                 29.8   1341.1     25.6     1.08     23.7        22/6ms
review fixtures: M5-F4                       ok                 25.2    980.7     23.6
review fixtures: M5-t0warm                   ok                  3.7    986.8      1.3     1.07      1.2         2/0ms
review fixtures: M5-T10a                     ok                 23.5   1157.6      9.7     1.08      9.0        13/3ms
review fixtures: M5-T10b-port                ok                 16.3   1071.8     14.9     1.08     13.7        22/7ms
review fixtures: M5-T1a                      ok                  8.5   1060.3      8.3     none      8.3         7/3ms
review fixtures: M5-T1b                      ok                  3.1    990.2      3.2     none      3.2         4/0ms
review fixtures: M5-T1c                      ok                 14.2   1119.6     13.3     1.09     12.1         9/2ms
review fixtures: M5-T1d-d3                   ok                 10.0   1041.1      9.2     none      9.2        14/8ms
review fixtures: M5-T1d                      ok                 12.3   1041.1     10.8     none     10.8        15/8ms
review fixtures: M5-T1-f1                    ok                 29.5   1375.6     24.5     1.09     22.4       53/21ms
review fixtures: M5-T1-f2                    ok                  9.7    958.6      8.8
review fixtures: M5-T2a                      ok                 20.3    963.7     19.2
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok                 29.3   1405.0     26.9     1.03     25.9        22/7ms
review fixtures: M5-T2d                      ok                  5.4    964.1      4.3
review fixtures: M5-T2-f1                    ok                 18.3   1087.9     18.5     1.08     17.0        16/3ms
review fixtures: M5-T7b                      ok                  0.0    964.4      0.0     1.12      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  2.0    979.4      2.0     none      2.0         2/0ms
review fixtures: M6-F1b                      ok                 19.0   1107.2     17.9     1.06     16.7        13/4ms
review fixtures: M6-F1                       ok                 12.1   1017.8     12.4     1.03     12.0        11/4ms
review fixtures: M6-F2                       ok                 18.2   1090.2     17.5     none     17.5        16/3ms
review fixtures: M6-F4                       ok                 21.3   1076.1     19.6     1.08     18.0        28/8ms
review fixtures: M6-F5                       ok                 24.2   1173.0     21.8     1.08     20.1        23/6ms
review fixtures: M6-F6b                      ok                 30.0   1416.2     27.0     1.03     26.0       35/15ms
review fixtures: M6-F6                       ok                 35.5   1268.0     21.9     1.11     19.7      139/58ms
review fixtures: M6-F7                       ok                 11.5   1023.6     10.9     none     10.9        15/4ms
review fixtures: M6-flake2-f1                ok                 14.0   1055.3     14.8     1.07     13.8        11/3ms
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok                 13.7   1037.5      3.1     1.08      2.9         9/4ms
review fixtures: M6-flake7                   ok                 36.5   1267.5     20.3     1.11     18.3      140/59ms
review fixtures: M6-flake8                   ok                 20.1   1107.9     18.9     1.06     17.7        13/4ms
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok                 30.7   1435.8     29.1     1.03     28.0       45/19ms
review fixtures: M6-G4-r                     ok                 27.7   1434.7     26.2     1.03     25.3       41/17ms
review fixtures: M6-G4                       ok                 17.6   1102.6     16.4     1.06     15.4        13/3ms
review fixtures: M6-G5                       ok                  6.6    999.9      5.7     none      5.7         8/2ms
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok                  0.7    964.6      0.6     1.12      0.5         0/0ms
review fixtures: M6-P1-f1-p7                 ok                 20.8   1194.2     17.0     1.11     15.2        20/4ms
review fixtures: M6-P1-f1                    ok                 20.7   1232.3     20.3     1.07     19.0        19/4ms
review fixtures: M6-r12-f1                   ok                  0.3    964.9      0.2     1.12      0.2         0/0ms
review fixtures: M6-S1-f2                    ok                 79.9   1650.4     39.6     1.09     36.3      144/59ms
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f4                    ok                 31.8   1139.8     13.0     1.08     12.0        17/4ms
review fixtures: M6-T1a                      ok                 27.9    976.0     30.1
review fixtures: M6-T1b                      ok                 16.0   1069.4     15.4     1.08     14.2        19/6ms
review fixtures: M6-T1c                      ok                 25.2   1377.8     21.0     1.10     19.1       43/16ms
review fixtures: M6-T1d                      ok                 28.8   1406.9     24.7     1.03     23.8        25/9ms
review fixtures: M6-T1e                      ok                 10.3   1051.5      8.6     1.07      8.0        11/3ms
review fixtures: M6-T2a                      ok                 34.7   1470.7     26.2     1.11     23.4       37/13ms
review fixtures: M6-T2b                      ok                 14.4   1121.7     11.9     1.09     10.8         8/2ms
review fixtures: M6-T2c                      ok                 18.1   1191.5     16.8     1.11     15.0        18/4ms
review fixtures: M6-T2d-f1                   ok                 59.4   1650.4     42.1     1.10     38.3      108/46ms
review fixtures: M6-T2d                      ok                 36.0   1470.9     28.1     1.11     25.2       37/13ms
review fixtures: M6-T2f                      ok                 21.0   1233.0     19.3     1.07     18.1        19/4ms
review fixtures: M6-T2g                      ok                 10.8   1024.3     10.4     none     10.4        15/4ms
review fixtures: M6-T2h                      ok                  2.4    983.0      2.5     none      2.5         2/0ms
review fixtures: M6-T3a                      ok                 14.9   1105.3     14.8     1.06     13.9         9/3ms
review fixtures: M6-T3b                      ok                  9.8   1003.3      8.2     none      8.2        20/8ms
review fixtures: M6-T4a                      ok                 15.4   1173.2     14.7     none     14.7        11/3ms
review fixtures: M6-T4b-f1                   ok                 19.2   1211.4     17.2     1.06     16.1        19/8ms
review fixtures: M6-T4b                      ok                 50.2   1531.2     35.9     1.11     32.2      133/58ms
review fixtures: M6-T4c                      ok                 23.6   1311.2     22.6     1.11     20.2        27/9ms
review fixtures: M6-T4e                      ok                 43.5   1518.1     30.3     1.10     27.4      108/43ms
review fixtures: M6-T5                       ok                  3.6    993.2      3.4     none      3.4         3/0ms
review fixtures: M6-T6-act                   ok                 21.0   1352.4     17.3     1.09     15.8       26/10ms
review fixtures: M6-T6                       ok                 27.1   1443.5     27.4     1.08     25.2       31/13ms
review fixtures: M7-T1b                      ok                  1.5    980.4      1.5     none      1.5         2/0ms
review fixtures: M7-T8                       ok                 15.9   1084.8     14.8     1.08     13.7        15/3ms
review fixtures: M8-F1                       ok                  0.0    976.2      0.0     none      0.0         0/0ms
review fixtures: M8-T1b                      ok                  6.9    997.4      6.1     none      6.1         4/0ms
build of generated code                      ok                 58.4   1650.4     45.6
keys: the proof's reading of the reports     ok                 11.2   1028.7     10.9
conformance --profile quick                  ok                  3.5   1474.4      3.9
determinism check (extract, lean twice, cmp) ok                 23.2   1346.0     19.2
near-miss quick (11 programs, all compilers) ok                  0.9    977.3      0.9
diff --profile quick, fixtures + generated   ok                 66.7   1591.8    102.3
evidence --all                               ok                 40.7   1273.9     81.5
coverage rule (achates coverage)             ok                  1.9   1794.9      0.9
licenses of the public fixtures (achates licenses check) ok                  5.2   1794.9      2.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok                 45.1    897.1     26.6     none     26.6         0/0ms
review fixtures: M5-T10b                     ok                 52.6    897.6     22.8     none     22.8         0/0ms
gradle daemons                               accounting            -        -     15.4
the gate's own shell                         accounting            -        -   1225.6
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    149.5  took   1.7  cpu   0.9  factor 1.10
  at    171.3  took   2.0  cpu   0.9  factor 1.14
  at    193.3  took   1.5  cpu   0.9  factor 1.10
  at    214.9  took   2.3  cpu   0.9  factor 1.09
  at    237.2  took   2.3  cpu   0.9  factor 1.14
  at    259.6  took   1.9  cpu   0.9  factor 1.14
  at    281.5  took   1.5  cpu   0.9  factor 1.11
  at    303.1  took   1.4  cpu   0.9  factor 1.13
  at    324.5  took   1.7  cpu   0.9  factor 1.10
  at    346.2  took   2.4  cpu   0.9  factor 1.11
  at    368.7  took   1.1  cpu   0.9  factor 1.08
  at    389.9  took   0.9  cpu   0.8  factor 1.03
  at    410.8  took   1.0  cpu   0.8  factor 1.03
  at    431.9  took   1.3  cpu   0.9  factor 1.10
  at    453.2  took   1.2  cpu   0.9  factor 1.09
  at    474.4  took   1.1  cpu   0.9  factor 1.08
  at    495.6  took   1.1  cpu   0.9  factor 1.11
  at    516.7  took   1.1  cpu   0.9  factor 1.10
  at    537.9  took   1.8  cpu   0.9  factor 1.11
  at    559.7  took   1.7  cpu   0.9  factor 1.11
  at    581.4  took   1.0  cpu   0.9  factor 1.07
  at    602.5  took   1.0  cpu   0.9  factor 1.06
  at    623.6  took   1.1  cpu   0.9  factor 1.11
  at    644.8  took   1.2  cpu   0.9  factor 1.08
  at    666.0  took   1.0  cpu   0.9  factor 1.08
  at    687.1  took   1.2  cpu   0.9  factor 1.09
  at    708.4  took   1.1  cpu   0.9  factor 1.06
  at    729.5  took   1.1  cpu   0.9  factor 1.08
  at    750.7  took   1.0  cpu   0.9  factor 1.07
  at    771.8  took   1.0  cpu   0.9  factor 1.08
  at    792.9  took   0.9  cpu   0.8  factor 1.03
  at    813.8  took   1.0  cpu   0.9  factor 1.07
  at    834.8  took   1.1  cpu   0.9  factor 1.12
  at    856.0  took   1.0  cpu   0.9  factor 1.08
  at    877.1  took   1.1  cpu   0.9  factor 1.09
  at    898.2  took   0.5  cpu   0.8  factor 1.02
  at    957.0  took   0.5  cpu   0.8  factor 1.00
total FAILED, over budget wall=957.0 budget=600 limit=1800.0 C=3521.2 f=1.00 judged=3521.2 Q=4/1 S=2400.0 (wall over the budget)
make: *** [Makefile:22: gate] Error 1

real	15m58.214s
user	36m18.781s
sys	5m39.338s
```
