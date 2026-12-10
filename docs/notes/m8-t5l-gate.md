# M8-T5l: the single gate

2026-10-27, branch `M8-T5l`, implementation `7d602e971` after `f14c9f68a`,
base `0de268dc6` (`Merge M8-T5k`). Command, once in the foreground:

```
make gate > build/m8-t5l/gate.log 2>&1
```

Lane T, cpuset 0,2,4,6, quota 4/1. Nothing else was timed in this session.
Every one of the 172 step rows is **ok**, 71 memoized. Every step finished;
no set was over its cap and nothing ended at the wall limit. The gate fails
only over its budget: wall 1,396.6 s, CPU/judged 5,112.7 s, factor 1.00,
share 2,400 s. This counts by CLAUDE.md and the task brief and is not rerun.

Gradle: 44 Test tasks, 42 executed, two no-source. One early Gradle idle
diagnostic reported under one CPU second in 120 seconds; the step resumed,
finished ok at 765.1 s wall and passed all tests. No MutationNativeTraceTest
stop. The longest row was the build of generated code, 1,177.0 s wall,
2,797.7 CPU s, finished ok. The proofs row was ok (58.2 s wall).

Observed 1-minute host loads during progress ranged from 0.53 before the run
to 11.97 while tests ran; final sample 1.92. The tier's own probe readings and
full timing table follow. Raw log: 1,643,946 bytes (over 1 MB, not committed),
SHA-256 `ff465ad75ba24ef99ebf7a518575b8e028ce0806673751af7a626f60606cf034`. Reproduce with the command above; the table is the decisive
record, not the test programs' intentional failure-message output.

```
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  0.1   1798.1      0.2
achates fixtures lint                        ok                  0.3   1797.9      0.5
achates fixtures build                       ok                  1.0   1797.5      2.1
achates fixtures list                        ok                  0.5   1796.5      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.0   1795.9      0.0
mutation runner self-test                    ok                 45.6   1795.9     53.0
deep verdict judge self-test                 ok                  0.9   1750.2      1.2
make check-promise                           ok                  0.0   1749.3      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1798.6      0.0
gradle build                                 ok                765.1   1797.9      3.1
golden IR and Lean of the fixtures           ok                  3.0   1078.1      2.6
JDK/Kotlin model closure (49 roots)          ok                  3.7   1076.0      2.3
make check-roles                             ok                  0.2   1138.4      0.0
proofs                                       ok                 58.2   1617.2     30.3
review fixtures: C1-codecache-f1             ok (memoized)       0.0        -        -
review fixtures: C1-N1                       ok (memoized)       0.0        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok (memoized)       0.0        -        -
review fixtures: C1-S5-f1                    ok                 36.8   1461.3     20.2     1.12     18.0       41/36ms
review fixtures: M0-T3b                      ok                  3.4   1104.0      1.9     none      1.9         5/4ms
review fixtures: M0-T4                       ok                  7.2   1128.7      4.6     none      4.6        13/8ms
review fixtures: M0-T5                       ok                 20.1   1481.4      9.7     1.13      8.6       26/22ms
review fixtures: M0-T6                       ok                 25.1   1506.8     12.0     1.16     10.3       51/45ms
review fixtures: M1-S1                       ok (memoized)       0.0        -        -
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.3   1507.2      0.1
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok                 11.4   1358.8      6.5     1.12      5.8       28/27ms
review fixtures: M1-T6                       ok                 26.4   1032.7     19.5     1.09     17.8       30/25ms
review fixtures: M2-S1                       ok                  1.7   1140.3      1.0
review fixtures: M2-T1a                      ok                  0.2   1032.7      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.3   1566.4      0.1
review fixtures: M2-T1e                      ok                  1.0   1573.9      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok                 13.4   1370.6      8.7     none      8.7       22/20ms
review fixtures: M2-T3b                      ok                 31.8   1649.2     21.7     1.10     19.8       69/58ms
review fixtures: M2-T6a                      ok (memoized)       0.0        -        -
review fixtures: M3-D2spike                  ok                 37.1   1274.4     24.2     1.12     21.5       72/67ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                 14.8   1106.7     11.1     1.13      9.7       31/33ms
review fixtures: M3-T11                      ok                 20.0   1127.0     10.6     1.12      9.4       45/41ms
review fixtures: M3-T12                      ok                 47.5   1032.6     11.5     1.09     10.5       69/65ms
review fixtures: M3-T13a                     ok                 75.2   1649.2     30.1     1.09     27.5     132/121ms
review fixtures: M3-T16b                     ok                 20.8   1237.0     13.2     1.09     12.0       34/32ms
review fixtures: M3-T18                      ok (memoized)       0.0        -        -
review fixtures: M3-T1a                      ok                  0.2    960.9      0.1
review fixtures: M3-T1c                      ok                 13.2    979.1     14.2     1.12     12.6       31/30ms
review fixtures: M3-T3a                      ok                  0.1    961.1      0.1
review fixtures: M3-T3b                      ok                 53.0   1032.4     35.4     1.09     32.2       76/72ms
review fixtures: M3-T3c                      ok                  2.3   1061.7      1.5
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok (memoized)       0.0        -        -
review fixtures: M4-F2                       ok                  0.4   1055.7      0.3
review fixtures: M4-F4                       ok                  0.4   1055.9      0.3
review fixtures: M4                          ok                  0.2   1056.2      0.1
review fixtures: M4-T15a                     ok                  0.2   1056.2      0.1
review fixtures: M4-T15b                     ok                  0.2   1056.7      0.1
review fixtures: M4-T16b                     ok                  0.2   1056.8      0.1
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  0.1   1057.0      0.1
review fixtures: M4-T1c                      ok                  0.2   1057.0      0.1
review fixtures: M4-T1d                      ok                  0.2   1057.3      0.1
review fixtures: M4-T1e                      ok                  7.7   1072.0      4.5     1.10      4.0       16/16ms
review fixtures: M4-T2a                      ok                  0.6   1060.6      0.5
review fixtures: M4-T2b                      ok                  0.1   1057.3      0.1
review fixtures: M4-T3a                      ok                 24.6   1439.6     14.0     1.08     12.9       38/35ms
review fixtures: M4-T3b                      ok                  5.3   1066.1      3.3     none      3.3       10/10ms
review fixtures: M4-T4a                      ok                 27.1   1179.4     18.7     1.16     16.1       42/38ms
review fixtures: M4-T4b                      ok                 40.6   1277.3     24.2     1.12     21.5       75/71ms
review fixtures: M4-T6                       ok                  0.1   1057.6      0.1
review fixtures: M4-T8e                      ok                  0.1   1057.6      0.1
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                  2.2   1064.0      1.3
review fixtures: M5-t0warm                   ok                  5.4    965.4      1.4     1.12      1.3       10/10ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok                 14.6   1090.9      8.7     none      8.7       26/24ms
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok                 20.8   1149.7     13.9     1.14     12.2       25/20ms
review fixtures: M5-T1d-d3                   ok (memoized)       0.0        -        -
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  0.2   1057.9      0.1
review fixtures: M5-T2a                      ok                  0.1   1057.9      0.1
review fixtures: M5-T2b                      ok                 10.8   1137.9      6.1     1.14      5.3       12/11ms
review fixtures: M5-T2c                      ok                 45.4   1356.9     27.6     1.11     24.8       86/84ms
review fixtures: M5-T2d                      ok                  0.2   1058.2      0.1
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok                  0.0   1058.2      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  3.4   1069.7      2.1     none      2.1         9/9ms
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
review fixtures: M6-flake8                   ok                 31.5    984.8     19.9     1.12     17.6       50/48ms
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
review fixtures: M6-S1-f4                    ok                 44.9   1006.1     13.4     1.11     12.1       86/86ms
review fixtures: M6-T1a                      ok                  0.4   1058.9      0.2
review fixtures: M6-T1b                      ok (memoized)       0.0        -        -
review fixtures: M6-T1c                      ok (memoized)       0.0        -        -
review fixtures: M6-T1d                      ok                 45.2   1347.2     25.4     1.11     22.8       79/74ms
review fixtures: M6-T1e                      ok                 13.5   1091.7      9.2     none      9.2       29/27ms
review fixtures: M6-T2a                      ok                 58.6   1565.9     27.3     1.12     24.2      105/92ms
review fixtures: M6-T2b                      ok                 24.3   1301.8     12.1     1.09     11.1       39/40ms
review fixtures: M6-T2c                      ok                 26.4   1205.9     17.4     1.11     15.7       39/33ms
review fixtures: M6-T2d-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T2d                      ok (memoized)       0.0        -        -
review fixtures: M6-T2f                      ok                 30.4   1236.6     20.1     1.09     18.3       54/50ms
review fixtures: M6-T2g                      ok                 17.2   1121.4     11.0     1.12      9.8       37/36ms
review fixtures: M6-T2h                      ok (memoized)       0.0        -        -
review fixtures: M6-T3a                      ok                 22.5   1381.5     15.4     1.12     13.7       36/36ms
review fixtures: M6-T3b                      ok (memoized)       0.0        -        -
review fixtures: M6-T4a                      ok (memoized)       0.0        -        -
review fixtures: M6-T4b-f1                   ok                 27.2   1189.3     17.8     1.14     15.5       36/27ms
review fixtures: M6-T4b                      ok                 65.5   1558.7     36.4     1.12     32.3     117/102ms
review fixtures: M6-T4c                      ok                 36.8   1311.3     22.0     1.09     20.1       60/59ms
review fixtures: M6-T4e                      ok                 44.1   1414.8     30.4     1.10     27.4       80/82ms
review fixtures: M6-T5                       ok (memoized)       0.0        -        -
review fixtures: M6-T6-act                   ok                 26.6   1216.0     17.8     1.11     16.0       50/45ms
review fixtures: M6-T6                       ok                 42.6   1424.3     29.0     1.08     26.6       74/74ms
review fixtures: M7-T1b                      ok (memoized)       0.0        -        -
review fixtures: M7-T8                       ok (memoized)       0.0        -        -
review fixtures: M8-F1                       ok                  0.0   1059.1      0.0     none      0.0         0/0ms
review fixtures: M8-T1b                      ok                 11.7   1152.2      6.8     none      6.8       15/11ms
review fixtures: M8-T5e                      ok                 12.1   1161.9      6.2     1.16      5.3       19/20ms
review fixtures: M8-T5i                      ok                  5.1   1074.9      2.7     1.10      2.4         5/5ms
review fixtures: M8-T5j                      ok                  9.4   1100.5      4.0     1.13      3.5       24/27ms
build of generated code                      ok               1177.0   1649.2   2797.7
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  5.5   1572.2      3.9
determinism check (extract, lean twice, cmp) ok                 52.4   1493.0     22.0
near-miss quick (11 programs, all compilers) ok                  1.4   1059.8      1.0
diff --profile quick, fixtures + generated   ok                 27.0    472.0     92.7
evidence --all                               ok                 21.2    444.8     75.4
coverage rule (achates coverage)             ok                  0.9   1796.0      0.9
licenses of the public fixtures (achates licenses check) ok                  2.5   1795.9      2.3
review fixtures: M1-T4b                      ok                 13.4    419.7     15.6     none     15.6         0/0ms
review fixtures: M3-T2                       ok                  3.9    420.2      4.1     none      4.1         0/0ms
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -     13.0
the gate's own shell                         accounting            -        -   1252.5
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    150.7  took   1.5  cpu   0.9  factor 1.10
  at    172.3  took   2.0  cpu   0.9  factor 1.11
  at    194.3  took   2.0  cpu   0.9  factor 1.09
  at    216.4  took   7.4  cpu   0.9  factor 1.09
  at    244.0  took   2.0  cpu   0.9  factor 1.12
  at    266.0  took   2.0  cpu   0.9  factor 1.13
  at    288.1  took   2.0  cpu   0.9  factor 1.14
  at    310.2  took   1.9  cpu   0.9  factor 1.16
  at    332.1  took   2.0  cpu   0.9  factor 1.13
  at    354.1  took   7.2  cpu   0.9  factor 1.12
  at    381.4  took   1.3  cpu   0.9  factor 1.08
  at    402.8  took   1.4  cpu   0.9  factor 1.10
  at    424.2  took   1.4  cpu   0.9  factor 1.12
  at    445.7  took   1.5  cpu   0.9  factor 1.12
  at    467.3  took   1.5  cpu   0.9  factor 1.11
  at    488.8  took   1.5  cpu   0.9  factor 1.11
  at    510.3  took   1.5  cpu   0.9  factor 1.09
  at    531.9  took   1.5  cpu   0.9  factor 1.13
  at    553.5  took   1.7  cpu   0.9  factor 1.12
  at    575.2  took   1.3  cpu   0.9  factor 1.09
  at    596.6  took   1.4  cpu   0.9  factor 1.11
  at    618.0  took   1.7  cpu   0.9  factor 1.14
  at    639.8  took   1.6  cpu   0.9  factor 1.16
  at    661.4  took   1.5  cpu   0.9  factor 1.14
  at    683.0  took   1.6  cpu   0.9  factor 1.12
  at    704.6  took   2.1  cpu   0.9  factor 1.13
  at    726.8  took   1.2  cpu   0.9  factor 1.10
  at    748.0  took   1.2  cpu   0.9  factor 1.12
  at    769.3  took   1.2  cpu   0.9  factor 1.09
  at    790.6  took   1.7  cpu   0.9  factor 1.13
  at    812.3  took   1.3  cpu   0.9  factor 1.11
  at    833.7  took   1.6  cpu   0.9  factor 1.12
  at    855.4  took   0.9  cpu   0.9  factor 1.10
  at    876.4  took   0.8  cpu   0.9  factor 1.08
  at    897.2  took   1.0  cpu   0.9  factor 1.11
  at    918.3  took   0.9  cpu   0.9  factor 1.09
  at    939.2  took   0.9  cpu   0.9  factor 1.10
  at    960.1  took   1.0  cpu   0.9  factor 1.12
  at    981.2  took   1.0  cpu   0.9  factor 1.11
  at   1002.2  took   0.9  cpu   0.9  factor 1.10
  at   1023.1  took   0.9  cpu   0.9  factor 1.12
  at   1044.1  took   0.9  cpu   0.9  factor 1.10
  at   1065.1  took   1.0  cpu   0.9  factor 1.13
  at   1086.1  took   1.0  cpu   0.9  factor 1.11
  at   1107.1  took   1.0  cpu   0.9  factor 1.16
  at   1128.1  took   0.8  cpu   0.9  factor 1.09
  at   1149.0  took   0.8  cpu   0.9  factor 1.07
  at   1169.9  took   0.8  cpu   0.9  factor 1.12
  at   1190.8  took   0.9  cpu   0.9  factor 1.08
  at   1211.8  took   0.8  cpu   0.9  factor 1.10
  at   1232.7  took   4.0  cpu   0.9  factor 1.09
  at   1256.8  took   0.8  cpu   0.9  factor 1.10
  at   1277.6  took   1.0  cpu   0.9  factor 1.09
  at   1298.7  took   1.1  cpu   0.9  factor 1.12
  at   1319.8  took   0.9  cpu   0.9  factor 1.12
  at   1340.8  took   1.0  cpu   0.9  factor 1.06
  at   1361.8  took   1.2  cpu   0.9  factor 1.09
  at   1396.6  took   0.5  cpu   0.8  factor 1.01
total FAILED, over budget wall=1396.6 budget=600 limit=1800.0 C=5112.7 f=1.00 judged=5112.7 Q=4/1 S=2400.0 (wall over the budget)
```
