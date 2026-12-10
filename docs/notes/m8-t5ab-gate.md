# M8-T5ab: the gate (lane T, 2026-10-29)

Two `make gate` runs on lane T (nproc 4, `cpuset.cpus.effective` 0,2,4,6, `cpu.max` 400000 100000; the host carried other lanes' work, 1-minute load 3.1 to 8.5 around the runs) on the branch whose changes are comment lines of `scripts/lake.sh` and one sentence of `docs/proof-regression.md` (`e948416cd`, from `main`'s `adbc50cc4`, `Merge M8-T5aa`; the second run on `a32fe1a80`, which adds one `STATUS.md` line).

## Run 1: a real failure, not the change's (about 03:07Z to 03:12Z)

`make gate` exit 2 at 326.1 s of 600: `review fixtures: M6-T4e FAILED (1)`, then `gradle build` and two review sets cancelled. The deciding lines (`build/gate-run1.out`, 513,862 bytes, sha256 77f6c0ce…, not committed; `make gate` makes it again):

```
review/M6-T4e/Boundary4eJ.java [ecj] review4e.Boundary4eJ#mid(Lreview4e/JS;)I: diff+monitor: the differential: fail, 1 mismatch(es) in 82 row(s); first: row 40 (mismatch) input {"v":"achates-value/0.1","args":[{"review4e.JC":{"y":-4095}}]} jvm {"v":"achates-value/0.1","timeout":true} model {"v":"achates-value/0.1","ok":1,"post":[]}
FAIL evidence Boundary4eJ.java: evidence: 20 method(s) judged, 19 pass, 0 pending, 1 fail, milestone M8, 16 differential result(s) read (wanted 20 judged, 20 pass)
M6-T4e review: 16 ok, 1 failed
```

The JVM side of one row ended by the per-call timeout while the model answered. The set alone on the same tree passes: `bash tests/fixtures/review/M6-T4e/run.sh .` gives `M6-T4e review: 17 ok, 0 failed` (12.6 s, host load 6.5), and the second run's step is `ok` (38.4 s). A load-dependent flake of the class of the M3-T1c entry; recorded under "Failures under triage" in `STATUS.md`, handed to triage. The change adds no work to the set. No limit was raised.

## Run 2: over its budget only (about 03:13Z to 03:28Z)

The log is `build/gate.out` (1,976,163 bytes, 21,111 lines, sha256 539cf5958e81d6da…), not committed. The table below is its last block.

- **Total:** `total FAILED, over budget wall=868.9 budget=600 limit=1800.0 C=3179.4 f=1.06 judged=2999.5 Q=4/1 S=2400.0 (wall over the budget)`, exit 2.
- **Every step finished and ok:** 179 rows `ok`, 22 of them memoized, none `FAILED`, none `OVER CAP`, none cancelled, none ended by the wall-clock limit (1,800 s; the longest step, `gradle build`, 632.8 s). `44 Test tasks: 42 executed, 2 no-source`.
- **No stall diagnostic** in the log.
- **Probe:** the factor stayed between 1.06 and 1.48 in run 2 (1.00 to 1.34 in run 1).
- **Judged:** 2,999.5 CPU s against the share of 2,400 (budget 600 x 4 cores); wall 868.9 s against 600. Over its budget only, which CLAUDE.md's rule counts and does not rerun.

## The table (`make gate`, run 2, the last block of the log)

```
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.3      0.0
lake callers (scripts/lake.sh --census)      ok                  0.6   1799.3      0.9
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  0.1   1797.4      0.2
achates fixtures lint                        ok                  0.3   1797.2      0.5
achates fixtures build                       ok                  1.4   1796.8      2.2
achates fixtures list                        ok                  1.1   1795.3      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.1   1794.1      0.0
mutation runner self-test                    ok                 47.3   1793.9     53.6
deep verdict judge self-test                 ok                  1.3   1746.6      1.3
make check-promise                           ok                  0.0   1745.2      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.8      0.0
gradle build                                 ok                632.8   1797.2      2.9
golden IR and Lean of the fixtures           ok                  2.0   1029.2      2.5
JDK/Kotlin model closure (49 roots)          ok                  2.2   1031.5      2.2
make check-roles                             ok                  0.0   1079.7      0.0
proofs                                       ok                 17.6   1495.8      6.6
review fixtures: C1-codecache-f1             ok                 26.0   1318.7     24.6     1.27     19.3        20/6ms
review fixtures: C1-N1                       ok                 29.7   1340.9     26.6     1.21     21.8       30/12ms
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok                  8.0   1033.4      8.2     1.15      7.1         2/0ms
review fixtures: C1-S4                       ok                  9.1   1040.4      7.6     1.15      6.6         9/2ms
review fixtures: C1-S5-f1                    ok                 23.4   1456.0     19.5     1.36     14.3       51/17ms
review fixtures: M0-T3b                      ok                  2.5   1043.1      2.2     none      2.2         3/2ms
review fixtures: M0-T4                       ok                  4.9   1067.5      4.9     none      4.9         5/0ms
review fixtures: M0-T5                       ok                 25.0   1489.4     10.1     1.25      8.1       58/24ms
review fixtures: M0-T6                       ok                 26.4   1516.0     14.0     1.19     11.6        41/9ms
review fixtures: M1-S1                       ok                 24.2   1464.2     14.6     1.48      9.8       72/23ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.3   1537.0      0.1
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok                  7.5   1358.1      6.7     1.13      5.9        14/4ms
review fixtures: M1-T6                       ok                 22.8   1163.9     23.5     1.17     20.1        26/9ms
review fixtures: M2-S1                       ok                  1.0   1091.0      1.0
review fixtures: M2-T1a                      ok                  0.1   1164.2      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.2   1641.5      0.1
review fixtures: M2-T1e                      ok                  0.3   1642.0      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok                 11.8   1370.0      9.6     none      9.6        13/3ms
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok                 15.4   1120.0     16.8     1.14     14.6        17/7ms
review fixtures: M3-D2spike                  ok                 25.5   1311.0     26.4     1.20     22.0        22/8ms
review fixtures: M3-R2                       ok                 11.7   1053.4     10.8     none     10.8         9/3ms
review fixtures: M3-S1                       ok                  9.7   1043.4     12.0     1.15     10.3        12/4ms
review fixtures: M3-T11                      ok                  8.5   1050.2      8.2     none      8.2         6/2ms
review fixtures: M3-T12                      ok (memoized)       0.0        -        -
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T16b                     ok                 13.8   1092.0     13.9     none     13.9        13/3ms
review fixtures: M3-T18                      ok                  0.2   1008.8      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                  0.1   1008.3      0.1
review fixtures: M3-T1c                      ok                  9.4   1061.6     13.9     1.23     11.3        18/6ms
review fixtures: M3-T3a                      ok                  0.1   1008.3      0.1
review fixtures: M3-T3b                      ok                 33.5   1153.8     34.6     1.21     28.6       47/18ms
review fixtures: M3-T3c                      ok                  1.5   1015.0      1.5
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok                 24.3   1245.9     23.3     1.17     19.9        28/7ms
review fixtures: M4-F2                       ok                  0.3   1008.8      0.3
review fixtures: M4-F4                       ok                  6.2   1008.8      8.5
review fixtures: M4                          ok                  0.1   1009.0      0.1
review fixtures: M4-T15a                     ok                  0.1   1009.1      0.1
review fixtures: M4-T15b                     ok                  0.1   1009.1      0.1
review fixtures: M4-T16b                     ok                  0.1   1009.3      0.1
review fixtures: M4-T16c                     ok                  9.9   1041.6      7.7     1.15      6.7         9/2ms
review fixtures: M4-T16d                     ok                 16.5   1096.4     14.2     none     14.2        18/3ms
review fixtures: M4-T1a                      ok                  0.1   1009.3      0.1
review fixtures: M4-T1c                      ok                  0.1   1009.3      0.1
review fixtures: M4-T1d                      ok                  0.1   1009.6      0.1
review fixtures: M4-T1e                      ok                  4.8   1023.9      4.6     none      4.6         2/1ms
review fixtures: M4-T2a                      ok                  0.4   1011.0      0.4
review fixtures: M4-T2b                      ok                  0.1   1009.6      0.1
review fixtures: M4-T3a                      ok                 14.0   1432.4     13.3     none     13.3        15/7ms
review fixtures: M4-T3b                      ok                  3.5   1016.4      3.2     1.17      2.7         0/0ms
review fixtures: M4-T4a                      ok                 20.5   1194.5     22.2     1.20     18.4        21/6ms
review fixtures: M4-T4b                      ok                 30.7   1346.2     26.2     1.21     21.5       38/16ms
review fixtures: M4-T6                       ok                  0.1   1009.6      0.1
review fixtures: M4-T8e                      ok                  0.1   1009.8      0.1
review fixtures: M5-deeprow-f1               ok                 12.0   1062.5      9.4     1.23      7.7        21/7ms
review fixtures: M5-diffmemo                 ok                 13.1   1074.8     12.3     none     12.3         9/1ms
review fixtures: M5-F3a                      ok                 14.7   1089.7     13.4     1.17     11.3        12/3ms
review fixtures: M5-F3b-f1                   ok                  3.7   1017.3      3.6     none      3.6         0/0ms
review fixtures: M5-F3b-f2                   ok                 13.2   1104.4     17.8     1.10     16.1        24/4ms
review fixtures: M5-F3b-f3                   ok                 25.0   1271.0     30.0     1.12     26.8        28/5ms
review fixtures: M5-F3b                      ok                 28.2   1418.3     25.3     1.16     21.6       31/11ms
review fixtures: M5-F4                       ok                  1.5   1012.8      1.3
review fixtures: M5-t0warm                   ok                  3.6   1022.2      1.4     none      1.4         3/1ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok                 17.6   1105.8     15.1     1.10     13.6        25/4ms
review fixtures: M5-T1a                      ok                 11.3   1063.5      8.6     1.23      7.0        20/7ms
review fixtures: M5-T1b                      ok                  3.3   1018.4      3.3     none      3.3         0/0ms
review fixtures: M5-T1c                      ok                 17.4   1109.6     15.3     1.10     13.8        27/6ms
review fixtures: M5-T1d-d3                   ok                  8.9   1052.1      9.2     none      9.2         5/0ms
review fixtures: M5-T1d                      ok                 11.8   1075.7     10.9     none     10.9         7/0ms
review fixtures: M5-T1-f1                    ok                 26.0   1285.3     24.4     1.20     20.2        23/7ms
review fixtures: M5-T1-f2                    ok                  0.1   1009.9      0.1
review fixtures: M5-T2a                      ok                 16.2   1009.9     19.5
review fixtures: M5-T2b                      ok                  7.0   1031.5      6.4     none      6.4         5/0ms
review fixtures: M5-T2c                      ok                 29.5   1399.7     27.1     1.16     23.2       30/13ms
review fixtures: M5-T2d                      ok                  0.1   1010.1      0.1
review fixtures: M5-T2-f1                    ok                 18.8   1171.8     18.4     1.17     15.7        20/5ms
review fixtures: M5-T7b                      ok                  0.0   1010.1      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  2.0   1024.3      2.1     none      2.1         0/0ms
review fixtures: M6-F1b                      ok                 20.6   1187.3     18.5     1.20     15.3        24/6ms
review fixtures: M6-F1                       ok                 12.0   1078.0     12.5     1.17     10.6         5/1ms
review fixtures: M6-F2                       ok                 19.7   1173.7     17.9     1.17     15.2        19/4ms
review fixtures: M6-F4                       ok                 21.4   1208.9     19.8     1.16     17.0        19/7ms
review fixtures: M6-F5                       ok                 23.9   1287.0     21.6     1.20     17.9        23/9ms
review fixtures: M6-F6b                      ok                 32.2   1373.1     27.1     1.13     23.9       43/14ms
review fixtures: M6-F6                       ok                 22.0   1252.3     21.2     1.12     18.9        26/5ms
review fixtures: M6-F7                       ok                 11.8   1079.4     10.9     1.17      9.2         6/1ms
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok (memoized)       0.0        -        -
review fixtures: M6-flake7                   ok                 20.4   1215.0     19.4     1.16     16.7        16/7ms
review fixtures: M6-flake8                   ok                 22.1   1147.3     19.2     1.21     15.8       37/14ms
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok                 31.5   1439.8     29.2     1.19     24.3       38/15ms
review fixtures: M6-G4-r                     ok                 27.9   1427.7     26.4     1.19     22.0       30/11ms
review fixtures: M6-G4                       ok                 18.1   1140.9     16.6     1.21     13.7       28/11ms
review fixtures: M6-G5                       ok                  5.7   1027.1      5.8     none      5.8         4/0ms
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok                  0.5   1010.1      0.5     none      0.5         0/0ms
review fixtures: M6-P1-f1-p7                 ok                 20.9   1221.4     17.2     1.16     14.8        22/9ms
review fixtures: M6-P1-f1                    ok                 23.1   1259.1     20.3     1.12     18.1        24/6ms
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-S1-f2                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f4                    ok                 22.8   1152.9     13.0     1.21     10.7        25/9ms
review fixtures: M6-T1a                      ok                  0.1   1010.4      0.1
review fixtures: M6-T1b                      ok                 16.7   1122.7     15.5     1.14     13.5        20/7ms
review fixtures: M6-T1c                      ok                 21.4   1292.5     20.8     1.20     17.3        16/9ms
review fixtures: M6-T1d                      ok                 31.6   1378.0     24.9     1.13     22.0       37/12ms
review fixtures: M6-T1e                      ok                 10.0   1041.7      8.8     1.15      7.6         9/2ms
review fixtures: M6-T2a                      ok                 52.3   1636.7     27.1     1.18     22.9       91/42ms
review fixtures: M6-T2b                      ok                 15.1   1124.9     12.8     1.14     11.1        19/7ms
review fixtures: M6-T2c                      ok                 18.3   1200.3     16.8     1.20     13.9        13/2ms
review fixtures: M6-T2d-f1                   ok                 50.1   1478.1     42.1     1.36     30.8      111/37ms
review fixtures: M6-T2d                      ok                 31.3   1350.3     27.9     1.21     22.9       39/15ms
review fixtures: M6-T2f                      ok                 21.0   1230.1     19.5     1.17     16.6        21/6ms
review fixtures: M6-T2g                      ok                 12.3   1065.8     10.6     1.23      8.6        22/6ms
review fixtures: M6-T2h                      ok                  2.6   1013.2      2.6     1.17      2.2         0/0ms
review fixtures: M6-T3a                      ok                 16.7   1389.9     14.8     1.20     12.3        11/4ms
review fixtures: M6-T3b                      ok                  8.5   1052.2      8.3     none      8.3         5/0ms
review fixtures: M6-T4a                      ok                 15.7   1112.3     14.8     1.10     13.3        21/5ms
review fixtures: M6-T4b-f1                   ok                 20.7   1235.8     19.9     1.17     17.0        26/6ms
review fixtures: M6-T4b                      ok                 75.5   1584.3     41.6     1.17     35.3      164/63ms
review fixtures: M6-T4c                      ok                 28.1   1315.3     26.5     1.20     22.1        25/7ms
review fixtures: M6-T4e                      ok                 38.4   1641.1     17.4     1.18     14.7       90/42ms
review fixtures: M6-T5                       ok                  3.8   1018.8      3.6     none      3.6         1/0ms
review fixtures: M6-T6-act                   ok                 19.0   1166.4     17.4     1.17     14.8        15/4ms
review fixtures: M6-T6                       ok                 30.0   1408.1     27.7     1.16     23.7        23/8ms
review fixtures: M7-T1b                      ok                  1.5   1011.9      1.5     none      1.5         0/0ms
review fixtures: M7-T8                       ok                 17.4   1129.9     14.9     1.14     12.9       33/12ms
review fixtures: M8-F1                       ok                  0.0   1010.4      0.0     none      0.0         0/0ms
review fixtures: M8-T1b                      ok                  9.7   1181.7      7.9     none      7.9        10/3ms
review fixtures: M8-T5e                      ok                 10.3   1262.8      7.7     none      7.7         6/2ms
review fixtures: M8-T5i                      ok                  3.7   1020.3      3.5     none      3.5         2/1ms
review fixtures: M8-T5j                      ok                  4.9   1025.4      4.6     none      4.6         4/0ms
review fixtures: M8-T5l                      ok                  2.6   1013.5      2.2     1.17      1.9         0/0ms
review fixtures: M8-T5n                      ok                 65.5   1602.6     32.0     1.17     27.1      122/44ms
review fixtures: M8-T5q                      ok                  3.7   1021.1      3.4     none      3.4         3/1ms
review fixtures: M8-T5t                      ok                  2.6   1014.7      2.6     1.17      2.2         0/0ms
review fixtures: M8-T5u                      ok                  7.0   1031.1      6.4     none      6.4         5/0ms
build of generated code                      ok                 55.1   1642.0     45.2
keys: the proof's reading of the reports     ok                 12.3   1088.0     12.2
conformance --profile quick                  ok                  5.0   1642.0      3.9
determinism check (extract, lean twice, cmp) ok                 40.5   1536.5     21.1
near-miss quick (11 programs, all compilers) ok                  0.6   1010.6      0.9
diff --profile quick, fixtures + generated   ok                 70.7   1586.8    103.1
evidence --all                               ok                 52.5   1508.6     83.0
coverage rule (achates coverage)             ok                  1.8   1794.1      0.9
licenses of the public fixtures (achates licenses check) ok                  5.0   1794.1      2.3
review fixtures: M1-T4b                      ok                 14.9    985.4     16.5     none     16.5         2/0ms
review fixtures: M3-T2                       ok                  4.7    985.9      4.5     none      4.5         1/0ms
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok                 53.7    986.9     23.2     none     23.2         2/0ms
gradle daemons                               accounting            -        -      5.9
the gate's own shell                         accounting            -        -   1238.4
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.6  cpu   0.9  factor 1.06
  at    157.9  took   1.7  cpu   1.0  factor 1.18
  at    179.8  took   2.2  cpu   1.0  factor 1.23
  at    202.1  took   1.7  cpu   1.0  factor 1.18
  at    223.8  took   2.3  cpu   0.9  factor 1.17
  at    246.2  took   4.6  cpu   1.0  factor 1.21
  at    270.8  took   2.3  cpu   1.1  factor 1.32
  at    293.2  took   1.8  cpu   1.0  factor 1.19
  at    315.0  took   2.5  cpu   1.0  factor 1.25
  at    337.6  took   3.1  cpu   1.2  factor 1.48
  at    360.8  took   1.6  cpu   1.1  factor 1.36
  at    382.4  took   1.1  cpu   1.0  factor 1.19
  at    403.6  took   1.1  cpu   0.9  factor 1.16
  at    424.8  took   1.3  cpu   1.0  factor 1.20
  at    446.1  took   1.1  cpu   0.9  factor 1.13
  at    467.2  took   1.4  cpu   1.0  factor 1.21
  at    488.7  took   1.2  cpu   1.0  factor 1.27
  at    510.0  took   1.0  cpu   1.0  factor 1.20
  at    531.1  took   1.5  cpu   1.0  factor 1.20
  at    552.6  took   1.0  cpu   0.9  factor 1.12
  at    573.7  took   1.3  cpu   0.9  factor 1.17
  at    595.0  took   1.2  cpu   0.9  factor 1.16
  at    616.2  took   1.4  cpu   1.0  factor 1.20
  at    637.7  took   1.1  cpu   0.9  factor 1.17
  at    658.9  took   1.1  cpu   1.0  factor 1.21
  at    680.1  took   1.2  cpu   0.9  factor 1.14
  at    701.3  took   1.1  cpu   0.9  factor 1.10
  at    722.5  took   1.3  cpu   0.9  factor 1.17
  at    743.8  took   1.6  cpu   1.0  factor 1.23
  at    765.4  took   1.0  cpu   0.9  factor 1.15
  at    786.5  took   1.1  cpu   0.9  factor 1.17
  at    807.6  took   0.6  cpu   0.8  factor 1.06
  at    868.9  took   0.6  cpu   0.9  factor 1.10
total FAILED, over budget wall=868.9 budget=600 limit=1800.0 C=3179.4 f=1.06 judged=2999.5 Q=4/1 S=2400.0 (wall over the budget)
make: *** [Makefile:22: gate] Error 1
```
