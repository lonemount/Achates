# M7-T8: the red gates' tables (triage, 2026-10-24, lane T)

## build/gate-M7-T8.log at 5d2527237: red on review/M5-F3b

```
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.6        -        -
install the achates command                  ok                  4.9   1796.3      1.8
achates fixtures lint                        ok                  0.6   1789.8      0.5
achates fixtures build                       ok                  1.1   1789.1      2.1
achates fixtures list                        ok                  0.5   1787.9      0.6
no forbidden keyword in AchatesExec          ok                  0.0   1787.4      0.0
mutation runner self-test                    ok                 33.7   1787.4     52.0
deep verdict judge self-test                 ok                  0.6   1753.6      1.2
make check-promise                           ok                  0.0   1752.9      0.0
lake build AchatesExec AchatesProof conformance ok                  8.6   1797.7     28.4
review fixtures: M5-F3b                      FAILED (1)         27.2   1406.8     25.4
gradle build                                 ok                320.7   1789.8      4.0
review fixtures: C1-S5-f1                    cancelled             -        -        -
review fixtures: M1-S1                       ok                 26.2   1506.0     14.6     1.18     12.3       90/70ms
review fixtures: M1-T1a                      ok                 13.3   1519.5     12.3     1.18     10.4       21/17ms
review fixtures: M1-T1d                      ok                 12.1   1544.1     15.4
review fixtures: M1-T6                       ok                 29.3   1447.3     21.6     1.10     19.6       15/13ms
review fixtures: M2-T1a                      ok                 23.4   1457.7     20.2
review fixtures: M2-T1d                      ok                 15.4   1559.7     19.4
review fixtures: M2-T1e                      ok                 15.1   1638.1     18.7
review fixtures: M2-T2a                      ok                 11.4   1447.1     11.8     1.15     10.2       12/10ms
review fixtures: M2-T2b                      ok                 23.5   1469.0     22.5     1.07     21.0       25/22ms
review fixtures: M2-T3b                      ok                 19.6   1638.1     22.7     1.12     20.1         9/8ms
review fixtures: M3-T12                      ok                 51.5   1445.2     12.5     1.10     11.4       31/20ms
review fixtures: M3-T13a                     ok                 70.3   1614.4     35.0     1.20     29.2     154/111ms
review fixtures: M3-T3b                      ok                 31.1   1435.4     34.2     1.10     31.1        15/9ms
review fixtures: M3-T4a                      cancelled             -        -        -
review fixtures: M6-F6b                      ok                 28.9   1417.8     27.0     1.14     23.7       26/16ms
review fixtures: M6-G3                       ok                 31.8   1479.1     28.6     1.07     26.7       28/23ms
review fixtures: M6-G4-r                     ok                 32.1   1479.6     26.1     1.07     24.3       28/23ms
review fixtures: M6-T1d                      ok                 35.5   1493.4     24.9     1.07     23.2       57/44ms
review fixtures: M6-T2a                      ok                 27.1   1434.1     25.6     1.10     23.2        13/8ms
review fixtures: M6-T4b                      ok                 31.0   1547.2     38.4     1.15     33.3         3/1ms
review fixtures: M6-T4c                      cancelled             -        -        -
review fixtures: M6-T4e                      ok                 38.3   1531.9     32.9     1.15     28.6       68/53ms
review fixtures: M6-T6                       ok                 24.2   1543.9     27.5     1.15     23.9         2/1ms
build of generated code                      ok                 29.5   1638.1     44.4
conformance --profile quick                  ok                  3.8   1618.3      3.9
determinism check (extract, lean twice, cmp) ok                 62.9   1622.8     96.2
diff --profile quick, fixtures + generated   ok                 61.2   1608.5    103.9
evidence --all                               ok                 36.7   1516.0     81.2
coverage rule (achates coverage)             ok                  1.1   1787.4      0.9
licenses of the public fixtures (achates licenses check) ok                  3.2   1787.4      2.3
gradle daemons                               accounting            -        -    168.3
the gate's own shell                         accounting            -        -    222.7
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    161.8  took   0.9  cpu   0.9  factor 1.12
  at    182.7  took   1.3  cpu   0.9  factor 1.12
  at    204.1  took   3.3  cpu   1.0  factor 1.20
  at    227.4  took   2.7  cpu   1.0  factor 1.20
  at    250.2  took   2.0  cpu   1.0  factor 1.21
  at    272.3  took   1.0  cpu   0.9  factor 1.15
  at    293.3  took   1.9  cpu   1.0  factor 1.18
  at    315.3  took   1.9  cpu   1.0  factor 1.21
  at    337.3  took   1.0  cpu   0.9  factor 1.07
  at    358.4  took   1.4  cpu   0.9  factor 1.15
  at    380.3  took   1.4  cpu   0.9  factor 1.10
  at    401.8  took   1.2  cpu   0.9  factor 1.14
total FAILED wall=430.3 budget=600 limit=1800.0 C=1333.7 f=1.00 judged=1328.3 Q=4/1 S=2400.0
make: *** [Makefile:22: gate] Error 1

real	7m10.933s
user	18m47.543s
sys	3m38.082s
```

## build/gate-M7-T8b.log at dbf4f83db: red on review/M5-T1-f1

```
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.6        -        -
install the achates command                  ok                  1.6   1796.9      1.7
achates fixtures lint                        ok                  0.3   1793.6      0.5
achates fixtures build                       ok                  1.1   1793.2      2.1
achates fixtures list                        ok                  0.5   1792.0      0.7
no forbidden keyword in AchatesExec          ok                  0.0   1791.5      0.0
mutation runner self-test                    ok                 33.6   1791.5     52.0
deep verdict judge self-test                 ok                  0.6   1757.8      1.1
make check-promise                           ok                  0.0   1757.2      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.4      0.0
review fixtures: M5-T1-f1                    FAILED (1)         26.2   1413.8     23.7
gradle build                                 ok                321.3   1793.6      4.1
review fixtures: M1-S1                       ok                 12.6   1568.0     13.7     none     13.7         4/0ms
review fixtures: M1-T1d                      ok                 20.5   1588.6     15.9
review fixtures: M1-T2                       ok                  7.6   1402.4     10.4     1.05      9.8         6/3ms
review fixtures: M1-T6                       ok                 28.1   1463.4     19.4     1.15     16.8       32/18ms
review fixtures: M2-T1a                      ok                  0.1   1463.6      0.1
review fixtures: M2-T1d                      ok                 18.9   1607.8     19.5
review fixtures: M2-T1e                      ok                 14.7   1625.4     19.0
review fixtures: M2-T2a                      ok                 10.1   1461.0     11.9     none     11.9        13/7ms
review fixtures: M2-T2b                      ok                 25.5   1472.1     23.5     1.12     20.8       33/21ms
review fixtures: M2-T3b                      ok                 15.6   1641.0     21.2     1.11     18.9         1/0ms
review fixtures: M3-T12                      cancelled             -        -        -
review fixtures: M3-T13a                     ok                 52.3   1641.0     34.3     1.06     32.2       66/36ms
review fixtures: M3-T3b                      ok                 43.7   1446.3     34.9     1.05     32.9       39/21ms
review fixtures: M3-T4a                      ok                 30.2   1533.8     30.7     1.06     28.8        13/7ms
review fixtures: M5-F3b                      ok                 21.2   1540.5     24.5     1.06     23.0         1/0ms
review fixtures: M6-F4                       ok                 34.3   1495.5     20.3     1.12     17.9       96/58ms
review fixtures: M6-F6b                      cancelled             -        -        -
review fixtures: M6-G3                       ok                 39.1   1519.1     29.3     1.06     27.4       77/49ms
review fixtures: M6-G4-r                     ok                 23.6   1550.6     25.8     1.06     24.2         0/0ms
review fixtures: M6-S1-f4                    ok                 47.3   1435.1     15.2     1.05     14.3       39/24ms
review fixtures: M6-T1d                      ok                 22.0   1555.9     24.2     1.06     22.7         0/0ms
review fixtures: M6-T2a                      ok                 32.5   1588.6     26.5     1.07     24.6       78/49ms
review fixtures: M6-T2d-f1                   cancelled             -        -        -
review fixtures: M6-T4b                      ok                 31.2   1526.8     34.5     1.06     32.3       29/14ms
review fixtures: M6-T4c                      ok                 15.1   1565.9     17.1     1.09     15.7         0/0ms
review fixtures: M6-T4e                      ok                 14.4   1555.1     15.6     1.09     14.3         0/0ms
build of generated code                      ok                 29.4   1641.1     44.1
conformance --profile quick                  ok                  2.6   1610.5      4.0
determinism check (extract, lean twice, cmp) ok                 66.0   1479.9     96.0
diff --profile quick, fixtures + generated   ok                 45.4   1611.5     99.7
evidence --all                               ok                 39.6   1503.5     81.0
coverage rule (achates coverage)             ok                  1.1   1791.5      0.9
licenses of the public fixtures (achates licenses check) ok                  3.4   1791.5      2.3
gradle daemons                               accounting            -        -    179.1
the gate's own shell                         accounting            -        -    202.0
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    158.9  took   0.8  cpu   0.9  factor 1.11
  at    179.7  took   1.0  cpu   0.9  factor 1.06
  at    200.8  took   2.8  cpu   0.9  factor 1.09
  at    223.7  took   1.1  cpu   0.9  factor 1.07
  at    244.9  took   0.8  cpu   0.9  factor 1.09
  at    265.8  took   0.8  cpu   0.9  factor 1.06
  at    286.6  took   1.0  cpu   0.9  factor 1.06
  at    307.7  took   1.9  cpu   0.9  factor 1.13
  at    329.7  took   1.9  cpu   0.9  factor 1.12
  at    351.7  took   2.9  cpu   0.9  factor 1.15
  at    374.7  took   2.1  cpu   0.9  factor 1.10
  at    396.8  took   0.9  cpu   0.8  factor 1.05
total FAILED wall=422.2 budget=600 limit=1800.0 C=1283.9 f=1.00 judged=1283.9 Q=4/1 S=2400.0
make: *** [Makefile:22: gate] Error 1
```

## build/gate-M7-T8c.log at 6b4fa0b08: red on review/M6-T5

```
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.7        -        -
install the achates command                  ok                  6.0   1797.1      2.1
achates fixtures lint                        ok                  0.3   1789.6      0.5
achates fixtures build                       ok                  1.8   1789.3      2.1
achates fixtures list                        ok                  0.9   1787.4      0.7
no forbidden keyword in AchatesExec          ok                  0.0   1786.4      0.0
mutation runner self-test                    ok                 32.6   1786.4     51.7
deep verdict judge self-test                 ok                  0.7   1753.7      1.1
make check-promise                           ok                  0.0   1752.9      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.7      0.0
review fixtures: M6-T5                       FAILED (1)          2.4   1043.1      2.4
gradle build                                 ok                614.6   1789.6      4.1
golden IR and Lean of the fixtures           ok                  2.0   1048.2      2.5
JDK/Kotlin model closure (49 roots)          ok                  2.3   1043.9      2.2
make check-roles                             ok                  0.4   1104.1      0.1
review fixtures: C1-codecache-f1             ok                 25.4   1334.8     24.2     1.05     23.0        41/8ms
review fixtures: C1-N1                       ok                 26.3   1438.5     26.2     1.10     23.8        35/8ms
review fixtures: C1-S4-f1                    ok                  8.7   1056.2      8.2     none      8.2        11/2ms
review fixtures: C1-S4                       ok                  8.7   1057.1      7.5     none      7.5        10/1ms
review fixtures: C1-S5-f1                    ok                 22.5   1357.4     19.6     1.08     18.0        24/4ms
review fixtures: M1-S1                       ok                 13.3   1541.5     14.1     1.08     13.0         5/1ms
review fixtures: M1-T1d                      ok                 19.9   1584.1     15.9
review fixtures: M1-T2                       ok                  8.1   1145.6     10.3     1.11      9.3         5/0ms
review fixtures: M1-T6                       ok                 19.8   1165.7     18.8     1.11     16.9        23/8ms
review fixtures: M2-S1                       ok                 15.9   1117.9     18.5
review fixtures: M2-T1a                      ok                 23.7   1174.4     21.7
review fixtures: M2-T1c                      ok                  8.5   1137.3      7.2     none      7.2         3/0ms
review fixtures: M2-T1d                      ok                 19.9   1604.1     20.0
review fixtures: M2-T1e                      ok                 15.0   1621.9     19.2
review fixtures: M2-T2a                      ok                 10.1   1162.3     11.9     none     11.9        13/5ms
review fixtures: M2-T2b                      ok                 21.8   1174.9     23.3     1.04     22.3       28/14ms
review fixtures: M2-T3b                      ok                 15.6   1637.6     21.1     1.05     20.1         3/1ms
review fixtures: M2-T6a                      ok                 17.2   1183.2     17.0     1.04     16.2        15/7ms
review fixtures: M3-D2spike                  ok                 22.6   1332.5     23.5     1.05     22.3        36/7ms
review fixtures: M3-R2                       ok                 12.8   1091.6     11.3     1.11     10.2        10/4ms
review fixtures: M3-S1                       ok                  8.5   1058.8     10.7     none     10.7        12/1ms
review fixtures: M3-T11                      ok                 11.4   1088.0     10.3     1.11      9.2         9/2ms
review fixtures: M3-T12                      ok                 33.9   1152.1     12.6     1.10     11.4        23/2ms
review fixtures: M3-T13a                     ok                 53.3   1637.6     34.1     1.05     32.4       55/19ms
review fixtures: M3-T1c                      ok                  9.5   1077.4     13.8     none     13.8        13/1ms
review fixtures: M3-T3b                      ok                 33.1   1150.6     34.4     1.10     31.1        20/3ms
review fixtures: M3-T4a                      ok                 28.1   1563.3     30.4     1.05     28.8         1/0ms
review fixtures: M3-T6                       ok                 24.1   1337.3     23.3     1.05     22.2        41/8ms
review fixtures: M4-T16c                     ok                  8.4   1064.8      7.6     1.08      7.0        19/5ms
review fixtures: M4-T16d                     ok                 15.6   1190.2     14.2     1.05     13.5        13/4ms
review fixtures: M4-T1e                      ok                  4.8   1048.0      4.4     none      4.4         2/0ms
review fixtures: M4-T3a                      ok                 16.0   1101.4     13.3     none     13.3        21/5ms
review fixtures: M4-T3b                      ok                  3.3   1043.9      3.2     1.05      3.0         1/0ms
review fixtures: M4-T4a                      ok                 18.2   1217.8     18.0     1.03     17.4        21/7ms
review fixtures: M4-T4b                      ok                 27.7   1365.2     23.3     1.08     21.5        22/3ms
review fixtures: M5-deeprow-f1               ok                 11.4   1078.7      9.5     none      9.5        15/1ms
review fixtures: M5-diffmemo                 ok                 15.4   1107.1     12.3     1.10     11.2        30/5ms
review fixtures: M5-F3a                      ok                 15.2   1191.2     13.5     1.05     12.8        13/4ms
review fixtures: M5-F3b-f1                   ok                  3.6   1046.0      3.5     none      3.5         1/0ms
review fixtures: M5-F3b-f2                   ok                 12.4   1101.8     17.7     none     17.7        22/5ms
review fixtures: M5-F3b-f3                   ok                 24.4   1267.6     30.3     1.10     27.4       43/11ms
review fixtures: M5-F3b                      ok                 29.9   1411.9     25.1     1.07     23.3        36/5ms
review fixtures: M5-t0warm                   ok                  3.8   1052.0      1.3     none      1.3         3/0ms
review fixtures: M5-T10b-port                ok                 16.2   1199.5     15.1     1.05     14.3        21/8ms
review fixtures: M5-T1a                      ok                  9.6   1085.1      8.5     1.11      7.6         9/2ms
review fixtures: M5-T1b                      ok                  3.3   1047.3      3.2     none      3.2         1/0ms
review fixtures: M5-T1c                      ok                 16.7   1118.1     13.2     1.10     12.0        18/4ms
review fixtures: M5-T1d-d3                   ok                  9.9   1067.1      9.5     1.08      8.8        24/6ms
review fixtures: M5-T1d                      ok                 13.4   1175.9     11.0     1.04     10.5        16/8ms
review fixtures: M5-T1-f1                    ok                 24.7   1434.2     24.1     1.10     21.9        35/6ms
review fixtures: M5-T2c                      ok                 29.1   1415.6     27.0     1.07     25.1        33/5ms
review fixtures: M5-T2-f1                    ok                 19.0   1236.9     18.4     1.07     17.1        18/3ms
review fixtures: M6-F1b                      ok                 20.9   1276.8     18.0     1.07     16.7       34/11ms
review fixtures: M6-F1                       ok                 11.7   1089.3     12.6     1.11     11.3         9/2ms
review fixtures: M6-F2                       ok                 19.1   1243.1     17.5     1.07     16.3        14/2ms
review fixtures: M6-F4                       ok                 22.7   1380.4     19.7     1.08     18.2        30/4ms
review fixtures: M6-F5                       ok                 27.8   1381.9     23.1     1.08     21.3        36/7ms
review fixtures: M6-F6b                      ok                 42.2   1528.1     27.6     1.12     24.5      157/63ms
review fixtures: M6-F6                       ok                 20.9   1288.1     21.2     1.07     19.7        22/7ms
review fixtures: M6-F7                       ok                 13.2   1117.4     10.9     1.10      9.9        12/2ms
review fixtures: M6-flake7                   ok                 21.4   1289.1     19.5     1.07     18.1        21/7ms
review fixtures: M6-flake8                   ok                 21.4   1128.7     19.0     1.10     17.2        18/3ms
review fixtures: M6-G3                       ok                 34.4   1584.1     29.1     1.05     27.6       84/39ms
review fixtures: M6-G4-r                     ok                 32.8   1448.6     26.4     1.10     24.0       55/17ms
review fixtures: M6-G4                       ok                 18.0   1244.1     16.5     1.07     15.3        13/2ms
review fixtures: M6-G5                       ok                  5.9   1050.1      5.6     none      5.6         3/0ms
review fixtures: M6-P1-f1-p7                 ok                 22.7   1266.9     17.0     1.10     15.4       41/11ms
review fixtures: M6-P1-f1                    ok                 20.7   1297.7     20.2     1.07     18.8        25/6ms
review fixtures: M6-S1-f4                    ok                 34.9   1153.0     15.3     1.10     13.8        24/2ms
review fixtures: M6-T1b                      ok                 17.1   1223.8     15.6     1.03     15.0        24/8ms
review fixtures: M6-T1c                      ok                 21.5   1309.8     20.8     1.07     19.2        27/8ms
review fixtures: M6-T1d                      ok                 28.8   1409.2     24.8     1.07     23.1        35/5ms
review fixtures: M6-T1e                      ok                  8.7   1067.7      8.6     1.08      7.9        21/6ms
review fixtures: M6-T2a                      ok                 22.1   1563.9     25.4     1.05     24.1         2/1ms
review fixtures: M6-T2b                      ok                 15.2   1103.5     11.8     1.10     10.7        25/6ms
review fixtures: M6-T2c                      ok                 18.9   1255.8     16.8     1.10     15.2        25/5ms
review fixtures: M6-T2d-f1                   ok                 42.0   1535.0     40.7     1.08     37.7      127/49ms
review fixtures: M6-T2d                      ok                 46.5   1485.3     29.0     1.10     26.1       59/20ms
review fixtures: M6-T2f                      ok                 19.8   1309.2     19.2     1.07     17.8        26/8ms
review fixtures: M6-T2g                      ok                 11.8   1064.0     10.5     1.08      9.7        25/6ms
review fixtures: M6-T2h                      ok                  2.5   1042.2      2.5     1.05      2.4         1/0ms
review fixtures: M6-T3a                      ok                 15.0   1226.0     14.8     none     14.8        18/4ms
review fixtures: M6-T3b                      ok                 10.4   1075.3      8.2     none      8.2        18/3ms
review fixtures: M6-T4a                      ok                 16.1   1206.5     15.6     none     15.6        16/6ms
review fixtures: M6-T4b-f1                   ok                 19.3   1210.8     17.3     1.03     16.7       23/10ms
review fixtures: M6-T4b                      ok                 26.7   1549.7     33.9     1.08     31.3         7/1ms
review fixtures: M6-T4c                      ok                 15.0   1312.9     13.5     none     13.5        15/4ms
review fixtures: M6-T4e                      ok                 21.0   1386.4     15.9     1.09     14.5        31/5ms
review fixtures: M6-T6-act                   ok                 21.2   1353.9     17.3     1.11     15.5        25/3ms
review fixtures: M6-T6                       ok                 36.9   1485.7     28.3     1.10     25.5       40/11ms
review fixtures: M7-T1b                      ok                  1.6   1041.4      1.5     1.05      1.4         1/0ms
build of generated code                      ok                 29.0   1637.6     44.2
keys: the proof's reading of the reports     ok                 12.2   1076.4     10.8
conformance --profile quick                  ok                  2.5   1606.8      3.9
determinism check (extract, lean twice, cmp) ok                 58.5   1492.9     95.6
diff --profile quick, fixtures + generated   ok                 44.9   1608.4     99.2
evidence --all                               ok                 37.4   1522.8     80.1
coverage rule (achates coverage)             ok                  1.4   1786.4      0.9
licenses of the public fixtures (achates licenses check) ok                  3.6   1786.4      2.3
gradle daemons                               accounting            -        -    523.6
the gate's own shell                         accounting            -        -    225.4
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    162.3  took   0.7  cpu   0.8  factor 1.05
  at    183.1  took   1.2  cpu   0.9  factor 1.09
  at    204.3  took   1.7  cpu   0.9  factor 1.11
  at    226.0  took   1.4  cpu   0.9  factor 1.09
  at    247.5  took   0.8  cpu   0.8  factor 1.05
  at    268.4  took   1.0  cpu   0.9  factor 1.08
  at    289.4  took   1.9  cpu   0.9  factor 1.17
  at    311.3  took   1.6  cpu   0.9  factor 1.12
  at    333.0  took   3.2  cpu   0.9  factor 1.10
  at    356.3  took   1.7  cpu   0.9  factor 1.13
  at    378.0  took   1.0  cpu   0.9  factor 1.10
  at    399.1  took   1.2  cpu   0.9  factor 1.07
  at    420.3  took   1.2  cpu   0.9  factor 1.09
  at    441.6  took   1.3  cpu   0.9  factor 1.08
  at    462.9  took   1.1  cpu   0.9  factor 1.11
  at    484.1  took   1.2  cpu   0.8  factor 1.05
  at    505.4  took   1.2  cpu   0.9  factor 1.07
  at    526.7  took   1.0  cpu   0.9  factor 1.07
  at    547.7  took   1.1  cpu   0.9  factor 1.10
  at    568.9  took   1.1  cpu   0.9  factor 1.07
  at    590.0  took   1.0  cpu   0.8  factor 1.03
  at    611.1  took   1.0  cpu   0.8  factor 1.05
  at    632.2  took   1.0  cpu   0.8  factor 1.04
  at    653.2  took   1.1  cpu   0.9  factor 1.11
  at    674.4  took   1.1  cpu   0.9  factor 1.10
  at    695.5  took   1.4  cpu   0.9  factor 1.10
  at    717.0  took   1.1  cpu   0.9  factor 1.11
  at    738.2  took   1.1  cpu   0.9  factor 1.08
  at    759.3  took   0.7  cpu   0.8  factor 1.05
  at    777.7  took   0.5  cpu   0.8  factor 1.00
total FAILED wall=777.7 budget=600 limit=1800.0 C=2708.1 f=1.00 judged=2708.1 Q=4/1 S=2400.0 (wall over the budget)
make: *** [Makefile:22: gate] Error 1

real	12m58.899s
user	39m41.423s
sys	5m53.066s
```
