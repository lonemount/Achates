# Third gate — M12-T5aa finished tree

Initial host load was `0.81 1.16 1.13`. Every row finished `ok`; no review set exceeded its cap and nothing reached the wall-clock limit. The only failure is the counted over-budget verdict, so the gate counts under `CLAUDE.md` and was not rerun. The raw log is untracked (`2,386,503` bytes, SHA-256 `ceb840a73dc1ad673fad8ed11c33bd34902ce455c9ed0f49e6398c1324123aa9`).

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.7   1799.4      1.0
content hash of the checkout                 ok                  0.9        -        -
install the achates command                  ok                  0.2   1797.1      0.3
achates fixtures lint                        ok                  0.3   1796.9      0.5
achates fixtures build                       ok                  1.1   1796.5      2.2
achates fixtures list                        ok                  0.6   1795.3      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.2   1794.7      0.1
mutation runner self-test                    ok                 49.1   1794.4     54.0
deep verdict judge self-test                 ok                  1.3   1745.2      1.2
make check-promise                           ok                  0.0   1743.8      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.7      0.0
gradle build                                 ok                737.5   1796.9      3.3
golden IR and Lean of the fixtures           ok                  2.2    460.2      2.8
JDK/Kotlin model closure (49 roots)          ok                  2.5    443.0      2.2
make check-roles                             ok                 11.1    644.9      5.9
proofs                                       ok                 28.9   1399.5     13.1
review fixtures: C1-codecache-f1             ok                 40.7    919.3     25.6     1.12     22.8       63/20ms
review fixtures: C1-N1                       ok                 34.3   1070.5     26.9     1.06     25.2       48/14ms
review fixtures: C1-S2-f2                    ok                  4.9    450.7      4.2     none      4.2         1/0ms
review fixtures: C1-S4-f1                    ok                 10.0    484.5      8.4     1.12      7.5        19/8ms
review fixtures: C1-S4                       ok                  7.5    473.3      7.4     none      7.4         9/2ms
review fixtures: C1-S5-f1                    ok                 26.4    695.5     19.8     1.11     17.7       45/20ms
review fixtures: M0-T3b                      ok                  3.8    486.8      1.8     1.12      1.6         2/0ms
review fixtures: M0-T4                       ok                  6.7    528.0      4.4     1.10      3.9       20/12ms
review fixtures: M0-T5                       ok                 15.1   1315.9      9.5     1.10      8.6       21/10ms
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M12-F1                      ok (memoized)       0.0        -        -
review fixtures: M12-T10b                    ok                  5.3    456.1      5.1     none      5.1         2/0ms
review fixtures: M12-T2b                     ok                  1.9    437.2      1.9     none      1.9         3/2ms
review fixtures: M12-T3                      ok                  6.2    464.0      6.6     1.07      6.2         5/3ms
review fixtures: M12-T4                      ok                 41.3   1086.4     28.9     1.11     26.0       66/22ms
review fixtures: M12-T5a                     ok                  5.4   1190.2      5.2     none      5.2         6/3ms
review fixtures: M1-S1                       ok                 20.4   1273.3     14.6     1.12     13.0       43/17ms
review fixtures: M1-S2                       ok                  7.4    730.4      8.2     none      8.2        13/4ms
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                 18.2   1418.0     15.9
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok                  8.2    977.0      6.4     none      6.4        12/5ms
review fixtures: M1-T6                       ok                 24.5   1044.6     22.5     1.06     21.0       30/10ms
review fixtures: M2-S1                       ok                 24.3    647.1     21.2
review fixtures: M2-T1a                      ok                 24.2   1059.1     20.4
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                 19.9   1482.4     20.7
review fixtures: M2-T1e                      ok                 26.9   1514.4     19.8
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok                 11.9   1098.5      8.6     1.12      7.6        23/7ms
review fixtures: M2-T3b                      ok                 34.2   1515.2     25.7     1.10     23.2       57/30ms
review fixtures: M2-T6a                      ok                 20.3    578.4     17.3     1.13     15.3       35/21ms
review fixtures: M3-D2spike                  ok                 36.9    924.3     25.4     1.12     22.5       64/21ms
review fixtures: M3-R2                       ok                 11.3    505.7     10.5     none     10.5         8/2ms
review fixtures: M3-S1                       ok                  9.5    490.8     11.8     1.12     10.5         5/1ms
review fixtures: M3-T11                      ok                 19.1    621.4     12.4     1.13     11.0       36/21ms
review fixtures: M3-T12                      ok                 44.0   1036.0     11.5     1.11     10.3       44/16ms
review fixtures: M3-T13a                     ok                 73.4   1588.0     40.5     1.04     38.6       79/31ms
review fixtures: M3-T16b                     ok                 19.3    740.5     13.5     1.10     12.2       33/16ms
review fixtures: M3-T18                      ok                  0.2    434.9      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                 14.8    532.0     20.0
review fixtures: M3-T1c                      ok                  9.4    482.8     14.3     none     14.3        20/8ms
review fixtures: M3-T3a                      ok                  8.6    434.4     12.1
review fixtures: M3-T3b                      ok                 43.0   1020.1     35.6     1.11     31.8       47/17ms
review fixtures: M3-T3c                      ok                 50.8   1366.9     32.9
review fixtures: M3-T4a                      ok                 57.1   1480.7     36.8     1.09     33.6       76/34ms
review fixtures: M3-T6                       ok                 36.8    887.1     24.2     1.11     21.7       50/20ms
review fixtures: M4-F2                       ok                  5.9    457.6      5.9
review fixtures: M4-F4                       ok                 11.0    506.9     10.6
review fixtures: M4                          ok                 14.7    531.0     11.5
review fixtures: M4-T15a                     ok                  3.6    443.9      3.6
review fixtures: M4-T15b                     ok                  5.2    457.8      5.2
review fixtures: M4-T16b                     ok                  4.2    451.0      4.2
review fixtures: M4-T16c                     ok                  8.0    474.4      7.6     none      7.6         9/2ms
review fixtures: M4-T16d                     ok                 12.7    557.8     13.8     1.05     13.1         4/3ms
review fixtures: M4-T1a                      ok                  3.5    445.6      3.3
review fixtures: M4-T1c                      ok                  4.3    451.6      4.3
review fixtures: M4-T1d                      ok                 18.8    583.5     13.0
review fixtures: M4-T1e                      ok                  4.6    452.5      4.4     none      4.4         1/0ms
review fixtures: M4-T2a                      ok                 22.1    622.7     14.5
review fixtures: M4-T2b                      ok                 56.2   1423.3     34.2
review fixtures: M4-T3a                      ok                 13.7    558.1     13.2     1.05     12.5         4/3ms
review fixtures: M4-T3b                      ok                  3.4    446.7      3.2     1.06      3.0         2/0ms
review fixtures: M4-T4a                      ok                 30.3    938.6     25.5     1.12     22.6       53/19ms
review fixtures: M4-T4b                      ok                 32.3   1252.8     24.7     1.13     21.7       27/13ms
review fixtures: M4-T6                       ok                 12.1    494.6     10.8
review fixtures: M4-T8e                      ok                 13.8    434.9     14.3
review fixtures: M5-deeprow-f1               ok                  9.7    510.3      9.4     1.08      8.7         7/1ms
review fixtures: M5-diffmemo                 ok                 21.9    600.5     12.6     1.08     11.7       92/45ms
review fixtures: M5-F3a                      ok                 25.2    602.2     14.4     1.08     13.3      101/48ms
review fixtures: M5-F3b-f1                   ok                  5.0    456.0      4.4     none      4.4         2/0ms
review fixtures: M5-F3b-f2                   ok                 14.0    539.4     17.9     1.10     16.2       19/11ms
review fixtures: M5-F3b-f3                   ok                 39.8    908.1     33.0     1.11     29.5       66/23ms
review fixtures: M5-F3b                      ok                 41.3   1220.1     27.7     1.11     24.9       57/25ms
review fixtures: M5-F4                       ok                 38.3   1228.6     28.2
review fixtures: M5-t0warm                   ok                  3.9    443.9      1.3     1.06      1.2         6/3ms
review fixtures: M5-T10a                     ok                 34.1    868.0     10.5     1.11      9.4       36/16ms
review fixtures: M5-T10b-port                ok                 21.0    668.3     15.2     1.09     13.9       32/16ms
review fixtures: M5-T1a                      ok                  8.8    495.8      8.4     none      8.4         5/1ms
review fixtures: M5-T1b                      ok                  3.2    447.1      3.3     none      3.3         2/0ms
review fixtures: M5-T1c                      ok                 15.0    564.5     13.5     1.05     12.8        12/8ms
review fixtures: M5-T1d-d3                   ok                  9.5    500.4      9.7     none      9.7         7/2ms
review fixtures: M5-T1d                      ok                 11.6    516.2     11.0     1.08     10.1        10/2ms
review fixtures: M5-T1-f1                    ok                 33.0    952.4     25.2     1.12     22.4       48/17ms
review fixtures: M5-T1-f2                    ok                  9.8    517.1      8.8
review fixtures: M5-T2a                      ok                 31.9    799.0     19.5
review fixtures: M5-T2b                      ok                  6.6    466.1      5.8     1.07      5.4         6/3ms
review fixtures: M5-T2c                      ok                 37.6   1108.3     28.1     1.11     25.2       60/20ms
review fixtures: M5-T2d                      ok                  4.4    434.9      4.3
review fixtures: M5-T2-f1                    ok                 27.2    696.1     18.7     1.11     16.8       45/20ms
review fixtures: M5-T7b                      ok                  0.0    435.1      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  2.0    437.2      2.0     none      2.0         3/2ms
review fixtures: M6-F1b                      ok                 25.9    744.9     18.2     1.04     17.4       36/18ms
review fixtures: M6-F1                       ok                 13.2    541.3     12.4     1.10     11.3        12/6ms
review fixtures: M6-F2                       ok                 26.7    718.8     18.2     1.12     16.2       30/14ms
review fixtures: M6-F4                       ok                 34.5    833.7     20.4     1.10     18.4       73/30ms
review fixtures: M6-F5                       ok                 35.5    878.3     22.5     1.11     20.2       45/20ms
review fixtures: M6-F6b                      ok                 42.2   1300.7     27.8     1.10     25.2       74/32ms
review fixtures: M6-F6                       ok                 23.3    753.9     21.1     1.04     20.1       26/17ms
review fixtures: M6-F7                       ok                 12.0    544.2     11.0     none     11.0         8/3ms
review fixtures: M6-flake2-f1                ok                 13.8    568.9     14.9     none     14.9        12/8ms
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok                 13.3    554.9      3.2     1.05      3.0         2/2ms
review fixtures: M6-flake7                   ok                 31.6    805.1     20.4     1.12     18.2       77/42ms
review fixtures: M6-flake8                   ok                 28.7    783.1     19.5     1.08     17.9       50/23ms
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok                 49.5   1370.5     29.8     1.09     27.2       85/32ms
review fixtures: M6-G4-r                     ok                 40.7   1139.5     26.8     1.07     24.9       69/25ms
review fixtures: M6-G4                       ok                 24.3    668.7     16.9     1.09     15.4       32/16ms
review fixtures: M6-G5                       ok                  6.2    465.7      5.7     1.07      5.3         5/3ms
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok                  0.5    435.1      0.5     none      0.5         0/0ms
review fixtures: M6-P1-f1-p7                 ok                 26.1    766.8     17.1     1.04     16.3       31/18ms
review fixtures: M6-P1-f1                    ok                 34.8    818.0     20.5     1.10     18.5       85/44ms
review fixtures: M6-r12-f1                   ok                  0.2    435.2      0.2     none      0.2         0/0ms
review fixtures: M6-S1-f2                    ok                 72.6   1588.0     39.4     1.04     37.6       77/30ms
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f4                    ok                 46.6   1034.7     13.8     1.11     12.4       51/17ms
review fixtures: M6-T1a                      ok                 37.7   1146.1     30.9
review fixtures: M6-T1b                      ok                 22.7    633.7     16.2     1.13     14.3        19/8ms
review fixtures: M6-T1c                      ok                 37.3    842.6     21.9     1.10     19.7       69/28ms
review fixtures: M6-T1d                      ok                 35.4    987.9     25.2     1.12     22.5       54/21ms
review fixtures: M6-T1e                      ok                  9.6    477.2      8.7     none      8.7        11/2ms
review fixtures: M6-T2a                      ok                 38.9   1178.6     26.9     1.09     24.6       53/24ms
review fixtures: M6-T2b                      ok                 13.8    544.9     11.8     none     11.8         9/4ms
review fixtures: M6-T2c                      ok                 23.6    668.8     17.1     1.09     15.7       32/16ms
review fixtures: M6-T2d-f1                   ok                 47.5   1320.9     41.9     1.10     38.0       75/35ms
review fixtures: M6-T2d                      ok                 38.3   1184.6     28.8     1.09     26.3       50/18ms
review fixtures: M6-T2f                      ok                 31.9    850.1     20.2     1.11     18.1       52/22ms
review fixtures: M6-T2g                      ok                 11.5    517.3     10.7     1.08      9.8        10/2ms
review fixtures: M6-T2h                      ok                  2.7    440.0      2.5     none      2.5         0/0ms
review fixtures: M6-T3a                      ok                 18.6    576.8     15.0     1.13     13.2       32/19ms
review fixtures: M6-T3b                      ok                  9.5    494.1      8.3     1.12      7.4         7/2ms
review fixtures: M6-T4a                      ok                 22.7    644.3     15.4     1.11     13.8        15/4ms
review fixtures: M6-T4b-f1                   ok                 24.6    720.9     19.5     1.12     17.4       28/13ms
review fixtures: M6-T4b                      ok                 44.2   1462.3     40.4     1.10     36.5       47/20ms
review fixtures: M6-T4c                      ok                 23.4    691.8     14.5     1.11     13.0       39/15ms
review fixtures: M6-T4e                      ok                 27.8    773.3     16.8     1.08     15.4       41/21ms
review fixtures: M6-T5                       ok                  3.6    447.8      3.5     none      3.5         2/0ms
review fixtures: M6-T6-act                   ok                 27.1    722.8     18.3     1.10     16.6       29/13ms
review fixtures: M6-T6                       ok                 37.8    991.9     28.5     1.12     25.4       59/22ms
review fixtures: M7-T1b                      ok                  1.6    437.2      1.5     none      1.5         3/2ms
review fixtures: M7-T8                       ok                 27.1    610.9     15.1     1.08     14.0       99/51ms
review fixtures: M8-F1                       ok                  0.0    435.2      0.0     none      0.0         0/0ms
review fixtures: M8-T1b                      ok                  7.1    467.4      6.4     1.07      5.9         7/4ms
review fixtures: M8-T3a                      ok                 10.7    521.1     10.0     none     10.0        14/4ms
review fixtures: M8-T3b                      ok                 10.2    481.0      8.3     none      8.3        23/9ms
review fixtures: M8-T3c                      ok                  9.9    549.5     11.0     1.05     10.4         2/2ms
review fixtures: M8-T5e                      ok                  6.4    470.6      5.8     1.07      5.4         5/1ms
review fixtures: M8-T5i                      ok                  3.1    459.3      2.6     none      2.6         1/0ms
review fixtures: M8-T5j                      ok                  5.0    482.3      3.7     none      3.7        14/6ms
review fixtures: M8-T5l                      ok                  1.9    437.4      1.7     none      1.7         3/2ms
review fixtures: M8-T5n                      ok (memoized)       0.0        -        -
review fixtures: M8-T5q                      ok                  3.1    459.3      2.7     none      2.7         1/0ms
review fixtures: M8-T5t                      ok                  2.7    440.3      2.6     none      2.6         0/0ms
review fixtures: M8-T5u                      ok                  7.6    525.1      5.4     none      5.4       18/10ms
review fixtures: M8-T7-r10                   ok                  1.2    438.5      1.5     none      1.5         0/0ms
review fixtures: M8-T7-r11                   ok                  0.0    435.2      0.0     none      0.0         0/0ms
review fixtures: M8-T7-r12                   ok                  2.0    442.0      2.0     none      2.0         2/1ms
review fixtures: M8-T7-r5                    ok                 29.4    953.9     20.4     1.12     18.1       37/14ms
review fixtures: M8-T7-r6                    ok                  1.2    439.8      1.1     none      1.1         0/0ms
review fixtures: M8-T7-r7                    ok                  0.1    435.4      0.1     none      0.1         0/0ms
review fixtures: M8-T7-r8                    ok                  0.0    435.4      0.0     none      0.0         0/0ms
review fixtures: M8-T7-r9                    ok                 29.8    968.5     20.2     1.13     17.8       37/13ms
build of generated code                      ok                845.7   1588.0   1319.9
keys: the proof's reading of the reports     ok                  9.6    504.4      8.9
conformance --profile quick                  ok                  4.8   1487.3      4.0
determinism check (extract, lean twice, cmp) ok                 29.6   1258.3     20.6
near-miss quick (11 programs, all compilers) ok                  2.4    439.8      2.1
diff --profile quick, fixtures + generated   ok                131.6    742.2    216.3
evidence --all                               ok                 41.5    610.5     84.9
coverage rule (achates coverage)             ok                  1.9   1794.7      1.0
licenses of the public fixtures (achates licenses check) ok                  5.0   1794.7      2.3
review fixtures: M1-T4b                      ok                 14.7    407.2     15.4     none     15.4         0/0ms
review fixtures: M3-T2                       ok                  4.9    407.9      4.2     none      4.2         0/0ms
review fixtures: M5-cpubudget                ok                 45.0    408.6     24.8     none     24.8         0/0ms
review fixtures: M5-T10b                     ok                 55.7    409.1     23.6     none     23.6         0/0ms
gradle daemons                               accounting            -        -     14.8
the gate's own shell                         accounting            -        -   1419.3
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    211.9  took   1.6  cpu   0.9  factor 1.10
  at    233.5  took   1.2  cpu   0.8  factor 1.04
  at    254.8  took   1.3  cpu   0.9  factor 1.11
  at    276.1  took   1.4  cpu   0.9  factor 1.10
  at    297.6  took   1.9  cpu   0.9  factor 1.10
  at    319.5  took   1.7  cpu   0.9  factor 1.09
  at    341.3  took   1.1  cpu   0.9  factor 1.10
  at    362.4  took   1.5  cpu   0.9  factor 1.12
  at    384.0  took   1.5  cpu   0.9  factor 1.11
  at    405.6  took   6.6  cpu   1.0  factor 1.18
  at    432.2  took   2.2  cpu   0.9  factor 1.14
  at    454.5  took   1.4  cpu   0.9  factor 1.09
  at    475.9  took   1.7  cpu   0.9  factor 1.13
  at    497.7  took   1.6  cpu   0.9  factor 1.10
  at    519.3  took   1.5  cpu   0.9  factor 1.10
  at    540.9  took   1.3  cpu   0.9  factor 1.12
  at    562.2  took   1.2  cpu   0.9  factor 1.13
  at    583.5  took   1.3  cpu   0.9  factor 1.11
  at    604.9  took   1.6  cpu   0.9  factor 1.13
  at    626.5  took   1.3  cpu   0.9  factor 1.09
  at    647.9  took   1.3  cpu   0.9  factor 1.09
  at    669.2  took   1.5  cpu   0.9  factor 1.07
  at    690.7  took   1.4  cpu   0.9  factor 1.11
  at    712.2  took   1.2  cpu   0.9  factor 1.12
  at    733.5  took   1.5  cpu   0.9  factor 1.11
  at    755.1  took   1.1  cpu   0.9  factor 1.06
  at    776.2  took   1.3  cpu   0.9  factor 1.11
  at    797.6  took   1.4  cpu   0.9  factor 1.11
  at    819.0  took   1.5  cpu   0.9  factor 1.12
  at    840.6  took   1.3  cpu   0.9  factor 1.13
  at    862.0  took   1.3  cpu   0.9  factor 1.12
  at    883.4  took   1.6  cpu   0.9  factor 1.12
  at    905.1  took   1.7  cpu   0.9  factor 1.12
  at    926.8  took   1.6  cpu   0.9  factor 1.11
  at    948.4  took   1.5  cpu   0.9  factor 1.11
  at    970.0  took   1.9  cpu   0.9  factor 1.11
  at    991.9  took   1.5  cpu   0.9  factor 1.10
  at   1013.4  took   1.7  cpu   0.9  factor 1.12
  at   1035.2  took   1.4  cpu   0.9  factor 1.08
  at   1056.7  took   0.9  cpu   0.8  factor 1.04
  at   1077.6  took   1.3  cpu   0.9  factor 1.10
  at   1098.9  took   1.5  cpu   0.9  factor 1.12
  at   1120.5  took   1.5  cpu   0.9  factor 1.11
  at   1142.0  took   1.4  cpu   0.9  factor 1.09
  at   1163.4  took   1.4  cpu   0.9  factor 1.11
  at   1184.9  took   1.3  cpu   0.9  factor 1.13
  at   1206.2  took   1.7  cpu   0.9  factor 1.08
  at   1228.0  took   1.9  cpu   0.9  factor 1.13
  at   1250.0  took   0.8  cpu   0.8  factor 1.05
  at   1270.8  took   1.6  cpu   0.9  factor 1.10
  at   1292.5  took   1.1  cpu   0.9  factor 1.08
  at   1313.7  took   1.8  cpu   0.9  factor 1.12
  at   1335.6  took   1.0  cpu   0.9  factor 1.07
  at   1356.6  took   1.0  cpu   0.9  factor 1.06
  at   1377.7  took   0.5  cpu   0.8  factor 1.00
  at   1448.8  took   0.5  cpu   0.8  factor 1.00
total FAILED, over budget wall=1448.8 budget=600 limit=1800.0 C=5422.9 f=1.00 judged=5422.9 Q=4/1 S=2400.0 (wall over the budget)
```
