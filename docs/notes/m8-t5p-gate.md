# M8-T5p gate — over budget only (counted), run twice because the tool stopped the first

2026-10-27, implementation `ad7c22451` (the driver and the notes after it: `52a8da8e4`, `2f26c190b`), base `a6a346d63` (`Merge M8-T5q`). `make gate`, lane T cores 0,2,4,6. The tool moves a foreground
command to the background after 10 minutes and stops it after 10 more, so the gate ran as two invocations on the same tree. The first (`build/gate-run.txt`, 242725 bytes, sha256 `5bded6f5f26cd35f…`) was
ended by that tool limit (SIGTERM, `make: Error 143`) at about 20 minutes, in the Lake and fixture phase: it printed no table and no step had failed. The second (`build/gate-run2.txt`, 2246167 bytes, sha256
`64c68a3b7dcbd914…`; started with the tool's longest background limit) is the table below. Neither is a failed gate: the second ended with every step finished and ok.

**Result:** exit 1 (make: 2), `total FAILED, over budget wall=1349.8 budget=600 limit=1800.0 C=5090.4 f=1.00 judged=5090.4 Q=4/1 S=2400.0 (wall over the budget)`. 177 step rows, all ok: 150 ran, 27 memoized
(rows ending `ok (memoized)`); the review sets are 151 of the rows (126 ran, 25 memoized, `M8-T5n` and `M8-T5q` among them, `ok`); no set over its cap, no step ended by the wall-clock limit (1800 s), no cancelled or
unstarted step. The first two rows are the task's: `lake preflight (scripts/lake.sh --check)` 0.0 s and `lake callers (scripts/lake.sh --census)` 0.1 s, before `content hash of the checkout` and every
build. `build of generated code` took 1029.6 s (1618.3 CPU s): `scripts/build-generated.sh` is in its own key (its sha256 is the first part), so editing it rebuilt every package once; the tools string is byte-equal
to `main`'s (`docs/notes/m8-t5p.md`), so nothing else moved it. `gradle build` 741.5 s (3.0 CPU s in the table's column: Gradle's daemons are accounted apart), `proofs` 2.6 s (its key changed with `proofs_tree`; it ran
and passed). By CLAUDE.md a gate that fails only over its budget counts and is not rerun; the second-run bound (30 s plus the tests) is therefore not measured here: every step that needs one run is in the
memo store with the new keys, and the next gate on this tree is the measurement.

```
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.1   1799.4      0.1
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  0.2   1798.0      0.2
achates fixtures lint                        ok                  0.3   1797.8      0.5
achates fixtures build                       ok                  2.2   1797.4      2.2
achates fixtures list                        ok                  0.9   1795.2      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.1   1794.2      0.0
mutation runner self-test                    ok (memoized)       0.0        -        -
deep verdict judge self-test                 ok (memoized)       0.0        -        -
make check-promise                           ok                  0.0   1794.0      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1798.4      0.0
gradle build                                 ok                741.5   1797.8      3.0
golden IR and Lean of the fixtures           ok                  2.6    643.2      2.6
JDK/Kotlin model closure (49 roots)          ok                  4.0    625.1      2.2
make check-roles                             ok                  0.1    698.3      0.0
proofs                                       ok                  2.6   1229.5      1.4
review fixtures: C1-codecache-f1             ok                 40.5   1150.5     25.3     1.11     22.7       86/56ms
review fixtures: C1-N1                       ok                 39.7   1379.4     26.9     1.09     24.7       67/42ms
review fixtures: C1-S2-f2                    ok                  5.4    641.9      4.2     none      4.2         7/3ms
review fixtures: C1-S4-f1                    ok                 10.9    653.0      8.4     1.08      7.7        15/9ms
review fixtures: C1-S4                       ok                 12.4    665.6      7.7     none      7.7       23/15ms
review fixtures: C1-S5-f1                    ok                 29.4    762.5     19.6     1.09     18.0       48/30ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 23.7   1199.4     14.5     1.14     12.7       46/33ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.1   1262.4      0.1
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 28.3   1055.4     19.1     1.11     17.1       40/27ms
review fixtures: M2-S1                       ok                  3.8    824.8      1.0
review fixtures: M2-T1a                      ok                  0.4   1055.9      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.2   1470.2      0.1
review fixtures: M2-T1e                      ok                  0.3   1484.6      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 34.9   1594.2     22.1     1.11     19.8       61/36ms
review fixtures: M2-T6a                      ok                 21.3    802.3     17.1     1.11     15.4       32/20ms
review fixtures: M3-D2spike                  ok                 31.6    958.0     23.6     1.11     21.2       42/26ms
review fixtures: M3-R2                       ok                 18.6    700.5     11.1     1.12      9.9       34/20ms
review fixtures: M3-S1                       ok                 15.5    681.5     10.9     1.10      9.9       35/20ms
review fixtures: M3-T11                      ok                 18.9    819.6     10.2     1.11      9.2       29/20ms
review fixtures: M3-T12                      ok                 37.4   1026.9     11.2     1.08     10.3       58/45ms
review fixtures: M3-T13a                     ok                 72.0   1670.9     30.5     1.10     27.7      136/95ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2    533.4      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                 11.3    528.5     19.7
review fixtures: M3-T1c                      ok                 14.4    680.2     14.1     1.10     12.8       34/19ms
review fixtures: M3-T3a                      ok                 13.3    533.1     12.3
review fixtures: M3-T3b                      ok                 50.7   1043.8     35.0     1.08     32.2       71/56ms
review fixtures: M3-T3c                      ok                  2.2   1201.9      1.5
review fixtures: M3-T4a                      ok                 74.3   1559.2     32.7     1.12     29.2      131/89ms
review fixtures: M3-T6                       ok                 29.1   1256.0     23.5     1.10     21.3       24/16ms
review fixtures: M4-F2                       ok                  5.9    534.6      5.7
review fixtures: M4-F4                       ok                  1.5    778.3      0.3
review fixtures: M4                          ok                 11.4    537.2     10.7
review fixtures: M4-T15a                     ok                  3.6    538.4      3.5
review fixtures: M4-T15b                     ok                  4.9    538.5      5.0
review fixtures: M4-T16b                     ok                  4.2    541.6      4.1
review fixtures: M4-T16c                     ok                 13.3    665.6      7.9     none      7.9       23/15ms
review fixtures: M4-T16d                     ok                 19.8    780.0     14.3     1.13     12.7       22/14ms
review fixtures: M4-T1a                      ok                  3.3    541.9      3.2
review fixtures: M4-T1c                      ok                  4.5    546.5      4.2
review fixtures: M4-T1d                      ok                 12.8    551.4     12.5
review fixtures: M4-T1e                      ok                  4.8    643.5      4.4     none      4.4         5/2ms
review fixtures: M4-T2a                      ok                 13.6    555.4     12.8
review fixtures: M4-T2b                      ok                 36.7    555.6     33.2
review fixtures: M4-T3a                      ok                 23.8    876.0     14.1     1.11     12.6       48/26ms
review fixtures: M4-T3b                      ok                  7.2    630.0      3.3     1.10      3.0       34/21ms
review fixtures: M4-T4a                      ok                 25.2    990.7     18.3     1.12     16.3       32/19ms
review fixtures: M4-T4b                      ok                 32.5   1262.1     23.5     1.09     21.5       28/18ms
review fixtures: M4-T6                       ok                 14.3    565.8     10.5
review fixtures: M4-T8e                      ok                 20.0    566.7     14.6
review fixtures: M5-deeprow-f1               ok                 16.3    696.8      9.6     1.12      8.6       25/15ms
review fixtures: M5-diffmemo                 ok                 21.5    759.9     12.6     1.09     11.5       35/20ms
review fixtures: M5-F3a                      ok                 19.4    798.8     13.5     1.13     11.9       26/16ms
review fixtures: M5-F3b-f1                   ok                  7.6    633.0      3.7     1.10      3.4       34/23ms
review fixtures: M5-F3b-f2                   ok                 18.1    729.7     18.0     1.10     16.2       34/21ms
review fixtures: M5-F3b-f3                   ok                 35.4   1089.8     31.5     1.08     29.1       45/26ms
review fixtures: M5-F3b                      ok                 38.2   1300.7     25.5     1.08     23.6       55/29ms
review fixtures: M5-F4                       ok                 41.0    617.7     23.8
review fixtures: M5-t0warm                   ok                  5.3    638.5      1.4     none      1.4        10/4ms
review fixtures: M5-T10a                     ok                 31.1    962.8     10.0     1.11      9.0       41/25ms
review fixtures: M5-T10b-port                ok                 20.8    820.8     15.0     1.11     13.5       31/22ms
review fixtures: M5-T1a                      ok                 14.0    776.6      8.6     none      8.6        16/8ms
review fixtures: M5-T1b                      ok                  5.5    618.6      3.3     none      3.3       21/15ms
review fixtures: M5-T1c                      ok                 16.9    836.7     12.9     1.01     12.7         4/3ms
review fixtures: M5-T1d-d3                   ok                 15.5    732.9      9.5     none      9.5       26/15ms
review fixtures: M5-T1d                      ok                 21.4    738.2     11.5     1.11     10.3       37/22ms
review fixtures: M5-T1-f1                    ok                 40.2   1165.5     25.0     1.11     22.4       82/55ms
review fixtures: M5-T1-f2                    ok                 20.7    576.4      9.5
review fixtures: M5-T2a                      ok                 35.5    601.5     19.5
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok                 38.1   1417.3     27.5     1.08     25.4       59/43ms
review fixtures: M5-T2d                      ok                  8.1    609.8      4.3
review fixtures: M5-T2-f1                    ok                 30.7    907.0     19.1     1.13     16.8       64/49ms
review fixtures: M5-T7b                      ok                  0.0    610.0      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  3.5    621.0      2.1     none      2.1       18/12ms
review fixtures: M6-F1b                      ok                 29.0    894.6     18.8     1.11     16.8       63/41ms
review fixtures: M6-F1                       ok                 16.3    698.1     12.2     1.12     10.9       27/16ms
review fixtures: M6-F2                       ok                 29.9    899.9     18.5     1.13     16.2       65/47ms
review fixtures: M6-F4                       ok                 31.7   1197.5     20.2     1.10     18.2       59/44ms
review fixtures: M6-F5                       ok                 34.9    993.1     22.3     1.12     19.9       43/25ms
review fixtures: M6-F6b                      ok                 39.7   1419.4     27.6     1.08     25.4       63/44ms
review fixtures: M6-F6                       ok                 31.4    926.1     21.9     1.10     19.9       57/41ms
review fixtures: M6-F7                       ok                 17.9    716.5     11.2     1.10     10.1       40/27ms
review fixtures: M6-flake2-f1                ok                 17.4    761.4     15.4     1.09     14.1       28/16ms
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok                 14.5    711.4      3.3     none      3.3       31/19ms
review fixtures: M6-flake7                   ok                 31.5    931.6     20.3     1.10     18.4       51/34ms
review fixtures: M6-flake8                   ok                 31.5    869.7     19.7     1.11     17.6       68/42ms
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok                 58.6   1478.3     30.0     1.09     27.3      105/67ms
review fixtures: M6-G4-r                     ok                 42.9   1335.2     27.1     1.09     24.7       77/44ms
review fixtures: M6-G4                       ok                 26.1    852.1     16.4     1.12     14.7       33/25ms
review fixtures: M6-G5                       ok                  8.5    652.1      5.8     1.08      5.3        14/9ms
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok                  1.0    611.4      0.6     none      0.6         5/2ms
review fixtures: M6-P1-f1-p7                 ok                 28.8   1226.6     17.6     1.10     15.9       38/23ms
review fixtures: M6-P1-f1                    ok                 29.1    965.3     20.5     1.11     18.4       37/23ms
review fixtures: M6-r12-f1                   ok                  0.4    612.0      0.2     none      0.2         1/0ms
review fixtures: M6-S1-f2                    ok                 76.5   1670.9     39.7     1.10     36.1     143/100ms
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f4                    ok                 36.2   1054.1     13.3     1.11     11.9       52/37ms
review fixtures: M6-T1a                      ok                 45.8    612.7     30.4
review fixtures: M6-T1b                      ok                 18.9    821.7     15.4     1.11     13.9       26/18ms
review fixtures: M6-T1c                      ok                 33.6   1077.8     21.6     1.14     18.8       52/31ms
review fixtures: M6-T1d                      ok                 38.6   1339.6     25.3     1.10     23.0       64/36ms
review fixtures: M6-T1e                      ok                 14.0    744.0      8.9     1.11      8.0       24/16ms
review fixtures: M6-T2a                      ok                 35.9   1292.1     26.4     1.08     24.5       42/23ms
review fixtures: M6-T2b                      ok                 20.6    865.5     12.1     1.12     10.8       45/27ms
review fixtures: M6-T2c                      ok                 26.6   1017.6     17.2     1.08     15.8       42/33ms
review fixtures: M6-T2d-f1                   ok                 63.6   1598.6     42.6     1.11     38.3      112/71ms
review fixtures: M6-T2d                      ok                 52.1   1469.8     28.5     1.11     25.6       92/57ms
review fixtures: M6-T2f                      ok                 31.7   1109.8     20.0     1.08     18.5       27/17ms
review fixtures: M6-T2g                      ok                 16.5    717.2     10.8     1.10      9.7       34/24ms
review fixtures: M6-T2h                      ok                  4.6    622.5      2.6     none      2.6       24/15ms
review fixtures: M6-T3a                      ok                 20.4    800.5     15.0     1.13     13.3       25/15ms
review fixtures: M6-T3b                      ok                 15.7    681.5      8.4     1.10      7.6       35/20ms
review fixtures: M6-T4a                      ok                 19.3    780.9     14.5     1.13     12.8       20/13ms
review fixtures: M6-T4b-f1                   ok                 26.2    989.3     17.5     1.12     15.6       32/19ms
review fixtures: M6-T4b                      ok                 64.2   1534.7     36.2     1.09     33.0      118/79ms
review fixtures: M6-T4c                      ok                 24.9   1175.5     13.9     1.10     12.6       37/25ms
review fixtures: M6-T4e                      ok                 24.8   1226.8     16.3     1.10     14.7       36/22ms
review fixtures: M6-T5                       ok                  6.3    636.4      3.5     none      3.5        18/9ms
review fixtures: M6-T6-act                   ok                 28.7    935.9     17.7     1.10     16.0       48/28ms
review fixtures: M6-T6                       ok                 43.7   1379.2     28.5     1.09     26.2       72/43ms
review fixtures: M7-T1b                      ok                  3.3    617.3      1.5     none      1.5         9/4ms
review fixtures: M7-T8                       ok                 22.4    844.6     14.9     1.01     14.8       14/10ms
review fixtures: M8-F1                       ok                  0.0    613.0      0.0     none      0.0         0/0ms
review fixtures: M8-T1b                      ok                 12.6    665.9      6.7     none      6.7       23/15ms
review fixtures: M8-T5e                      ok                  9.8    653.1      5.8     1.08      5.3        14/9ms
review fixtures: M8-T5i                      ok (memoized)       0.0        -        -
review fixtures: M8-T5j                      ok (memoized)       0.0        -        -
review fixtures: M8-T5l                      ok (memoized)       0.0        -        -
review fixtures: M8-T5n                      ok (memoized)       0.0        -        -
review fixtures: M8-T5q                      ok                  5.5    624.2      2.7     none      2.7       27/14ms
build of generated code                      ok               1029.6   1670.9   1618.3
keys: the proof's reading of the reports     ok                 15.9    640.4     11.0
conformance --profile quick                  ok                  5.6   1484.1      3.9
determinism check (extract, lean twice, cmp) ok                 35.1   1125.1     20.0
near-miss quick (11 programs, all compilers) ok                  1.7    613.8      1.0
diff --profile quick, fixtures + generated   ok                 48.1    641.1     98.4
evidence --all                               ok                 37.4    592.9     79.3
coverage rule (achates coverage)             ok                  1.6   1794.2      0.9
licenses of the public fixtures (achates licenses check) ok                  4.0   1794.2      2.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok                 45.1    503.9     26.4     none     26.4         0/0ms
review fixtures: M5-T10b                     ok                 52.4    504.3     22.6     none     22.6         0/0ms
gradle daemons                               accounting            -        -      5.5
the gate's own shell                         accounting            -        -   1407.2
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
total FAILED, over budget wall=1349.8 budget=600 limit=1800.0 C=5090.4 f=1.00 judged=5090.4 Q=4/1 S=2400.0 (wall over the budget)
make: *** [Makefile:22: gate] Error 1

real	22m31.046s
user	51m25.793s
sys	14m48.845s
```
