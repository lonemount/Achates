# M8-T5j: the single foreground gate

Builder-trusted, 2026-10-27, lane T, affinity 0,2,4,6, implementation
`ebd4f0379` (base `122b00f3c`, `Merge M8-T5h`).

Command: `make gate > build/m8-t5j-gate.log 2>&1`, once, in the foreground,
started 00:08:05 UTC. **Over budget only, which counts under CLAUDE.md and
is not rerun.** `make` exit 2; the gate exit 1. Every one of the 171
step rows is ok (71 memoized); no set over its cap; no step ended by
the 1,800 s wall-clock limit. Wall 1,380.4 s, judged 5,120.8 CPU s against
its 2,400 s share, factor 1.00 at the final reading. The probe readings
range from 1.00 to 1.16. `/proc/loadavg` samples during the run ranged
from 1.13 to 12.55 (one-minute load).

All 44 Gradle Test tasks are accounted for: 42 executed, two no-source.
The `proofs` row ran and passed (69.4 s wall, 29.4 s CPU). The generated-code
step checked 1,638 packages: 130 recorded passes, 1,508 built with no
warning; each executable listed its registry; both planted failures were
caught and the good package accepted.

One diagnostic: `gradle build`, epoch-ms 1793059807811, reason
`under 1 CPU second in 120 seconds`, while the Gradle client waited on its
daemon. Subsequent test workers continued to make progress, all Test tasks
finished, and the step ended ok in 771.9 s. No step was stopped for lack
of progress. No M6-flake3 stop or other test failure.

Raw log stays untracked: 1,643,955 bytes, SHA-256
`a0f9c6f226cd22b0a4fd5a754dfcec1862cce87b510524fdda97b99e535600e1`. The command above reproduces it;
the decisive output and full timing table follow.

```text
total FAILED, over budget wall=1380.4 budget=600 limit=1800.0 C=5120.8 f=1.00 judged=5120.8 Q=4/1 S=2400.0 (wall over the budget)
```

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  0.2   1798.1      0.2
achates fixtures lint                        ok                  0.4   1797.9      0.5
achates fixtures build                       ok                  2.5   1797.4      2.1
achates fixtures list                        ok                  1.4   1794.9      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.1   1793.3      0.0
mutation runner self-test                    ok                 47.9   1793.1     53.5
deep verdict judge self-test                 ok                  1.2   1745.1      1.3
make check-promise                           ok                  0.0   1743.9      0.0
lake build AchatesExec AchatesProof conformance ok                  6.4   1798.6      7.6
gradle build                                 ok                771.9   1797.9      3.1
golden IR and Lean of the fixtures           ok                  3.1   1082.8      2.6
JDK/Kotlin model closure (49 roots)          ok                  3.9   1080.5      2.3
make check-roles                             ok                  0.0   1115.6      0.0
proofs                                       ok                 69.4   1566.8     29.4
review fixtures: C1-codecache-f1             ok (memoized)       0.0        -        -
review fixtures: C1-N1                       ok (memoized)       0.0        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok (memoized)       0.0        -        -
review fixtures: C1-S5-f1                    ok                 31.0   1310.7     20.1     1.09     18.4       52/24ms
review fixtures: M0-T3b                      ok                  4.1   1092.3      1.9     none      1.9         9/3ms
review fixtures: M0-T4                       ok                  7.1   1115.3      4.6     none      4.6        14/5ms
review fixtures: M0-T5                       ok                 17.2   1355.8      9.6     none      9.6       24/14ms
review fixtures: M0-T6                       ok                 16.1   1442.5     11.5     none     11.5       25/11ms
review fixtures: M1-S1                       ok (memoized)       0.0        -        -
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.3   1490.0      0.1
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok                 10.1   1248.6      6.5     none      6.5        14/5ms
review fixtures: M1-T6                       ok                 29.0   1025.8     19.4     1.16     16.7       35/15ms
review fixtures: M2-S1                       ok                  1.6   1126.1      1.0
review fixtures: M2-T1a                      ok                  0.1   1025.9      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.3   1545.8      0.1
review fixtures: M2-T1e                      ok                  0.3   1572.8      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok                 15.8   1277.8      8.7     1.10      7.9       43/19ms
review fixtures: M2-T3b                      ok                 34.1   1643.3     21.8     1.04     20.9       70/35ms
review fixtures: M2-T6a                      ok (memoized)       0.0        -        -
review fixtures: M3-D2spike                  ok                 34.4   1212.7     24.1     1.12     21.4       54/32ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                 12.5   1095.5     11.0     none     11.0        20/8ms
review fixtures: M3-T11                      ok                 18.2   1144.5     10.6     1.11      9.5       26/11ms
review fixtures: M3-T12                      ok                 56.5   1025.8     11.6     1.12     10.3       78/38ms
review fixtures: M3-T13a                     ok                 70.3   1643.3     30.1     1.04     28.9      128/66ms
review fixtures: M3-T16b                     ok                 21.7   1178.1     13.6     1.14     11.9       32/12ms
review fixtures: M3-T18                      ok (memoized)       0.0        -        -
review fixtures: M3-T1a                      ok                  0.2    954.4      0.1
review fixtures: M3-T1c                      ok                 13.5    969.2     14.2     none     14.2       28/16ms
review fixtures: M3-T3a                      ok                  0.2    954.8      0.1
review fixtures: M3-T3b                      ok                 54.2   1025.6     35.1     1.12     31.3       74/36ms
review fixtures: M3-T3c                      ok                  2.6   1070.8      1.5
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok (memoized)       0.0        -        -
review fixtures: M4-F2                       ok                  0.5   1064.2      0.3
review fixtures: M4-F4                       ok                  0.6   1064.7      0.3
review fixtures: M4                          ok                  0.3   1064.7      0.1
review fixtures: M4-T15a                     ok                  0.2   1065.0      0.1
review fixtures: M4-T15b                     ok                  0.2   1065.0      0.1
review fixtures: M4-T16b                     ok                  0.2   1065.5      0.1
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  0.2   1065.5      0.1
review fixtures: M4-T1c                      ok                  0.2   1066.0      0.1
review fixtures: M4-T1d                      ok                  0.1   1066.2      0.1
review fixtures: M4-T1e                      ok                  7.4   1088.2      4.5     none      4.5        11/6ms
review fixtures: M4-T2a                      ok                  0.6   1066.2      0.5
review fixtures: M4-T2b                      ok                  0.2   1066.5      0.1
review fixtures: M4-T3a                      ok                 27.3   1338.3     14.2     1.11     12.7       50/26ms
review fixtures: M4-T3b                      ok                  5.2   1076.5      3.3     none      3.3         8/4ms
review fixtures: M4-T4a                      ok                 26.2   1212.7     18.7     1.12     16.7       35/16ms
review fixtures: M4-T4b                      ok                 38.5   1385.7     24.2     1.12     21.6       56/27ms
review fixtures: M4-T6                       ok                  0.1   1066.5      0.1
review fixtures: M4-T8e                      ok                  0.1   1066.8      0.1
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                  1.9   1071.0      1.3
review fixtures: M5-t0warm                   ok                  5.2    955.5      1.4     none      1.4        15/5ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok                 15.4   1131.1      8.8     1.10      7.9       28/13ms
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok                 21.2   1165.6     14.0     1.14     12.3       28/11ms
review fixtures: M5-T1d-d3                   ok (memoized)       0.0        -        -
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  0.3   1067.0      0.1
review fixtures: M5-T2a                      ok                  0.3   1067.3      0.1
review fixtures: M5-T2b                      ok                 12.4   1108.1      6.1     1.11      5.4       35/15ms
review fixtures: M5-T2c                      ok                 40.6   1396.6     28.0     1.12     24.9       56/25ms
review fixtures: M5-T2d                      ok                  0.1   1067.3      0.1
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok                  0.0   1067.5      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  3.0   1074.0      2.1     none      2.1         4/1ms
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
review fixtures: M6-flake8                   ok                 29.1    971.1     19.7     1.10     17.9       52/25ms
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
review fixtures: M6-S1-f4                    ok                 41.6    996.6     13.5     1.12     12.0       72/39ms
review fixtures: M6-T1a                      ok                  0.3   1067.8      0.2
review fixtures: M6-T1b                      ok (memoized)       0.0        -        -
review fixtures: M6-T1c                      ok (memoized)       0.0        -        -
review fixtures: M6-T1d                      ok                 40.4   1426.3     25.6     1.12     22.8       47/21ms
review fixtures: M6-T1e                      ok                 14.1   1124.3      9.1     1.10      8.2       25/11ms
review fixtures: M6-T2a                      ok                 55.1   1545.4     27.2     1.11     24.5      121/50ms
review fixtures: M6-T2b                      ok                 20.5   1186.4     12.1     1.12     10.7       37/23ms
review fixtures: M6-T2c                      ok                 25.3   1238.2     17.4     1.10     15.7       41/23ms
review fixtures: M6-T2d-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T2d                      ok (memoized)       0.0        -        -
review fixtures: M6-T2f                      ok                 32.8   1310.7     20.1     1.09     18.4       55/25ms
review fixtures: M6-T2g                      ok                 17.3   1110.0     10.9     1.11      9.8       44/17ms
review fixtures: M6-T2h                      ok (memoized)       0.0        -        -
review fixtures: M6-T3a                      ok                 22.8   1261.7     15.3     1.11     13.7       39/19ms
review fixtures: M6-T3b                      ok (memoized)       0.0        -        -
review fixtures: M6-T4a                      ok (memoized)       0.0        -        -
review fixtures: M6-T4b-f1                   ok                 25.8   1238.7     17.7     1.10     16.0       41/23ms
review fixtures: M6-T4b                      ok                 63.0   1609.0     35.9     1.10     32.6      107/54ms
review fixtures: M6-T4c                      ok                 36.2   1347.1     22.0     1.11     19.7       62/32ms
review fixtures: M6-T4e                      ok                 59.2   1489.5     30.7     1.10     27.7      104/52ms
review fixtures: M6-T5                       ok (memoized)       0.0        -        -
review fixtures: M6-T6-act                   ok                 30.8   1279.5     18.0     1.10     16.3       71/34ms
review fixtures: M6-T6                       ok                 53.5   1497.2     29.4     1.10     26.5       98/47ms
review fixtures: M7-T1b                      ok (memoized)       0.0        -        -
review fixtures: M7-T8                       ok (memoized)       0.0        -        -
review fixtures: M8-F1                       ok                  0.0   1068.0      0.0     none      0.0         1/0ms
review fixtures: M8-T1b                      ok                 12.8   1144.1      6.7     1.11      6.0        17/6ms
review fixtures: M8-T5e                      ok                 11.6   1156.3      6.2     none      6.2        14/7ms
review fixtures: M8-T5i                      ok                  5.2   1079.4      2.7     1.11      2.4         7/3ms
build of generated code                      ok               1154.0   1643.3   2793.7
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  5.5   1572.4      3.9
determinism check (extract, lean twice, cmp) ok                 33.2   1430.0     20.6
near-miss quick (11 programs, all compilers) ok                  1.2   1068.9      1.0
diff --profile quick, fixtures + generated   ok                 27.7    489.1     92.8
evidence --all                               ok                 21.6    461.2     76.5
coverage rule (achates coverage)             ok                  2.1   1793.4      0.9
licenses of the public fixtures (achates licenses check) ok                  5.4   1793.3      2.3
review fixtures: M1-T4b                      ok                 13.8    436.0     15.8     none     15.8         0/0ms
review fixtures: M3-T2                       ok                  3.9    436.5      4.1     none      4.1         0/0ms
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -     12.1
the gate's own shell                         accounting            -        -   1261.9
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    156.6  took   1.2  cpu   0.8  factor 1.04
  at    177.9  took   2.1  cpu   0.9  factor 1.12
  at    200.0  took   1.5  cpu   0.9  factor 1.10
  at    221.6  took   2.5  cpu   0.9  factor 1.12
  at    244.1  took   2.0  cpu   0.9  factor 1.13
  at    266.1  took   1.9  cpu   0.9  factor 1.11
  at    288.0  took   2.0  cpu   0.9  factor 1.13
  at    310.1  took   1.9  cpu   0.9  factor 1.14
  at    332.1  took   1.8  cpu   0.9  factor 1.13
  at    353.9  took   1.8  cpu   0.9  factor 1.10
  at    375.7  took   1.5  cpu   0.9  factor 1.14
  at    397.3  took   1.5  cpu   0.9  factor 1.12
  at    418.8  took   1.6  cpu   0.9  factor 1.15
  at    440.5  took   1.9  cpu   0.9  factor 1.12
  at    462.5  took   1.6  cpu   0.9  factor 1.14
  at    484.2  took   1.7  cpu   0.9  factor 1.11
  at    506.0  took   1.9  cpu   0.9  factor 1.09
  at    527.9  took   1.5  cpu   0.9  factor 1.10
  at    549.4  took   1.5  cpu   0.9  factor 1.11
  at    571.0  took   1.4  cpu   0.9  factor 1.10
  at    592.5  took   1.5  cpu   0.9  factor 1.12
  at    614.0  took   1.4  cpu   0.9  factor 1.12
  at    635.4  took   1.4  cpu   0.9  factor 1.14
  at    656.9  took   1.4  cpu   0.9  factor 1.11
  at    678.4  took   1.6  cpu   0.9  factor 1.10
  at    700.0  took   1.6  cpu   0.9  factor 1.11
  at    721.7  took   1.5  cpu   0.9  factor 1.11
  at    743.2  took   1.1  cpu   0.9  factor 1.11
  at    764.4  took   0.9  cpu   0.9  factor 1.13
  at    785.4  took   1.6  cpu   0.9  factor 1.16
  at    807.0  took   1.6  cpu   0.9  factor 1.14
  at    828.6  took   1.4  cpu   0.9  factor 1.12
  at    850.1  took   1.1  cpu   0.9  factor 1.10
  at    871.3  took   0.9  cpu   0.9  factor 1.11
  at    892.2  took   1.0  cpu   0.9  factor 1.08
  at    913.2  took   0.9  cpu   0.9  factor 1.08
  at    934.1  took   0.8  cpu   0.9  factor 1.08
  at    955.0  took   0.9  cpu   0.9  factor 1.10
  at    976.0  took   0.8  cpu   0.9  factor 1.07
  at    996.9  took   0.8  cpu   0.9  factor 1.11
  at   1017.8  took   0.8  cpu   0.9  factor 1.07
  at   1038.7  took   0.9  cpu   0.9  factor 1.10
  at   1059.6  took   0.8  cpu   0.9  factor 1.08
  at   1080.5  took   1.0  cpu   0.9  factor 1.11
  at   1101.6  took   0.9  cpu   0.9  factor 1.11
  at   1122.5  took   0.9  cpu   0.9  factor 1.12
  at   1143.4  took   0.9  cpu   0.9  factor 1.11
  at   1164.4  took   1.2  cpu   0.9  factor 1.12
  at   1185.6  took   0.8  cpu   0.9  factor 1.10
  at   1206.5  took   0.9  cpu   0.9  factor 1.10
  at   1227.4  took   0.9  cpu   0.9  factor 1.07
  at   1248.4  took   0.7  cpu   0.9  factor 1.08
  at   1269.2  took   0.9  cpu   0.9  factor 1.11
  at   1290.1  took   0.9  cpu   0.9  factor 1.08
  at   1311.0  took   0.6  cpu   0.8  factor 1.00
  at   1331.6  took   1.1  cpu   0.8  factor 1.05
  at   1352.7  took   1.0  cpu   0.9  factor 1.07
  at   1380.4  took   0.5  cpu   0.8  factor 1.00
```
