# M8-T5ac: the gate (lane T, 2026-10-29)

Two `make gate` runs on lane T (nproc 4, `cpuset.cpus.effective` 0,2,4,6, `cpu.max` 400000 100000; the host carried other lanes' work: 1-minute load 1.17 at run 1's start, 11.16 at its end, 5.5 before run 2 and 8.4 during it) on the branch whose change is two sentences in comment lines of `scripts/lake.sh` and one row of `docs/proof-regression.md` (commit `28e00cd1c`; the record of run 1 in `STATUS.md` is the next commit).

## Run 1: a real failure, not the change's (06:07Z to 06:13Z)

`make gate` exit 2 at 357.9 s wall (the step `gradle build` `FAILED (1)` at 347.5 s of 600; judged 1,139.5 CPU s; 3 steps cancelled: the review set M0-T6, the determinism check and `evidence --all`). The log is `build/gate1.log` (594,215 bytes, 6,465 lines, sha256 f17ef22b5f23b068…), not committed. The deciding lines:

```
===== ACHATES STEP STALL DIAGNOSTIC =====
step: gradle build
reason: under 1 CPU second in 120 seconds
...
8 tests completed, 1 failed
Execution failed for task ':frontend:jvmrun:gateTest'.
```

`frontend/jvmrun/build/test-results/gateTest/TEST-achates.jvmrun.ImmutableRoutesTest.xml` of that run: `s11TwoStarts()` time 31.573 s, `AssertionFailedError: probe did not end: two-old ==> expected: <true> but was: <false>` (line 65 of `ImmutableRoutesTest.java`); the other three tests of the class passed (14.1, 11.5 and 14.0 s). This is the flake already recorded under "Failures under triage" in `STATUS.md` (found by M8-T5w's gate, same stall diagnostic, same test, 33.9 s, same `FAILED (1)` at 353 s); run 1 here is one more occurrence, appended to that entry. Nothing in the change is read by that test. Handed to triage as that entry says.

## Run 2: over its budget only (06:14Z to 06:28Z)

The log is `build/gate2.log` (1,942,083 bytes, 20,907 lines, sha256 2ca41da4ed2114d0…), not committed. The table below is its last block.

- **Total:** `total FAILED, over budget wall=835.6 budget=600 limit=1800.0 C=3038.5 f=1.00 judged=3038.5 Q=4/1 S=2400.0 (wall over the budget)`, exit 2.
- **Every step finished and ok:** 179 rows `ok`, 26 of them memoized, none `FAILED`, none `OVER CAP`, none cancelled, none ended by the wall-clock limit (1,800 s; the longest step, `gradle build`, 633.7 s); `44 Test tasks: 42 executed, 2 no-source`; `ImmutableRoutesTest.s11TwoStarts()` passed in 4.55 s.
- **One stall diagnostic**, in `gradle build`, at the same place of the log as run 1's (just after the `deep zastore.case` line; reason "under 1 CPU second in 120 seconds"; the process tree is the gradle wrapper client in `futex_wait_queue`, 50 ticks). The step was not ended by it: it went on and finished `ok` at 633.7 s. Recorded for triage with the flake entry: both runs print it at that place, and run 1's `s11TwoStarts` failure is in the same step (the order of the two in time was not established).
- **Probe:** the factor stayed between 1.00 and 1.48 in run 2 (1.09 to 1.29 in run 1).
- **Judged:** 3,038.5 CPU s against the share of 2,400 (budget 600 x 4 cores); wall 835.6 s against 600. Over its budget only, which CLAUDE.md's rule counts and does not rerun.

## The table (`make gate`, run 2, the last block of the log)

```
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.3      0.0
lake callers (scripts/lake.sh --census)      ok                  0.6   1799.2      0.9
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  0.1   1797.3      0.2
achates fixtures lint                        ok                  0.3   1797.1      0.5
achates fixtures build                       ok                  1.1   1796.7      2.2
achates fixtures list                        ok                  0.5   1795.6      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.0   1795.1      0.0
mutation runner self-test                    ok                 47.8   1795.0     53.1
deep verdict judge self-test                 ok                  1.1   1747.1      1.2
make check-promise                           ok                  0.0   1745.9      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.8      0.1
gradle build                                 ok                633.7   1797.1      3.0
golden IR and Lean of the fixtures           ok                  2.0   1065.7      2.5
JDK/Kotlin model closure (49 roots)          ok                  2.2   1063.6      2.2
make check-roles                             ok                  0.0   1112.1      0.0
proofs                                       ok                  3.2   1610.6      1.7
review fixtures: C1-codecache-f1             ok                 28.6   1357.0     24.5     1.21     20.2       36/29ms
review fixtures: C1-N1                       ok                 29.1   1410.5     26.7     1.20     22.1       21/18ms
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok                  7.9   1069.1      8.3     none      8.3         6/5ms
review fixtures: C1-S4                       ok                  8.0   1077.3      7.5     none      7.5         7/4ms
review fixtures: C1-S5-f1                    ok                 36.9   1547.5     19.9     1.21     16.4       97/74ms
review fixtures: M0-T3b                      ok                  2.4   1077.8      2.1     none      2.1         0/0ms
review fixtures: M0-T4                       ok                  5.3   1104.8      4.9     1.14      4.3         8/5ms
review fixtures: M0-T5                       ok                 17.2   1595.8     10.0     none     10.0        12/7ms
review fixtures: M0-T6                       ok                 30.4   1641.1     14.2     1.19     11.8       65/48ms
review fixtures: M1-S1                       ok                 32.4   1578.5     14.6     1.19     12.3      100/69ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.3   1641.5      0.1
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok                  7.0   1381.2      6.8     1.17      5.8         3/0ms
review fixtures: M1-T6                       ok                 22.3   1163.2     22.7     1.17     19.3       28/21ms
review fixtures: M2-S1                       ok                  1.1   1126.6      1.0
review fixtures: M2-T1a                      ok                  0.1   1163.4      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.3   1642.0      0.1
review fixtures: M2-T1e                      ok                  0.3   1642.4      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok                 10.2   1412.9      9.6     none      9.6         4/3ms
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok                 16.3   1165.7     17.0     1.26     13.4       21/15ms
review fixtures: M3-D2spike                  ok                 29.5   1339.5     25.7     1.16     22.1       56/42ms
review fixtures: M3-R2                       ok                 11.4   1098.0     10.8     none     10.8         8/3ms
review fixtures: M3-S1                       ok                 11.4   1086.5     12.0     1.18     10.1       17/12ms
review fixtures: M3-T11                      ok                  9.0   1075.0      8.2     none      8.2        10/5ms
review fixtures: M3-T12                      ok (memoized)       0.0        -        -
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T16b                     ok                 16.5   1125.3     14.0     1.16     12.1       18/15ms
review fixtures: M3-T18                      ok                  0.2   1044.3      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                  0.2   1044.0      0.1
review fixtures: M3-T1c                      ok                 10.6   1088.4     14.0     1.18     11.8       20/14ms
review fixtures: M3-T3a                      ok                  0.1   1044.1      0.1
review fixtures: M3-T3b                      ok                 33.9   1152.4     34.5     1.16     29.7       38/33ms
review fixtures: M3-T3c                      ok                  1.4   1047.4      1.5
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok                 26.2   1328.2     23.2     1.16     20.0       49/36ms
review fixtures: M4-F2                       ok                  0.3   1046.8      0.3
review fixtures: M4-F4                       ok                  6.1   1044.3      8.5
review fixtures: M4                          ok                  0.1   1044.3      0.1
review fixtures: M4-T15a                     ok                  0.1   1044.6      0.1
review fixtures: M4-T15b                     ok                  0.1   1044.6      0.1
review fixtures: M4-T16b                     ok                  0.1   1044.6      0.1
review fixtures: M4-T16c                     ok                 11.1   1088.2      7.7     1.18      6.5       19/14ms
review fixtures: M4-T16d                     ok                 14.9   1181.2     14.2     none     14.2        14/9ms
review fixtures: M4-T1a                      ok                  0.1   1044.8      0.1
review fixtures: M4-T1c                      ok                  0.1   1044.8      0.1
review fixtures: M4-T1d                      ok                  0.1   1045.1      0.1
review fixtures: M4-T1e                      ok                  4.9   1058.5      4.7     1.16      4.0         2/2ms
review fixtures: M4-T2a                      ok                  0.4   1045.1      0.4
review fixtures: M4-T2b                      ok                  0.1   1045.1      0.1
review fixtures: M4-T3a                      ok                 35.2   1510.5     14.2     1.22     11.6     123/105ms
review fixtures: M4-T3b                      ok                  3.3   1051.7      3.2     none      3.2         2/0ms
review fixtures: M4-T4a                      ok                 20.6   1239.8     21.8     1.25     17.3       17/12ms
review fixtures: M4-T4b                      ok                 26.9   1437.6     26.0     1.20     21.7        15/9ms
review fixtures: M4-T6                       ok                  0.1   1045.3      0.1
review fixtures: M4-T8e                      ok                  0.1   1045.3      0.1
review fixtures: M5-deeprow-f1               ok                 10.3   1108.5      9.4     1.14      8.2        13/8ms
review fixtures: M5-diffmemo                 ok                 16.0   1125.9     12.5     1.16     10.7       19/16ms
review fixtures: M5-F3a                      ok                 14.5   1140.7     13.5     none     13.5       15/16ms
review fixtures: M5-F3b-f1                   ok                  3.8   1053.4      3.6     none      3.6         1/0ms
review fixtures: M5-F3b-f2                   ok                 14.0   1126.2     18.1     1.16     15.6       14/11ms
review fixtures: M5-F3b-f3                   ok                 29.5   1341.4     30.9     1.16     26.6       54/42ms
review fixtures: M5-F3b                      ok                 30.3   1399.4     25.7     1.17     21.9       19/14ms
review fixtures: M5-F4                       ok                  1.3   1048.3      1.3
review fixtures: M5-t0warm                   ok                  3.8   1051.5      1.4     none      1.4         2/0ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok                 15.7   1184.1     15.0     none     15.0       15/10ms
review fixtures: M5-T1a                      ok                  9.0   1098.0      8.6     none      8.6         5/1ms
review fixtures: M5-T1b                      ok                  3.2   1054.9      3.3     none      3.3         1/0ms
review fixtures: M5-T1c                      ok                 16.6   1198.0     15.0     1.15     13.0       14/10ms
review fixtures: M5-T1d-d3                   ok                  9.2   1075.2      9.2     none      9.2        10/5ms
review fixtures: M5-T1d                      ok                 11.0   1099.3     10.9     none     10.9         7/2ms
review fixtures: M5-T1-f1                    ok                 29.2   1368.9     24.6     1.22     20.1       39/28ms
review fixtures: M5-T1-f2                    ok                  0.1   1045.4      0.1
review fixtures: M5-T2a                      ok                 16.4   1045.4     19.5
review fixtures: M5-T2b                      ok                  7.1   1065.7      6.4     1.16      5.5         5/4ms
review fixtures: M5-T2c                      ok                 28.6   1428.2     27.4     1.20     22.8       18/13ms
review fixtures: M5-T2d                      ok                  0.1   1045.6      0.1
review fixtures: M5-T2-f1                    ok                 19.1   1201.1     18.5     1.15     16.0       17/11ms
review fixtures: M5-T7b                      ok                  0.0   1045.6      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  2.2   1060.8      2.2     1.16      1.8         2/1ms
review fixtures: M6-F1b                      ok                 21.0   1241.3     18.2     1.25     14.5       20/15ms
review fixtures: M6-F1                       ok                 11.7   1109.8     12.5     1.14     10.9        13/8ms
review fixtures: M6-F2                       ok                 18.8   1220.0     17.5     1.16     15.1       17/12ms
review fixtures: M6-F4                       ok                 20.8   1282.1     19.7     1.17     16.8       17/11ms
review fixtures: M6-F5                       ok                 22.7   1309.8     21.5     1.10     19.5       28/23ms
review fixtures: M6-F6b                      ok                 56.1   1545.9     27.7     1.21     22.8     163/130ms
review fixtures: M6-F6                       ok                 19.7   1302.0     21.2     1.10     19.2       20/16ms
review fixtures: M6-F7                       ok                 11.3   1099.9     10.9     none     10.9         7/4ms
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok (memoized)       0.0        -        -
review fixtures: M6-flake7                   ok                 21.2   1257.1     19.7     1.22     16.1       15/12ms
review fixtures: M6-flake8                   ok                 22.4   1149.2     19.3     1.17     16.4       27/24ms
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok                 33.3   1461.7     29.1     1.48     19.6       63/51ms
review fixtures: M6-G4-r                     ok                 32.5   1374.0     26.4     1.22     21.6       43/31ms
review fixtures: M6-G4                       ok                 17.7   1215.9     16.4     1.16     14.1       20/13ms
review fixtures: M6-G5                       ok                  6.1   1061.3      5.8     1.16      5.0         3/3ms
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok                  0.4   1045.9      0.5     none      0.5         0/0ms
review fixtures: M6-P1-f1-p7                 ok                 21.3   1261.2     17.3     1.22     14.1       16/12ms
review fixtures: M6-P1-f1                    ok                 20.3   1311.8     20.1     1.10     18.2       28/20ms
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-S1-f2                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f4                    ok                 23.5   1149.9     13.0     1.17     11.1       27/24ms
review fixtures: M6-T1a                      ok                  0.2   1045.9      0.1
review fixtures: M6-T1b                      ok                 16.0   1181.8     15.7     1.26     12.4       16/10ms
review fixtures: M6-T1c                      ok                 21.9   1283.1     20.9     1.17     17.8       19/13ms
review fixtures: M6-T1d                      ok                 37.3   1475.1     24.9     1.28     19.4       84/70ms
review fixtures: M6-T1e                      ok                 11.3   1088.9      8.7     1.18      7.4       20/14ms
review fixtures: M6-T2a                      ok (memoized)       0.0        -        -
review fixtures: M6-T2b                      ok                 16.1   1166.1     12.9     1.26     10.2       22/15ms
review fixtures: M6-T2c                      ok                 17.7   1219.0     16.6     1.16     14.3       17/12ms
review fixtures: M6-T2d-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T2d                      ok                 48.3   1489.5     28.4     1.23     23.1     138/119ms
review fixtures: M6-T2f                      ok                 20.1   1286.9     19.4     1.17     16.6       20/14ms
review fixtures: M6-T2g                      ok                 11.7   1111.9     10.6     1.14      9.3       16/11ms
review fixtures: M6-T2h                      ok                  2.4   1048.7      2.5     none      2.5         0/0ms
review fixtures: M6-T3a                      ok                 16.9   1374.0     14.7     1.22     12.0       29/20ms
review fixtures: M6-T3b                      ok                  8.6   1076.9      8.2     none      8.2         7/4ms
review fixtures: M6-T4a                      ok                 15.6   1168.2     15.1     1.26     11.9       20/13ms
review fixtures: M6-T4b-f1                   ok                 19.6   1261.2     19.8     1.22     16.1        13/9ms
review fixtures: M6-T4b                      ok (memoized)       0.0        -        -
review fixtures: M6-T4c                      ok                 28.4   1402.5     25.9     1.17     22.1       21/15ms
review fixtures: M6-T4e                      ok                 59.6   1607.3     34.1     1.14     29.7      110/75ms
review fixtures: M6-T5                       ok                  3.6   1055.1      3.5     none      3.5         1/0ms
review fixtures: M6-T6-act                   ok                 19.6   1235.7     17.3     1.25     13.8       17/12ms
review fixtures: M6-T6                       ok                 28.0   1441.1     27.8     1.20     23.2        14/9ms
review fixtures: M7-T1b                      ok                  1.5   1047.2      1.5     none      1.5         0/0ms
review fixtures: M7-T8                       ok                 16.8   1201.1     14.9     1.15     12.9       16/10ms
review fixtures: M8-F1                       ok                  0.0   1046.1      0.0     none      0.0         0/0ms
review fixtures: M8-T1b                      ok                  9.3   1266.5      8.1     none      8.1         5/3ms
review fixtures: M8-T5e                      ok                  8.1   1291.4      7.3     none      7.3         7/7ms
review fixtures: M8-T5i                      ok                  3.4   1055.3      3.1     none      3.1         1/0ms
review fixtures: M8-T5j                      ok                  5.5   1061.1      4.7     1.16      4.0         3/3ms
review fixtures: M8-T5l                      ok                  2.3   1049.6      2.1     none      2.1         1/0ms
review fixtures: M8-T5n                      ok (memoized)       0.0        -        -
review fixtures: M8-T5q                      ok                  3.4   1058.5      3.1     1.16      2.6         1/1ms
review fixtures: M8-T5t                      ok                  2.4   1051.3      2.6     none      2.6         2/0ms
review fixtures: M8-T5u                      ok                  7.0   1068.0      6.2     none      6.2         6/5ms
build of generated code                      ok                 58.6   1642.4     45.9
keys: the proof's reading of the reports     ok                 13.3   1118.2     12.1
conformance --profile quick                  ok                  4.9   1642.4      3.9
determinism check (extract, lean twice, cmp) ok                 41.4   1637.3     20.4
near-miss quick (11 programs, all compilers) ok                  0.7   1046.3      0.9
diff --profile quick, fixtures + generated   ok                 69.5   1583.6    103.0
evidence --all                               ok                 52.0   1513.8     82.3
coverage rule (achates coverage)             ok                  1.5   1795.1      0.9
licenses of the public fixtures (achates licenses check) ok                  4.6   1795.1      2.3
review fixtures: M1-T4b                      ok                 14.7   1018.7     16.3     none     16.3         0/0ms
review fixtures: M3-T2                       ok                  4.8   1019.2      4.5     none      4.5         0/0ms
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok                 53.6   1020.1     23.1     none     23.1         0/0ms
gradle daemons                               accounting            -        -      5.3
the gate's own shell                         accounting            -        -   1230.8
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.6  cpu   0.9  factor 1.00
  at    157.5  took   1.9  cpu   1.0  factor 1.19
  at    179.4  took   2.4  cpu   1.0  factor 1.21
  at    201.9  took   1.7  cpu   0.9  factor 1.14
  at    223.6  took   1.6  cpu   1.0  factor 1.19
  at    245.3  took   2.6  cpu   1.0  factor 1.26
  at    268.0  took   2.2  cpu   1.0  factor 1.21
  at    290.2  took   2.2  cpu   1.0  factor 1.22
  at    312.5  took   2.1  cpu   1.0  factor 1.23
  at    334.7  took   2.0  cpu   1.0  factor 1.28
  at    356.7  took   1.6  cpu   1.2  factor 1.48
  at    378.3  took   1.1  cpu   1.0  factor 1.20
  at    399.5  took   1.2  cpu   1.0  factor 1.20
  at    420.8  took   1.4  cpu   0.9  factor 1.17
  at    442.2  took   1.3  cpu   1.0  factor 1.22
  at    463.6  took   1.5  cpu   1.0  factor 1.21
  at    485.1  took   1.3  cpu   0.9  factor 1.16
  at    506.5  took   1.1  cpu   0.9  factor 1.10
  at    527.7  took   1.3  cpu   0.9  factor 1.17
  at    549.0  took   1.1  cpu   1.0  factor 1.22
  at    570.1  took   1.3  cpu   1.0  factor 1.25
  at    591.5  took   1.3  cpu   0.9  factor 1.16
  at    612.9  took   1.2  cpu   0.9  factor 1.15
  at    634.1  took   1.3  cpu   1.0  factor 1.26
  at    655.5  took   1.1  cpu   0.9  factor 1.17
  at    676.6  took   1.2  cpu   0.9  factor 1.16
  at    697.8  took   1.1  cpu   0.9  factor 1.14
  at    719.0  took   1.9  cpu   1.0  factor 1.18
  at    740.9  took   1.1  cpu   0.9  factor 1.16
  at    762.1  took   0.6  cpu   0.9  factor 1.07
  at    835.6  took   0.6  cpu   0.9  factor 1.12
total FAILED, over budget wall=835.6 budget=600 limit=1800.0 C=3038.5 f=1.00 judged=3038.5 Q=4/1 S=2400.0 (wall over the budget)
make: *** [Makefile:22: gate] Error 1
```
