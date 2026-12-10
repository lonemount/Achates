```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.7   1799.4      1.0
content hash of the checkout                 ok                  0.9        -        -
install the achates command                  ok                  0.1   1797.1      0.2
achates fixtures lint                        ok                  0.3   1796.9      0.5
achates fixtures build                       ok                  1.1   1796.5      2.2
achates fixtures list                        ok                  0.6   1795.3      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.2   1794.6      0.1
mutation runner self-test                    ok                 48.8   1794.4     53.6
deep verdict judge self-test                 ok                  1.5   1745.5      1.2
make check-promise                           ok                  0.0   1744.0      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.6      0.0
review fixtures: M12-T4                      FAILED (1)         36.0   1134.0     28.2
gradle build                                 cancelled             -        -        -
proofs                                       ok                 22.1   1352.5     13.1
review fixtures: C1-codecache-f1             ok                 37.1   1319.2     26.0     1.08     23.9       69/58ms
review fixtures: M0-T5                       ok                 13.4   1147.5      9.5     1.10      8.6       23/13ms
review fixtures: M0-T6                       ok                 16.8   1369.5     11.4     1.08     10.4       21/12ms
review fixtures: M1-S1                       ok                 20.5   1146.9     14.2     1.10     12.8       36/23ms
review fixtures: M1-T1d                      ok                  0.1   1418.2      0.1
review fixtures: M2-T1d                      ok                  0.3   1498.4      0.1
review fixtures: M2-T1e                      ok                  0.2   1555.9      0.1
review fixtures: M2-T3b                      ok                 29.0   1585.0     25.7     1.10     23.2       57/33ms
review fixtures: M3-T13a                     ok                 86.4   1585.0     40.9     1.10     37.0     154/101ms
review fixtures: M3-T3c                      ok                 50.3   1455.5     34.5
review fixtures: M3-T4a                      ok                 64.0   1551.9     36.6     1.12     32.6      104/71ms
review fixtures: M3-T6                       ok                 30.4   1177.6     23.6     1.07     21.9       44/29ms
review fixtures: M5-F3b-f3                   ok                 29.3   1282.0     30.5     1.10     27.6       49/33ms
review fixtures: M5-F3b                      ok                 43.7   1363.1     27.6     1.11     24.8       73/57ms
review fixtures: M5-T2c                      ok                 35.7   1250.9     27.9     1.05     26.4       51/38ms
review fixtures: M6-F5                       ok                 28.9   1126.1     22.0     1.09     20.1       52/37ms
review fixtures: M6-F6b                      ok                 41.6   1405.0     27.8     1.08     25.5       60/43ms
review fixtures: M6-G3                       ok                 31.9   1487.7     29.4     1.01     28.9       23/19ms
review fixtures: M6-G4-r                     ok                 42.3   1330.0     26.8     1.08     24.7       79/65ms
review fixtures: M6-T1c                      ok                 30.5   1178.2     21.4     1.07     19.9       44/29ms
review fixtures: M6-T1d                      ok                 36.4   1287.5     25.1     1.10     22.7       57/37ms
review fixtures: M6-T2a                      ok                 37.5   1215.2     26.7     1.08     24.7       61/47ms
review fixtures: M6-T2d-f1                   ok                 42.6   1461.1     41.8     1.09     38.2       70/50ms
review fixtures: M6-T2d                      ok                 36.1   1252.4     28.3     1.05     26.8       51/38ms
review fixtures: M6-T4b                      ok                 48.3   1418.0     40.3     1.08     37.0       70/50ms
review fixtures: M6-T6                       ok                 37.9   1216.2     28.3     1.08     26.2       61/47ms
review fixtures: M8-T5n                      ok                 36.7   1497.9     31.4     1.01     30.9       27/19ms
build of generated code                      cancelled             -        -        -
conformance --profile quick                  ok                  3.3   1555.4      3.7
coverage rule (achates coverage)             ok                  1.7   1794.7      0.9
licenses of the public fixtures (achates licenses check) ok                  5.2   1794.6      2.3
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -   1993.5
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    214.9  took   1.4  cpu   0.9  factor 1.10
  at    236.3  took   1.5  cpu   0.9  factor 1.12
  at    257.8  took   1.3  cpu   0.9  factor 1.12
  at    279.1  took   1.8  cpu   1.0  factor 1.19
  at    301.0  took   1.6  cpu   0.9  factor 1.12
  at    322.7  took   1.1  cpu   0.8  factor 1.01
  at    343.8  took   1.5  cpu   0.9  factor 1.10
  at    365.3  took   1.3  cpu   0.9  factor 1.09
  at    386.7  took   1.5  cpu   1.0  factor 1.20
  at    408.2  took   1.6  cpu   0.9  factor 1.09
  at    429.9  took   1.4  cpu   0.9  factor 1.08
  at    451.3  took   1.5  cpu   0.9  factor 1.12
  at    472.8  took   1.4  cpu   0.9  factor 1.11
  at    494.3  took   1.4  cpu   0.9  factor 1.08
  at    515.8  took   1.5  cpu   0.9  factor 1.10
  at    537.4  took   1.3  cpu   0.9  factor 1.10
  at    558.7  took   1.2  cpu   0.8  factor 1.05
  at    580.0  took   1.3  cpu   0.9  factor 1.11
  at    601.4  took   1.3  cpu   0.9  factor 1.08
  at    622.8  took   1.4  cpu   0.9  factor 1.07
  at    644.2  took   1.3  cpu   0.9  factor 1.09
  at    665.6  took   1.4  cpu   0.9  factor 1.10
  at    687.1  took   1.2  cpu   0.9  factor 1.09
  at    711.1  took   0.5  cpu   0.8  factor 1.00
total FAILED wall=711.1 budget=600 limit=1800.0 C=2761.3 f=1.00 judged=2761.3 Q=4/1 S=2400.0 (wall over the budget)
make: *** [Makefile:22: gate] Error 1
```
