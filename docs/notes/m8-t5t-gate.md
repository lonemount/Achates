# M8-T5t: the single foreground gate

Command: `make gate > build/m8-t5t-gate.log 2>&1`, lane T, cores 0,2,4,6,
implementation `94d3b09b3`, base `80a0a5bc1`. Started
2026-10-27T20:42:44Z; initial `/proc/loadavg`: `0.57 1.07 1.78`.

All 177 step rows are ok: 144 ran and 33 were memoized, including 151
review sets. Gradle: `44 Test tasks: 42 executed, 2 no-source`.
No set exceeded its cap and no step was stopped by a limit. One diagnostic
for `gradle build` said `under 1 CPU second in 120 seconds`; the build
resumed and finished ok in 649.2 s. No M6-flake3 stop.

Exit 2 from make, **over budget only**: wall 864.5 s, judged CPU 3135.5 s
against the 2400 s share (600 s times 4 cores), factor 1.00, wall limit
1800 s. Counted under CLAUDE.md; not rerun. The complete final table and
probe readings follow. Operator/triage can copy this record to
`docs/runs/M8.md` (outside builder-trusted's allowlist).

Raw log (not committed): `build/m8-t5t-gate.log`, 1997515 bytes, SHA-256
`a06a912869ae9923f39dc54efea60b6ea745d637c37b24d9fc8ef439fc277f9f`.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.1   1799.3      0.1
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  0.6   1797.0      0.3
achates fixtures lint                        ok                  2.1   1796.3      0.5
achates fixtures build                       ok                  5.8   1794.2      2.2
achates fixtures list                        ok                  1.9   1788.4      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.2   1786.4      0.0
mutation runner self-test                    ok                 50.9   1786.1     52.3
deep verdict judge self-test                 ok                  1.1   1735.2      1.2
make check-promise                           ok                  0.0   1734.0      0.0
lake build AchatesExec AchatesProof conformance ok                 45.4   1798.4     55.5
gradle build                                 ok                649.2   1796.3      3.0
golden IR and Lean of the fixtures           ok                  2.0   1017.8      2.5
JDK/Kotlin model closure (49 roots)          ok                  2.3   1016.4      2.2
make check-roles                             ok                  0.0   1063.6      0.0
proofs                                       ok                 12.1   1477.7      5.6
review fixtures: C1-codecache-f1             ok                 24.7   1295.5     24.1     1.07     22.4       25/10ms
review fixtures: C1-N1                       ok                 29.6   1338.8     26.2     1.07     24.4       37/11ms
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok                  7.9   1019.2      8.1     none      8.1         8/2ms
review fixtures: C1-S4                       ok                  8.5   1027.8      7.5     none      7.5         7/3ms
review fixtures: C1-S5-f1                    ok                 18.6   1419.5     19.3     1.08     17.8        15/3ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 28.0   1445.5     14.6     1.13     12.9       99/54ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.1   1485.5      0.1
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 18.4   1146.7     18.6     1.06     17.6        13/3ms
review fixtures: M2-S1                       ok                  1.0   1077.8      0.9
review fixtures: M2-T1a                      ok                  0.1   1146.9      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.3   1550.2      0.1
review fixtures: M2-T1e                      ok                  0.4   1557.0      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 33.6   1629.6     22.0     1.10     20.0       70/30ms
review fixtures: M2-T6a                      ok                 15.8   1093.8     16.8     1.09     15.3        11/2ms
review fixtures: M3-D2spike                  ok                 23.4   1234.2     23.3     1.09     21.2        24/8ms
review fixtures: M3-R2                       ok                 12.1   1063.8     11.1     none     11.1         7/2ms
review fixtures: M3-S1                       ok                  8.4   1026.5     10.7     none     10.7         9/3ms
review fixtures: M3-T11                      ok                  8.7   1069.0      8.2     none      8.2         7/1ms
review fixtures: M3-T12                      ok                 37.3   1137.8     11.0     1.06     10.4        14/7ms
review fixtures: M3-T13a                     ok                 72.4   1629.6     31.7     1.09     29.0      136/56ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2   1003.1      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                  0.1   1002.7      0.1
review fixtures: M3-T1c                      ok                 11.1   1047.9     14.0     none     14.0       25/12ms
review fixtures: M3-T3a                      ok                  0.1   1002.7      0.1
review fixtures: M3-T3b                      ok                 29.0   1138.4     33.8     1.06     31.9        10/4ms
review fixtures: M3-T3c                      ok                  1.4   1006.0      1.5
review fixtures: M3-T4a                      ok                 68.3   1595.7     32.2     1.09     29.4      156/66ms
review fixtures: M3-T6                       ok                 22.6   1402.7     23.2     1.10     21.0        22/7ms
review fixtures: M4-F2                       ok                  0.3   1003.1      0.3
review fixtures: M4-F4                       ok                  0.3   1003.2      0.3
review fixtures: M4                          ok                  0.1   1003.4      0.1
review fixtures: M4-T15a                     ok                  2.7   1003.4      3.4
review fixtures: M4-T15b                     ok                  0.1   1003.4      0.1
review fixtures: M4-T16b                     ok                  0.1   1003.5      0.1
review fixtures: M4-T16c                     ok                  9.0   1027.8      7.7     none      7.7         8/3ms
review fixtures: M4-T16d                     ok                 15.8   1093.8     14.2     1.09     12.9        11/2ms
review fixtures: M4-T1a                      ok                  0.1   1003.7      0.1
review fixtures: M4-T1c                      ok                  0.1   1003.7      0.1
review fixtures: M4-T1d                      ok                  0.1   1003.8      0.1
review fixtures: M4-T1e                      ok                  4.4   1013.9      4.3     none      4.3         2/1ms
review fixtures: M4-T2a                      ok                  0.5   1005.5      0.5
review fixtures: M4-T2b                      ok                  0.1   1003.8      0.1
review fixtures: M4-T3a                      ok                 14.6   1417.5     13.3     1.08     12.3        11/3ms
review fixtures: M4-T3b                      ok                  3.6   1009.8      3.2     1.08      3.0         2/0ms
review fixtures: M4-T4a                      ok                 15.9   1109.8     17.8     none     17.8        11/3ms
review fixtures: M4-T4b                      ok                 25.1   1283.8     23.4     1.07     21.7        23/7ms
review fixtures: M4-T6                       ok                  0.1   1004.0      0.1
review fixtures: M4-T8e                      ok                  0.1   1004.1      0.1
review fixtures: M5-deeprow-f1               ok                 10.0   1037.0      9.4     1.05      8.9         4/1ms
review fixtures: M5-diffmemo                 ok                 12.8   1076.5     12.4     1.06     11.6        10/3ms
review fixtures: M5-F3a                      ok                 13.7   1077.8     13.3     1.06     12.5        11/3ms
review fixtures: M5-F3b-f1                   ok                  4.0   1011.1      3.6     1.08      3.3         2/0ms
review fixtures: M5-F3b-f2                   ok                 14.8   1052.4     17.7     1.07     16.5       32/16ms
review fixtures: M5-F3b-f3                   ok                 24.6   1252.5     30.1     1.09     27.4       31/11ms
review fixtures: M5-F3b                      ok                 29.9   1400.7     25.8     1.10     23.3       40/17ms
review fixtures: M5-F4                       ok                  1.3   1007.0      1.3
review fixtures: M5-t0warm                   ok                  3.7   1009.2      1.3     1.08      1.2         2/0ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok                 16.8   1100.2     15.0     1.09     13.7        14/2ms
review fixtures: M5-T1a                      ok                 10.1   1026.7      8.4     none      8.4         9/3ms
review fixtures: M5-T1b                      ok                  3.3   1012.1      3.2     none      3.2         0/0ms
review fixtures: M5-T1c                      ok                 14.1   1083.4     13.1     1.06     12.3        11/3ms
review fixtures: M5-T1d-d3                   ok                  9.4   1037.4      9.1     1.05      8.7         4/1ms
review fixtures: M5-T1d                      ok                 16.2   1051.7     11.1     1.07     10.3       32/16ms
review fixtures: M5-T1-f1                    ok                 25.3   1309.2     24.3     1.06     22.8       37/15ms
review fixtures: M5-T1-f2                    ok                  0.1   1004.1      0.1
review fixtures: M5-T2a                      ok                  0.1   1004.3      0.1
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok                 30.9   1347.3     27.1     1.07     25.2       50/18ms
review fixtures: M5-T2d                      ok                  0.1   1004.3      0.1
review fixtures: M5-T2-f1                    ok                 18.3   1172.9     18.4     1.05     17.4        18/5ms
review fixtures: M5-T7b                      ok                  0.0   1004.3      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  1.9   1015.7      2.0     none      2.0         2/0ms
review fixtures: M6-F1b                      ok                 19.5   1184.6     17.9     1.08     16.5        18/7ms
review fixtures: M6-F1                       ok                 12.1   1060.3     12.4     1.07     11.6        11/5ms
review fixtures: M6-F2                       ok                 19.1   1189.7     17.5     1.08     16.0        23/8ms
review fixtures: M6-F4                       ok                 21.5   1194.6     19.6     1.08     18.0        25/9ms
review fixtures: M6-F5                       ok                 24.3   1258.6     21.7     1.09     19.7        30/8ms
review fixtures: M6-F6b                      ok                 29.7   1405.4     27.2     1.10     24.6       34/13ms
review fixtures: M6-F6                       ok                 20.9   1205.7     21.3     1.06     20.0        26/8ms
review fixtures: M6-F7                       ok                 11.4   1063.4     10.9     none     10.9         7/2ms
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok (memoized)       0.0        -        -
review fixtures: M6-flake7                   ok                 20.8   1210.6     19.4     1.06     18.3        23/8ms
review fixtures: M6-flake8                   ok                 18.3   1128.2     18.8     1.10     16.9         6/3ms
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok                 47.1   1452.8     29.6     1.08     27.3      117/59ms
review fixtures: M6-G4-r                     ok                 32.5   1343.7     26.4     1.07     24.5       48/17ms
review fixtures: M6-G4                       ok                 17.0   1164.9     16.4     1.05     15.5        13/3ms
review fixtures: M6-G5                       ok                  6.2   1018.5      5.7     none      5.7         7/2ms
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok                  0.4   1004.4      0.5     none      0.5         0/0ms
review fixtures: M6-P1-f1-p7                 ok                 22.4   1263.0     17.2     1.08     15.9        30/8ms
review fixtures: M6-P1-f1                    ok                 21.8   1227.6     20.1     1.09     18.4        25/7ms
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-S1-f2                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f4                    ok                 36.7   1128.7     13.1     1.09     11.9        18/7ms
review fixtures: M6-T1a                      ok                  0.1   1004.6      0.1
review fixtures: M6-T1b                      ok                 16.3   1170.4     15.6     1.05     14.8        17/4ms
review fixtures: M6-T1c                      ok                 24.5   1240.4     20.8     1.09     19.0        26/8ms
review fixtures: M6-T1d                      ok                 31.5   1370.6     25.0     1.06     23.5       65/24ms
review fixtures: M6-T1e                      ok                  8.7   1035.3      8.6     1.05      8.2         4/1ms
review fixtures: M6-T2a                      ok                 49.3   1527.2     27.3     1.10     24.6      113/47ms
review fixtures: M6-T2b                      ok                 12.8   1076.5     11.8     1.06     11.0        10/3ms
review fixtures: M6-T2c                      ok                 18.8   1147.6     16.8     1.06     15.9        13/3ms
review fixtures: M6-T2d-f1                   ok                 52.0   1505.0     42.8     1.12     38.0       97/38ms
review fixtures: M6-T2d                      ok                 31.6   1375.5     28.5     1.06     26.9       63/23ms
review fixtures: M6-T2f                      ok                 20.9   1215.8     19.4     1.06     18.2        25/7ms
review fixtures: M6-T2g                      ok                 11.1   1063.6     10.5     none     10.5         7/2ms
review fixtures: M6-T2h                      ok                  2.6   1008.7      2.5     1.08      2.3         2/0ms
review fixtures: M6-T3a                      ok                 15.3   1311.0     14.9     1.06     13.9       24/10ms
review fixtures: M6-T3b                      ok                  8.8   1036.8      8.2     1.05      7.7         4/1ms
review fixtures: M6-T4a                      ok                 15.0   1091.7     14.6     none     14.6        11/2ms
review fixtures: M6-T4b-f1                   ok                 15.9   1154.0     16.9     none     16.9        10/2ms
review fixtures: M6-T4b                      ok                 64.2   1549.8     36.5     1.10     32.9      163/68ms
review fixtures: M6-T4c                      ok                 23.4   1286.5     22.8     1.07     21.1        19/6ms
review fixtures: M6-T4e                      ok                 32.4   1379.9     29.2     1.06     27.6       61/24ms
review fixtures: M6-T5                       ok                  3.7   1013.6      3.5     none      3.5         2/1ms
review fixtures: M6-T6-act                   ok                 17.9   1270.5     17.2     1.08     15.9        16/3ms
review fixtures: M6-T6                       ok                 29.6   1316.2     27.8     1.06     26.0       44/18ms
review fixtures: M7-T1b                      ok                  1.4   1005.9      1.5     none      1.5         1/0ms
review fixtures: M7-T8                       ok                 15.7   1154.4     14.9     none     14.9        10/2ms
review fixtures: M8-F1                       ok                  0.0   1004.9      0.0     none      0.0         0/0ms
review fixtures: M8-T1b                      ok                  8.1   1102.1      6.5     none      6.5         8/2ms
review fixtures: M8-T5e                      ok                  6.9   1109.1      6.0     none      6.0         3/1ms
review fixtures: M8-T5i                      ok (memoized)       0.0        -        -
review fixtures: M8-T5j                      ok (memoized)       0.0        -        -
review fixtures: M8-T5l                      ok (memoized)       0.0        -        -
review fixtures: M8-T5n                      ok (memoized)       0.0        -        -
review fixtures: M8-T5q                      ok (memoized)       0.0        -        -
build of generated code                      ok                 54.9   1629.6     45.6
keys: the proof's reading of the reports     ok                 14.5   1051.7     11.1
conformance --profile quick                  ok                  6.1   1556.4      3.9
determinism check (extract, lean twice, cmp) ok                 39.5   1485.3     21.2
near-miss quick (11 programs, all compilers) ok                  0.8   1005.3      0.9
diff --profile quick, fixtures + generated   ok                 69.4   1574.7    104.8
evidence --all                               ok                 45.6   1465.3     81.5
coverage rule (achates coverage)             ok                  2.6   1786.4      1.0
licenses of the public fixtures (achates licenses check) ok                  7.1   1786.4      2.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok                 52.0    989.5     22.8     none     22.8         0/0ms
gradle daemons                               accounting            -        -     13.7
the gate's own shell                         accounting            -        -   1231.9
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    170.3  took   1.4  cpu   0.9  factor 1.10
  at    191.7  took   2.1  cpu   0.9  factor 1.12
  at    213.9  took   1.2  cpu   0.9  factor 1.09
  at    235.1  took   1.8  cpu   0.9  factor 1.10
  at    258.4  took   2.0  cpu   0.9  factor 1.11
  at    280.5  took   1.9  cpu   0.9  factor 1.10
  at    302.4  took   1.6  cpu   0.9  factor 1.12
  at    324.1  took   1.5  cpu   0.9  factor 1.14
  at    345.7  took   1.9  cpu   0.9  factor 1.13
  at    367.7  took   1.7  cpu   0.9  factor 1.13
  at    389.4  took   1.1  cpu   0.9  factor 1.08
  at    410.6  took   1.0  cpu   0.9  factor 1.10
  at    431.7  took   1.0  cpu   0.8  factor 1.06
  at    452.7  took   1.3  cpu   0.9  factor 1.09
  at    474.1  took   1.2  cpu   0.9  factor 1.07
  at    495.3  took   1.0  cpu   0.9  factor 1.06
  at    516.3  took   1.0  cpu   0.9  factor 1.07
  at    537.4  took   1.1  cpu   0.9  factor 1.08
  at    558.6  took   1.2  cpu   0.9  factor 1.09
  at    579.8  took   1.5  cpu   0.9  factor 1.09
  at    601.4  took   1.0  cpu   0.9  factor 1.06
  at    622.5  took   1.0  cpu   0.9  factor 1.08
  at    643.5  took   1.0  cpu   0.8  factor 1.05
  at    664.6  took   1.0  cpu   0.8  factor 1.06
  at    685.7  took   1.1  cpu   0.9  factor 1.10
  at    706.8  took   1.0  cpu   0.9  factor 1.09
  at    727.9  took   1.0  cpu   0.9  factor 1.06
  at    749.0  took   1.1  cpu   0.9  factor 1.07
  at    770.1  took   1.1  cpu   0.8  factor 1.05
  at    791.3  took   0.9  cpu   0.9  factor 1.08
  at    864.5  took   0.6  cpu   0.8  factor 1.01
total FAILED, over budget wall=864.5 budget=600 limit=1800.0 C=3135.5 f=1.00 judged=3135.5 Q=4/1 S=2400.0 (wall over the budget)
```
