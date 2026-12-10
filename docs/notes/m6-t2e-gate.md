# M6-T2e — the lane-T gate (2026-10-21)

Role: builder. Lane: T (nproc 4, `cpuset.cpus.effective` 0,2,4,6, `cpu.max` 400000/100000,
7 GiB). Nothing else was timed beside it in this session.

## What ran

1. `git merge-tree --write-tree HEAD main`: exit 0, no conflict (`main` at `de463bcd1`, 94 commits ahead
   of the merge base `0b85f44a9`).
2. `git merge --no-commit --no-ff main`, then the item 11 command once in the foreground before any
   commit (decision "M4-S3", item 11): `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`,
   exit 0, W169 s, quiet, no M6-flake3 stop. The merge commit `4ab6d935d` passed the hook's `make t0`
   (W19.5/60 s, C/f40.3/240 CPU s, f1.07, Q4/1).
3. Rule 5's reading: `git diff main -- STATUS.md` is this branch's own `M6-T2e` line and its blank
   line, and nothing else. `main` removed no line that the union driver put back, so nothing was
   removed. The commit `fc107cf42` records the reading only. The item 11 command ran again before it:
   exit 0, W158 s, no M6-flake3 stop. The hook's `make t0` passed (W6.8/60 s, C/f8.1, f1.18, Q4/1).
4. One `make gate` on `fc107cf42`, in its own session with the log redirected to a file (the tool's call
   limit is 600 s, so the gate was started detached and waited on by foreground polling; the gate
   itself was not interrupted, restarted or rerun).

## Result

**PASS, exit 0: `total ok`.** `wall=731.2 budget=600 limit=1800.0 C=2378.7 f=1.02 judged=2325.2 Q=4/1
S=2400.0 (wall over the budget)`. The wall is over the 600 s budget; the judged CPU (2,325.2 s) is
inside its share (2,400 s), and the limit (1,800 s) was not near. All 143 check rows ok (120 review
sets, 16 memoized rows), no row failed, no set over its cap, nothing ended by the limit, no rerun.
The gate's `gradle build` row took 381.7 s (the module tests of all modules, including the
conformance runner's new ones); the `lake build AchatesExec AchatesProof conformance` row ok (8.5 s),
so the sealed unsigned models and the proof's `Sealed` scan build with the runner's dispatcher.

`conformance --profile quick`: 125 operations run, 0 failed, value vectors pass (185 rows). It prints
"no case file yet (14)" for the fourteen unsigned operations, as expected: M6-F3's cases merge after
this task, and the per-operation runs against its branch's cases passed earlier (`m6-t2e.md`).

Probe readings during the gate: 26, factor 1.02 to 1.24.

Load beside it (`/proc/loadavg`, the gate's own work included; sampled every 120 s):

```
22:54:53 1.57 2.68 3.46 9/1241 44626
22:57:03 4.29 4.02 3.89 2/1411 65052
22:59:03 10.49 6.04 4.62 16/1728 220992
23:01:03 15.42 9.50 6.06 11/1588 385624
23:03:03 9.63 9.32 6.42 9/1427 432869
23:05:07 10.83 9.82 6.97 11/1545 483849
23:07:07 5.50 8.48 6.85 2/1355 548748
```

(columns: UTC time, 1-, 5- and 15-minute load, running/total tasks, last pid)

## Table

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.6        -        -
install the achates command                  ok                  0.4   1796.4      0.3
achates fixtures lint                        ok                  0.9   1792.2      0.5
achates fixtures build                       ok                  1.9   1791.2      2.0
achates fixtures list                        ok                  0.5   1789.2      0.7
no forbidden keyword in AchatesExec          ok                  0.0   1788.7      0.0
mutation runner self-test                    ok                 47.4   1788.7     52.1
deep verdict judge self-test                 ok                  1.0   1741.2      1.1
make check-promise                           ok                  0.0   1740.1      0.0
lake build AchatesExec AchatesProof conformance ok                  8.5   1797.7     26.8
gradle build                                 ok                381.7   1792.2      3.9
golden IR and Lean of the fixtures           ok                  1.7   1204.7      2.3
JDK/Kotlin model closure (49 roots)          ok                  1.2   1195.8      1.2
make check-roles                             ok                  0.1   1267.1      0.1
review fixtures: C1-codecache-f1             ok                 26.2   1321.7     24.7     1.08     22.9        18/5ms
review fixtures: C1-N1                       ok                 26.7   1344.0     25.3     1.08     23.4        29/8ms
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok                  7.6   1206.7      7.4     none      7.4         5/1ms
review fixtures: C1-S5-f1                    ok                 22.0   1450.5     19.0     1.07     17.7         2/0ms
review fixtures: M0-T3b                      ok                  2.3   1229.3      1.9     none      1.9         0/0ms
review fixtures: M0-T4                       ok                  5.1   1251.8      4.5     none      4.5         6/2ms
review fixtures: M0-T5                       ok                 11.3   1585.4      9.7     1.15      8.4         8/1ms
review fixtures: M0-T6                       ok                 12.5   1598.1     12.3     none     12.3         3/0ms
review fixtures: M1-S1                       ok                 15.7   1573.8     14.1     1.13     12.4         3/0ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                 14.2   1612.5     15.9
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok                 13.9   1496.8      6.9     1.20      5.7        13/2ms
review fixtures: M1-T6                       ok                 18.8   1402.4     19.1     1.08     17.6         8/5ms
review fixtures: M2-S1                       ok                 14.5   1273.4     18.4
review fixtures: M2-T1a                      ok                 20.4   1410.4     20.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                 14.9   1627.6     19.9
review fixtures: M2-T1e                      ok                 14.4   1644.9     19.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok                 22.1   1519.1      9.6     1.19      8.1        22/7ms
review fixtures: M2-T3b                      ok                 18.0   1645.0     21.2     1.03     20.5         8/3ms
review fixtures: M2-T6a                      ok                 13.6   1280.8     15.2     1.24     12.2        13/5ms
review fixtures: M3-D2spike                  ok                 23.2   1349.6     23.7     1.24     19.1        25/7ms
review fixtures: M3-R2                       ok                 13.1   1246.6     10.8     1.13      9.6        15/6ms
review fixtures: M3-S1                       ok                  8.4   1213.2     10.9     none     10.9         4/1ms
review fixtures: M3-T11                      ok                 11.5   1239.0     10.5     1.13      9.2         4/1ms
review fixtures: M3-T12                      ok                 34.6   1399.9     12.5     1.08     11.5        12/7ms
review fixtures: M3-T13a                     ok                 40.3   1626.8     28.7     1.10     26.1         7/3ms
review fixtures: M3-T16b                     ok                 13.1   1317.2     13.2     none     13.2         9/2ms
review fixtures: M3-T18                      ok                  0.1   1141.8      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                 10.6   1136.3     19.7
review fixtures: M3-T1c                      ok                  9.3   1227.2     14.4     none     14.4         6/3ms
review fixtures: M3-T3a                      ok                 12.9   1140.5     12.6
review fixtures: M3-T3b                      ok                 39.9   1389.8     34.9     1.08     32.1        13/8ms
review fixtures: M3-T3c                      ok                 26.9   1195.4     25.7
review fixtures: M3-T4a                      ok                 22.9   1441.5     24.0     1.08     22.0         0/0ms
review fixtures: M3-T6                       ok                 21.5   1326.2     22.0     1.08     20.3        12/1ms
review fixtures: M4-F2                       ok                  5.7   1142.3      5.8
review fixtures: M4-F4                       ok                 11.5   1216.1     10.1
review fixtures: M4                          ok                 11.0   1143.7     10.2
review fixtures: M4-T15a                     ok                  3.7   1145.6      3.6
review fixtures: M4-T15b                     ok                  5.2   1147.5      5.1
review fixtures: M4-T16b                     ok                  4.1   1148.0      4.2
review fixtures: M4-T16c                     ok                  9.5   1216.3      7.9     1.04      7.5         3/1ms
review fixtures: M4-T16d                     ok                 15.9   1283.9     14.5     1.24     11.6        12/4ms
review fixtures: M4-T1a                      ok                  3.4   1151.5      3.3
review fixtures: M4-T1c                      ok                  4.7   1152.4      4.4
review fixtures: M4-T1d                      ok                 12.6   1158.5     12.7
review fixtures: M4-T1e                      ok                  4.5   1202.8      4.4     none      4.4         4/1ms
review fixtures: M4-T2a                      ok                 11.0   1162.6     10.6
review fixtures: M4-T2b                      ok                 36.1   1167.8     33.4
review fixtures: M4-T3a                      ok                 15.4   1304.5     13.9     1.13     12.3         9/3ms
review fixtures: M4-T3b                      ok                  3.4   1199.0      3.3     none      3.3         0/0ms
review fixtures: M4-T4a                      ok                 28.7   1479.2     19.6     1.22     16.0       75/30ms
review fixtures: M4-T4b                      ok                 28.2   1362.1     23.8     1.24     19.2        17/6ms
review fixtures: M4-T6                       ok                  9.4   1168.0      9.9
review fixtures: M4-T8e                      ok                 15.6   1168.3     14.9
review fixtures: M5-deeprow-f1               ok                  9.8   1233.4      9.4     none      9.4         5/3ms
review fixtures: M5-diffmemo                 ok                 14.7   1267.9     12.5     1.12     11.1        13/5ms
review fixtures: M5-F3a                      ok                 15.2   1288.8     13.8     1.24     11.2         8/1ms
review fixtures: M5-F3b-f1                   ok                  3.3   1200.3      3.1     none      3.1         2/1ms
review fixtures: M5-F3b-f2                   ok                 12.6   1253.0     17.8     none     17.8       20/10ms
review fixtures: M5-F3b-f3                   ok                 21.0   1364.0     24.6     1.09     22.4         4/2ms
review fixtures: M5-F3b                      ok                 29.8   1418.6     25.6     1.12     22.7        12/8ms
review fixtures: M5-F4                       ok                 22.5   1195.4     20.9
review fixtures: M5-t0warm                   ok                  3.9   1204.4      1.3     none      1.3         2/0ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok                 13.7   1278.8     13.0     1.24     10.5        13/5ms
review fixtures: M5-T1a                      ok                  8.8   1235.6      8.6     1.13      7.6         3/0ms
review fixtures: M5-T1b                      ok                  3.3   1201.9      3.3     none      3.3         4/1ms
review fixtures: M5-T1c                      ok                 15.2   1294.2     15.4     none     15.4         3/0ms
review fixtures: M5-T1d-d3                   ok                  9.7   1217.8      8.8     1.04      8.4         3/1ms
review fixtures: M5-T1d                      ok                 13.0   1248.9     10.9     1.13      9.6        16/6ms
review fixtures: M5-T1-f1                    ok                 25.8   1428.3     24.7     1.08     22.7         4/3ms
review fixtures: M5-T1-f2                    ok                  9.8   1172.6      8.9
review fixtures: M5-T2a                      ok                 20.8   1188.8     19.3
review fixtures: M5-T2b                      ok                  6.8   1258.8      5.8     1.12      5.2         7/6ms
review fixtures: M5-T2c                      ok                 26.1   1388.5     26.8     1.08     24.6         8/6ms
review fixtures: M5-T2d                      ok                  4.3   1193.4      4.0
review fixtures: M5-T2-f1                    ok                 18.4   1418.6     18.0     1.12     15.9         8/6ms
review fixtures: M5-T7b                      ok                  0.0   1193.6      0.0     1.07      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  1.9   1196.9      2.0     none      2.0         0/0ms
review fixtures: M6-F1                       ok                 13.5   1264.8     13.0     1.12     11.6        15/8ms
review fixtures: M6-F2                       ok                 20.8   1365.2     17.9     1.09     16.3         3/2ms
review fixtures: M6-F4                       ok                 19.3   1383.5     18.9     none     18.9         8/6ms
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok                 30.0   1549.2     29.1     1.13     25.6         6/1ms
review fixtures: M6-G5                       ok                  6.0   1208.0      5.7     none      5.7         1/0ms
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok                  0.6   1194.5      0.6     1.07      0.5         0/0ms
review fixtures: M6-P1-f1-p7                 ok                 20.3   1333.8     16.8     1.08     15.5        16/4ms
review fixtures: M6-P1-f1                    ok                 21.0   1342.8     20.3     1.24     16.3        25/7ms
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-T1a                      ok                 26.4   1194.7     28.1
review fixtures: M6-T1b                      ok                 17.8   1266.8     15.6     1.12     13.9        17/9ms
review fixtures: M6-T1d                      ok                 40.9   1482.7     25.6     1.07     23.8       77/30ms
review fixtures: M6-T1e                      ok                 10.1   1223.4      8.7     1.04      8.3         1/0ms
review fixtures: M6-T2a                      ok                 24.5   1443.2     24.9     1.08     22.9         0/0ms
review fixtures: M6-T2b                      ok                 14.5   1295.4     13.4     none     13.4         3/0ms
review fixtures: M6-T2d                      ok                 18.9   1313.3     18.5     1.13     16.4        14/4ms
review fixtures: M6-T2g                      ok                 12.0   1251.2     10.4     none     10.4        17/7ms
review fixtures: M6-T2h                      ok                  2.6   1198.1      2.6     none      2.6         0/0ms
review fixtures: M6-T3a                      ok                 10.3   1226.8      8.3     none      8.3         6/3ms
review fixtures: M6-T3b                      ok                 10.5   1226.8      8.3     none      8.3         6/3ms
review fixtures: M6-T4a                      ok                 15.5   1558.0     14.8     none     14.8         7/1ms
review fixtures: M6-T4b-f1                   ok                 19.7   1303.8     19.4     1.13     17.1         8/2ms
review fixtures: M6-T4b                      ok                 36.8   1586.3     37.2     1.13     32.7        16/2ms
review fixtures: M6-T5                       ok                  2.6   1198.6      2.6     none      2.6         0/0ms
build of generated code                      ok                 31.6   1645.0     43.3
keys: the proof's reading of the reports     ok                 10.7   1240.2     10.9
conformance --profile quick                  ok                  2.5   1630.3      3.9
determinism check (extract, lean twice, cmp) ok                 62.8   1542.3     93.6
near-miss quick (11 programs, all compilers) ok                  0.8   1141.6      0.9
diff --profile quick, fixtures + generated   ok                132.7   1613.1    218.4
evidence --all                               ok                 37.1   1480.3     70.1
coverage rule (achates coverage)             ok                  1.0   1788.7      0.9
licenses of the public fixtures (achates licenses check) ok                  5.2   1788.7      2.3
review fixtures: M1-T4b                      ok                 14.2   1120.6     15.8     none     15.8         0/0ms
review fixtures: M3-T2                       ok                  4.4   1121.3      4.2     none      4.2         0/0ms
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok                 53.3   1122.7     22.4     none     22.4         0/0ms
gradle daemons                               accounting            -        -      3.7
the gate's own shell                         accounting            -        -    368.6
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
total ok wall=731.2 budget=600 limit=1800.0 C=2378.7 f=1.02 judged=2325.2 Q=4/1 S=2400.0 (wall over the budget)
```
