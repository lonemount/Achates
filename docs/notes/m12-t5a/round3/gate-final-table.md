```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.7   1799.4      1.0
content hash of the checkout                 ok                  0.9        -        -
install the achates command                  ok                  0.1   1797.1      0.2
achates fixtures lint                        ok                  0.3   1796.9      0.5
achates fixtures build                       ok                  1.2   1796.5      2.2
achates fixtures list                        ok                  0.7   1795.3      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.1   1794.5      0.1
mutation runner self-test                    ok                 49.1   1794.3     52.4
deep verdict judge self-test                 ok                  1.3   1745.1      1.2
make check-promise                           ok                  0.0   1743.7      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.6      0.0
gradle build                                 ok                712.1   1796.9      3.3
golden IR and Lean of the fixtures           ok                  2.8    915.0      2.7
JDK/Kotlin model closure (49 roots)          ok                  3.2    898.0      2.3
make check-roles                             ok                 10.0    991.1      6.1
proofs                                       ok                 20.2   1450.7     13.5
review fixtures: C1-codecache-f1             ok (memoized)       0.0        -        -
review fixtures: C1-N1                       ok (memoized)       0.0        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok (memoized)       0.0        -        -
review fixtures: C1-S5-f1                    ok                 24.8   1166.7     19.6     1.09     17.9       32/10ms
review fixtures: M0-T3b                      ok                  3.1    945.5      1.8     1.11      1.6         6/2ms
review fixtures: M0-T4                       ok                  5.7    980.9      4.5     none      4.5         8/1ms
review fixtures: M0-T5                       ok                 15.2   1377.7      9.5     1.08      8.8       31/10ms
review fixtures: M0-T6                       ok                 15.4   1466.3     11.5     1.10     10.4        14/4ms
review fixtures: M12-F1                      ok (memoized)       0.0        -        -
review fixtures: M12-T10b                    ok (memoized)       0.0        -        -
review fixtures: M12-T2b                     ok (memoized)       0.0        -        -
review fixtures: M12-T3                      ok                  8.2    919.4      6.9     none      6.9         9/2ms
review fixtures: M12-T4                      ok                 36.7   1455.0     29.6     1.10     26.7       60/21ms
review fixtures: M12-T5a                     ok                  8.7    910.9     12.0     none     12.0         9/4ms
review fixtures: M1-S1                       ok                 21.4   1324.3     14.1     1.07     13.1       34/11ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.1   1466.5      0.1
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok                  8.4   1194.6      6.5     none      6.5        15/5ms
review fixtures: M1-T6                       ok                 24.7   1084.3     22.4     1.11     20.1        22/7ms
review fixtures: M2-S1                       ok                 26.2   1140.0     23.9
review fixtures: M2-T1a                      ok                  0.2   1084.7      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.2   1553.3      0.1
review fixtures: M2-T1e                      ok                  0.3   1558.3      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok                 12.2   1206.9      8.7     1.10      7.9        14/4ms
review fixtures: M2-T3b                      ok                 30.7   1589.1     25.0     1.08     23.1       74/33ms
review fixtures: M2-T6a                      ok                 22.4   1090.9     17.5     1.11     15.7        21/7ms
review fixtures: M3-D2spike                  ok                 34.1   1354.5     25.1     1.08     23.0       52/17ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                 12.9    947.6     11.8     1.11     10.6        21/6ms
review fixtures: M3-T11                      ok                 17.7   1016.7     12.0     1.08     11.1       29/13ms
review fixtures: M3-T12                      ok                 40.4   1068.3     11.5     1.09     10.5       45/17ms
review fixtures: M3-T13a                     ok                 78.7   1589.2     40.4     1.08     37.3      155/68ms
review fixtures: M3-T16b                     ok                 17.1   1027.8     13.5     none     13.5        26/8ms
review fixtures: M3-T18                      ok                  0.2    891.3      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                  0.1    998.5      0.1
review fixtures: M3-T1c                      ok                 12.7    942.3     14.6     none     14.6        17/4ms
review fixtures: M3-T3a                      ok                  0.2    934.4      0.1
review fixtures: M3-T3b                      ok                 42.6   1059.4     34.4     1.09     31.4       53/20ms
review fixtures: M3-T3c                      ok                 43.6   1510.2     34.2
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok                 37.9   1362.3     25.3     1.08     23.2       57/19ms
review fixtures: M4-F2                       ok                  0.4    911.5      0.3
review fixtures: M4-F4                       ok                 14.1    975.0     10.8
review fixtures: M4                          ok                  0.2    998.7      0.1
review fixtures: M4-T15a                     ok                  0.1    901.4      0.1
review fixtures: M4-T15b                     ok                  0.2    912.0      0.1
review fixtures: M4-T16b                     ok                  0.4    907.9      0.1
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  0.1    901.6      0.1
review fixtures: M4-T1c                      ok                  0.2    908.5      0.1
review fixtures: M4-T1d                      ok                  0.2   1010.4      0.1
review fixtures: M4-T1e                      ok                  8.3    910.6      4.6     none      4.6         8/4ms
review fixtures: M4-T2a                      ok                  0.6   1096.3      0.5
review fixtures: M4-T2b                      ok                  0.2   1553.7      0.1
review fixtures: M4-T3a                      ok                 19.2    991.4     13.7     1.06     12.9        23/4ms
review fixtures: M4-T3b                      ok                  4.9    902.1      3.3     1.08      3.1         3/0ms
review fixtures: M4-T4a                      ok                 30.1   1268.2     25.5     1.08     23.6       41/15ms
review fixtures: M4-T4b                      ok                 33.8   1302.7     24.5     1.07     22.7       52/20ms
review fixtures: M4-T6                       ok                  0.1    980.9      0.1
review fixtures: M4-T8e                      ok                  0.1    991.4      0.1
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok                 20.6   1160.8     14.3     1.09     13.0        23/8ms
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                  2.5   1418.1      1.6
review fixtures: M5-t0warm                   ok                  4.6    901.1      1.4     1.08      1.3         2/0ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok                 21.3   1095.7     15.3     1.12     13.6        21/6ms
review fixtures: M5-T1a                      ok                 13.3    937.2      8.7     none      8.7        15/5ms
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok                 18.3   1010.0     13.8     1.08     12.7       21/10ms
review fixtures: M5-T1d-d3                   ok                 13.7    951.0      9.5     1.11      8.5        26/9ms
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  0.2    951.4      0.1
review fixtures: M5-T2a                      ok                  0.2   1268.7      0.1
review fixtures: M5-T2b                      ok                  8.8    923.6      6.0     1.13      5.3        11/1ms
review fixtures: M5-T2c                      ok                 38.1   1392.7     27.8     1.08     25.8       70/24ms
review fixtures: M5-T2d                      ok                  0.1    910.8      0.1
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok                  0.0    891.3      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  2.7    896.2      2.1     none      2.1         2/0ms
review fixtures: M6-F1b                      ok (memoized)       0.0        -        -
review fixtures: M6-F1                       ok (memoized)       0.0        -        -
review fixtures: M6-F2                       ok (memoized)       0.0        -        -
review fixtures: M6-F4                       ok (memoized)       0.0        -        -
review fixtures: M6-F5                       ok (memoized)       0.0        -        -
review fixtures: M6-F6b                      ok (memoized)       0.0        -        -
review fixtures: M6-F6                       ok (memoized)       0.0        -        -
review fixtures: M6-F7                       ok (memoized)       0.0        -        -
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok (memoized)       0.0        -        -
review fixtures: M6-flake7                   ok (memoized)       0.0        -        -
review fixtures: M6-flake8                   ok                 27.1   1037.7     19.1     1.09     17.5       37/13ms
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok (memoized)       0.0        -        -
review fixtures: M6-G4-r                     ok (memoized)       0.0        -        -
review fixtures: M6-G4                       ok (memoized)       0.0        -        -
review fixtures: M6-G5                       ok (memoized)       0.0        -        -
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-p7                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1                    ok (memoized)       0.0        -        -
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-S1-f2                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f4                    ok                 36.2   1074.1     14.0     1.11     12.6       43/15ms
review fixtures: M6-T1a                      ok                  0.3   1393.1      0.1
review fixtures: M6-T1b                      ok (memoized)       0.0        -        -
review fixtures: M6-T1c                      ok (memoized)       0.0        -        -
review fixtures: M6-T1d                      ok                 39.0   1320.1     26.5     1.07     24.7       66/27ms
review fixtures: M6-T1e                      ok                 11.8    959.5      9.0     none      9.0        21/7ms
review fixtures: M6-T2a                      ok                 37.1   1430.4     26.7     1.09     24.3       52/20ms
review fixtures: M6-T2b                      ok                 17.2    998.2     11.9     1.06     11.2        16/3ms
review fixtures: M6-T2c                      ok                 22.4   1113.6     17.1     1.12     15.3       42/15ms
review fixtures: M6-T2d-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T2d                      ok (memoized)       0.0        -        -
review fixtures: M6-T2f                      ok                 26.0   1280.9     19.9     1.08     18.4       39/12ms
review fixtures: M6-T2g                      ok                 13.9    980.7     10.6     none     10.6        19/4ms
review fixtures: M6-T2h                      ok (memoized)       0.0        -        -
review fixtures: M6-T3a                      ok                 19.0   1010.4     15.0     1.08     13.8       22/10ms
review fixtures: M6-T3b                      ok (memoized)       0.0        -        -
review fixtures: M6-T4a                      ok (memoized)       0.0        -        -
review fixtures: M6-T4b-f1                   ok                 24.1   1141.6     19.0     1.10     17.2        34/9ms
review fixtures: M6-T4b                      ok                 42.4   1497.7     40.8     1.10     36.8       45/15ms
review fixtures: M6-T4c                      ok                 20.8   1117.4     14.2     1.08     13.1       36/13ms
review fixtures: M6-T4e                      ok                 24.9   1185.9     16.8     1.09     15.3       37/12ms
review fixtures: M6-T5                       ok (memoized)       0.0        -        -
review fixtures: M6-T6-act                   ok                 24.7   1191.7     17.8     1.09     16.2       39/15ms
review fixtures: M6-T6                       ok                 37.5   1415.4     28.3     1.09     25.8       57/19ms
review fixtures: M7-T1b                      ok (memoized)       0.0        -        -
review fixtures: M7-T8                       ok (memoized)       0.0        -        -
review fixtures: M8-F1                       ok                  0.0    891.4      0.0     none      0.0         0/0ms
review fixtures: M8-T1b                      ok                  9.9    929.5      6.7     1.13      5.9        14/3ms
review fixtures: M8-T3a                      ok                 15.0    966.6     10.5     1.09      9.6        18/6ms
review fixtures: M8-T3b                      ok                 12.2    971.9      9.2     1.09      8.4        17/6ms
review fixtures: M8-T3c                      ok                 15.1    960.8     11.7     none     11.7        23/8ms
review fixtures: M8-T5e                      ok                  9.3    924.5      6.2     1.13      5.5        11/1ms
review fixtures: M8-T5i                      ok                  4.0    902.1      2.6     1.08      2.4         2/0ms
review fixtures: M8-T5j                      ok                  6.0    914.5      3.8     none      3.8         7/2ms
review fixtures: M8-T5l                      ok                  2.4    893.1      1.7     none      1.7         2/1ms
review fixtures: M8-T5n                      ok                 54.9   1552.8     31.5     1.11     28.2       95/41ms
review fixtures: M8-T5q                      ok                  5.4    907.2      3.1     none      3.1         6/3ms
review fixtures: M8-T5t                      ok (memoized)       0.0        -        -
review fixtures: M8-T5u                      ok                  9.4    933.9      5.8     none      5.8         9/3ms
review fixtures: M8-T7-r10                   ok                  1.6    893.4      1.6     none      1.6         2/1ms
review fixtures: M8-T7-r11                   ok                  0.1    891.6      0.0     none      0.0         0/0ms
review fixtures: M8-T7-r12                   ok                  3.0    897.1      2.1     none      2.1         2/0ms
review fixtures: M8-T7-r5                    ok                 33.3   1225.2     21.8     1.10     19.7       50/17ms
review fixtures: M8-T7-r6                    ok                  1.7    893.8      1.1     none      1.1         3/1ms
review fixtures: M8-T7-r7                    ok                  0.1    891.6      0.1     none      0.1         0/0ms
review fixtures: M8-T7-r8                    ok                  0.1    891.9      0.0     none      0.0         0/0ms
review fixtures: M8-T7-r9                    ok                 30.9   1237.9     21.0     1.25     16.7       37/14ms
build of generated code                      ok                785.9   1589.2   1280.4
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  3.8   1557.8      3.7
determinism check (extract, lean twice, cmp) ok                 29.5   1254.8     20.6
near-miss quick (11 programs, all compilers) ok                  1.1    894.5      0.8
diff --profile quick, fixtures + generated   ok                 29.3    803.0     99.9
evidence --all                               ok                 22.4    773.6     80.1
coverage rule (achates coverage)             ok                  1.9   1794.5      0.9
licenses of the public fixtures (achates licenses check) ok                  5.3   1794.5      2.3
review fixtures: M1-T4b                      ok                 13.8    747.2     15.3     none     15.3         1/0ms
review fixtures: M3-T2                       ok                  4.4    747.8      4.2     none      4.2         1/0ms
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok                 53.3    748.9     22.5     none     22.5         1/0ms
gradle daemons                               accounting            -        -     12.9
the gate's own shell                         accounting            -        -   1331.1
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    210.8  took   1.5  cpu   0.9  factor 1.08
  at    232.3  took   2.0  cpu   0.9  factor 1.09
  at    254.4  took   1.7  cpu   0.9  factor 1.16
  at    276.1  took   1.7  cpu   0.9  factor 1.17
  at    297.9  took   1.2  cpu   0.9  factor 1.11
  at    319.1  took   1.5  cpu   0.9  factor 1.13
  at    340.7  took   1.4  cpu   0.9  factor 1.10
  at    362.1  took   1.3  cpu   0.9  factor 1.10
  at    383.5  took   1.3  cpu   0.9  factor 1.09
  at    404.9  took   1.5  cpu   0.9  factor 1.10
  at    426.4  took   1.6  cpu   0.9  factor 1.08
  at    448.1  took   1.3  cpu   0.9  factor 1.08
  at    469.4  took   1.4  cpu   0.9  factor 1.12
  at    490.9  took   1.4  cpu   0.9  factor 1.07
  at    512.4  took   1.3  cpu   0.9  factor 1.07
  at    533.7  took   1.4  cpu   0.9  factor 1.08
  at    555.1  took   1.4  cpu   0.9  factor 1.13
  at    576.6  took   1.5  cpu   1.0  factor 1.25
  at    598.1  took   1.5  cpu   0.9  factor 1.10
  at    619.7  took   1.3  cpu   0.9  factor 1.09
  at    641.1  took   1.5  cpu   0.9  factor 1.09
  at    662.7  took   1.4  cpu   0.9  factor 1.10
  at    684.1  took   1.7  cpu   0.9  factor 1.08
  at    705.8  took   1.4  cpu   0.9  factor 1.12
  at    727.3  took   1.5  cpu   0.9  factor 1.11
  at    748.8  took   1.4  cpu   0.9  factor 1.12
  at    770.2  took   1.5  cpu   0.9  factor 1.09
  at    791.8  took   1.3  cpu   0.9  factor 1.08
  at    813.2  took   1.2  cpu   0.9  factor 1.06
  at    834.4  took   1.2  cpu   0.9  factor 1.09
  at    855.7  took   1.4  cpu   0.9  factor 1.11
  at    877.1  took   1.1  cpu   0.9  factor 1.13
  at    898.3  took   1.2  cpu   0.9  factor 1.08
  at    919.6  took   0.7  cpu   0.9  factor 1.06
  at    940.3  took   0.7  cpu   0.8  factor 1.06
  at    961.1  took   0.7  cpu   0.8  factor 1.05
  at    981.8  took   0.7  cpu   0.9  factor 1.08
  at   1002.6  took   1.2  cpu   0.9  factor 1.06
  at   1023.8  took   0.7  cpu   0.8  factor 1.03
  at   1044.6  took   0.9  cpu   0.8  factor 1.04
  at   1106.7  took   0.5  cpu   0.8  factor 1.00
total FAILED, over budget wall=1106.7 budget=600 limit=1800.0 C=4036.0 f=1.00 judged=4036.0 Q=4/1 S=2400.0 (wall over the budget)
make: *** [Makefile:22: gate] Error 1
```
