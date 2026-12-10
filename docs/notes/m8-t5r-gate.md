# M8-T5r gate — over budget only (counted)

2026-10-27, implementation `b9983f793`, base `2b9a07bde` (`Merge M8-T5p`). `make gate`,
lane T cores 0,2,4,6, once, in the foreground (the tool moved it to the background after 10 minutes; it finished at 955 s wall, so one invocation, no rerun). Log `build/gate-m8-t5r.log`: 2301400 bytes, sha256 `3c6a5b3bc225689e…`, not committed;
the table below is its last table.

**Result:** exit 1 (make: 2), `total FAILED, over budget wall=954.2 budget=600 limit=1800.0 C=3532.6 f=1.00 judged=3532.6 Q=4/1 S=2400.0 (wall over the budget)`. 177 step rows, all ok: 152 ran, 25 memoized (rows ending `ok (memoized)`, all review sets);
the review sets are 151 of the rows (126 ran, 25 memoized, `M8-T5q`, `M8-T5j`, `M8-T1b`, `M8-T5e` among them, ok); no set over its cap, no step ended by the wall-clock limit (1800 s), no cancelled or unstarted step. The first two rows are the
task's: `lake preflight (scripts/lake.sh --check)` 0.0 s and `lake callers (scripts/lake.sh --census)` 0.1 s. `proofs` ran (not memoized: both scripts are in `PROOFS_PATHS`) and passed, 7.0 s wall. `gradle build` 636.2 s. The gate's
load factor stayed between 1.00 and 1.14 (probe readings at the end of the log). Counted by CLAUDE.md's rule (a gate that fails only over its budget, every step finished and ok): recorded, not rerun.

```
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.1   1799.4      0.1
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  0.1   1798.0      0.2
achates fixtures lint                        ok                  0.3   1797.8      0.5
achates fixtures build                       ok                  1.5   1797.4      2.0
achates fixtures list                        ok                  1.0   1795.9      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.1   1794.8      0.0
mutation runner self-test                    ok                 47.4   1794.7     53.0
deep verdict judge self-test                 ok                  1.1   1747.2      1.2
make check-promise                           ok                  0.0   1746.0      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1798.4      0.0
gradle build                                 ok                636.2   1797.8      2.9
golden IR and Lean of the fixtures           ok                  2.0    994.6      2.5
JDK/Kotlin model closure (49 roots)          ok                  2.2    990.9      2.2
make check-roles                             ok                  0.0   1009.9      0.0
proofs                                       ok                  7.0   1425.6      5.4
review fixtures: C1-codecache-f1             ok                 26.7   1412.3     24.2     1.05     23.0       25/12ms
review fixtures: C1-N1                       ok                 29.6   1385.3     26.2     1.09     24.0       46/21ms
review fixtures: C1-S2-f2                    ok                  4.6    992.4      4.3     none      4.3         0/0ms
review fixtures: C1-S4-f1                    ok                  8.9   1003.7      8.2     none      8.2        14/8ms
review fixtures: C1-S4                       ok                  9.2   1009.6      7.3     1.07      6.8        16/9ms
review fixtures: C1-S5-f1                    ok                 31.9   1226.1     19.8     1.11     17.8      125/79ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 17.1   1352.1     14.0     1.08     12.9       29/16ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                 14.8   1440.7     15.6
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 20.4   1161.1     18.8     1.10     16.9        21/7ms
review fixtures: M2-S1                       ok                 12.8   1020.5     18.5
review fixtures: M2-T1a                      ok                 19.3   1161.3     20.4
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                 15.1   1477.0     20.0
review fixtures: M2-T1e                      ok                 22.3   1504.0     19.5
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 38.1   1572.2     22.2     1.13     19.5      111/63ms
review fixtures: M2-T6a                      ok                 15.1   1097.6     16.7     1.08     15.4       26/17ms
review fixtures: M3-D2spike                  ok                 22.5   1267.4     23.3     1.06     21.9        10/3ms
review fixtures: M3-R2                       ok                 13.6   1057.8     10.8     1.07     10.0       14/10ms
review fixtures: M3-S1                       ok                  8.7   1029.4     10.7     1.05     10.2         8/4ms
review fixtures: M3-T11                      ok                 13.6   1066.6     10.3     none     10.3        15/9ms
review fixtures: M3-T12                      ok                 25.8   1151.6     11.0     1.09     10.0        18/9ms
review fixtures: M3-T13a                     ok                 75.0   1579.2     30.5     1.09     28.0     210/114ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2    923.2      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                 10.1    922.0     19.8
review fixtures: M3-T1c                      ok                  8.7   1007.5     13.7     1.07     12.8        16/9ms
review fixtures: M3-T3a                      ok                 10.8    922.8     12.2
review fixtures: M3-T3b                      ok                 34.4   1151.4     34.6     1.09     31.7       30/18ms
review fixtures: M3-T3c                      ok                 25.5    987.3     23.7
review fixtures: M3-T4a                      ok                 66.7   1646.1     32.0     1.08     29.6      119/63ms
review fixtures: M3-T6                       ok                 32.9   1234.5     23.4     1.11     21.0      108/67ms
review fixtures: M4-F2                       ok                  5.9    929.4      5.8
review fixtures: M4-F4                       ok                 10.7    930.8     10.2
review fixtures: M4                          ok                 11.1    933.2     10.7
review fixtures: M4-T15a                     ok                  3.6    933.2      3.5
review fixtures: M4-T15b                     ok                  5.2    936.1      5.1
review fixtures: M4-T16b                     ok                  4.2    937.6      4.1
review fixtures: M4-T16c                     ok                  9.3   1013.2      7.6     1.07      7.1         9/3ms
review fixtures: M4-T16d                     ok                 15.8   1073.9     14.2     1.07     13.2        18/7ms
review fixtures: M4-T1a                      ok                  3.3    939.7      3.2
review fixtures: M4-T1c                      ok                  4.7    944.5      4.3
review fixtures: M4-T1d                      ok                 13.0    946.2     12.7
review fixtures: M4-T1e                      ok                  4.5    988.6      4.3     none      4.3         3/1ms
review fixtures: M4-T2a                      ok                 13.9    951.7     12.9
review fixtures: M4-T2b                      ok                 35.8    955.2     33.3
review fixtures: M4-T3a                      ok                 15.2   1116.7     13.4     1.10     12.2        12/5ms
review fixtures: M4-T3b                      ok                  3.3    996.9      3.2     none      3.2         1/0ms
review fixtures: M4-T4a                      ok                 16.8   1168.3     17.8     1.10     16.1        15/5ms
review fixtures: M4-T4b                      ok                 24.1   1310.9     23.4     1.10     21.1       33/15ms
review fixtures: M4-T6                       ok                 10.2    956.7     10.5
review fixtures: M4-T8e                      ok                 15.5    960.3     14.5
review fixtures: M5-deeprow-f1               ok                 10.6   1040.5      9.4     none      9.4         8/4ms
review fixtures: M5-diffmemo                 ok                 13.5   1101.3     12.3     1.08     11.4       26/17ms
review fixtures: M5-F3a                      ok                 14.1   1080.7     13.3     1.07     12.4        13/6ms
review fixtures: M5-F3b-f1                   ok                  3.6    998.6      3.5     none      3.5         3/1ms
review fixtures: M5-F3b-f2                   ok                 12.5   1067.6     17.7     1.07     16.5       17/10ms
review fixtures: M5-F3b-f3                   ok                 23.7   1334.7     29.8     1.09     27.1       35/18ms
review fixtures: M5-F3b                      ok                 31.2   1355.6     25.5     1.08     23.5       51/29ms
review fixtures: M5-F4                       ok                 25.7    986.0     23.5
review fixtures: M5-t0warm                   ok                  3.4    991.0      1.3     none      1.3         0/0ms
review fixtures: M5-T10a                     ok                 23.8   1280.6      9.7     1.06      9.1         6/3ms
review fixtures: M5-T10b-port                ok                 15.1   1087.5     15.0     none     15.0         6/2ms
review fixtures: M5-T1a                      ok                  8.3   1021.8      8.3     none      8.3         4/1ms
review fixtures: M5-T1b                      ok                  3.2    993.5      3.3     none      3.3         0/0ms
review fixtures: M5-T1c                      ok                 14.1   1041.2     13.1     none     13.1        11/6ms
review fixtures: M5-T1d-d3                   ok                 10.2   1029.8      9.2     1.05      8.7        10/4ms
review fixtures: M5-T1d                      ok                 11.5   1109.2     10.8     none     10.8         5/1ms
review fixtures: M5-T1-f1                    ok                 26.8   1418.4     24.4     1.05     23.2       28/14ms
review fixtures: M5-T1-f2                    ok                  9.7    961.5      8.8
review fixtures: M5-T2a                      ok                 21.0    977.9     19.1
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok                 30.8   1358.9     27.1     1.08     25.0       52/33ms
review fixtures: M5-T2d                      ok                  4.7    982.7      4.2
review fixtures: M5-T2-f1                    ok                 19.1   1264.5     18.3     1.06     17.2         9/3ms
review fixtures: M5-T7b                      ok                  0.0    983.0      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  2.0    987.3      2.0     none      2.0         1/0ms
review fixtures: M6-F1b                      ok                 19.3   1244.8     17.8     1.09     16.3       24/11ms
review fixtures: M6-F1                       ok                 12.2   1043.9     12.4     none     12.4         9/5ms
review fixtures: M6-F2                       ok                 19.0   1245.2     17.4     1.09     15.9       25/11ms
review fixtures: M6-F4                       ok                 19.1   1283.7     19.4     1.10     17.6        11/5ms
review fixtures: M6-F5                       ok                 23.4   1328.0     21.7     1.09     19.7       29/16ms
review fixtures: M6-F6b                      ok                 32.3   1391.4     27.2     1.09     24.9       43/19ms
review fixtures: M6-F6                       ok                 19.1   1286.6     21.2     1.10     19.3        16/8ms
review fixtures: M6-F7                       ok                 12.7   1054.0     10.8     1.07     10.1         9/4ms
review fixtures: M6-flake2-f1                ok                 14.1   1054.9     14.9     1.07     13.9         9/4ms
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok                 13.8   1019.4      3.1     none      3.1         8/4ms
review fixtures: M6-flake7                   ok                 20.5   1301.3     19.6     1.10     17.8       37/16ms
review fixtures: M6-flake8                   ok                 20.9   1094.8     18.9     1.08     17.5       24/15ms
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok                 36.7   1478.3     29.2     1.07     27.3       55/31ms
review fixtures: M6-G4-r                     ok                 29.3   1435.0     26.5     1.05     25.1       34/20ms
review fixtures: M6-G4                       ok                 18.3   1170.1     16.6     1.10     15.0        14/5ms
review fixtures: M6-G5                       ok                  6.0   1000.3      5.7     none      5.7         4/1ms
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok                  0.6    985.2      0.5     none      0.5         2/0ms
review fixtures: M6-P1-f1-p7                 ok                 23.8   1194.0     17.4     1.08     16.0       36/19ms
review fixtures: M6-P1-f1                    ok                 21.8   1256.5     20.3     1.09     18.6        21/6ms
review fixtures: M6-r12-f1                   ok                  0.3    983.4      0.2     1.05      0.2         0/0ms
review fixtures: M6-S1-f2                    ok                 73.7   1646.2     39.4     1.08     36.4      139/73ms
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f4                    ok                 21.0   1115.2     12.8     1.10     11.6       24/14ms
review fixtures: M6-T1a                      ok                 28.3    983.7     30.1
review fixtures: M6-T1b                      ok                 18.0   1072.2     15.7     1.07     14.6       24/13ms
review fixtures: M6-T1c                      ok                 22.7   1324.3     20.9     1.09     19.0       26/14ms
review fixtures: M6-T1d                      ok                 30.7   1383.0     24.8     1.09     22.7       52/29ms
review fixtures: M6-T1e                      ok                  9.3   1026.9      8.6     1.05      8.2         7/3ms
review fixtures: M6-T2a                      ok                 26.4   1461.7     26.0     1.09     23.8       41/17ms
review fixtures: M6-T2b                      ok                 13.0   1094.0     11.7     1.08     10.8        16/9ms
review fixtures: M6-T2c                      ok                 16.1   1177.3     16.7     1.08     15.4         1/0ms
review fixtures: M6-T2d-f1                   ok                 49.0   1520.6     41.2     1.07     38.4      107/64ms
review fixtures: M6-T2d                      ok                 30.5   1471.5     27.1     1.07     25.3       42/23ms
review fixtures: M6-T2f                      ok                 20.5   1304.4     19.6     1.10     17.7       34/14ms
review fixtures: M6-T2g                      ok                 12.0   1052.8     10.2     1.07      9.5         9/4ms
review fixtures: M6-T2h                      ok                  2.5    990.1      2.5     none      2.5         0/0ms
review fixtures: M6-T3a                      ok                 16.3   1125.5     15.1     1.10     13.7       22/14ms
review fixtures: M6-T3b                      ok                  9.7   1031.5      8.2     1.05      7.8         8/4ms
review fixtures: M6-T4a                      ok                 14.6   1082.4     14.7     1.07     13.7        11/5ms
review fixtures: M6-T4b-f1                   ok                 16.5   1184.9     17.3     1.08     15.9         4/1ms
review fixtures: M6-T4b                      ok                 55.5   1533.9     36.1     1.09     33.1      131/73ms
review fixtures: M6-T4c                      ok                 25.1   1140.4     22.9     1.09     20.9       24/16ms
review fixtures: M6-T4e                      ok                 30.4   1141.9     29.6     1.09     27.0       29/18ms
review fixtures: M6-T5                       ok                  3.6    994.9      3.4     none      3.4         0/0ms
review fixtures: M6-T6-act                   ok                 23.9   1201.4     17.5     1.11     15.6       63/38ms
review fixtures: M6-T6                       ok                 28.9   1441.3     27.7     1.05     26.2       39/19ms
review fixtures: M7-T1b                      ok                  1.6    987.8      1.5     none      1.5         0/0ms
review fixtures: M7-T8                       ok                 16.3   1111.3     14.9     1.10     13.5        16/9ms
review fixtures: M8-F1                       ok                  0.0    983.9      0.0     1.05      0.0         0/0ms
review fixtures: M8-T1b                      ok                  7.3   1017.4      6.3     none      6.3         4/2ms
review fixtures: M8-T5e                      ok                  8.3   1005.4      5.9     1.07      5.5        16/8ms
review fixtures: M8-T5i                      ok (memoized)       0.0        -        -
review fixtures: M8-T5j                      ok (memoized)       0.0        -        -
review fixtures: M8-T5l                      ok (memoized)       0.0        -        -
review fixtures: M8-T5n                      ok (memoized)       0.0        -        -
review fixtures: M8-T5q                      ok                  3.2    994.2      2.7     none      2.7         0/0ms
build of generated code                      ok                 58.3   1646.2     50.6
keys: the proof's reading of the reports     ok                 11.0   1040.5     10.9
conformance --profile quick                  ok                  4.4   1481.6      3.9
determinism check (extract, lean twice, cmp) ok                 22.4   1405.5     19.1
near-miss quick (11 programs, all compilers) ok                  1.0    984.6      0.9
diff --profile quick, fixtures + generated   ok                 66.9   1587.8    104.5
evidence --all                               ok                 40.2   1225.3     80.8
coverage rule (achates coverage)             ok                  1.6   1794.9      0.9
licenses of the public fixtures (achates licenses check) ok                  5.2   1794.8      2.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok                 45.2    898.9     26.9     none     26.9         0/0ms
review fixtures: M5-T10b                     ok                 52.5    899.3     22.7     none     22.7         0/0ms
gradle daemons                               accounting            -        -      5.4
```
