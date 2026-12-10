# M8-T5i: final gate

2026-10-26, lane T, cores 0,2,4,6, implementation `d20b16aea` on
base `4d55f602e` (`Merge M8-T8d`). Ran once in the foreground:

```sh
make gate > build/m8-t5i-gate.log 2>&1
```

Exit 2 from make, **over budget only**: every one of the 170 step rows is
OK (71 memoized), no set over its cap, nothing ended by the 1,800 s limit,
no stall diagnostic. Wall 1,366.1 s, 5,056.7 CPU s, final probe factor 1.00,
judged 5,056.7 CPU s against share 2,400.0. This counts under CLAUDE.md
and the task entry; no rerun. Gradle: `44 Test tasks: 42 executed,
2 no-source`. No observed M6-flake3 stop. Host 1-minute load was observed
between 3.02 and 10.98 while the gate ran; native Lean fixture compilation
continued during the quiet log interval.

Raw log stays under `build/`: 1642197 bytes, SHA-256
`8903e99296b87cb0cacd8cbf2c664aa5b064fd3527f59c9dddeb98fe51ee893f`.
The table and probe readings below are the deciding lines; the command
above regenerates the full output.

```
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  0.1   1798.1      0.2
achates fixtures lint                        ok                  0.3   1797.9      0.5
achates fixtures build                       ok                  1.5   1797.5      2.0
achates fixtures list                        ok                  1.1   1795.9      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.1   1794.8      0.0
mutation runner self-test                    ok                 46.5   1794.6     52.1
deep verdict judge self-test                 ok                  1.3   1748.1      1.2
make check-promise                           ok                  0.0   1746.7      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1798.6      0.0
gradle build                                 ok                747.3   1797.9      3.0
golden IR and Lean of the fixtures           ok                  3.2   1118.8      2.6
JDK/Kotlin model closure (49 roots)          ok                  3.5   1115.4      2.2
make check-roles                             ok                  0.1   1172.0      0.0
proofs                                       ok                  0.4   1495.3      0.1
review fixtures: C1-codecache-f1             ok (memoized)       0.0        -        -
review fixtures: C1-N1                       ok (memoized)       0.0        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok (memoized)       0.0        -        -
review fixtures: C1-S5-f1                    ok                 32.0   1318.0     20.3     1.11     18.2       60/52ms
review fixtures: M0-T3b                      ok                  3.6   1150.1      1.8     1.15      1.6         8/4ms
review fixtures: M0-T4                       ok                  7.2   1171.8      4.5     1.11      4.1        12/9ms
review fixtures: M0-T5                       ok                 21.6   1490.3      9.6     1.12      8.5       37/31ms
review fixtures: M0-T6                       ok                 23.2   1518.7     11.7     1.10     10.6       48/39ms
review fixtures: M1-S1                       ok (memoized)       0.0        -        -
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.2   1519.2      0.1
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok                  9.6   1397.1      6.5     none      6.5       17/18ms
review fixtures: M1-T6                       ok                 28.0   1050.3     19.4     1.14     17.0       41/41ms
review fixtures: M2-S1                       ok                  2.3   1190.6      1.0
review fixtures: M2-T1a                      ok                  0.2   1050.3      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.3   1577.7      0.1
review fixtures: M2-T1e                      ok                  0.3   1615.7      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok                 13.0   1410.2      8.7     1.09      8.0       24/23ms
review fixtures: M2-T3b                      ok                 33.4   1649.3     21.7     1.11     19.5       81/73ms
review fixtures: M2-T6a                      ok (memoized)       0.0        -        -
review fixtures: M3-D2spike                  ok                 43.7   1494.6     24.4     1.10     22.1       84/74ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                 12.3   1195.8     11.1     1.12      9.9       17/15ms
review fixtures: M3-T11                      ok                 17.6   1164.4     10.5     1.15      9.1       25/22ms
review fixtures: M3-T12                      ok                 59.8   1049.8     11.6     1.11     10.4       96/93ms
review fixtures: M3-T13a                     ok                 71.5   1649.4     30.0     1.09     27.4     151/135ms
review fixtures: M3-T16b                     ok                 21.3   1258.2     13.6     1.10     12.2       45/43ms
review fixtures: M3-T18                      ok (memoized)       0.0        -        -
review fixtures: M3-T1a                      ok                  0.2    976.7      0.1
review fixtures: M3-T1c                      ok                 12.6    989.9     14.2     none     14.2       21/16ms
review fixtures: M3-T3a                      ok                  0.2    977.2      0.1
review fixtures: M3-T3b                      ok                 50.0   1050.2     35.1     1.12     31.2       82/83ms
review fixtures: M3-T3c                      ok                  2.7   1109.3      1.5
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok (memoized)       0.0        -        -
review fixtures: M4-F2                       ok                  0.6   1103.6      0.3
review fixtures: M4-F4                       ok                  0.5   1098.9      0.3
review fixtures: M4                          ok                  0.3   1099.1      0.1
review fixtures: M4-T15a                     ok                  0.2   1099.2      0.1
review fixtures: M4-T15b                     ok                  0.2   1099.4      0.1
review fixtures: M4-T16b                     ok                  0.1   1099.5      0.1
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  0.2   1099.7      0.1
review fixtures: M4-T1c                      ok                  0.2   1099.7      0.1
review fixtures: M4-T1d                      ok                  0.2   1100.2      0.1
review fixtures: M4-T1e                      ok                  7.8   1119.9      4.5     none      4.5       11/12ms
review fixtures: M4-T2a                      ok                  1.3   1105.1      0.5
review fixtures: M4-T2b                      ok                  0.2   1100.2      0.1
review fixtures: M4-T3a                      ok                 24.0   1220.1     14.2     1.10     12.8       35/28ms
review fixtures: M4-T3b                      ok                  6.4   1111.8      3.4     1.12      3.0       15/11ms
review fixtures: M4-T4a                      ok                 25.6   1236.8     18.7     1.10     16.8       44/38ms
review fixtures: M4-T4b                      ok                 38.9   1390.5     24.2     1.11     21.8       66/67ms
review fixtures: M4-T6                       ok                  0.2   1100.7      0.1
review fixtures: M4-T8e                      ok                  0.3   1100.7      0.1
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                  2.3   1111.9      1.3
review fixtures: M5-t0warm                   ok                  6.5    980.6      1.4     1.10      1.3         9/7ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok                 15.0   1146.4      8.8     none      8.8       28/25ms
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok                 20.3   1211.1     13.9     1.12     12.4       27/20ms
review fixtures: M5-T1d-d3                   ok (memoized)       0.0        -        -
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  0.2   1101.2      0.1
review fixtures: M5-T2a                      ok                  0.2   1101.2      0.1
review fixtures: M5-T2b                      ok                 10.6   1160.8      6.1     none      6.1       10/10ms
review fixtures: M5-T2c                      ok                 40.4   1450.8     28.0     1.14     24.5       55/42ms
review fixtures: M5-T2d                      ok                  0.2   1101.7      0.1
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok                  0.0   1101.9      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  3.6   1106.4      2.2     1.12      1.9       10/10ms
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
review fixtures: M6-flake8                   ok                 30.4   1000.0     19.8     1.10     17.9       45/37ms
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
review fixtures: M6-S1-f4                    ok                 41.2   1022.0     13.4     1.11     12.0       70/66ms
review fixtures: M6-T1a                      ok                  0.3   1102.4      0.2
review fixtures: M6-T1b                      ok (memoized)       0.0        -        -
review fixtures: M6-T1c                      ok (memoized)       0.0        -        -
review fixtures: M6-T1d                      ok                 40.7   1431.3     25.5     1.09     23.4       77/70ms
review fixtures: M6-T1e                      ok                 13.1   1146.6      9.1     none      9.1       23/20ms
review fixtures: M6-T2a                      ok                 55.9   1546.3     27.2     1.10     24.6      107/87ms
review fixtures: M6-T2b                      ok                 22.4   1183.4     12.1     1.11     10.9       34/31ms
review fixtures: M6-T2c                      ok                 26.7   1269.7     17.3     1.10     15.7       51/51ms
review fixtures: M6-T2d-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T2d                      ok (memoized)       0.0        -        -
review fixtures: M6-T2f                      ok                 33.2   1351.4     20.2     1.10     18.4       55/47ms
review fixtures: M6-T2g                      ok                 16.0   1188.1     10.9     none     10.9       21/21ms
review fixtures: M6-T2h                      ok (memoized)       0.0        -        -
review fixtures: M6-T3a                      ok                 22.5   1242.8     15.4     1.14     13.5       46/40ms
review fixtures: M6-T3b                      ok (memoized)       0.0        -        -
review fixtures: M6-T4a                      ok (memoized)       0.0        -        -
review fixtures: M6-T4b-f1                   ok                 27.5   1285.8     17.6     1.11     15.9       49/45ms
review fixtures: M6-T4b                      ok                 63.8   1610.3     36.0     1.09     32.8      114/94ms
review fixtures: M6-T4c                      ok                 35.9   1387.2     22.2     1.11     20.0       63/62ms
review fixtures: M6-T4e                      ok                 49.7   1350.9     30.5     1.10     27.7       80/68ms
review fixtures: M6-T5                       ok (memoized)       0.0        -        -
review fixtures: M6-T6-act                   ok                 31.2   1301.1     18.0     1.11     16.2       59/52ms
review fixtures: M6-T6                       ok                 57.8   1577.3     29.2     1.12     26.1       93/72ms
review fixtures: M7-T1b                      ok (memoized)       0.0        -        -
review fixtures: M7-T8                       ok (memoized)       0.0        -        -
review fixtures: M8-F1                       ok                  0.0   1102.7      0.0     none      0.0         0/0ms
review fixtures: M8-T1b                      ok                 13.4   1133.4      6.5     1.15      5.6       21/18ms
review fixtures: M8-T5e                      ok                 12.3   1131.2      5.9     1.15      5.2       20/16ms
build of generated code                      ok               1147.9   1649.4   2786.5
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  4.8   1615.2      3.8
determinism check (extract, lean twice, cmp) ok                 37.0   1468.5     20.8
near-miss quick (11 programs, all compilers) ok                  1.3   1102.7      1.0
diff --profile quick, fixtures + generated   ok                 27.1    501.2     91.9
evidence --all                               ok                 20.5    473.8     74.4
coverage rule (achates coverage)             ok                  1.5   1794.8      0.9
licenses of the public fixtures (achates licenses check) ok                  5.0   1794.8      2.3
review fixtures: M1-T4b                      ok                 13.5    450.3     15.7     none     15.7         0/0ms
review fixtures: M3-T2                       ok                  4.1    450.7      4.1     none      4.1         0/0ms
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -     12.4
the gate's own shell                         accounting            -        -   1249.6
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    150.6  took   1.6  cpu   0.9  factor 1.11
  at    172.2  took   1.9  cpu   0.9  factor 1.11
  at    194.2  took   1.5  cpu   0.9  factor 1.09
  at    215.8  took   2.0  cpu   0.9  factor 1.13
  at    237.9  took   2.1  cpu   0.9  factor 1.14
  at    260.1  took   2.1  cpu   0.9  factor 1.12
  at    282.2  took   2.1  cpu   0.9  factor 1.14
  at    304.3  took   1.8  cpu   0.9  factor 1.10
  at    326.2  took   1.9  cpu   0.9  factor 1.12
  at    348.1  took   1.8  cpu   0.9  factor 1.17
  at    370.0  took   1.5  cpu   0.9  factor 1.14
  at    391.6  took   1.4  cpu   0.9  factor 1.09
  at    413.0  took   1.5  cpu   0.9  factor 1.11
  at    434.6  took   1.8  cpu   0.9  factor 1.16
  at    456.4  took   1.6  cpu   0.9  factor 1.13
  at    478.1  took   1.6  cpu   0.9  factor 1.10
  at    499.8  took   1.6  cpu   0.9  factor 1.11
  at    521.5  took   1.6  cpu   0.9  factor 1.11
  at    543.1  took   1.4  cpu   0.9  factor 1.10
  at    564.6  took   1.6  cpu   0.9  factor 1.14
  at    586.3  took   1.5  cpu   0.9  factor 1.10
  at    607.8  took   1.5  cpu   0.9  factor 1.12
  at    629.4  took   1.5  cpu   0.9  factor 1.11
  at    651.0  took   1.4  cpu   0.9  factor 1.15
  at    672.4  took   1.6  cpu   0.9  factor 1.15
  at    694.1  took   2.0  cpu   0.9  factor 1.12
  at    716.1  took   1.0  cpu   0.8  factor 1.05
  at    737.2  took   1.1  cpu   0.9  factor 1.11
  at    758.4  took   1.4  cpu   0.9  factor 1.14
  at    779.8  took   2.0  cpu   0.9  factor 1.12
  at    801.9  took   1.4  cpu   0.9  factor 1.11
  at    823.3  took   1.3  cpu   0.9  factor 1.10
  at    844.6  took   0.7  cpu   0.9  factor 1.10
  at    865.4  took   0.8  cpu   0.9  factor 1.09
  at    886.3  took   0.9  cpu   0.9  factor 1.09
  at    907.2  took   1.0  cpu   0.9  factor 1.09
  at    928.3  took   0.9  cpu   0.9  factor 1.11
  at    949.2  took   1.0  cpu   0.9  factor 1.09
  at    970.2  took   0.9  cpu   0.9  factor 1.07
  at    991.2  took   1.0  cpu   0.9  factor 1.09
  at   1012.3  took   0.9  cpu   0.9  factor 1.07
  at   1033.2  took   0.8  cpu   0.9  factor 1.07
  at   1054.1  took   0.8  cpu   0.8  factor 1.04
  at   1075.0  took   0.9  cpu   0.9  factor 1.12
  at   1096.0  took   0.9  cpu   0.9  factor 1.11
  at   1117.0  took   0.8  cpu   0.8  factor 1.00
  at   1137.8  took   0.8  cpu   0.9  factor 1.08
  at   1158.6  took   0.9  cpu   0.9  factor 1.10
  at   1179.6  took   0.8  cpu   0.9  factor 1.09
  at   1200.4  took   0.9  cpu   0.9  factor 1.07
  at   1221.4  took   0.9  cpu   0.9  factor 1.09
  at   1242.4  took   0.7  cpu   0.8  factor 1.03
  at   1263.1  took   1.0  cpu   0.9  factor 1.12
  at   1284.2  took   0.9  cpu   0.9  factor 1.08
  at   1305.2  took   1.3  cpu   0.9  factor 1.08
  at   1326.5  took   0.7  cpu   0.8  factor 1.06
  at   1366.1  took   0.5  cpu   0.8  factor 1.00
total FAILED, over budget wall=1366.1 budget=600 limit=1800.0 C=5056.7 f=1.00 judged=5056.7 Q=4/1 S=2400.0 (wall over the budget)
```
