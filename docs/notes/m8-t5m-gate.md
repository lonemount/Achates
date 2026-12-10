# M8-T5m: the merge gate (`make gate`, once, foreground-equivalent, lane T cores 0,2,4,6)

Run on `475c540ed` (the implementation commit), a clean tree, 1-minute load 0.77 before it. Command: `make gate > build/gate-m8t5m.log` (23,902 lines; the table below is its last 179 lines).
Result: **every step ok** (171 rows: 147 ran, 24 memoized), no set over its CPU cap, no step ended by the wall-clock limit (1800 s; the gate took 951.6 s), the `proofs` step ok
(2.6 s: the main-state tree has no statement; the snapshot run is in `docs/notes/m8-t5m.md`). The total line is

    total FAILED, over budget wall=951.6 budget=600 limit=1800.0 C=3517.5 f=1.00 judged=3517.5 Q=4/1 S=2400.0 (wall over the budget)

so the gate fails only over its budget (judged 3,517.5 CPU s against a share of 2,400 s; wall 951.6 s against 600 s), which `CLAUDE.md` counts: the table is recorded and the gate is
not rerun. Mutation, Gradle (613.6 s of the wall) and the review sets carry the cost; this task's own steps (`proofs`, `review fixtures: M8-T1b`, `M8-T5e`) took 2.6, 7.4 and 6.4 s.
The "STOP:" lines in the log are the catalog-structure tests' expected refusals. The gate's own `--self-test` ran separately: all ok (2 m 22 s).

```
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  0.1   1798.1      0.2
achates fixtures lint                        ok                  0.3   1797.9      0.5
achates fixtures build                       ok                  1.0   1797.6      2.0
achates fixtures list                        ok                  0.5   1796.5      0.6
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.0   1796.0      0.0
mutation runner self-test                    ok                 44.3   1795.9     51.8
deep verdict judge self-test                 ok                  1.1   1751.6      1.3
make check-promise                           ok                  0.0   1750.4      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1798.6      0.0
gradle build                                 ok                613.6   1797.9      2.9
golden IR and Lean of the fixtures           ok                  2.0    991.2      2.5
JDK/Kotlin model closure (49 roots)          ok                  2.1    989.0      2.2
make check-roles                             ok                  0.0   1034.3      0.0
proofs                                       ok                  2.6   1522.6      1.4
review fixtures: C1-codecache-f1             ok                 23.3   1243.8     24.0     1.10     21.7        16/8ms
review fixtures: C1-N1                       ok                 27.7   1311.9     26.6     1.06     24.9        19/6ms
review fixtures: C1-S2-f2                    ok                  4.7    989.1      4.1     1.08      3.8         2/2ms
review fixtures: C1-S4-f1                    ok                  8.0    997.3      8.2     none      8.2         8/6ms
review fixtures: C1-S4                       ok                  7.5    998.1      7.4     none      7.4         7/6ms
review fixtures: C1-S5-f1                    ok                 22.3   1357.8     19.4     1.07     18.0       32/16ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 14.5   1427.2     14.1     none     14.1         6/3ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                 15.3   1442.7     15.8
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 20.1   1183.0     18.8     1.06     17.6        21/8ms
review fixtures: M2-S1                       ok                 16.9   1186.9     18.9
review fixtures: M2-T1a                      ok                 20.9   1184.2     20.3
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                 20.7   1518.5     20.0
review fixtures: M2-T1e                      ok                 24.4   1543.1     19.6
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 39.3   1582.5     21.8     1.10     19.7      121/76ms
review fixtures: M2-T6a                      ok                 16.8   1105.9     16.9     1.08     15.6       23/16ms
review fixtures: M3-D2spike                  ok                 23.5   1414.1     23.2     1.08     21.5       26/16ms
review fixtures: M3-R2                       ok                 15.0   1021.9     10.9     none     10.9       25/15ms
review fixtures: M3-S1                       ok                 10.3   1019.0     10.7     none     10.7       18/10ms
review fixtures: M3-T11                      ok                 13.5   1106.7     10.3     none     10.3       15/12ms
review fixtures: M3-T12                      ok                 31.6   1163.1     11.0     1.09     10.1       61/31ms
review fixtures: M3-T13a                     ok                 66.8   1649.4     30.1     1.10     27.3      108/63ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2    931.7      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                 11.3    928.1     19.8
review fixtures: M3-T1c                      ok                  9.9   1019.0     13.9     none     13.9       18/10ms
review fixtures: M3-T3a                      ok                 13.0    931.2     12.5
review fixtures: M3-T3b                      ok                 42.4   1169.9     34.1     1.09     31.2       80/45ms
review fixtures: M3-T3c                      ok                 28.1   1402.7     23.8
review fixtures: M3-T4a                      ok                 32.7   1460.0     30.7     1.08     28.3       29/17ms
review fixtures: M3-T6                       ok                 24.4   1344.4     23.3     1.07     21.7       27/14ms
review fixtures: M4-F2                       ok                  5.5    933.8      5.7
review fixtures: M4-F4                       ok                 10.6   1067.8     10.2
review fixtures: M4                          ok                 12.0    935.1     10.7
review fixtures: M4-T15a                     ok                  3.6    935.5      3.5
review fixtures: M4-T15b                     ok                  5.2    939.1      5.1
review fixtures: M4-T16b                     ok                  4.3    939.6      4.1
review fixtures: M4-T16c                     ok                  8.2   1000.9      7.6     none      7.6        11/8ms
review fixtures: M4-T16d                     ok                 15.9   1051.8     13.9     1.06     13.0       26/13ms
review fixtures: M4-T1a                      ok                  3.5    943.2      3.2
review fixtures: M4-T1c                      ok                  4.5    947.8      4.3
review fixtures: M4-T1d                      ok                 12.9    948.7     12.7
review fixtures: M4-T1e                      ok                  4.6   1002.1      4.4     none      4.4         6/3ms
review fixtures: M4-T2a                      ok                 13.7    952.9     12.9
review fixtures: M4-T2b                      ok                 36.9    958.9     33.4
review fixtures: M4-T3a                      ok                 15.1   1219.5     13.3     1.05     12.6       21/11ms
review fixtures: M4-T3b                      ok                  3.5    990.3      3.2     none      3.2         3/2ms
review fixtures: M4-T4a                      ok                 16.8   1300.7     18.0     none     18.0        16/5ms
review fixtures: M4-T4b                      ok                 24.4   1427.2     23.4     1.08     21.6        16/9ms
review fixtures: M4-T6                       ok                 10.5    959.4     10.5
review fixtures: M4-T8e                      ok                 16.0    964.0     14.5
review fixtures: M5-deeprow-f1               ok                  9.9   1011.0      9.4     1.06      8.9        14/7ms
review fixtures: M5-diffmemo                 ok                 15.4   1026.6     12.3     none     12.3       25/16ms
review fixtures: M5-F3a                      ok                 15.2   1093.2     13.4     1.08     12.4       37/24ms
review fixtures: M5-F3b-f1                   ok                  3.7    984.8      3.5     1.08      3.3         3/1ms
review fixtures: M5-F3b-f2                   ok                 11.4   1030.5     17.7     1.10     16.0        12/8ms
review fixtures: M5-F3b-f3                   ok                 25.1   1109.4     30.5     1.08     28.0       42/29ms
review fixtures: M5-F3b                      ok                 29.6   1283.7     25.2     1.06     23.7       24/15ms
review fixtures: M5-F4                       ok                 24.6    984.1     23.5
review fixtures: M5-t0warm                   ok                  3.5    992.4      1.3     none      1.3         2/1ms
review fixtures: M5-T10a                     ok                 22.8   1253.8      9.4     1.10      8.5        18/8ms
review fixtures: M5-T10b-port                ok                 15.6   1083.5     14.8     1.06     13.8       17/11ms
review fixtures: M5-T1a                      ok                 11.8   1054.9      8.4     1.06      7.8       22/15ms
review fixtures: M5-T1b                      ok                  3.3    986.7      3.3     1.08      3.0         1/0ms
review fixtures: M5-T1c                      ok                 21.2   1127.3     13.8     1.12     12.2       67/40ms
review fixtures: M5-T1d-d3                   ok                  8.3   1038.9      9.1     none      9.1         5/1ms
review fixtures: M5-T1d                      ok                 11.1   1042.5     10.8     none     10.8        11/3ms
review fixtures: M5-T1-f1                    ok                 23.4   1264.9     24.1     1.08     22.2       21/10ms
review fixtures: M5-T1-f2                    ok                 11.1    975.3      8.9
review fixtures: M5-T2a                      ok                 20.8    979.9     19.1
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok                 27.7   1463.1     26.8     1.09     24.5       20/10ms
review fixtures: M5-T2d                      ok                  4.8    980.4      4.4
review fixtures: M5-T2-f1                    ok                 18.4   1089.0     18.1     none     18.1       33/22ms
review fixtures: M5-T7b                      ok                  0.0    980.6      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  2.3    986.7      2.1     1.08      1.9         0/0ms
review fixtures: M6-F1b                      ok                 18.4   1319.9     17.8     1.06     16.7        10/6ms
review fixtures: M6-F1                       ok                 12.0   1031.2     12.3     1.10     11.1        12/8ms
review fixtures: M6-F2                       ok                 18.7   1220.4     17.5     1.05     16.5       27/16ms
review fixtures: M6-F4                       ok                 30.5   1131.3     20.2     1.12     17.9       93/62ms
review fixtures: M6-F5                       ok                 21.6   1241.3     21.3     1.10     19.3        18/9ms
review fixtures: M6-F6b                      ok                 32.5   1390.3     27.2     1.04     26.1       49/32ms
review fixtures: M6-F6                       ok                 20.5   1201.5     21.1     1.08     19.5       20/10ms
review fixtures: M6-F7                       ok                 11.3   1008.8     10.9     1.06     10.2        16/8ms
review fixtures: M6-flake2-f1                ok                 14.3   1057.0     14.9     1.06     13.9       22/15ms
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok                 13.7   1035.8      3.2     1.10      2.9         7/5ms
review fixtures: M6-flake7                   ok                 21.2   1230.8     19.4     1.05     18.4       24/14ms
review fixtures: M6-flake8                   ok                 23.5   1162.6     19.2     1.09     17.6       35/18ms
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok                 34.3   1412.5     29.2     1.04     28.0       42/26ms
review fixtures: M6-G4-r                     ok                 28.5   1329.3     26.4     1.06     24.7       18/10ms
review fixtures: M6-G4                       ok                 17.5   1084.2     16.3     1.06     15.3       20/13ms
review fixtures: M6-G5                       ok                  5.9    997.3      5.6     none      5.6         7/6ms
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok                  0.5    980.6      0.5     none      0.5         0/0ms
review fixtures: M6-P1-f1-p7                 ok                 32.0   1139.0     17.5     1.12     15.5      110/67ms
review fixtures: M6-P1-f1                    ok                 21.0   1204.2     20.3     1.08     18.8       22/12ms
review fixtures: M6-r12-f1                   ok                  0.2    980.9      0.2     none      0.2         0/0ms
review fixtures: M6-S1-f2                    ok                 77.2   1649.4     38.7     1.10     35.1      152/94ms
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f4                    ok                 31.8   1180.7     13.0     1.06     12.2       29/14ms
review fixtures: M6-T1a                      ok                 28.0    981.1     30.1
review fixtures: M6-T1b                      ok                 15.3   1070.5     15.5     1.06     14.5        10/6ms
review fixtures: M6-T1c                      ok                 22.4   1209.5     20.9     1.08     19.3       28/15ms
review fixtures: M6-T1d                      ok                 26.9   1469.8     24.7     1.09     22.5        13/8ms
review fixtures: M6-T1e                      ok                  8.4   1042.9      8.6     none      8.6        10/2ms
review fixtures: M6-T2a                      ok                 37.4   1497.7     26.7     1.08     24.6       67/39ms
review fixtures: M6-T2b                      ok                 12.3   1256.2     11.6     none     11.6        13/6ms
review fixtures: M6-T2c                      ok                 18.6   1283.7     16.8     1.06     15.7       13/10ms
review fixtures: M6-T2d-f1                   ok                 49.9   1519.9     41.2     1.08     38.1      111/70ms
review fixtures: M6-T2d                      ok                 27.7   1284.1     28.0     1.06     26.2       21/14ms
review fixtures: M6-T2f                      ok                 23.7   1374.4     19.5     1.07     18.1       39/24ms
review fixtures: M6-T2g                      ok                 11.2   1062.0     10.4     none     10.4        13/9ms
review fixtures: M6-T2h                      ok                  2.6    984.1      2.5     none      2.5         3/1ms
review fixtures: M6-T3a                      ok                 17.0   1100.6     15.1     1.08     13.9       34/22ms
review fixtures: M6-T3b                      ok                  8.4   1006.7      8.1     1.06      7.6        15/8ms
review fixtures: M6-T4a                      ok                 14.6   1066.5     15.1     none     15.1       14/10ms
review fixtures: M6-T4b-f1                   ok                 17.4   1301.3     17.2     none     17.2        17/6ms
review fixtures: M6-T4b                      ok                 67.8   1572.0     36.3     1.11     32.5     180/108ms
review fixtures: M6-T4c                      ok                 23.2   1335.2     22.4     1.07     20.8       18/11ms
review fixtures: M6-T4e                      ok                 33.3   1377.9     29.2     1.07     27.3       48/30ms
review fixtures: M6-T5                       ok                  3.8    988.8      3.5     1.08      3.2         2/2ms
review fixtures: M6-T6-act                   ok                 21.2   1350.6     17.2     1.07     16.0       26/13ms
review fixtures: M6-T6                       ok                 40.8   1504.1     28.2     1.08     26.1       79/46ms
review fixtures: M7-T1b                      ok                  1.6    983.2      1.5     none      1.5         2/0ms
review fixtures: M7-T8                       ok                 15.6   1077.7     14.7     1.06     13.8        11/7ms
review fixtures: M8-F1                       ok                  0.0    981.3      0.0     none      0.0         0/0ms
review fixtures: M8-T1b                      ok                  7.4   1034.1      6.5     1.10      5.8         3/2ms
review fixtures: M8-T5e                      ok                  6.4   1008.6      5.8     1.06      5.4        10/5ms
review fixtures: M8-T5i                      ok (memoized)       0.0        -        -
review fixtures: M8-T5j                      ok (memoized)       0.0        -        -
review fixtures: M8-T5l                      ok (memoized)       0.0        -        -
build of generated code                      ok                 51.0   1649.4     44.9
keys: the proof's reading of the reports     ok                 11.7   1050.7     10.8
conformance --profile quick                  ok                  4.3   1527.2      3.9
determinism check (extract, lean twice, cmp) ok                 20.9   1435.1     19.0
near-miss quick (11 programs, all compilers) ok                  0.7    981.6      0.9
diff --profile quick, fixtures + generated   ok                 71.0   1598.2    103.8
evidence --all                               ok                 39.3   1148.8     80.8
coverage rule (achates coverage)             ok                  0.9   1796.0      0.9
licenses of the public fixtures (achates licenses check) ok                  3.2   1796.0      2.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok                 45.2    903.6     26.8     none     26.8         0/0ms
review fixtures: M5-T10b                     ok                 53.8    904.0     22.9     none     22.9         0/0ms
gradle daemons                               accounting            -        -      8.9
the gate's own shell                         accounting            -        -   1233.9
total FAILED, over budget wall=951.6 budget=600 limit=1800.0 C=3517.5 f=1.00 judged=3517.5 Q=4/1 S=2400.0 (wall over the budget)
make: *** [Makefile:22: gate] Error 1
gate exit 2
```
