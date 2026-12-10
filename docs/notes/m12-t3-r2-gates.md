# M12-T3 round 2 gate tables

## Before the const-node guard

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.6   1799.3      0.9
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  0.1   1797.4      0.2
achates fixtures lint                        ok                  0.3   1797.2      0.5
achates fixtures build                       ok                  2.3   1796.8      2.3
achates fixtures list                        ok                  1.0   1794.5      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.1   1793.4      0.0
mutation runner self-test                    ok                 47.0   1793.3     52.1
deep verdict judge self-test                 ok                  1.1   1746.2      1.2
make check-promise                           ok                  0.0   1745.1      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.8      0.0
gradle build                                 ok                751.4   1797.2      3.1
golden IR and Lean of the fixtures           ok                  3.7    927.2      2.8
JDK/Kotlin model closure (49 roots)          ok                  3.4    919.0      2.2
make check-roles                             ok                  1.3    991.4      0.5
proofs                                       ok                 30.8   1453.5     27.3
review fixtures: C1-codecache-f1             ok (memoized)       0.0        -        -
review fixtures: C1-N1                       ok (memoized)       0.0        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok (memoized)       0.0        -        -
review fixtures: C1-S5-f1                    ok                 28.8   1191.6     20.1     1.10     18.1       46/18ms
review fixtures: M0-T3b                      ok                  3.3    942.9      1.9     none      1.9         5/1ms
review fixtures: M0-T4                       ok                  6.8    974.3      4.5     1.07      4.2        13/4ms
review fixtures: M0-T5                       ok                 16.5   1448.5      9.5     1.09      8.7       26/12ms
review fixtures: M0-T6                       ok                 18.1   1466.8     11.3     1.10     10.2        16/6ms
review fixtures: M12-F1                      ok (memoized)       0.0        -        -
review fixtures: M12-T2b                     ok (memoized)       0.0        -        -
review fixtures: M12-T3                      ok                  4.5   1324.2      3.6     none      3.6         6/4ms
review fixtures: M1-S1                       ok                 22.1   1431.8     14.7     1.10     13.2       38/18ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.2   1467.3      0.1
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok                  8.8   1261.6      6.5     none      6.5        16/4ms
review fixtures: M1-T6                       ok                 23.8   1044.5     19.6     1.12     17.5        25/7ms
review fixtures: M2-S1                       ok                 22.3   1065.9     22.2
review fixtures: M2-T1a                      ok                  0.4   1045.2      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.3   1506.9      0.1
review fixtures: M2-T1e                      ok                  0.3   1535.6      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok                 12.8   1274.5      8.8     1.12      7.8        20/6ms
review fixtures: M2-T3b                      ok                 28.1   1616.9     21.9     1.09     20.0       45/21ms
review fixtures: M2-T6a                      ok                 23.8   1110.6     17.6     1.13     15.6       47/21ms
review fixtures: M3-D2spike                  ok                 30.8   1252.5     24.3     1.11     21.8       42/17ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                 12.5   1051.5     11.1     none     11.1        18/3ms
review fixtures: M3-T11                      ok                 13.0    951.6      8.5     1.12      7.6        23/8ms
review fixtures: M3-T12                      ok                 37.8   1043.4     11.4     1.10     10.4       39/12ms
review fixtures: M3-T13a                     ok                 81.1   1617.0     34.8     1.09     31.8      129/58ms
review fixtures: M3-T16b                     ok                 21.1   1200.5     13.7     1.10     12.4       30/11ms
review fixtures: M3-T18                      ok                  0.4    905.1      0.2     1.08      0.1         2/0ms
review fixtures: M3-T1a                      ok                  0.1    904.1      0.1
review fixtures: M3-T1c                      ok                 11.4    973.5     14.1     1.07     13.1        19/7ms
review fixtures: M3-T3a                      ok                  0.1    904.4      0.1
review fixtures: M3-T3b                      ok                 50.0   1038.4     35.4     1.10     32.1       54/18ms
review fixtures: M3-T3c                      ok                 33.3    912.9     27.7
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok                 31.6   1422.6     24.0     1.10     21.6       41/18ms
review fixtures: M4-F2                       ok                  0.7    906.0      0.3
review fixtures: M4-F4                       ok                 13.7    906.4     10.0
review fixtures: M4                          ok                  0.4    906.5      0.2
review fixtures: M4-T15a                     ok                  0.1    906.7      0.1
review fixtures: M4-T15b                     ok                  0.2    907.0      0.1
review fixtures: M4-T16b                     ok                  0.2    927.2      0.1
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  0.2    907.0      0.1
review fixtures: M4-T1c                      ok                  0.2    907.5      0.1
review fixtures: M4-T1d                      ok                  0.2    907.9      0.1
review fixtures: M4-T1e                      ok                  6.9    931.2      4.5     1.10      4.0        19/8ms
review fixtures: M4-T2a                      ok                  0.8    908.0      0.5
review fixtures: M4-T2b                      ok                  0.1    908.3      0.1
review fixtures: M4-T3a                      ok                 22.3   1101.7     14.1     1.13     12.4       41/18ms
review fixtures: M4-T3b                      ok                  5.5    926.7      3.4     1.10      3.0        14/8ms
review fixtures: M4-T4a                      ok                 25.1   1136.0     18.6     1.13     16.4       47/17ms
review fixtures: M4-T4b                      ok                 33.5   1390.8     24.0     1.12     21.3       38/11ms
review fixtures: M4-T6                       ok                  0.2    908.5      0.1
review fixtures: M4-T8e                      ok                  0.2    908.5      0.1
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok                 14.9   1066.9     13.6     1.17     11.6        10/5ms
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                  2.3    913.2      1.4
review fixtures: M5-t0warm                   ok                  4.9    924.2      1.4     none      1.4         9/4ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok                 12.9   1079.2      8.8     1.10      8.0       23/10ms
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok                 19.5   1086.7     13.9     1.10     12.6       37/16ms
review fixtures: M5-T1d-d3                   ok                 13.1    956.2      9.5     1.12      8.4        23/8ms
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  0.1    908.8      0.1
review fixtures: M5-T2a                      ok                  0.3   1236.6      0.1
review fixtures: M5-T2b                      ok                 10.3    951.4      6.1     1.12      5.4        18/7ms
review fixtures: M5-T2c                      ok                 40.3   1296.3     28.2     1.10     25.5       68/26ms
review fixtures: M5-T2d                      ok                  0.2    908.8      0.1
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok                  0.0    909.1      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  2.9    914.9      2.1     none      2.1         7/4ms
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
review fixtures: M6-flake8                   ok                 26.2   1005.4     19.7     1.11     17.7       39/14ms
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
review fixtures: M6-S1-f4                    ok                 28.9   1020.5     13.4     1.10     12.2       32/10ms
review fixtures: M6-T1a                      ok                  0.2    909.1      0.1
review fixtures: M6-T1b                      ok (memoized)       0.0        -        -
review fixtures: M6-T1c                      ok (memoized)       0.0        -        -
review fixtures: M6-T1d                      ok                 30.5   1345.7     24.4     1.07     22.8       23/11ms
review fixtures: M6-T1e                      ok                 12.1    939.4      9.1     none      9.1        17/4ms
review fixtures: M6-T2a                      ok                 40.2   1315.0     26.9     1.09     24.5       61/27ms
review fixtures: M6-T2b                      ok                 19.0   1255.8     12.1     1.11     10.8       27/12ms
review fixtures: M6-T2c                      ok                 26.4   1162.6     17.5     1.10     15.8       43/15ms
review fixtures: M6-T2d-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T2d                      ok (memoized)       0.0        -        -
review fixtures: M6-T2f                      ok                 29.8   1221.5     20.2     1.14     17.7       42/17ms
review fixtures: M6-T2g                      ok                 15.6    967.1     10.9     none     10.9        22/9ms
review fixtures: M6-T2h                      ok (memoized)       0.0        -        -
review fixtures: M6-T3a                      ok                 23.0   1124.9     15.7     1.13     13.8       50/17ms
review fixtures: M6-T3b                      ok (memoized)       0.0        -        -
review fixtures: M6-T4a                      ok (memoized)       0.0        -        -
review fixtures: M6-T4b-f1                   ok                 25.9   1151.0     17.9     1.12     16.0       35/15ms
review fixtures: M6-T4b                      ok                 61.3   1588.6     36.5     1.13     32.1      101/43ms
review fixtures: M6-T4c                      ok                 23.0   1319.4     14.1     1.09     12.9       32/13ms
review fixtures: M6-T4e                      ok                 30.7   1355.5     16.0     1.03     15.6         9/4ms
review fixtures: M6-T5                       ok (memoized)       0.0        -        -
review fixtures: M6-T6-act                   ok                 28.1   1179.3     17.9     1.10     16.1       48/17ms
review fixtures: M6-T6                       ok                 30.9   1377.7     27.4     1.03     26.6        22/7ms
review fixtures: M7-T1b                      ok (memoized)       0.0        -        -
review fixtures: M7-T8                       ok (memoized)       0.0        -        -
review fixtures: M8-F1                       ok                  0.0    909.4      0.0     none      0.0         0/0ms
review fixtures: M8-T1b                      ok                 11.5    978.9      6.7     1.07      6.2        22/7ms
review fixtures: M8-T3a                      ok                 14.5    988.2     10.4     none     10.4       28/10ms
review fixtures: M8-T3b                      ok                 13.4    940.9      9.1     none      9.1        19/5ms
review fixtures: M8-T3c                      ok                 15.3    989.9     11.8     1.11     10.6       30/11ms
review fixtures: M8-T5e                      ok                 11.0    967.4      6.1     none      6.1        15/7ms
review fixtures: M8-T5i                      ok                  4.5    921.1      2.7     none      2.7        12/7ms
review fixtures: M8-T5j                      ok                  6.9    938.4      3.9     none      3.9         5/1ms
review fixtures: M8-T5l                      ok                  3.0    916.4      1.8     none      1.8         8/3ms
review fixtures: M8-T5n                      ok                 52.9   1506.5     31.2     1.10     28.2       28/11ms
review fixtures: M8-T5q                      ok                  4.8    923.3      2.9     none      2.9        11/4ms
review fixtures: M8-T5t                      ok (memoized)       0.0        -        -
review fixtures: M8-T5u                      ok                 10.1    961.9      5.8     none      5.8        16/5ms
review fixtures: M8-T7-r10                   ok                  2.2    915.3      1.6     none      1.6         7/3ms
review fixtures: M8-T7-r11                   ok                  0.1    909.4      0.0     none      0.0         0/0ms
review fixtures: M8-T7-r12                   ok                  3.3    918.3      2.1     none      2.1         9/4ms
review fixtures: M8-T7-r5                    ok                 35.5   1236.2     20.5     1.14     18.0       56/22ms
review fixtures: M8-T7-r6                    ok                  1.8    911.9      1.1     none      1.1         3/1ms
review fixtures: M8-T7-r7                    ok                  0.1    909.6      0.1     none      0.1         0/0ms
review fixtures: M8-T7-r8                    ok                  0.1    909.9      0.0     none      0.0         0/0ms
review fixtures: M8-T7-r9                    ok                 31.7   1409.6     20.2     1.12     17.9       35/12ms
build of generated code                      ok               1087.2   1617.0   2223.3
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                 19.9   1527.1     24.0
determinism check (extract, lean twice, cmp) ok                 67.6   1535.2     22.4
near-miss quick (11 programs, all compilers) ok                  1.2    910.8      0.8
diff --profile quick, fixtures + generated   ok                165.0    529.6    454.8
evidence --all                               ok                 22.5    364.4     80.4
coverage rule (achates coverage)             ok                  1.6   1793.5      0.9
licenses of the public fixtures (achates licenses check) ok                  5.3   1793.4      2.3
review fixtures: M1-T4b                      ok                 13.5    337.8     15.7     none     15.7         0/0ms
review fixtures: M3-T2                       ok                  3.9    338.2      4.1     none      4.1         0/0ms
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -      7.1
the gate's own shell                         accounting            -        -   1299.2
```

## Finished source, after the const-node guard

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.6   1799.3      0.9
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  0.2   1797.4      0.2
achates fixtures lint                        ok                  0.4   1797.2      0.5
achates fixtures build                       ok                  2.2   1796.7      2.3
achates fixtures list                        ok                  1.0   1794.4      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.1   1793.3      0.0
mutation runner self-test                    ok                 46.3   1793.2     49.8
deep verdict judge self-test                 ok                  1.1   1746.8      1.2
make check-promise                           ok                  0.0   1745.6      0.0
lake build AchatesExec AchatesProof conformance ok                  1.4   1797.8      1.6
gradle build                                 ok                747.5   1797.2      3.2
golden IR and Lean of the fixtures           ok                  3.4    960.5      2.7
JDK/Kotlin model closure (49 roots)          ok                  3.3    946.7      2.2
make check-roles                             ok (memoized)       0.0        -        -
proofs                                       ok                 33.7   1472.9     27.4
review fixtures: C1-codecache-f1             ok (memoized)       0.0        -        -
review fixtures: C1-N1                       ok (memoized)       0.0        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok (memoized)       0.0        -        -
review fixtures: C1-S5-f1                    ok                 27.0   1243.1     20.1     1.12     17.8       69/29ms
review fixtures: M0-T3b                      ok                  1.8    971.7      1.7     1.06      1.6         0/0ms
review fixtures: M0-T4                       ok                  6.0   1062.6      4.6     1.12      4.1         3/0ms
review fixtures: M0-T5                       ok                 12.2   1427.8      9.5     1.07      8.8        12/4ms
review fixtures: M0-T6                       ok                 18.0   1491.1     11.5     1.12     10.2       32/13ms
review fixtures: M12-F1                      ok (memoized)       0.0        -        -
review fixtures: M12-T2b                     ok (memoized)       0.0        -        -
review fixtures: M12-T3                      ok                  5.0    952.0      3.7     1.12      3.2         8/5ms
review fixtures: M1-S1                       ok (memoized)       0.0        -        -
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.2   1491.6      0.1
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok                  9.5   1252.8      6.6     1.14      5.7       19/10ms
review fixtures: M1-T6                       ok                 26.5   1049.0     19.8     1.12     17.6        29/7ms
review fixtures: M2-S1                       ok                  1.6   1167.0      1.0
review fixtures: M2-T1a                      ok                  0.2   1049.5      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.1   1527.7      0.1
review fixtures: M2-T1e                      ok                  0.3   1554.5      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok                 10.9   1277.7      8.5     1.08      7.9         9/4ms
review fixtures: M2-T3b                      ok                 26.2   1618.7     21.7     1.05     20.5       48/25ms
review fixtures: M2-T6a                      ok (memoized)       0.0        -        -
review fixtures: M3-D2spike                  ok                 34.6   1312.5     24.4     1.11     21.9       62/26ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                 12.3   1075.2     11.2     none     11.2       23/11ms
review fixtures: M3-T11                      ok                 14.2   1091.4      8.5     1.09      7.8       25/11ms
review fixtures: M3-T12                      ok                 79.8   1040.4     11.4     1.06     10.7        36/9ms
review fixtures: M3-T13a                     ok                 69.4   1618.8     34.5     1.05     32.6       86/36ms
review fixtures: M3-T16b                     ok                 20.3   1165.1     13.7     1.09     12.5       38/16ms
review fixtures: M3-T18                      ok (memoized)       0.0        -        -
review fixtures: M3-T1a                      ok                  0.2    933.3      0.1
review fixtures: M3-T1c                      ok                  7.0    986.3     13.7     none     13.7         2/0ms
review fixtures: M3-T3a                      ok                  0.2    933.3      0.1
review fixtures: M3-T3b                      ok                 39.7   1045.0     34.6     1.12     30.8        36/8ms
review fixtures: M3-T3c                      ok                  2.6   1381.7      1.5
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok (memoized)       0.0        -        -
review fixtures: M4-F2                       ok                  0.5    933.3      0.3
review fixtures: M4-F4                       ok                  0.5   1092.0      0.3
review fixtures: M4                          ok                  0.2    933.6      0.1
review fixtures: M4-T15a                     ok                  0.2    933.6      0.1
review fixtures: M4-T15b                     ok                  0.2    933.6      0.1
review fixtures: M4-T16b                     ok                  0.2    933.9      0.1
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  0.2    933.9      0.1
review fixtures: M4-T1c                      ok                  0.1    934.2      0.1
review fixtures: M4-T1d                      ok                  0.1    934.2      0.1
review fixtures: M4-T1e                      ok                  6.5    964.7      4.5     none      4.5         8/4ms
review fixtures: M4-T2a                      ok                  0.7    934.4      0.5
review fixtures: M4-T2b                      ok                  0.2    934.5      0.1
review fixtures: M4-T3a                      ok                 23.5   1167.3     14.0     1.09     12.8       46/20ms
review fixtures: M4-T3b                      ok                  5.0    957.9      3.4     none      3.4         9/4ms
review fixtures: M4-T4a                      ok                 25.1   1214.7     18.7     1.14     16.3       43/12ms
review fixtures: M4-T4b                      ok                 36.7   1403.0     24.6     1.12     21.8       58/20ms
review fixtures: M4-T6                       ok                  0.1    934.5      0.1
review fixtures: M4-T8e                      ok                  0.1    934.7      0.1
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                  2.6    939.2      1.4
review fixtures: M5-t0warm                   ok                  5.2    947.7      1.4     none      1.4         7/4ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok                 15.4   1077.1      8.9     none      8.9       27/12ms
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok                 20.4   1143.5     13.9     1.12     12.3       26/10ms
review fixtures: M5-T1d-d3                   ok (memoized)       0.0        -        -
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  0.2    934.8      0.1
review fixtures: M5-T2a                      ok                  0.1    934.8      0.1
review fixtures: M5-T2b                      ok                  6.1    978.5      5.7     1.06      5.4         0/0ms
review fixtures: M5-T2c                      ok                 35.7   1439.0     28.0     1.07     26.0       39/15ms
review fixtures: M5-T2d                      ok                  0.1    935.0      0.1
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok                  0.0    935.1      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  2.9    939.2      2.1     none      2.1         5/1ms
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
review fixtures: M6-flake8                   ok                 17.2   1004.1     18.5     1.06     17.3         0/0ms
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
review fixtures: M6-S1-f4                    ok                 82.8   1022.3     13.6     1.06     12.8       50/22ms
review fixtures: M6-T1a                      ok                  0.2    935.1      0.2
review fixtures: M6-T1b                      ok (memoized)       0.0        -        -
review fixtures: M6-T1c                      ok (memoized)       0.0        -        -
review fixtures: M6-T1d                      ok                 42.3   1320.6     25.5     1.11     22.9       73/30ms
review fixtures: M6-T1e                      ok                 13.2   1088.7      9.1     1.09      8.3       25/10ms
review fixtures: M6-T2a                      ok                 39.4   1467.3     26.9     1.10     24.4       55/26ms
review fixtures: M6-T2b                      ok                 19.6   1144.6     12.1     1.12     10.7       29/11ms
review fixtures: M6-T2c                      ok                 25.1   1240.0     17.4     1.12     15.5       62/27ms
review fixtures: M6-T2d-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T2d                      ok (memoized)       0.0        -        -
review fixtures: M6-T2f                      ok                 24.9   1278.0     19.8     1.08     18.3       33/12ms
review fixtures: M6-T2g                      ok                 16.2   1122.9     11.0     1.11      9.8       30/12ms
review fixtures: M6-T2h                      ok (memoized)       0.0        -        -
review fixtures: M6-T3a                      ok                 21.8   1189.3     15.3     1.12     13.6       35/17ms
review fixtures: M6-T3b                      ok (memoized)       0.0        -        -
review fixtures: M6-T4a                      ok (memoized)       0.0        -        -
review fixtures: M6-T4b-f1                   ok                 24.9   1216.0     17.9     1.14     15.7       39/12ms
review fixtures: M6-T4b                      ok                 62.4   1554.1     36.5     1.13     32.2      114/41ms
review fixtures: M6-T4c                      ok                 23.6   1190.8     14.4     1.12     12.8       43/19ms
review fixtures: M6-T4e                      ok                 30.1   1342.8     16.9     1.12     15.1       59/21ms
review fixtures: M6-T5                       ok (memoized)       0.0        -        -
review fixtures: M6-T6-act                   ok                 26.3   1266.4     17.9     1.14     15.6       54/22ms
review fixtures: M6-T6                       ok                 45.3   1366.0     29.0     1.11     26.0       80/29ms
review fixtures: M7-T1b                      ok (memoized)       0.0        -        -
review fixtures: M7-T8                       ok (memoized)       0.0        -        -
review fixtures: M8-F1                       ok                  0.0    935.4      0.0     none      0.0         0/0ms
review fixtures: M8-T1b                      ok                 11.2   1056.3      7.0     none      7.0        15/5ms
review fixtures: M8-T3a                      ok                 17.6   1106.5     10.5     1.14      9.2       34/14ms
review fixtures: M8-T3b                      ok                 13.8   1106.1      8.8     1.14      7.6       27/12ms
review fixtures: M8-T3c                      ok                 18.5   1124.7     11.9     1.11     10.6       31/13ms
review fixtures: M8-T5e                      ok                 10.7   1061.5      6.2     1.12      5.6        14/5ms
review fixtures: M8-T5i                      ok                  4.7    952.6      2.7     1.12      2.4         7/4ms
review fixtures: M8-T5j                      ok                  3.7    969.1      3.6     none      3.6         1/0ms
review fixtures: M8-T5l                      ok                  2.9    942.4      1.8     none      1.8         5/1ms
review fixtures: M8-T5n                      ok                 60.0   1527.5     31.6     1.12     28.0       98/37ms
review fixtures: M8-T5q                      ok                  4.6    956.8      2.8     none      2.8         7/3ms
review fixtures: M8-T5t                      ok (memoized)       0.0        -        -
review fixtures: M8-T5u                      ok                  9.9   1050.5      5.9     none      5.9        10/2ms
review fixtures: M8-T7-r10                   ok                  2.0    939.7      1.6     none      1.6         2/0ms
review fixtures: M8-T7-r11                   ok                  0.1    935.4      0.0     none      0.0         0/0ms
review fixtures: M8-T7-r12                   ok                  3.2    943.1      2.1     none      2.1         6/2ms
review fixtures: M8-T7-r5                    ok                 33.4   1415.3     20.4     1.12     18.1       43/12ms
review fixtures: M8-T7-r6                    ok                  1.8    937.4      1.2     none      1.2         2/0ms
review fixtures: M8-T7-r7                    ok                  0.2    935.9      0.1     none      0.1         0/0ms
review fixtures: M8-T7-r8                    ok                  0.1    936.1      0.0     none      0.0         0/0ms
review fixtures: M8-T7-r9                    ok                 35.9   1379.0     20.3     1.11     18.2       53/18ms
build of generated code                      ok               1166.5   1618.8   2574.4
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                 21.2   1549.1     24.2
determinism check (extract, lean twice, cmp) ok                 37.6   1592.3     21.2
near-miss quick (11 programs, all compilers) ok                  1.0    936.4      0.8
diff --profile quick, fixtures + generated   ok                158.5    452.2    452.9
evidence --all                               ok                 23.8    293.5     82.3
coverage rule (achates coverage)             ok                  1.9   1793.4      0.9
licenses of the public fixtures (achates licenses check) ok                  4.7   1793.3      2.3
review fixtures: M1-T4b                      ok                 13.4    266.2     15.6     none     15.6         0/0ms
review fixtures: M3-T2                       ok                  3.9    266.7      4.1     none      4.1         0/0ms
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -      8.2
the gate's own shell                         accounting            -        -   1295.8
```
