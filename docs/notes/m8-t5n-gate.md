# M8-T5n gate — failed, reviewer's expected-list update pending

2026-10-27, implementation `fea7b3481`, base `bc1b72992` (`Merge M8-T5m`).
Single foreground `make gate`, lane T cores 0,2,4,6. Exit 2.

61 ok rows, one failed row, three cancelled rows, two accounting rows;
no memoized row. The failure is M8-T5l's `Lists.lean`, which refuses the newly
admitted `Lean.Parser.Tactic.contradiction` until the reviewer updates
`tests/fixtures/review/M8-T5l/expected/admittedKinds.txt`, explicitly assigned
to that reviewer round by M8-T5n. Its Kind, Closure and Loop checks pass.

The failure cancelled `gradle build`, review set M4-T1e and the generated-code
build. These did not finish, so this gate does **not** count as a passing or
budget-only gate. The other completed rows include the library build, proofs,
check-promise, role paths, conformance, determinism, coverage and licenses.
No wall limit or set cap ended a step. No MutationNativeTraceTest stop was
reported; Gradle's cancelled run cannot establish its full result.

Wall 722.8 s, CPU/judged 2,786.7 s, factor 1.00, Q=4, share 2,400 CPU s;
600 s budget, 1,800 s wall limit. The initial load was about 6 and later
observations were about 10; the probe's actual readings are below. The gate
was not rerun. The outstanding expectation is a reviewer's path, left intact.

Raw evidence: `build/m8-t5n-gate.log`, command `make gate >
build/m8-t5n-gate.log 2>&1`, 472,504 bytes, SHA-256
`f57b6fecd683c950b7e81f8660a9620aaf6848a4496984d0b690a066ece41031`. The table and load-probe readings follow.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  0.2   1798.1      0.3
achates fixtures lint                        ok                  0.4   1797.9      0.5
achates fixtures build                       ok                  2.3   1797.5      2.1
achates fixtures list                        ok                  1.2   1795.2      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.1   1793.9      0.0
mutation runner self-test                    ok                 49.1   1793.8     52.5
deep verdict judge self-test                 ok                  1.0   1744.6      1.2
make check-promise                           ok                  0.0   1743.5      0.0
lake build AchatesExec AchatesProof conformance ok                 28.4   1798.6     16.5
review fixtures: M8-T5l                      FAILED (1)          3.4   1089.5      1.8
gradle build                                 cancelled             -        -        -
golden IR and Lean of the fixtures           ok                  3.4   1100.0      2.6
JDK/Kotlin model closure (49 roots)          ok                  3.6   1103.7      2.2
make check-roles                             ok                  0.1   1161.1      0.0
proofs                                       ok                 16.0   1499.4      5.6
review fixtures: C1-S5-f1                    ok                 37.5   1434.3     20.1     1.09     18.3       26/17ms
review fixtures: M0-T3b                      ok                  3.9   1110.8      1.8     none      1.8        11/7ms
review fixtures: M0-T4                       ok                  6.9   1146.6      4.6     1.10      4.2       16/10ms
review fixtures: M0-T5                       ok                 14.5   1475.6      9.2     1.11      8.2         8/4ms
review fixtures: M0-T6                       ok                 25.6   1546.9     11.8     1.12     10.5       43/27ms
review fixtures: M1-T1d                      ok                  0.4   1547.6      0.1
review fixtures: M1-T3                       ok                  9.5   1381.5      6.5     1.12      5.8        10/4ms
review fixtures: M2-S1                       ok                  1.6   1166.1      1.0
review fixtures: M2-T1d                      ok                  0.3   1575.9      0.1
review fixtures: M2-T1e                      ok                  0.2   1582.1      0.1
review fixtures: M2-T3a                      ok                 15.1   1396.7      8.7     none      8.7       28/13ms
review fixtures: M2-T3b                      ok                 35.1   1644.3     21.7     1.09     19.9       81/48ms
review fixtures: M3-D2spike                  ok                 38.4   1288.8     24.2     1.10     21.9       65/35ms
review fixtures: M3-S1                       ok                 13.5   1124.5     11.1     1.11      9.9       22/12ms
review fixtures: M3-T11                      ok                 17.2   1164.0     10.5     1.11      9.3        17/9ms
review fixtures: M3-T13a                     ok                 61.1   1609.0     30.4     1.11     27.2       94/50ms
review fixtures: M3-T16b                     ok                 24.5   1228.4     13.7     1.10     12.5       50/31ms
review fixtures: M4-T1e                      cancelled             -        -        -
review fixtures: M4-T3a                      ok                 24.3   1459.8     14.1     1.16     12.0       37/19ms
review fixtures: M4-T4a                      ok                 24.6   1190.9     18.7     1.14     16.4       45/27ms
review fixtures: M4-T4b                      ok                 39.6   1331.4     24.4     1.13     21.6       58/31ms
review fixtures: M5-T1a                      ok                 14.6   1139.4      8.7     none      8.7       35/18ms
review fixtures: M5-T1c                      ok                 22.3   1250.2     14.0     1.13     12.4       33/13ms
review fixtures: M5-T2b                      ok                 12.2   1125.0      6.1     1.11      5.5        17/9ms
review fixtures: M5-T2c                      ok                 40.3   1371.8     28.0     1.08     25.7       75/43ms
review fixtures: M5-T8-f1                    ok                  3.0   1092.6      2.2     none      2.2         7/4ms
review fixtures: M6-T1d                      ok                 41.1   1366.6     25.4     1.08     23.4       64/37ms
review fixtures: M6-T1e                      ok                 14.0   1106.8      9.1     1.13      8.1       20/13ms
review fixtures: M6-T2a                      ok                 75.7   1575.4     27.3     1.11     24.4      103/56ms
review fixtures: M6-T2b                      ok                 18.9   1160.8     12.0     none     12.0       21/13ms
review fixtures: M6-T2c                      ok                 28.8   1227.7     17.2     1.10     15.6       59/38ms
review fixtures: M6-T2f                      ok                 33.5   1291.5     20.2     1.10     18.3       60/32ms
review fixtures: M6-T2g                      ok                 16.5   1141.7     10.9     1.10      9.9       43/22ms
review fixtures: M6-T3a                      ok                 22.0   1388.9     15.3     1.12     13.7       38/19ms
review fixtures: M6-T4b-f1                   ok                 26.3   1198.7     17.9     1.14     15.6       49/29ms
review fixtures: M6-T4b                      ok                 62.0   1644.3     35.9     1.09     32.9      130/75ms
review fixtures: M6-T4c                      ok                 36.5   1325.4     22.1     1.13     19.6       58/32ms
review fixtures: M6-T4e                      ok                 40.3   1429.3     30.0     1.09     27.4       43/26ms
review fixtures: M6-T6-act                   ok                 29.3   1257.9     18.1     1.13     16.0       45/22ms
review fixtures: M6-T6                       ok                 52.8   1483.2     28.6     1.11     25.6       50/25ms
review fixtures: M8-T1b                      ok                 12.6   1203.7      6.8     none      6.8       23/16ms
review fixtures: M8-T5e                      ok                 11.0   1172.3      6.2     1.11      5.6        14/8ms
review fixtures: M8-T5i                      ok                  5.3   1096.4      2.7     1.13      2.4        11/7ms
review fixtures: M8-T5j                      ok                  8.7   1112.5      3.9     none      3.9       21/13ms
build of generated code                      cancelled             -        -        -
conformance --profile quick                  ok                  5.7   1581.7      3.9
determinism check (extract, lean twice, cmp) ok                 43.7   1521.2     21.5
coverage rule (achates coverage)             ok                  2.1   1793.9      0.9
licenses of the public fixtures (achates licenses check) ok                  5.9   1793.9      2.3
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -   2067.6
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    155.6  took   1.4  cpu   0.9  factor 1.09
  at    177.1  took   2.0  cpu   0.9  factor 1.13
  at    199.2  took   2.1  cpu   0.9  factor 1.12
  at    221.3  took   1.7  cpu   0.9  factor 1.11
  at    243.1  took   1.6  cpu   0.9  factor 1.11
  at    264.7  took   2.0  cpu   0.9  factor 1.12
  at    286.8  took   1.9  cpu   0.9  factor 1.13
  at    308.8  took   3.4  cpu   1.0  factor 1.22
  at    332.2  took   1.7  cpu   0.9  factor 1.11
  at    354.0  took   2.0  cpu   0.9  factor 1.16
  at    376.1  took   3.4  cpu   0.9  factor 1.09
  at    399.6  took   1.4  cpu   0.9  factor 1.11
  at    421.1  took   1.8  cpu   0.9  factor 1.12
  at    442.9  took   1.5  cpu   0.9  factor 1.12
  at    464.5  took   1.4  cpu   0.9  factor 1.08
  at    485.9  took   1.6  cpu   0.9  factor 1.13
  at    507.6  took   1.6  cpu   0.9  factor 1.13
  at    529.3  took   1.6  cpu   0.9  factor 1.10
  at    550.9  took   1.7  cpu   0.9  factor 1.13
  at    572.7  took   1.5  cpu   0.9  factor 1.10
  at    594.2  took   1.7  cpu   0.9  factor 1.11
  at    615.9  took   1.5  cpu   0.9  factor 1.14
  at    637.5  took   1.4  cpu   0.9  factor 1.11
  at    658.9  took   1.4  cpu   0.9  factor 1.10
  at    680.3  took   1.9  cpu   0.9  factor 1.11
  at    702.3  took   1.7  cpu   0.9  factor 1.13
  at    722.8  took   0.6  cpu   0.8  factor 1.03
total FAILED wall=722.8 budget=600 limit=1800.0 C=2786.7 f=1.00 judged=2786.7 Q=4/1 S=2400.0 (wall over the budget)
```
