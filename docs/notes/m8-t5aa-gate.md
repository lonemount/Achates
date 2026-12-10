# M8-T5aa: the gate (lane T, 2026-10-28)

One `make gate` on lane T (nproc 4, `cpuset.cpus.effective` 0,2,4,6, `cpu.max` 400000 100000; nothing timed beside it) on `bba8ff07b` (`M8: census: M8-T5aa: the texts name the two starts of lean that are no call of the script, and where the census's words end`, from `main`'s `65d2403ab`, `Merge M8-T5z`; a clean tree), 23:35:48Z to 23:52:48Z. The tool's 10-minute cap on a foreground call moved the command to the background at 600 s; it ran to its own end.

The log is `build/gate.out` (2307966 bytes, 24022 lines, sha256 6dacdca5ec969ac5…), not committed; `make gate` makes it again. The table below is its last block (21995 bytes).

- **Total:** `total FAILED, over budget wall=1018.1 budget=600 limit=1800.0 C=3769.9 f=1.08 judged=3464.9 Q=4/1 S=2400.0 (wall over the budget)`, exit 2.
- **Every step finished and ok:** 174 rows `ok`, 11 of them memoized, none `FAILED`, none `OVER CAP`, none ended by the wall-clock limit (1,800 s; the longest step, `gradle build`, 663.2 s). `gradle build ok 663.2 1797.2 2.9`: `44 Test tasks: 42 executed, 2 no-source`. `lake preflight` and `lake callers (scripts/lake.sh --census)` ok (the ok line: `lake: census ok (no lake or lean command in the code trees outside scripts/lake.sh; 69 files of the record trees check first)`, the same as on `main`). The `FAILED` lines earlier in the log are the self-tests' plants (`capunbound`, the supervisor's stand-ins), each expected and each reported `ok` by its self-test.
- **No stall diagnostic** in the log.
- **Probe:** the factor stayed between 1.08 and 1.34.
- **Judged:** 3,464.9 CPU s against the share of 2,400 (budget 600 x 4 cores); wall 1,018.1 s against 600. Over its budget only, which CLAUDE.md's rule counts and does not rerun. The change is comment lines of two scripts and two sentences of a doc, so it adds no work to any step. The host's 1-minute load was 8.2 at the start and 2.9 at the end.

## The table (`make gate`, the last block of the log)

```
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.3      0.0
lake callers (scripts/lake.sh --census)      ok                  0.6   1799.3      0.8
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  0.1   1797.4      0.2
achates fixtures lint                        ok                  0.3   1797.2      0.5
achates fixtures build                       ok                  1.6   1796.8      2.0
achates fixtures list                        ok                  1.0   1795.1      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.1   1794.0      0.0
mutation runner self-test                    ok                 47.3   1793.8     52.6
deep verdict judge self-test                 ok                  1.1   1746.4      1.1
make check-promise                           ok                  0.0   1745.3      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.8      0.0
gradle build                                 ok                663.2   1797.2      2.9
golden IR and Lean of the fixtures           ok                  2.0    943.5      2.5
JDK/Kotlin model closure (49 roots)          ok                  2.5    943.5      2.2
make check-roles                             ok                  0.1    999.3      0.0
proofs                                       ok                  7.5   1422.7      6.3
review fixtures: C1-codecache-f1             ok                 25.2   1261.6     24.3     1.18     20.6       28/10ms
review fixtures: C1-N1                       ok                 27.3   1289.0     26.1     1.13     22.9       32/13ms
review fixtures: C1-S2-f2                    ok                  4.7    936.4      4.3     none      4.3         2/0ms
review fixtures: C1-S4-f1                    ok                  8.0    951.7      8.2     1.20      6.9         5/0ms
review fixtures: C1-S4                       ok                  8.2    951.7      7.5     1.20      6.3         5/0ms
review fixtures: C1-S5-f1                    ok                 20.5   1366.0     19.3     1.13     17.0        23/7ms
review fixtures: M0-T3b                      ok                  2.7    956.5      2.2     none      2.2         1/0ms
review fixtures: M0-T4                       ok                  5.6    995.4      4.9     1.23      3.9         5/1ms
review fixtures: M0-T5                       ok                 10.6   1375.4     10.2     none     10.2        10/3ms
review fixtures: M0-T6                       ok                 15.6   1427.3     14.0     1.16     12.0        10/4ms
review fixtures: M1-S1                       ok                 14.9   1375.4     14.1     none     14.1        13/3ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                 19.8   1447.4     16.0
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok                  7.7   1297.0      6.8     1.20      5.6         9/2ms
review fixtures: M1-T6                       ok                 21.6   1126.4     23.4     1.22     19.2        11/3ms
review fixtures: M2-S1                       ok                 17.5   1014.6     18.8
review fixtures: M2-T1a                      ok                 20.0   1133.7     20.5
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                 19.6   1510.7     20.2
review fixtures: M2-T1e                      ok                 22.0   1520.4     19.6
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok                 11.6   1313.4      9.6     1.13      8.5         8/2ms
review fixtures: M2-T3b                      ok                 41.4   1558.6     25.4     1.22     20.7      123/57ms
review fixtures: M2-T6a                      ok                 16.2   1040.1     17.2     1.21     14.1        13/4ms
review fixtures: M3-D2spike                  ok                 24.7   1194.1     25.7     1.16     22.1       20/10ms
review fixtures: M3-R2                       ok                 11.9    986.4     10.7     none     10.7        12/5ms
review fixtures: M3-S1                       ok                  9.7    961.7     11.8     none     11.8        12/3ms
review fixtures: M3-T11                      ok                 10.2    962.1      8.3     none      8.3        12/3ms
review fixtures: M3-T12                      ok                 35.4   1126.2     11.2     1.21      9.2        17/6ms
review fixtures: M3-T13a                     ok                 82.9   1641.6     34.9     1.16     29.9      169/79ms
review fixtures: M3-T16b                     ok                 14.0    996.9     13.5     1.23     11.0        12/5ms
review fixtures: M3-T18                      ok                  0.1    869.4      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                 11.4    863.7     19.8
review fixtures: M3-T1c                      ok                  9.0    971.4     13.8     none     13.8        11/2ms
review fixtures: M3-T3a                      ok                 14.2    869.2     12.6
review fixtures: M3-T3b                      ok                 33.9   1125.8     34.5     1.21     28.5        17/6ms
review fixtures: M3-T3c                      ok                 28.0    927.2     26.7
review fixtures: M3-T4a                      ok                 73.6   1568.5     32.6     1.16     28.1     219/103ms
review fixtures: M3-T6                       ok                 22.8   1216.7     23.0     1.25     18.4        12/4ms
review fixtures: M4-F2                       ok                  6.0    869.9      5.8
review fixtures: M4-F4                       ok                  9.1    923.4      8.9
review fixtures: M4                          ok                 12.0    872.0     10.7
review fixtures: M4-T15a                     ok                  3.6    873.3      3.6
review fixtures: M4-T15b                     ok                  5.4    877.5      5.1
review fixtures: M4-T16b                     ok                  4.3    877.7      4.1
review fixtures: M4-T16c                     ok                  8.7    953.6      7.7     1.20      6.4         7/1ms
review fixtures: M4-T16d                     ok                 14.0   1023.8     14.0     1.16     12.1         7/2ms
review fixtures: M4-T1a                      ok                  3.3    880.9      3.2
review fixtures: M4-T1c                      ok                  4.4    882.4      4.2
review fixtures: M4-T1d                      ok                 12.6    882.6     12.6
review fixtures: M4-T1e                      ok                  4.7    937.5      4.6     none      4.6         3/0ms
review fixtures: M4-T2a                      ok                 13.6    923.6     12.9
review fixtures: M4-T2b                      ok                 36.5    884.8     33.3
review fixtures: M4-T3a                      ok                 16.4   1360.2     13.4     1.13     11.8        20/6ms
review fixtures: M4-T3b                      ok                  3.8    931.3      3.3     1.18      2.7         4/0ms
review fixtures: M4-T4a                      ok                 20.8   1050.8     21.6     1.21     17.8        11/6ms
review fixtures: M4-T4b                      ok                 27.1   1267.7     25.9     1.18     21.9       31/11ms
review fixtures: M4-T6                       ok                 10.5    891.7     10.3
review fixtures: M4-T8e                      ok                 16.3    899.0     14.5
review fixtures: M5-deeprow-f1               ok                 11.6    973.5      9.4     1.24      7.6        14/4ms
review fixtures: M5-diffmemo                 ok                 12.7    989.7     12.3     none     12.3        10/4ms
review fixtures: M5-F3a                      ok                 13.7   1055.8     13.4     none     13.4         7/4ms
review fixtures: M5-F3b-f1                   ok                  3.7    939.0      3.6     none      3.6         2/0ms
review fixtures: M5-F3b-f2                   ok                 14.0   1009.6     17.9     none     17.9        16/7ms
review fixtures: M5-F3b-f3                   ok                 23.6   1150.1     29.5     1.20     24.4        27/9ms
review fixtures: M5-F3b                      ok                 31.7   1454.5     25.3     1.14     22.1        14/4ms
review fixtures: M5-F4                       ok                 24.7    927.5     23.6
review fixtures: M5-t0warm                   ok                  4.2    935.8      1.4     none      1.4         2/0ms
review fixtures: M5-T10a                     ok                 23.5   1236.1      9.7     1.08      8.9         9/2ms
review fixtures: M5-T10b-port                ok                 15.3   1062.8     14.9     1.19     12.5        12/4ms
review fixtures: M5-T1a                      ok                 11.2    974.2      8.6     1.24      6.9        14/4ms
review fixtures: M5-T1b                      ok                  3.4    931.5      3.3     1.18      2.8         2/0ms
review fixtures: M5-T1c                      ok                 15.2   1025.1     14.6     1.16     12.6         9/3ms
review fixtures: M5-T1d-d3                   ok                 10.0    976.9      9.2     1.24      7.4         7/3ms
review fixtures: M5-T1d                      ok                 12.5    999.0     11.0     1.23      8.9         8/3ms
review fixtures: M5-T1-f1                    ok                 23.6   1240.4     24.3     1.08     22.3        12/2ms
review fixtures: M5-T1-f2                    ok                 10.7    902.6      8.9
review fixtures: M5-T2a                      ok                 20.9    903.5     18.9
review fixtures: M5-T2b                      ok                  7.1    944.7      6.5     none      6.5         4/0ms
review fixtures: M5-T2c                      ok                 30.6   1328.4     27.1     1.13     23.9       40/15ms
review fixtures: M5-T2d                      ok                  4.9    908.6      4.3
review fixtures: M5-T2-f1                    ok                 18.4   1083.9     18.5     1.17     15.8        20/6ms
review fixtures: M5-T7b                      ok                  0.0    908.8      0.0     1.15      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  2.1    941.3      2.1     none      2.1         0/0ms
review fixtures: M6-F1b                      ok                 19.2   1086.6     17.9     1.17     15.3        21/6ms
review fixtures: M6-F1                       ok                 12.9    962.7     12.7     1.20     10.6        14/3ms
review fixtures: M6-F2                       ok                 18.7   1090.6     17.5     1.17     14.9        20/5ms
review fixtures: M6-F4                       ok                 21.2   1167.8     19.8     1.23     16.1        13/5ms
review fixtures: M6-F5                       ok                 23.7   1218.1     21.5     1.25     17.1        12/4ms
review fixtures: M6-F6b                      ok                 29.6   1297.6     27.1     1.13     23.8       34/13ms
review fixtures: M6-F6                       ok                 22.2   1148.0     21.4     1.20     17.7        25/9ms
review fixtures: M6-F7                       ok                 12.2   1025.9     11.0     1.16      9.5        10/3ms
review fixtures: M6-flake2-f1                ok                 14.1   1013.6     15.0     none     15.0        12/5ms
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok                 14.9   1009.6      3.2     none      3.2        16/7ms
review fixtures: M6-flake7                   ok                 21.1   1169.2     19.7     1.23     15.9        15/6ms
review fixtures: M6-flake8                   ok                 20.5   1104.6     19.0     1.21     15.7        10/3ms
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok                 34.4   1364.5     29.2     1.13     25.8       38/11ms
review fixtures: M6-G4-r                     ok                 32.9   1330.1     26.6     1.13     23.5       43/16ms
review fixtures: M6-G4                       ok                 17.6   1091.6     16.5     1.17     14.1        18/4ms
review fixtures: M6-G5                       ok                  5.9    942.6      5.8     none      5.8         3/0ms
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok                  0.6    909.5      0.5     1.15      0.5         0/0ms
review fixtures: M6-P1-f1-p7                 ok                 21.5   1189.4     17.0     1.16     14.6        21/9ms
review fixtures: M6-P1-f1                    ok                 22.1   1193.7     20.4     1.16     17.5        16/7ms
review fixtures: M6-r12-f1                   ok                  0.2    909.9      0.2     none      0.2         0/0ms
review fixtures: M6-S1-f2                    ok                 72.9   1641.6     39.1     1.16     33.6      133/63ms
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f4                    ok                 26.8   1113.5     13.1     1.21     10.8        11/3ms
review fixtures: M6-T1a                      ok                 28.0    912.9     30.1
review fixtures: M6-T1b                      ok                 16.1   1065.3     15.5     1.19     13.0        13/3ms
review fixtures: M6-T1c                      ok                 23.1   1212.6     20.9     1.25     16.6        12/5ms
review fixtures: M6-T1d                      ok                 29.9   1343.6     24.7     1.13     21.8       40/14ms
review fixtures: M6-T1e                      ok                  8.8    982.4      8.7     none      8.7         7/3ms
review fixtures: M6-T2a                      ok                 36.3   1491.0     26.9     1.22     22.0       72/27ms
review fixtures: M6-T2b                      ok                 16.6   1041.8     13.0     1.21     10.7        12/4ms
review fixtures: M6-T2c                      ok                 20.1   1146.4     16.8     1.20     13.9        23/9ms
review fixtures: M6-T2d-f1                   ok                 36.6   1451.1     41.5     1.14     36.2        17/5ms
review fixtures: M6-T2d                      ok                 27.4   1271.0     28.2     1.13     24.7       31/12ms
review fixtures: M6-T2f                      ok                 21.0   1171.3     19.4     1.23     15.8        17/9ms
review fixtures: M6-T2g                      ok                 11.3    982.8     10.5     1.24      8.5        10/5ms
review fixtures: M6-T2h                      ok                  2.4    927.9      2.5     none      2.5         2/0ms
review fixtures: M6-T3a                      ok                 16.6   1345.2     14.8     1.26     11.7        16/4ms
review fixtures: M6-T3b                      ok                 10.1    966.8      8.2     none      8.2        18/4ms
review fixtures: M6-T4a                      ok                 15.1   1029.9     14.8     1.16     12.7        13/4ms
review fixtures: M6-T4b-f1                   ok                 21.1   1047.2     19.6     1.21     16.2        13/6ms
review fixtures: M6-T4b                      ok                 47.0   1498.2     40.7     1.22     33.3       84/33ms
review fixtures: M6-T4c                      ok                 24.9   1243.3     25.6     1.08     23.5        15/3ms
review fixtures: M6-T4e                      ok                 48.2   1414.3     33.8     1.15     29.2      106/44ms
review fixtures: M6-T5                       ok                  3.9    931.6      3.5     1.18      3.0         4/0ms
review fixtures: M6-T6-act                   ok                 17.9   1073.8     17.1     1.19     14.3        15/5ms
review fixtures: M6-T6                       ok                 30.5   1301.7     27.8     1.13     24.4       39/14ms
review fixtures: M7-T1b                      ok                  1.6    925.3      1.5     none      1.5         1/0ms
review fixtures: M7-T8                       ok                 16.4   1067.4     14.9     1.19     12.5        13/3ms
review fixtures: M8-F1                       ok                  0.0    913.1      0.0     none      0.0         0/0ms
review fixtures: M8-T1b                      ok                  8.7   1049.1      7.7     none      7.7         4/4ms
review fixtures: M8-T5e                      ok                  8.8   1071.7      7.9     none      7.9         6/2ms
review fixtures: M8-T5i                      ok                  3.8    932.6      3.2     1.18      2.7         1/0ms
review fixtures: M8-T5j                      ok                  4.9    940.9      4.6     none      4.6         2/0ms
review fixtures: M8-T5l                      ok                  2.3    926.2      2.2     none      2.2         1/0ms
review fixtures: M8-T5n                      ok                 47.0   1494.7     32.0     1.22     26.2       77/30ms
review fixtures: M8-T5q                      ok                  3.3    935.1      3.1     none      3.1         2/0ms
review fixtures: M8-T5t                      ok                  2.4    928.8      2.5     none      2.5         3/0ms
review fixtures: M8-T5u                      ok                  6.8    949.6      6.2     none      6.2         5/1ms
build of generated code                      ok                 53.9   1641.6     45.5
keys: the proof's reading of the reports     ok                 12.1    994.6     12.2
conformance --profile quick                  ok                  6.0   1516.9      4.0
determinism check (extract, lean twice, cmp) ok                 35.7   1411.3     20.7
near-miss quick (11 programs, all compilers) ok                  0.9    914.2      0.9
diff --profile quick, fixtures + generated   ok                 66.9   1587.5    104.1
evidence --all                               ok                 39.4   1414.9     82.0
coverage rule (achates coverage)             ok                  2.0   1794.0      0.9
licenses of the public fixtures (achates licenses check) ok                  4.8   1794.0      2.3
review fixtures: M1-T4b                      ok                 15.8    837.5     16.5     none     16.5         2/0ms
review fixtures: M3-T2                       ok                  5.2    838.1      4.5     none      4.5         0/0ms
review fixtures: M5-cpubudget                ok                 45.1    838.6     24.8     none     24.8         2/0ms
review fixtures: M5-T10b                     ok                 55.7    839.1     23.4     none     23.4         2/0ms
gradle daemons                               accounting            -        -     14.8
the gate's own shell                         accounting            -        -   1278.5
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.6  cpu   0.9  factor 1.08
  at    158.3  took   1.7  cpu   0.9  factor 1.16
  at    180.1  took   2.5  cpu   1.0  factor 1.22
  at    202.7  took   1.8  cpu   1.0  factor 1.19
  at    224.5  took   2.3  cpu   1.1  factor 1.34
  at    246.8  took   2.5  cpu   1.1  factor 1.34
  at    269.5  took   2.3  cpu   1.0  factor 1.22
  at    291.8  took   2.0  cpu   0.9  factor 1.16
  at    313.9  took   1.6  cpu   1.0  factor 1.22
  at    335.5  took   1.1  cpu   1.0  factor 1.26
  at    356.7  took   1.2  cpu   0.9  factor 1.14
  at    378.0  took   1.2  cpu   0.9  factor 1.16
  at    399.2  took   1.8  cpu   0.9  factor 1.15
  at    421.1  took   2.0  cpu   1.0  factor 1.22
  at    443.1  took   1.3  cpu   0.9  factor 1.13
  at    464.5  took   1.7  cpu   1.0  factor 1.26
  at    486.2  took   1.1  cpu   0.9  factor 1.13
  at    507.3  took   1.1  cpu   1.0  factor 1.20
  at    528.5  took   1.2  cpu   0.9  factor 1.13
  at    549.7  took   1.2  cpu   1.0  factor 1.18
  at    571.0  took   1.0  cpu   0.9  factor 1.08
  at    592.1  took   1.2  cpu   1.0  factor 1.25
  at    613.3  took   1.3  cpu   0.9  factor 1.16
  at    634.6  took   1.3  cpu   1.0  factor 1.23
  at    656.0  took   1.4  cpu   1.0  factor 1.20
  at    677.5  took   1.3  cpu   1.0  factor 1.22
  at    698.8  took   1.3  cpu   1.0  factor 1.21
  at    720.2  took   1.3  cpu   0.9  factor 1.17
  at    741.6  took   1.2  cpu   1.0  factor 1.19
  at    762.8  took   1.6  cpu   1.0  factor 1.21
  at    784.5  took   1.2  cpu   0.9  factor 1.16
  at    805.8  took   1.2  cpu   1.0  factor 1.23
  at    827.1  took   1.3  cpu   1.0  factor 1.24
  at    848.4  took   1.4  cpu   1.0  factor 1.20
  at    869.9  took   1.1  cpu   1.0  factor 1.18
  at    891.0  took   1.1  cpu   0.9  factor 1.15
  at    912.2  took   1.2  cpu   1.0  factor 1.23
  at    933.4  took   1.2  cpu   1.0  factor 1.24
  at    954.7  took   0.6  cpu   0.9  factor 1.10
  at   1018.1  took   0.7  cpu   1.0  factor 1.18
total FAILED, over budget wall=1018.1 budget=600 limit=1800.0 C=3769.9 f=1.08 judged=3464.9 Q=4/1 S=2400.0 (wall over the budget)
make: *** [Makefile:22: gate] Error 1
make gate exit=2
```
