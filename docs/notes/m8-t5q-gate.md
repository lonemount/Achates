# M8-T5q: the single foreground gate

2026-10-27 UTC, branch `M8-T5q`, implementation `5c221e7c6`.
Command: `make gate > build/m8-t5q-gate.log 2>&1`, foreground, once.
Lane T: cores 0,2,4,6; CPU quota 4. No budget, CPU share, wall-clock
limit, probe baseline or input count changed.

Exit 2, **over budget only**: all 174 step rows ok (103 ran,
71 memoized), including all 150 review sets. `review fixtures: M8-T5n`
is green: Leaf, Census, collide, BuildConfig. The old-line expectation
mentioned by the task entry is absent on this base; no fixture changed.
No set exceeded its cap, and no step was cancelled or stopped by a limit.
One stall diagnostic for `gradle build` at about 122 s reported "under
1 CPU second in 120 seconds"; that step resumed and finished ok (756.5 s).
There was no M6-flake3 stop. Wall 1356.1 s of
600 s; judged CPU 5034.7 s of 2400 s; wall limit 1800 s. This counts under
CLAUDE.md's budget-only gate rule and is not rerun.

The generated-code step built 1508 packages without warning and reused
130 recorded passes, 1638 packages total. Gradle completed, and proofs,
conformance, determinism, differential, evidence, coverage and licenses
all passed. The table and load-probe readings below are copied unchanged.

Raw log stays under build/: 1,647,562 bytes, SHA-256
`520fde76426ef2b401118e8f4d93756d807b5f08b2c26764cecb3b23ee1695a2`.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  0.1   1798.1      0.2
achates fixtures lint                        ok                  0.3   1797.9      0.5
achates fixtures build                       ok                  1.4   1797.5      2.0
achates fixtures list                        ok                  1.0   1796.0      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.1   1795.0      0.0
mutation runner self-test                    ok                 44.4   1794.8     51.5
deep verdict judge self-test                 ok                  1.2   1750.4      1.3
make check-promise                           ok                  0.0   1749.2      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1798.5      0.0
gradle build                                 ok                756.5   1797.9      3.0
golden IR and Lean of the fixtures           ok                  3.7   1096.2      2.6
JDK/Kotlin model closure (49 roots)          ok                  3.9   1079.5      2.2
make check-roles                             ok                  0.1   1153.9      0.0
proofs                                       ok                  9.4   1407.9      5.2
review fixtures: C1-codecache-f1             ok (memoized)       0.0        -        -
review fixtures: C1-N1                       ok (memoized)       0.0        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok (memoized)       0.0        -        -
review fixtures: C1-S5-f1                    ok                 30.8   1380.1     19.9     1.08     18.3       56/34ms
review fixtures: M0-T3b                      ok                  3.5   1115.4      1.8     none      1.8         0/0ms
review fixtures: M0-T4                       ok                  7.1   1137.3      4.6     none      4.6        15/6ms
review fixtures: M0-T5                       ok                 15.3   1395.7      9.5     1.10      8.6       28/16ms
review fixtures: M0-T6                       ok                 16.6   1447.4     11.1     1.13      9.8        13/8ms
review fixtures: M1-S1                       ok (memoized)       0.0        -        -
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.2   1447.8      0.1
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok                 11.3   1267.3      6.5     1.06      6.0       20/12ms
review fixtures: M1-T6                       ok                 27.5   1041.2     19.1     1.11     17.1       37/17ms
review fixtures: M2-S1                       ok                  1.8   1157.6      1.0
review fixtures: M2-T1a                      ok                  0.2   1041.2      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.3   1575.4      0.1
review fixtures: M2-T1e                      ok                  0.4   1617.8      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok                 15.3   1282.8      8.6     1.10      7.8       26/16ms
review fixtures: M2-T3b                      ok                 31.7   1649.9     21.4     1.08     19.7       74/42ms
review fixtures: M2-T6a                      ok (memoized)       0.0        -        -
review fixtures: M3-D2spike                  ok                 35.7   1284.5     23.7     1.06     22.2       61/36ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                 12.7   1116.0     10.9     1.14      9.5       19/11ms
review fixtures: M3-T11                      ok                 19.7   1195.9     10.4     1.08      9.6       27/18ms
review fixtures: M3-T12                      ok                 59.7   1040.9     11.4     1.11     10.2       98/50ms
review fixtures: M3-T13a                     ok                 74.3   1649.9     29.9     1.08     27.7      155/84ms
review fixtures: M3-T16b                     ok                 21.7   1155.7     13.5     1.08     12.4       40/27ms
review fixtures: M3-T18                      ok (memoized)       0.0        -        -
review fixtures: M3-T1a                      ok                  0.1    967.8      0.1
review fixtures: M3-T1c                      ok                 12.7    981.0     14.1     1.13     12.5        14/6ms
review fixtures: M3-T3a                      ok                  0.2    968.1      0.1
review fixtures: M3-T3b                      ok                 52.2   1041.2     35.1     1.11     31.4       84/40ms
review fixtures: M3-T3c                      ok                  2.2   1069.6      1.5
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok (memoized)       0.0        -        -
review fixtures: M4-F2                       ok                  0.5   1063.4      0.3
review fixtures: M4-F4                       ok                  0.6   1063.8      0.3
review fixtures: M4                          ok                  0.3   1063.9      0.1
review fixtures: M4-T15a                     ok                  0.1   1064.2      0.1
review fixtures: M4-T15b                     ok                  0.2   1064.2      0.1
review fixtures: M4-T16b                     ok                  0.3   1064.7      0.1
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  0.3   1064.7      0.1
review fixtures: M4-T1c                      ok                  0.2   1065.0      0.1
review fixtures: M4-T1d                      ok                  0.1   1065.0      0.1
review fixtures: M4-T1e                      ok                  6.8   1088.1      4.4     1.12      4.0         8/5ms
review fixtures: M4-T2a                      ok                  1.0   1070.7      0.5
review fixtures: M4-T2b                      ok                  0.2   1065.3      0.1
review fixtures: M4-T3a                      ok                 26.8   1349.0     14.0     1.09     12.8       40/26ms
review fixtures: M4-T3b                      ok                  6.3   1081.0      3.3     none      3.3        11/7ms
review fixtures: M4-T4a                      ok                 26.0   1225.8     18.3     1.09     16.8       45/26ms
review fixtures: M4-T4b                      ok                 41.8   1324.8     24.0     1.10     21.7       73/39ms
review fixtures: M4-T6                       ok                  0.2   1065.5      0.1
review fixtures: M4-T8e                      ok                  0.2   1065.6      0.1
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                  2.3   1082.1      1.3
review fixtures: M5-t0warm                   ok                  7.2    975.2      1.4     none      1.4         6/3ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok                 16.2   1153.6      8.7     1.08      8.0       30/21ms
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok                 20.4   1178.2     13.6     1.11     12.2       34/20ms
review fixtures: M5-T1d-d3                   ok (memoized)       0.0        -        -
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  0.2   1066.0      0.1
review fixtures: M5-T2a                      ok                  0.2   1066.0      0.1
review fixtures: M5-T2b                      ok                 10.1   1092.3      5.9     1.12      5.3        14/9ms
review fixtures: M5-T2c                      ok                 50.7   1548.5     27.7     1.10     25.1      116/67ms
review fixtures: M5-T2d                      ok                  0.1   1066.3      0.1
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok                  0.0   1066.5      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  3.1   1074.5      2.1     none      2.1         4/1ms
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
review fixtures: M6-flake8                   ok                 28.7    988.8     19.5     1.13     17.2       36/23ms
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
review fixtures: M6-S1-f4                    ok                 38.2   1013.6     13.2     1.13     11.7       70/35ms
review fixtures: M6-T1a                      ok                  0.3   1067.0      0.2
review fixtures: M6-T1b                      ok (memoized)       0.0        -        -
review fixtures: M6-T1c                      ok (memoized)       0.0        -        -
review fixtures: M6-T1d                      ok                 49.7   1497.7     25.6     1.09     23.4       81/49ms
review fixtures: M6-T1e                      ok                 14.5   1130.0      8.9     1.08      8.2       45/24ms
review fixtures: M6-T2a                      ok                 60.5   1575.0     27.0     1.10     24.6      111/59ms
review fixtures: M6-T2b                      ok                 21.5   1175.6     11.9     1.11     10.7       39/24ms
review fixtures: M6-T2c                      ok                 26.2   1248.5     17.1     1.09     15.7       48/28ms
review fixtures: M6-T2d-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T2d                      ok (memoized)       0.0        -        -
review fixtures: M6-T2f                      ok                 29.9   1255.9     19.8     1.09     18.1       55/31ms
review fixtures: M6-T2g                      ok                 17.5   1133.8     10.7     1.08      9.9       51/26ms
review fixtures: M6-T2h                      ok (memoized)       0.0        -        -
review fixtures: M6-T3a                      ok                 21.2   1199.6     15.2     1.08     14.0       33/21ms
review fixtures: M6-T3b                      ok (memoized)       0.0        -        -
review fixtures: M6-T4a                      ok (memoized)       0.0        -        -
review fixtures: M6-T4b-f1                   ok                 25.7   1222.2     17.6     1.09     16.1       43/25ms
review fixtures: M6-T4b                      ok                 62.5   1611.1     35.4     1.08     32.8      109/55ms
review fixtures: M6-T4c                      ok                 37.5   1322.1     21.9     1.10     19.7       69/37ms
review fixtures: M6-T4e                      ok                 47.6   1372.7     30.1     1.08     27.8       79/52ms
review fixtures: M6-T5                       ok (memoized)       0.0        -        -
review fixtures: M6-T6-act                   ok                 25.4   1398.3     17.6     1.10     15.9       44/24ms
review fixtures: M6-T6                       ok                 52.7   1514.2     28.8     1.12     25.7      101/62ms
review fixtures: M7-T1b                      ok (memoized)       0.0        -        -
review fixtures: M7-T8                       ok (memoized)       0.0        -        -
review fixtures: M8-F1                       ok                  0.0   1067.2      0.0     none      0.0         0/0ms
review fixtures: M8-T1b                      ok                 12.5   1111.6      6.7     1.14      5.9       21/13ms
review fixtures: M8-T5e                      ok                 10.7   1099.0      6.1     none      6.1       17/13ms
review fixtures: M8-T5i                      ok                  4.4   1075.3      2.6     none      2.6         8/4ms
review fixtures: M8-T5j                      ok                  6.7   1103.1      3.8     none      3.8        11/8ms
review fixtures: M8-T5l                      ok                  3.2   1071.1      1.8     none      1.8         5/3ms
review fixtures: M8-T5n                      ok                 52.9   1461.2     31.0     1.09     28.4       65/36ms
build of generated code                      ok               1139.4   1649.9   2737.4
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  5.9   1617.2      3.8
determinism check (extract, lean twice, cmp) ok                 33.8   1430.5     20.2
near-miss quick (11 programs, all compilers) ok                  1.4   1067.7      1.0
diff --profile quick, fixtures + generated   ok                 26.3    510.4     91.6
evidence --all                               ok                 20.7    483.9     74.6
coverage rule (achates coverage)             ok                  1.9   1795.0      0.9
licenses of the public fixtures (achates licenses check) ok                  4.7   1795.0      2.3
review fixtures: M1-T4b                      ok                 13.4    460.0     15.7     none     15.7         0/0ms
review fixtures: M3-T2                       ok                  3.9    460.4      4.0     none      4.0         0/0ms
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -     13.7
the gate's own shell                         accounting            -        -   1240.9
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    150.0  took   1.3  cpu   0.9  factor 1.08
  at    171.4  took   1.9  cpu   0.9  factor 1.09
  at    193.3  took   1.8  cpu   0.9  factor 1.13
  at    215.2  took   1.5  cpu   0.9  factor 1.08
  at    236.7  took   1.7  cpu   0.9  factor 1.12
  at    258.5  took   2.0  cpu   0.9  factor 1.10
  at    280.6  took   2.0  cpu   0.9  factor 1.11
  at    302.6  took   2.0  cpu   0.9  factor 1.12
  at    324.7  took   1.8  cpu   0.9  factor 1.13
  at    346.5  took   1.6  cpu   0.9  factor 1.09
  at    368.2  took   1.5  cpu   0.9  factor 1.13
  at    389.7  took   1.3  cpu   0.9  factor 1.10
  at    411.0  took   1.5  cpu   0.9  factor 1.10
  at    432.6  took   1.8  cpu   0.9  factor 1.08
  at    454.4  took   1.6  cpu   0.9  factor 1.09
  at    476.1  took   1.7  cpu   0.9  factor 1.11
  at    497.8  took   1.5  cpu   0.9  factor 1.10
  at    519.3  took   1.6  cpu   0.9  factor 1.10
  at    541.0  took   1.3  cpu   0.9  factor 1.06
  at    562.4  took   1.4  cpu   0.9  factor 1.09
  at    583.9  took   1.4  cpu   0.9  factor 1.09
  at    605.4  took   1.6  cpu   0.9  factor 1.08
  at    627.0  took   1.6  cpu   0.9  factor 1.11
  at    648.7  took   1.4  cpu   0.9  factor 1.08
  at    670.2  took   1.6  cpu   0.9  factor 1.08
  at    691.8  took   1.6  cpu   0.9  factor 1.14
  at    713.5  took   1.5  cpu   0.9  factor 1.12
  at    735.1  took   1.5  cpu   0.9  factor 1.12
  at    756.6  took   1.2  cpu   0.9  factor 1.09
  at    777.8  took   1.3  cpu   0.9  factor 1.11
  at    799.2  took   1.8  cpu   0.9  factor 1.14
  at    821.0  took   1.8  cpu   0.9  factor 1.13
  at    842.9  took   0.9  cpu   0.9  factor 1.09
  at    863.8  took   0.9  cpu   0.9  factor 1.10
  at    884.7  took   0.8  cpu   0.8  factor 1.06
  at    905.5  took   1.0  cpu   0.9  factor 1.08
  at    926.6  took   0.9  cpu   0.9  factor 1.08
  at    947.5  took   0.8  cpu   0.9  factor 1.08
  at    968.4  took   1.0  cpu   0.9  factor 1.07
  at    989.4  took   1.0  cpu   0.9  factor 1.11
  at   1010.5  took   0.9  cpu   0.9  factor 1.10
  at   1031.4  took   1.0  cpu   0.9  factor 1.07
  at   1052.4  took   1.0  cpu   0.9  factor 1.10
  at   1073.5  took   0.9  cpu   0.8  factor 1.03
  at   1094.4  took   0.9  cpu   0.9  factor 1.06
  at   1115.3  took   0.9  cpu   0.9  factor 1.08
  at   1136.2  took   0.8  cpu   0.9  factor 1.08
  at   1157.1  took   0.9  cpu   0.9  factor 1.09
  at   1178.0  took   0.8  cpu   0.9  factor 1.06
  at   1198.9  took   1.0  cpu   0.9  factor 1.09
  at   1219.9  took   0.8  cpu   0.9  factor 1.08
  at   1240.8  took   0.8  cpu   0.8  factor 1.06
  at   1261.6  took   0.9  cpu   0.9  factor 1.07
  at   1282.6  took   0.9  cpu   0.9  factor 1.09
  at   1303.6  took   1.1  cpu   0.8  factor 1.05
  at   1324.7  took   1.1  cpu   0.9  factor 1.07
  at   1356.1  took   0.5  cpu   0.8  factor 1.00
total FAILED, over budget wall=1356.1 budget=600 limit=1800.0 C=5034.7 f=1.00 judged=5034.7 Q=4/1 S=2400.0 (wall over the budget)
```
