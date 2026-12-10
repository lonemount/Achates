# M8-T5z: the gate (lane T, 2026-10-28)

One `make gate` on lane T (nproc 4, `cpuset.cpus.effective` 0,2,4,6, `cpu.max` 400000 100000; nothing timed beside it) on `52b21f880` (`M8: census: M8-T5z: the texts say the census is a lint of the record trees, no evidence of a program run by hand`, from `main`'s `c7c8ca8c0`, `Merge M8-T5y`; a clean tree), run detached from one call (the tool's 10-minute cap on a foreground call is shorter than the gate), its output to `build/gate-out.txt`, polled by foreground calls until `build/gate-done`. 21:05:27Z to 21:22:07Z. The host's 1-minute load: 0.8 at the start, 7.7 about 9 minutes in (5-minute 9.0), 3.0 at the end. The root Gradle command (decision "M4-S3", item 11) ran first, before the claim commit, in 3 min 43 s (a cold worktree), exit 0.

The log is `build/gate-out.txt` (2,307,863 bytes, 24,020 lines, sha256 7b349f1eb4b74b58…), not committed; `make gate` makes it again. The table below is its last block (21,771 bytes).

- **Total:** `total FAILED, over budget wall=1000.5 budget=600 limit=1800.0 C=3654.3 f=1.00 judged=3654.3 Q=4/1 S=2400.0 (wall over the budget)`, exit 2.
- **Every step finished and ok:** 168 rows `ok`, 11 of them memoized, none `FAILED`, none `OVER CAP`, none ended by the wall-clock limit (1,800 s; the longest step, `gradle build`, 642.8 s). `gradle build ok 642.8 1797.2 2.9`: `44 Test tasks: 42 executed, 2 no-source`. `lake preflight` and `lake callers (scripts/lake.sh --census)` ok (the ok line: `lake: census ok (no lake or lean command in the code trees outside scripts/lake.sh; 69 files of the record trees check first)`, the same as `main`'s script prints on this tree), `make check-promise`, `make check-roles`, `proofs` (12.8 s), `conformance --profile quick`, `evidence --all`, the licenses ok.
- **One stall diagnostic**, for `gradle build` (`under 1 CPU second in 120 seconds`, at 21:07:29Z, two minutes into the run, the Gradle client waiting in `futex_wait_queue` while the host was busy); the step resumed and ended ok. It is not a failure under CLAUDE.md's rule (the step had not stopped making progress: it ended ok at 642.8 s).
- **Probe:** the factor stayed between 1.00 and 1.42 (one reading of 1.42 at 356.8 s, the rest at most 1.18).
- **Judged:** 3,654.3 CPU s against the share of 2,400 (budget 600 x 4 cores); wall 1,000.5 s against 600. Over its budget only, which CLAUDE.md's rule counts and does not rerun. The change is comment lines of two scripts and one sentence of a doc, so it adds no work to any step.

## The table (`make gate`, the last block of the log)

```
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.6   1799.4      0.8
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  0.1   1797.4      0.2
achates fixtures lint                        ok                  0.3   1797.2      0.5
achates fixtures build                       ok                  1.5   1796.9      2.0
achates fixtures list                        ok                  1.0   1795.3      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.1   1794.2      0.0
mutation runner self-test                    ok                 50.2   1794.0     52.4
deep verdict judge self-test                 ok                  1.1   1743.8      1.2
make check-promise                           ok                  0.0   1742.6      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.9      0.0
gradle build                                 ok                642.8   1797.2      2.9
golden IR and Lean of the fixtures           ok                  2.0    966.2      2.5
JDK/Kotlin model closure (49 roots)          ok                  2.3    963.2      2.2
make check-roles                             ok                  0.0   1017.4      0.0
proofs                                       ok                 12.8   1401.4      5.8
review fixtures: C1-codecache-f1             ok                 25.6   1238.4     23.8     1.10     21.6       37/25ms
review fixtures: C1-N1                       ok                 28.1   1260.4     26.1     1.06     24.5       36/32ms
review fixtures: C1-S2-f2                    ok                  4.6    959.8      4.3     none      4.3         5/4ms
review fixtures: C1-S4-f1                    ok                  7.7    974.0      8.2     none      8.2       11/14ms
review fixtures: C1-S4                       ok                  7.5    967.4      7.4     none      7.4       11/10ms
review fixtures: C1-S5-f1                    ok                 22.2   1367.1     19.4     1.09     17.7       36/35ms
review fixtures: M0-T3b                      ok                  2.3    974.5      1.8     none      1.8         1/0ms
review fixtures: M0-T4                       ok                  3.9   1007.4      4.3     none      4.3         2/1ms
review fixtures: M0-T5                       ok                 19.3   1401.0      9.7     1.17      8.2       51/43ms
review fixtures: M0-T6                       ok                 12.7   1414.3     11.5     none     11.5         4/1ms
review fixtures: M1-S1                       ok                 25.2   1388.5     14.4     1.09     13.1       59/53ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                 15.0   1429.5     15.7
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok                  6.5   1267.0      6.4     none      6.4         6/5ms
review fixtures: M1-T6                       ok                 18.8   1150.6     18.4     1.02     18.0       16/14ms
review fixtures: M2-S1                       ok                 17.2   1034.8     18.7
review fixtures: M2-T1a                      ok                 17.8   1154.3     19.9
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                 19.8   1500.6     20.1
review fixtures: M2-T1e                      ok                 19.2   1524.4     19.3
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok                  8.3   1302.6      8.6     none      8.6         3/3ms
review fixtures: M2-T3b                      ok                 38.7   1572.1     22.1     1.12     19.6      124/91ms
review fixtures: M2-T6a                      ok                 15.8   1050.6     16.4     1.11     14.7       24/23ms
review fixtures: M3-D2spike                  ok                 22.2   1202.5     23.1     1.03     22.3       26/24ms
review fixtures: M3-R2                       ok                 11.8   1006.3     10.6     1.05     10.0        12/6ms
review fixtures: M3-S1                       ok                  9.1    980.6     11.0     1.11      9.8        10/9ms
review fixtures: M3-T11                      ok                  9.6    983.7      8.2     1.11      7.3       11/11ms
review fixtures: M3-T12                      ok                 32.9   1147.1     10.9     1.02     10.6       26/24ms
review fixtures: M3-T13a                     ok                 72.6   1644.9     31.7     1.07     29.6     134/112ms
review fixtures: M3-T16b                     ok                 12.4   1018.9     12.9     1.03     12.5         4/5ms
review fixtures: M3-T18                      ok                  0.2    889.9      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                 11.2    889.4     19.6
review fixtures: M3-T1c                      ok                  9.6    994.4     13.7     none     13.7       24/15ms
review fixtures: M3-T3a                      ok                 12.1    889.4     12.1
review fixtures: M3-T3b                      ok                 36.5   1140.9     34.6     1.08     32.0       24/18ms
review fixtures: M3-T3c                      ok                 26.7    948.9     26.3
review fixtures: M3-T4a                      ok                 71.6   1572.9     32.2     1.05     30.5     195/152ms
review fixtures: M3-T6                       ok                 23.3   1232.1     22.9     1.10     20.8       33/22ms
review fixtures: M4-F2                       ok                  6.1    933.9      5.8
review fixtures: M4-F4                       ok                  9.3    934.8      8.8
review fixtures: M4                          ok                 11.3    946.3     10.5
review fixtures: M4-T15a                     ok                  4.0    891.6      3.5
review fixtures: M4-T15b                     ok                  5.3    895.0      5.1
review fixtures: M4-T16b                     ok                  4.3    896.0      4.1
review fixtures: M4-T16c                     ok                  8.0    971.4      7.6     none      7.6       13/16ms
review fixtures: M4-T16d                     ok                 14.6   1073.6     13.9     1.03     13.4       26/24ms
review fixtures: M4-T1a                      ok                  3.2    898.4      3.2
review fixtures: M4-T1c                      ok                  4.3    900.5      4.2
review fixtures: M4-T1d                      ok                 13.1    903.2     12.5
review fixtures: M4-T1e                      ok                  4.4    964.0      4.3     none      4.3         8/6ms
review fixtures: M4-T2a                      ok                 13.2    947.4     12.7
review fixtures: M4-T2b                      ok                 34.9    903.9     32.9
review fixtures: M4-T3a                      ok                 14.4   1279.2     13.3     1.08     12.3       24/24ms
review fixtures: M4-T3b                      ok                  3.4    953.6      3.2     none      3.2         3/2ms
review fixtures: M4-T4a                      ok                 16.4   1109.3     18.1     1.08     16.7         9/7ms
review fixtures: M4-T4b                      ok                 25.5   1264.1     23.3     1.06     21.9       30/26ms
review fixtures: M4-T6                       ok                 10.5    911.2     10.3
review fixtures: M4-T8e                      ok                 16.6    919.9     14.4
review fixtures: M5-deeprow-f1               ok                 10.5    984.2      9.3     1.11      8.4       12/12ms
review fixtures: M5-diffmemo                 ok                 11.3   1016.7     12.0     none     12.0         3/3ms
review fixtures: M5-F3a                      ok                 16.0   1035.2     13.0     none     13.0       20/18ms
review fixtures: M5-F3b-f1                   ok                  4.0    955.1      3.6     1.07      3.3         4/2ms
review fixtures: M5-F3b-f2                   ok                 13.6   1030.5     17.7     1.03     17.1       20/19ms
review fixtures: M5-F3b-f3                   ok                 20.6   1208.6     29.1     1.07     27.2       25/18ms
review fixtures: M5-F3b                      ok                 49.2   1501.2     25.8     1.12     22.9       47/41ms
review fixtures: M5-F4                       ok                 24.5    949.8     23.6
review fixtures: M5-t0warm                   ok                  4.1    952.3      1.3     none      1.3         3/2ms
review fixtures: M5-T10a                     ok                 24.8   1212.6      9.6     1.07      8.9       30/22ms
review fixtures: M5-T10b-port                ok                 16.5   1051.9     14.6     1.11     13.1       25/24ms
review fixtures: M5-T1a                      ok                 10.0    984.6      8.4     1.11      7.5       11/11ms
review fixtures: M5-T1b                      ok                  3.6    956.0      3.3     1.07      3.0         4/1ms
review fixtures: M5-T1c                      ok                 14.1   1058.8     13.1     none     13.1       22/20ms
review fixtures: M5-T1d-d3                   ok                 10.2    991.0      9.0     none      9.0       20/14ms
review fixtures: M5-T1d                      ok                 12.1   1003.4     10.8     1.05     10.2        16/9ms
review fixtures: M5-T1-f1                    ok                 24.8   1289.0     24.2     1.08     22.4       43/42ms
review fixtures: M5-T1-f2                    ok                 10.6    922.0      8.8
review fixtures: M5-T2a                      ok                 20.3    924.3     18.7
review fixtures: M5-T2b                      ok                  6.3    972.1      5.9     none      5.9       12/15ms
review fixtures: M5-T2c                      ok                 29.4   1332.1     26.6     1.04     25.6       58/45ms
review fixtures: M5-T2d                      ok                  4.5    924.6      4.2
review fixtures: M5-T2-f1                    ok                 18.2   1085.7     18.1     1.11     16.2       21/22ms
review fixtures: M5-T7b                      ok                  0.0    924.8      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  2.3    956.0      2.0     1.07      1.9         3/1ms
review fixtures: M6-F1b                      ok                 18.9   1111.4     17.8     1.08     16.4        10/7ms
review fixtures: M6-F1                       ok                  9.7   1017.2     12.0     1.03     11.6         3/3ms
review fixtures: M6-F2                       ok                 18.7   1092.5     17.3     1.11     15.5       16/16ms
review fixtures: M6-F4                       ok                 20.7   1187.6     19.5     1.03     18.9       23/21ms
review fixtures: M6-F5                       ok                 23.3   1248.9     21.4     1.10     19.4       29/24ms
review fixtures: M6-F6b                      ok                 28.9   1308.3     26.9     1.09     24.5       38/34ms
review fixtures: M6-F6                       ok                 19.9   1092.7     20.8     1.11     18.6       17/17ms
review fixtures: M6-F7                       ok                 14.4   1033.5     10.9     none     10.9       19/17ms
review fixtures: M6-flake2-f1                ok                 13.9   1044.5     14.8     1.11     13.2       11/10ms
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok                 13.6   1018.9      3.1     1.03      3.0         4/5ms
review fixtures: M6-flake7                   ok                 20.0   1167.1     19.2     1.10     17.5       23/20ms
review fixtures: M6-flake8                   ok                 20.1   1131.6     18.9     1.08     17.5       15/13ms
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok                 33.8   1342.3     28.8     1.02     28.0       59/47ms
review fixtures: M6-G4-r                     ok                 30.9   1344.6     26.1     1.02     25.4       58/48ms
review fixtures: M6-G4                       ok                 18.1   1092.3     16.3     1.11     14.6       16/16ms
review fixtures: M6-G5                       ok                  5.9    965.5      5.6     none      5.6         8/6ms
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok                  0.5    925.0      0.5     none      0.5         0/0ms
review fixtures: M6-P1-f1-p7                 ok                 21.5   1114.1     17.0     1.08     15.6        11/8ms
review fixtures: M6-P1-f1                    ok                 21.0   1161.9     20.4     1.02     20.0       21/20ms
review fixtures: M6-r12-f1                   ok                  0.2    925.2      0.2     none      0.2         0/0ms
review fixtures: M6-S1-f2                    ok                 71.8   1644.8     38.7     1.07     36.1     131/109ms
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f4                    ok                 26.9   1136.3     12.7     1.08     11.8       22/18ms
review fixtures: M6-T1a                      ok                 27.8    926.3     29.8
review fixtures: M6-T1b                      ok                 16.2   1065.0     15.4     1.03     14.8       24/16ms
review fixtures: M6-T1c                      ok                 22.6   1225.3     20.6     1.07     19.2       31/20ms
review fixtures: M6-T1d                      ok                 30.7   1363.0     24.8     1.02     24.1       51/49ms
review fixtures: M6-T1e                      ok                 10.2    994.1      8.5     none      8.5       25/16ms
review fixtures: M6-T2a                      ok                 28.1   1451.8     25.9     1.42     18.1       32/29ms
review fixtures: M6-T2b                      ok                 15.0   1048.7     11.6     1.11     10.4       23/23ms
review fixtures: M6-T2c                      ok                 18.2   1104.1     16.6     1.08     15.3       11/13ms
review fixtures: M6-T2d-f1                   ok                 45.1   1480.0     41.1     1.18     34.6       30/27ms
review fixtures: M6-T2d                      ok                 26.8   1294.0     27.9     1.08     25.8       48/44ms
review fixtures: M6-T2f                      ok                 20.5   1187.9     19.2     1.03     18.6       23/21ms
review fixtures: M6-T2g                      ok                 10.8   1005.2     10.4     1.05      9.8        12/6ms
review fixtures: M6-T2h                      ok                  2.4    950.0      2.4     none      2.4         1/0ms
review fixtures: M6-T3a                      ok                 15.7   1264.7     14.8     1.06     13.9       21/17ms
review fixtures: M6-T3b                      ok                  9.9    994.3      8.1     none      8.1       24/15ms
review fixtures: M6-T4a                      ok                 14.7   1066.7     14.7     1.03     14.1       24/19ms
review fixtures: M6-T4b-f1                   ok                 15.9   1166.7     16.9     1.10     15.4       19/18ms
review fixtures: M6-T4b                      ok                 53.1   1533.3     35.7     1.05     33.8      102/88ms
review fixtures: M6-T4c                      ok                 24.2   1313.4     22.6     1.04     21.7       27/22ms
review fixtures: M6-T4e                      ok                 39.0   1381.4     29.6     1.09     27.0       84/80ms
review fixtures: M6-T5                       ok                  3.8    956.2      3.4     1.07      3.2         4/1ms
review fixtures: M6-T6-act                   ok                 17.8   1180.1     17.0     1.10     15.5       21/17ms
review fixtures: M6-T6                       ok                 28.1   1434.7     27.6     1.06     26.0       20/15ms
review fixtures: M7-T1b                      ok                  1.5    948.0      1.5     none      1.5         3/1ms
review fixtures: M7-T8                       ok                 16.4   1067.1     14.8     1.03     14.3       25/19ms
review fixtures: M8-F1                       ok                  0.0    926.5      0.0     none      0.0         0/0ms
review fixtures: M8-T1b                      ok                  7.3   1072.5      6.8     none      6.8       11/15ms
review fixtures: M8-T5e                      ok                  7.2   1074.0      6.6     none      6.6        9/11ms
review fixtures: M8-T5i                      ok                  3.1    959.4      3.0     none      3.0         4/4ms
review fixtures: M8-T5j                      ok                  4.3    960.7      4.1     none      4.1         5/4ms
review fixtures: M8-T5l                      ok                  1.9    950.9      1.7     none      1.7         1/1ms
review fixtures: M8-T5n                      ok                 50.9   1480.7     31.0     1.18     26.1       36/34ms
review fixtures: M8-T5q                      ok                  3.2    959.4      3.0     none      3.0         4/4ms
review fixtures: M8-T5t                      ok                  2.4    952.3      2.5     none      2.5         2/2ms
review fixtures: M8-T5u                      ok                  6.0    973.6      5.3     none      5.3        9/10ms
build of generated code                      ok                 52.5   1644.9     44.6
keys: the proof's reading of the reports     ok                 11.0   1005.3     11.1
conformance --profile quick                  ok                  4.4   1505.1      3.9
determinism check (extract, lean twice, cmp) ok                 22.3   1423.5     18.8
near-miss quick (11 programs, all compilers) ok                  1.0    927.6      0.9
diff --profile quick, fixtures + generated   ok                 67.6   1592.2    103.3
evidence --all                               ok                 39.2   1406.4     79.6
coverage rule (achates coverage)             ok                  1.6   1794.2      0.9
licenses of the public fixtures (achates licenses check) ok                  4.7   1794.2      2.3
review fixtures: M1-T4b                      ok                 15.1    855.6     15.9     none     15.9         3/1ms
review fixtures: M3-T2                       ok                  5.0    856.2      4.3     none      4.3         3/1ms
review fixtures: M5-cpubudget                ok                 44.9    856.7     24.5     none     24.5         3/1ms
review fixtures: M5-T10b                     ok                 55.5    857.1     23.1     none     23.1         3/1ms
gradle daemons                               accounting            -        -     18.2
the gate's own shell                         accounting            -        -   1239.0
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    155.1  took   1.3  cpu   0.9  factor 1.07
  at    176.5  took   2.1  cpu   0.9  factor 1.09
  at    198.7  took   1.9  cpu   0.9  factor 1.11
  at    220.6  took   1.6  cpu   0.9  factor 1.09
  at    242.3  took   2.0  cpu   0.9  factor 1.14
  at    264.3  took   2.0  cpu   0.9  factor 1.12
  at    286.4  took   1.3  cpu   0.8  factor 1.05
  at    307.8  took   1.7  cpu   0.9  factor 1.12
  at    329.6  took   7.1  cpu   1.0  factor 1.18
  at    356.8  took   1.6  cpu   1.2  factor 1.42
  at    378.5  took   1.1  cpu   0.8  factor 1.06
  at    399.6  took   1.9  cpu   0.9  factor 1.17
  at    421.5  took   1.6  cpu   0.9  factor 1.09
  at    443.2  took   1.4  cpu   0.9  factor 1.09
  at    464.7  took   1.0  cpu   0.8  factor 1.02
  at    485.8  took   1.0  cpu   0.8  factor 1.04
  at    506.8  took   1.1  cpu   0.9  factor 1.09
  at    528.0  took   1.2  cpu   0.9  factor 1.08
  at    549.2  took   1.1  cpu   0.9  factor 1.06
  at    570.3  took   1.1  cpu   0.9  factor 1.10
  at    591.5  took   1.3  cpu   0.9  factor 1.07
  at    612.8  took   1.0  cpu   0.8  factor 1.03
  at    633.9  took   1.0  cpu   0.9  factor 1.10
  at    655.0  took   1.0  cpu   0.8  factor 1.02
  at    676.1  took   1.0  cpu   0.9  factor 1.08
  at    697.1  took   0.9  cpu   0.9  factor 1.08
  at    718.2  took   1.1  cpu   0.9  factor 1.11
  at    739.3  took   1.0  cpu   0.8  factor 1.03
  at    760.3  took   1.5  cpu   0.9  factor 1.11
  at    781.9  took   0.9  cpu   0.8  factor 1.03
  at    802.8  took   0.9  cpu   0.8  factor 1.05
  at    823.8  took   1.3  cpu   0.9  factor 1.11
  at    845.1  took   1.0  cpu   0.9  factor 1.07
  at    866.2  took   1.0  cpu   0.8  factor 1.03
  at    887.2  took   1.1  cpu   0.9  factor 1.09
  at    908.4  took   1.1  cpu   0.8  factor 1.05
  at    929.5  took   0.5  cpu   0.8  factor 1.00
  at   1000.5  took   0.5  cpu   0.8  factor 1.00
total FAILED, over budget wall=1000.5 budget=600 limit=1800.0 C=3654.3 f=1.00 judged=3654.3 Q=4/1 S=2400.0 (wall over the budget)
```
