## M6-T2g: lane-T gate before round 3 (2026-10-21)

Builder-trusted on `d045f836df2f1083f6534e43d17abe49a4bbdd41`, after
F4 repair `9b9b99ab1` and request `d2397ff7d`. Lane T: nproc 4,
cpuset 0,2,4,6, Q4/1, 7 GiB; commands sequential and foreground.
Main `56ca80397` already an ancestor; merge-tree exit 0, no file;
`git merge main` already up to date. Rule-5 STATUS reading alone
in the tested commit; root command and T0 hook pass. Lift acceptance
PASS, exit 0, W0.364 s (up to date).

One foreground make gate: PASS, exit 0, total ok. All 142 check rows /
119 review sets ok, 22 memoized; W636.9/600 s, limit1800 s,
C1997.0/f1.00 = 1997.0/2400 CPU s, Q4/1. Wall over 600 s, CPU within
its share. No cap failure, cancellation, limit end or rerun. Goldens
all equal (1,956 IR, 1,956 manifests, 10,108 Lean modules); conformance
125 operations pass; differential 14,340/14,340 methods, 2,829,631
rows, zero mismatches/timeouts/crashes; evidence 12,428/12,428 pass,
87 stops. Native-trace guard tests 2/2 pass, no new known stop.
Load: 1.63 at start, 11.72 at 600 s, 8.51 at exit. Full output,
command records, table and loads: docs/notes/m6-t2g-round3-gate/.
Task Done, request stays status: requested; round 3, the last, next,
then the planned affected deep after approval. No deep here.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.5        -        -
install the achates command                  ok                  0.1   1797.3      0.2
achates fixtures lint                        ok                  0.4   1795.8      0.5
achates fixtures build                       ok                  1.7   1795.4      2.0
achates fixtures list                        ok                  0.7   1793.7      0.7
no forbidden keyword in AchatesExec          ok                  0.0   1792.8      0.0
mutation runner self-test                    ok                 33.0   1792.8     51.3
deep verdict judge self-test                 ok                  0.6   1759.7      1.2
make check-promise                           ok                  0.0   1759.1      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.8      0.0
gradle build                                 ok                304.6   1795.8      3.7
golden IR and Lean of the fixtures           ok                  2.8   1268.1      2.3
JDK/Kotlin model closure (49 roots)          ok                  1.3   1258.6      1.2
make check-roles                             ok                  2.4   1316.2      0.8
review fixtures: C1-codecache-f1             ok                 25.8   1409.2     25.0     1.23     20.1         3/1ms
review fixtures: C1-N1                       ok                 23.8   1530.7     25.9     1.13     22.7         3/1ms
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok                  8.1   1286.2      7.6     none      7.6         4/1ms
review fixtures: C1-S5-f1                    ok                 22.0   1383.3     20.0     1.17     17.0        14/8ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 12.3   1593.0     13.3     1.09     12.2         1/0ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                 11.3   1595.8     15.5
review fixtures: M1-T2                       ok                  9.5   1467.0     10.5     1.08      9.7         3/1ms
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 19.8   1486.4     19.3     1.15     16.7        13/5ms
review fixtures: M2-S1                       ok                 16.4   1361.6     18.2
review fixtures: M2-T1a                      ok                  0.1   1486.7      0.1
review fixtures: M2-T1c                      ok                 12.7   1466.5      6.9     1.08      6.4         3/1ms
review fixtures: M2-T1d                      ok                 15.5   1659.7     20.2
review fixtures: M2-T1e                      ok                 14.9   1677.6     19.0
review fixtures: M2-T2a                      ok                 10.5   1477.6     12.1     none     12.1         6/2ms
review fixtures: M2-T2b                      ok                 21.4   1491.0     23.3     1.15     20.2        15/7ms
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 18.6   1677.6     21.2     1.06     20.0         3/1ms
review fixtures: M2-T6a                      ok                 14.8   1318.9     15.4     1.15     13.4         6/3ms
review fixtures: M3-D2spike                  ok                 28.5   1410.5     26.4     1.23     21.3         3/1ms
review fixtures: M3-R2                       ok                 15.1   1312.2     11.8     none     11.8         7/4ms
review fixtures: M3-S1                       ok                  9.0   1271.2     11.4     none     11.4         4/2ms
review fixtures: M3-T11                      ok                 12.6   1325.0     10.4     1.15      9.0        11/5ms
review fixtures: M3-T12                      ok                 66.7   1476.0     12.6     1.08     11.6        10/5ms
review fixtures: M3-T13a                     ok                 57.5   1643.9     29.8     1.09     27.2       91/49ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.4   1230.1      0.2     1.15      0.1         0/0ms
review fixtures: M3-T1a                      ok                 10.3   1229.7     19.9
review fixtures: M3-T1c                      ok                  9.5   1280.9     14.5     1.15     12.5       18/13ms
review fixtures: M3-T3a                      ok                 11.1   1230.1     12.7
review fixtures: M3-T3b                      ok                 30.1   1469.4     34.9     1.08     32.1         4/2ms
review fixtures: M3-T3c                      ok                 21.2   1586.3     25.0
review fixtures: M3-T4a                      ok                 24.7   1457.1     24.2     1.18     20.4         1/0ms
review fixtures: M3-T6                       ok                 23.6   1378.3     22.6     1.13     19.9        15/9ms
review fixtures: M4-F2                       ok                  0.2   1230.4      0.1
review fixtures: M4-F4                       ok                 10.4   1296.8     10.2
review fixtures: M4                          ok                 11.0   1330.1     10.9
review fixtures: M4-T15a                     ok                  0.1   1230.6      0.1
review fixtures: M4-T15b                     ok                  5.5   1231.7      5.3
review fixtures: M4-T16b                     ok                  0.1   1231.9      0.1
review fixtures: M4-T16c                     ok                 10.2   1277.7      7.9     1.15      6.8       18/13ms
review fixtures: M4-T16d                     ok                 14.3   1330.6     14.4     none     14.4         6/2ms
review fixtures: M4-T1a                      ok                  3.2   1233.6      3.3
review fixtures: M4-T1c                      ok                  4.7   1233.8      4.4
review fixtures: M4-T1d                      ok                  0.1   1234.0      0.1
review fixtures: M4-T1e                      ok                  5.0   1266.4      4.5     none      4.5         0/0ms
review fixtures: M4-T2a                      ok                 11.7   1243.8     10.9
review fixtures: M4-T2b                      ok                  0.1   1244.1      0.1
review fixtures: M4-T3a                      ok                 14.3   1330.8     13.6     none     13.6         6/2ms
review fixtures: M4-T3b                      ok                  3.4   1261.6      3.3     none      3.3         0/0ms
review fixtures: M4-T4a                      ok                 20.1   1381.8     19.9     1.17     16.9        14/8ms
review fixtures: M4-T4b                      ok                 34.5   1558.9     25.4     1.13     22.3       72/43ms
review fixtures: M4-T6                       ok                 10.6   1497.5      9.9
review fixtures: M4-T8e                      ok                  0.1   1244.3      0.1
review fixtures: M5-deeprow-f1               ok                 10.1   1300.4      9.5     1.08      8.8         4/2ms
review fixtures: M5-diffmemo                 ok                 14.6   1344.9     12.5     1.06     11.8         7/3ms
review fixtures: M5-F3a                      ok                 13.3   1338.4     13.3     1.06     12.5         5/2ms
review fixtures: M5-F3b-f1                   ok                  3.3   1262.0      3.1     none      3.1         0/0ms
review fixtures: M5-F3b-f2                   ok                 13.0   1313.7     18.2     none     18.2         5/3ms
review fixtures: M5-F3b-f3                   ok                 20.2   1418.4     24.5     1.23     19.8         1/0ms
review fixtures: M5-F3b                      ok                 28.9   1506.7     23.6     1.10     21.3       16/10ms
review fixtures: M5-F4                       ok                 24.2   1258.0     23.1
review fixtures: M5-t0warm                   ok                  3.9   1292.3      1.4     none      1.4         0/0ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok                 15.7   1316.2     13.6     1.15     11.8        11/6ms
review fixtures: M5-T1a                      ok                  9.8   1287.7      8.7     none      8.7         4/1ms
review fixtures: M5-T1b                      ok                  3.4   1265.1      3.3     none      3.3         0/0ms
review fixtures: M5-T1c                      ok                 16.0   1354.6     13.4     none     13.4       20/13ms
review fixtures: M5-T1d-d3                   ok                  9.0   1290.0      9.4     none      9.4         2/1ms
review fixtures: M5-T1d                      ok                 12.5   1300.4     11.3     1.08     10.5         4/2ms
review fixtures: M5-T1-f1                    ok                 21.6   1580.6     24.5     1.09     22.3         0/0ms
review fixtures: M5-T1-f2                    ok                 10.6   1255.1      8.5
review fixtures: M5-T2a                      ok                 20.9   1255.1     19.4
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok                 33.0   1565.0     27.0     1.17     23.0       71/42ms
review fixtures: M5-T2d                      ok                  0.1   1255.4      0.1
review fixtures: M5-T2-f1                    ok                 16.5   1427.2     17.9     1.14     15.7         0/0ms
review fixtures: M5-T7b                      ok                  0.0   1255.6      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  2.1   1258.2      2.1     none      2.1         0/0ms
review fixtures: M6-F1                       ok                 13.1   1343.9     12.6     1.06     11.9         7/3ms
review fixtures: M6-F2                       ok                 19.5   1398.0     18.0     1.17     15.2         3/1ms
review fixtures: M6-F4                       ok                 13.7   1432.3     17.8     1.14     15.6         0/0ms
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok                 25.7   1584.4     28.4     1.09     25.9         0/0ms
review fixtures: M6-G5                       ok                  6.9   1267.3      5.8     none      5.8         2/1ms
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok                  0.4   1255.8      0.5     none      0.5         0/0ms
review fixtures: M6-P1-f1-p7                 ok                 32.9   1439.0     17.6     1.14     15.4         1/0ms
review fixtures: M6-P1-f1                    ok                 22.1   1498.3     20.6     1.15     17.8        11/6ms
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-T1a                      ok                 26.3   1257.1     28.3
review fixtures: M6-T1b                      ok                 17.0   1361.6     15.5     1.13     13.6       19/13ms
review fixtures: M6-T1d                      ok                 26.5   1524.2     24.9     1.10     22.5         7/4ms
review fixtures: M6-T1e                      ok                 11.2   1277.7      8.9     1.15      7.7       20/14ms
review fixtures: M6-T2a                      ok                 26.2   1453.7     25.3     1.18     21.3         1/0ms
review fixtures: M6-T2b                      ok                 13.3   1344.3     12.2     1.06     11.5         7/3ms
review fixtures: M6-T2d                      ok                 24.0   1406.0     18.7     1.23     15.1         2/1ms
review fixtures: M6-T2g                      ok                 10.2   1288.1      9.7     none      9.7         4/1ms
review fixtures: M6-T2h                      ok                  2.4   1260.3      2.6     none      2.6         0/0ms
review fixtures: M6-T3a                      ok                  9.6   1278.0      8.4     1.15      7.3       18/13ms
review fixtures: M6-T4a                      ok                 17.1   1361.1     16.2     1.13     14.2       19/13ms
review fixtures: M6-T4b-f1                   ok                 20.0   1381.8     18.5     1.17     15.7        14/8ms
review fixtures: M6-T4b                      ok                 33.3   1531.7     35.8     1.10     32.3         8/5ms
review fixtures: M6-T5                       ok                  2.7   1261.1      2.6     none      2.6         0/0ms
build of generated code                      ok                 30.9   1677.6     41.5
keys: the proof's reading of the reports     ok                 11.5   1304.0     11.5
conformance --profile quick                  ok                  2.7   1662.5      3.9
determinism check (extract, lean twice, cmp) ok                 65.8   1658.9     92.8
near-miss quick (11 programs, all compilers) ok                  1.9   1257.7      1.9
diff --profile quick, fixtures + generated   ok                 50.6   1646.6     89.8
evidence --all                               ok                 27.5   1558.4     68.0
coverage rule (achates coverage)             ok                  1.2   1792.9      0.9
licenses of the public fixtures (achates licenses check) ok                  4.0   1792.8      2.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok                 52.4   1215.9     22.4     none     22.4         0/0ms
gradle daemons                               accounting            -        -      2.2
the gate's own shell                         accounting            -        -    278.0
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    122.3  took   0.8  cpu   0.8  factor 1.06
  at    143.1  took   1.0  cpu   0.8  factor 1.05
  at    164.1  took   1.6  cpu   1.0  factor 1.20
  at    185.8  took   3.1  cpu   1.1  factor 1.31
  at    209.0  took   0.8  cpu   0.9  factor 1.09
  at    229.8  took   0.9  cpu   0.9  factor 1.09
  at    250.8  took   1.5  cpu   0.9  factor 1.17
  at    272.4  took   1.1  cpu   0.9  factor 1.13
  at    293.5  took   1.3  cpu   0.9  factor 1.10
  at    314.9  took   1.0  cpu   0.9  factor 1.15
  at    336.0  took   0.9  cpu   0.9  factor 1.08
  at    357.0  took   1.3  cpu   1.0  factor 1.18
  at    378.3  took   1.5  cpu   0.9  factor 1.14
  at    399.8  took   1.4  cpu   1.0  factor 1.23
  at    421.3  took   1.0  cpu   0.9  factor 1.17
  at    442.4  took   1.2  cpu   0.9  factor 1.13
  at    463.6  took   1.1  cpu   0.9  factor 1.06
  at    484.8  took   1.3  cpu   0.9  factor 1.15
  at    506.2  took   0.9  cpu   0.9  factor 1.08
  at    527.2  took   1.2  cpu   0.9  factor 1.15
  at    548.4  took   1.1  cpu   0.9  factor 1.17
  at    569.6  took   1.0  cpu   0.9  factor 1.15
total ok wall=636.9 budget=600 limit=1800.0 C=1997.0 f=1.00 judged=1997.0 Q=4/1 S=2400.0 (wall over the budget)
```
