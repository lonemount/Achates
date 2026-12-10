## M6-T1c — lane-T checks before round 1 (2026-10-21)

Appendable run record for triage: builder-trusted's allowlist excludes
`docs/runs/**`. Tested `db47a29e8bd5b53596fd47f9b9d906133d67714f`, with
main `56ca80397` merged at `878e2dfda` and rule-5 audit `db47a29e8`.
R12 and one gate ran sequentially, alone in the foreground, nproc 4,
cpuset 0,2,4,6, cpu.max 400000 100000, memory.max 7516192768.

R12 `scripts/gate.sh --prove-keys`: PASS, exit 0, W395.458 s,
19:26:09–19:32:44 UTC, all nine plants, baseline 80 methods / 125
operations / 4 packages; every retained result equals fresh.

`make gate`: PASS, exit 0, total ok, command W709.958 s,
19:32:51–19:44:41 UTC; all 141 check rows / 118 review sets ok,
22 rows memoized. Tier W709.4/1800 s, raw C2196.4 CPU s, f1.03,
judged2120.1/S2400 CPU s, Q4/1: wall over 600 s, CPU within share.
No cap failure, cancellation, wall-limit end or rerun. Differential
14,348 methods / 2,829,706 rows, zero mismatches/timeouts/crashes;
125 conformance operations pass. Evidence 12,428/12,428 pass, 1,956
saved results equal, zero stale/different/missing. Near-miss seed 1,
count 11, all compilers: 33 exact-code rejections, 1,143 accepted
controls/support methods, zero failures.

Gate load start/end 4.27 4.65 4.64 / 4.17 7.38 6.54; mid-run host/worker
observations in `docs/notes/m6-t1c-data/lane-t5-gate-observations.tsv`.
Full outputs/timing JSON and table are under the same data directory;
logs are byte-preserving gzip. Round 1 next, F2 non-blocking and open;
affected deep remains after approval. No activation/waiting line change.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.5        -        -
install the achates command                  ok                  0.6   1796.5      0.3
achates fixtures lint                        ok                  1.1   1791.8      0.6
achates fixtures build                       ok                  1.7   1790.7      2.1
achates fixtures list                        ok                  0.5   1788.9      0.6
no forbidden keyword in AchatesExec          ok                  0.0   1788.4      0.0
mutation runner self-test                    ok                 31.5   1788.4     50.7
deep verdict judge self-test                 ok                  0.7   1756.9      1.1
make check-promise                           ok                  0.0   1756.1      0.0
lake build AchatesExec AchatesProof conformance ok                  8.5   1797.5     27.8
gradle build                                 ok                312.0   1791.8      3.7
golden IR and Lean of the fixtures           ok                  2.3   1245.9      2.4
JDK/Kotlin model closure (49 roots)          ok                  1.4   1237.0      1.2
make check-roles                             ok                  2.2   1300.2      0.9
review fixtures: C1-codecache-f1             ok                 33.3   1539.3     24.8     1.13     21.8       76/42ms
review fixtures: C1-N1                       ok                 26.6   1402.0     25.7     1.04     24.5       24/11ms
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok                 10.3   1252.2      7.7     1.10      6.9        11/4ms
review fixtures: C1-S5-f1                    ok                 19.8   1354.3     19.3     1.16     16.6        12/4ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 18.7   1618.9     13.3     1.09     12.2       38/20ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                 17.7   1636.8     15.6
review fixtures: M1-T2                       ok                  7.3   1453.3      9.8     none      9.8         4/0ms
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 23.5   1466.5     18.5     1.09     16.9        16/8ms
review fixtures: M2-S1                       ok                 15.7   1376.8     18.0
review fixtures: M2-T1a                      ok                 20.8   1476.9     20.0
review fixtures: M2-T1c                      ok                 13.8   1445.9      6.6     1.03      6.4         1/0ms
review fixtures: M2-T1d                      ok                 16.0   1652.9     19.8
review fixtures: M2-T1e                      ok                 14.3   1670.1     18.8
review fixtures: M2-T2a                      ok                 10.1   1464.9     11.5     1.09     10.5        10/5ms
review fixtures: M2-T2b                      ok                 20.2   1479.8     22.6     1.07     21.0       25/12ms
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 17.9   1670.1     21.1     1.04     20.2        13/6ms
review fixtures: M2-T6a                      ok                 17.0   1311.4     15.0     1.12     13.4       21/10ms
review fixtures: M3-D2spike                  ok                 24.4   1381.3     24.8     1.09     22.7       22/11ms
review fixtures: M3-R2                       ok                 12.9   1284.3     11.6     none     11.6         6/2ms
review fixtures: M3-S1                       ok                 10.7   1256.8     11.8     none     11.8        11/5ms
review fixtures: M3-T11                      ok                 12.4   1279.7     10.7     none     10.7         1/0ms
review fixtures: M3-T12                      ok                 64.4   1459.3     12.1     1.03     11.7        13/4ms
review fixtures: M3-T13a                     ok                 48.6   1652.1     28.1     1.07     26.0      127/71ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2   1178.9      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                 28.5   1308.3     39.4
review fixtures: M3-T1c                      ok                 10.6   1254.7     14.6     none     14.6        13/6ms
review fixtures: M3-T3a                      ok                 14.5   1289.3     13.0
review fixtures: M3-T3b                      ok                 29.2   1455.8     33.1     1.03     32.0         5/1ms
review fixtures: M3-T3c                      ok                 38.8   1505.4     38.9
review fixtures: M3-T4a                      ok                 35.6   1542.4     24.5     1.07     22.8       75/41ms
review fixtures: M3-T6                       ok                 32.3   1424.7     22.7     1.04     21.7        13/8ms
review fixtures: M4-F2                       ok                  5.8   1179.2      5.7
review fixtures: M4-F4                       ok                 13.3   1294.2     10.0
review fixtures: M4                          ok                 13.8   1182.7     14.3
review fixtures: M4-T15a                     ok                  4.0   1183.4      3.6
review fixtures: M4-T15b                     ok                  5.2   1184.2      5.0
review fixtures: M4-T16b                     ok                  4.3   1187.2      4.1
review fixtures: M4-T16c                     ok                 10.3   1258.3      7.9     none      7.9         9/4ms
review fixtures: M4-T16d                     ok                 15.3   1356.7     14.1     1.16     12.1        12/4ms
review fixtures: M4-T1a                      ok                  3.3   1187.8      3.2
review fixtures: M4-T1c                      ok                  4.4   1188.0      4.2
review fixtures: M4-T1d                      ok                 13.1   1201.3     12.4
review fixtures: M4-T1e                      ok                  5.1   1244.0      4.6     1.10      4.2         1/0ms
review fixtures: M4-T2a                      ok                 22.5   1209.8     19.7
review fixtures: M4-T2b                      ok                 65.2   1210.5     64.3
review fixtures: M4-T3a                      ok                 15.7   1357.6     13.4     1.16     11.5        12/4ms
review fixtures: M4-T3b                      ok                  3.4   1240.6      3.2     none      3.2         0/0ms
review fixtures: M4-T4a                      ok                 17.6   1361.0     20.0     1.16     17.2        13/4ms
review fixtures: M4-T4b                      ok                 27.1   1426.4     24.3     1.09     22.1         3/0ms
review fixtures: M4-T6                       ok                 11.1   1212.6     10.2
review fixtures: M4-T8e                      ok                 18.8   1228.7     15.0
review fixtures: M5-deeprow-f1               ok                 10.1   1267.2      9.4     1.12      8.3         1/0ms
review fixtures: M5-diffmemo                 ok                 17.0   1317.4     12.4     1.12     11.0       26/14ms
review fixtures: M5-F3a                      ok                 16.8   1306.2     13.2     none     13.2        15/5ms
review fixtures: M5-F3b-f1                   ok                  3.0   1241.7      3.0     none      3.0         0/0ms
review fixtures: M5-F3b-f2                   ok                 13.0   1321.5     17.7     none     17.7       18/12ms
review fixtures: M5-F3b-f3                   ok                 20.1   1326.4     22.7     1.12     20.1       21/13ms
review fixtures: M5-F3b                      ok                 29.8   1431.9     21.9     1.09     20.0         3/0ms
review fixtures: M5-F4                       ok                 25.3   1236.0     23.4
review fixtures: M5-t0warm                   ok                  3.7   1239.8      1.4     none      1.4         0/0ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok                 16.6   1334.2     14.8     1.07     13.7        10/8ms
review fixtures: M5-T1a                      ok                  9.9   1268.4      8.7     1.12      7.7         1/0ms
review fixtures: M5-T1b                      ok                  3.3   1243.3      3.2     1.10      2.9         1/0ms
review fixtures: M5-T1c                      ok                 14.5   1341.2     14.0     1.07     13.0         8/6ms
review fixtures: M5-T1d-d3                   ok                  9.7   1271.1      9.6     1.12      8.5         0/0ms
review fixtures: M5-T1d                      ok                 12.3   1280.8     11.2     none     11.2         1/0ms
review fixtures: M5-T1-f1                    ok                 27.2   1600.3     25.0     1.08     23.1         9/2ms
review fixtures: M5-T1-f2                    ok                 18.0   1442.9      8.8
review fixtures: M5-T2a                      ok                 21.2   1234.0     19.4
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok                 21.6   1555.3     26.0     1.07     24.2         1/0ms
review fixtures: M5-T2d                      ok                  5.4   1234.4      4.2
review fixtures: M5-T2-f1                    ok                 17.6   1399.1     17.5     1.04     16.7       20/10ms
review fixtures: M5-T7b                      ok                  0.0   1234.7      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  1.9   1236.0      2.0     none      2.0         0/0ms
review fixtures: M6-F1                       ok                 13.4   1297.9     12.3     1.27      9.7        15/7ms
review fixtures: M6-F2                       ok                 19.8   1374.1     17.2     1.09     15.8       20/10ms
review fixtures: M6-F4                       ok                 20.1   1341.8     18.4     1.07     17.1         9/6ms
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok                 29.5   1506.7     28.6     1.03     27.6        22/9ms
review fixtures: M6-G5                       ok                  6.9   1247.8      5.6     1.10      5.1         5/2ms
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok                  0.6   1235.5      0.5     none      0.5         0/0ms
review fixtures: M6-P1-f1-p7                 ok                 21.4   1486.5     16.6     1.07     15.4        20/9ms
review fixtures: M6-P1-f1                    ok                 19.2   1505.8     19.9     1.03     19.2        13/4ms
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-T1a                      ok                 47.8   1235.8     52.4
review fixtures: M6-T1b                      ok                 17.5   1375.2     15.2     1.09     13.9       18/10ms
review fixtures: M6-T1d                      ok                 26.6   1603.4     24.6     1.08     22.8         9/3ms
review fixtures: M6-T1e                      ok                  9.1   1261.4      8.8     none      8.8         4/3ms
review fixtures: M6-T2a                      ok                 30.4   1572.9     26.5     1.23     21.5        17/4ms
review fixtures: M6-T2b                      ok                 16.4   1328.1     12.5     none     12.5        13/7ms
review fixtures: M6-T2d                      ok                 17.8   1394.8     17.8     1.04     17.0        19/9ms
review fixtures: M6-T2h                      ok                  2.4   1238.5      2.5     none      2.5         0/0ms
review fixtures: M6-T3a                      ok                  8.2   1263.0      8.3     none      8.3         1/0ms
review fixtures: M6-T4a                      ok                 14.9   1343.2     15.2     1.07     14.1         9/6ms
review fixtures: M6-T4b-f1                   ok                 17.9   1392.2     18.3     1.04     17.5        15/4ms
review fixtures: M6-T4b                      ok                 36.9   1576.5     36.0     1.07     33.5        21/6ms
review fixtures: M6-T5                       ok                  2.6   1238.7      2.4     none      2.4         0/0ms
build of generated code                      ok                 33.6   1670.1     49.1
keys: the proof's reading of the reports     ok                 11.5   1274.6     12.0
conformance --profile quick                  ok                  2.5   1655.6      3.8
determinism check (extract, lean twice, cmp) ok                 44.4   1599.9     84.6
near-miss quick (11 programs, all compilers) ok                  6.5   1178.5      6.6
diff --profile quick, fixtures + generated   ok                 35.9   1636.4     88.7
evidence --all                               ok                 28.1   1533.6     65.7
coverage rule (achates coverage)             ok                  0.9   1788.4      0.9
licenses of the public fixtures (achates licenses check) ok                  3.1   1788.4      2.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok                 51.5   1142.8     21.5     none     21.5         0/0ms
gradle daemons                               accounting            -        -      2.0
the gate's own shell                         accounting            -        -    280.2
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.6  cpu   0.9  factor 1.11
  at    129.8  took   0.8  cpu   0.8  factor 1.04
  at    150.7  took   1.1  cpu   0.9  factor 1.07
  at    171.9  took   1.6  cpu   0.9  factor 1.09
  at    193.5  took   1.3  cpu   0.9  factor 1.09
  at    214.9  took   0.9  cpu   0.9  factor 1.08
  at    235.8  took   1.8  cpu   1.0  factor 1.23
  at    257.7  took   0.9  cpu   0.9  factor 1.07
  at    278.6  took   1.6  cpu   0.9  factor 1.13
  at    300.2  took   0.7  cpu   0.8  factor 1.03
  at    321.0  took   0.9  cpu   0.9  factor 1.07
  at    342.0  took   1.2  cpu   0.9  factor 1.09
  at    363.2  took   2.5  cpu   0.8  factor 1.03
  at    385.8  took   0.9  cpu   0.9  factor 1.09
  at    406.8  took   1.0  cpu   0.8  factor 1.04
  at    427.9  took   1.1  cpu   0.9  factor 1.09
  at    449.0  took   1.3  cpu   0.9  factor 1.16
  at    470.4  took   1.1  cpu   0.9  factor 1.07
  at    491.6  took   1.6  cpu   0.9  factor 1.12
  at    513.3  took   1.6  cpu   1.0  factor 1.27
  at    534.9  took   1.0  cpu   0.9  factor 1.12
  at    556.0  took   1.0  cpu   0.9  factor 1.10
  at    577.0  took   1.1  cpu   0.9  factor 1.14
  at    598.1  took   1.1  cpu   0.9  factor 1.16
  at    619.3  took   1.1  cpu   0.9  factor 1.09
  at    640.4  took   0.6  cpu   0.9  factor 1.06
total ok wall=709.4 budget=600 limit=1800.0 C=2196.4 f=1.03 judged=2120.1 Q=4/1 S=2400.0 (wall over the budget)
```
