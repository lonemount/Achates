# M8-T5o gate — over budget only (counted), resumed once

2026-10-27, implementation `4a5a28f64` (note and claim after it: `3f9399b79`), base `40a532682` (`Merge M8-T5n`). `make gate`, lane T cores 0,2,4,6, in the foreground as far as
the session's tool allows: the tool moves a command to the background after 10 minutes and stops it after 10 more, so the gate ran as two invocations of `make gate` on the same tree.
The first (`build/gate-1.log`, 242518 bytes, sha256 `5181b1c849627a57…`) was ended by that tool limit (SIGTERM, `make: Error 143`) at about 20 minutes, in the Lake and fixture phase (no gate limit
of the supervisor; no step failed); the second resumed it, the steps the first had finished being memoized (`ok (memoized)`), and is the table below. Neither run is a failed gate: the second
ended with every step finished and ok.

**Result:** exit 1, `total FAILED, over budget wall=1226.1 budget=600 limit=1800.0 C=4681.5 f=1.00 judged=4681.5 Q=4/1 S=2400.0 (wall over the budget)`. 174 step rows, all ok: 147 ran, 27 memoized
(rows ending `ok (memoized)`; the review sets are 150 of the rows); no set over its cap, no step ended by the wall-clock limit, no cancelled or unstarted step; `proofs` ran (4.9 s, key
changed) and passed; `make check-roles` ok; Gradle: 42 Test tasks executed, 2 no-source (no MutationNativeTraceTest stop). The probe's factor stayed between 1.00 and 1.16; the 1-minute load
was 12.5 just before the second run started and 3.6 at its end (other lanes busy; `/proc/loadavg`). Counts under CLAUDE.md ("a gate that fails only over its budget counts: record its table and do not rerun it").

Raw: `make gate > build/gate-2.log 2>&1`, 2246541 bytes, sha256 `d3fcd05d9a12030e…`; not committed. The rows of its final table, without the probe readings:

```
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  0.1   1798.1      0.2
achates fixtures lint                        ok                  0.3   1797.9      0.5
achates fixtures build                       ok                  2.4   1797.6      2.2
achates fixtures list                        ok                  1.1   1795.1      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.1   1794.0      0.0
mutation runner self-test                    ok (memoized)       0.0        -        -
deep verdict judge self-test                 ok (memoized)       0.0        -        -
make check-promise                           ok                  0.0   1793.7      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1798.6      0.0
gradle build                                 ok                820.8   1797.9      2.9
golden IR and Lean of the fixtures           ok                  2.9    736.8      2.5
JDK/Kotlin model closure (49 roots)          ok                  2.8    721.8      2.2
make check-roles                             ok                  0.0    804.6      0.0
proofs                                       ok                  4.9   1450.0      1.5
review fixtures: C1-codecache-f1             ok                 30.0    994.9     23.9     1.08     22.1       68/54ms
review fixtures: C1-N1                       ok                 50.4   1083.9     26.8     1.09     24.4     186/151ms
review fixtures: C1-S2-f2                    ok                  5.8    727.9      4.1     1.04      3.9         7/4ms
review fixtures: C1-S4-f1                    ok                  9.5    746.5      8.1     1.03      7.8       19/15ms
review fixtures: C1-S4                       ok                 10.3    737.1      7.5     none      7.5       14/13ms
review fixtures: C1-S5-f1                    ok                 33.5   1249.2     19.7     1.11     17.7       74/64ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 27.7   1387.2     14.5     1.06     13.6       62/56ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.3   1452.0      0.1
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 22.0    976.6     18.3     1.08     16.9       47/37ms
review fixtures: M2-S1                       ok                  1.2   1004.1      1.0
review fixtures: M2-T1a                      ok                  0.1    976.8      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.6   1584.9      0.1
review fixtures: M2-T1e                      ok                  0.1   1632.9      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 30.2   1663.2     21.3     1.06     19.9       72/59ms
review fixtures: M2-T6a                      ok                 18.2    820.2     16.7     1.04     15.9       24/26ms
review fixtures: M3-D2spike                  ok                 29.2   1032.2     23.2     1.05     22.0       58/52ms
review fixtures: M3-R2                       ok                 13.7    839.2     10.7     1.04     10.3       21/18ms
review fixtures: M3-S1                       ok                 10.0    738.6     10.4     none     10.4        11/8ms
review fixtures: M3-T11                      ok                 16.9    773.9     10.2     1.09      9.3       36/34ms
review fixtures: M3-T12                      ok                 29.0    954.5     10.6     1.08      9.8       35/23ms
review fixtures: M3-T13a                     ok                 81.2   1445.0     29.9     1.06     28.1     128/110ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2    658.1      0.1     1.02      0.1         0/0ms
review fixtures: M3-T1a                      ok                 13.6    652.6     19.7
review fixtures: M3-T1c                      ok                 10.3    756.9     13.7     none     13.7       24/19ms
review fixtures: M3-T3a                      ok                 15.6    656.4     12.2
review fixtures: M3-T3b                      ok                 35.9    972.0     33.7     1.08     31.2       55/45ms
review fixtures: M3-T3c                      ok                  4.7   1584.0      1.5
review fixtures: M3-T4a                      ok                 67.4   1269.6     31.9     1.09     29.2     133/118ms
review fixtures: M3-T6                       ok                 50.7   1500.9     23.8     1.07     22.0       97/79ms
review fixtures: M4-F2                       ok                  6.9    659.6      5.6
review fixtures: M4-F4                       ok                 14.7    775.4     10.2
review fixtures: M4                          ok                 15.3    661.4     10.6
review fixtures: M4-T15a                     ok                  4.7    663.1      3.5
review fixtures: M4-T15b                     ok                  6.3    666.0      5.0
review fixtures: M4-T16b                     ok                  5.2    666.7      4.1
review fixtures: M4-T16c                     ok                 10.0    747.4      7.5     1.03      7.3       21/16ms
review fixtures: M4-T16d                     ok                 17.4    842.2     13.8     1.04     13.3       28/26ms
review fixtures: M4-T1a                      ok                  4.0    670.1      3.2
review fixtures: M4-T1c                      ok                  5.3    675.6      4.2
review fixtures: M4-T1d                      ok                 14.5    677.7     12.4
review fixtures: M4-T1e                      ok                  5.4    728.5      4.3     none      4.3         9/8ms
review fixtures: M4-T2a                      ok                 16.7    683.6     12.8
review fixtures: M4-T2b                      ok                 46.1    686.8     33.2
review fixtures: M4-T3a                      ok                 19.9    824.6     13.3     1.04     12.7       30/29ms
review fixtures: M4-T3b                      ok                  4.0    722.5      3.2     1.04      3.0         4/3ms
review fixtures: M4-T4a                      ok                 20.1    864.9     17.1     1.07     15.9       41/36ms
review fixtures: M4-T4b                      ok                 32.6   1027.7     23.1     1.05     21.9       69/65ms
review fixtures: M4-T6                       ok                 12.6    690.4     10.2
review fixtures: M4-T8e                      ok                 19.7    695.5     14.4
review fixtures: M5-deeprow-f1               ok                 12.8    759.2      9.4     none      9.4       32/24ms
review fixtures: M5-diffmemo                 ok                 15.2    844.7     12.1     none     12.1       30/27ms
review fixtures: M5-F3a                      ok                 19.1    825.3     13.1     1.04     12.5       30/29ms
review fixtures: M5-F3b-f1                   ok                  4.2    722.9      3.5     1.04      3.3         4/3ms
review fixtures: M5-F3b-f2                   ok                 14.8    776.7     17.3     1.09     15.8       32/29ms
review fixtures: M5-F3b-f3                   ok                 29.0   1033.3     29.3     1.05     27.8       58/52ms
review fixtures: M5-F3b                      ok                 46.7   1182.8     25.9     1.11     23.2       93/88ms
review fixtures: M5-F4                       ok                 30.0    717.1     23.2
review fixtures: M5-t0warm                   ok                  4.6    721.8      1.3     none      1.3         4/3ms
review fixtures: M5-T10a                     ok                 24.1    952.6      9.3     1.08      8.6       28/20ms
review fixtures: M5-T10b-port                ok                 19.0    857.2     14.7     1.07     13.6       39/37ms
review fixtures: M5-T1a                      ok                 12.9    760.5      8.3     none      8.3       30/22ms
review fixtures: M5-T1b                      ok                  3.8    726.5      3.2     1.04      3.0         5/2ms
review fixtures: M5-T1c                      ok                 15.7    813.6     12.9     1.04     12.3       21/21ms
review fixtures: M5-T1d-d3                   ok                 11.6    761.8      9.1     none      9.1       24/19ms
review fixtures: M5-T1d                      ok                 14.1    785.5     10.6     1.06     10.0       31/28ms
review fixtures: M5-T1-f1                    ok                 30.3   1002.6     24.1     1.07     22.5       69/59ms
review fixtures: M5-T1-f2                    ok                 13.9    709.4      8.8
review fixtures: M5-T2a                      ok                 24.2    714.9     18.9
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok                 51.4   1129.3     27.1     1.07     25.1     176/133ms
review fixtures: M5-T2d                      ok                  5.5    715.2      4.2
review fixtures: M5-T2-f1                    ok                 23.3    886.4     18.1     1.06     17.0       57/47ms
review fixtures: M5-T7b                      ok                  0.0    715.4      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  2.3    718.4      2.0     none      2.0         4/2ms
review fixtures: M6-F1b                      ok                 22.3    901.2     17.6     1.07     16.4       58/48ms
review fixtures: M6-F1                       ok                 12.3    801.9     12.2     none     12.2        11/7ms
review fixtures: M6-F2                       ok                 22.0    901.5     17.2     1.07     16.0       55/46ms
review fixtures: M6-F4                       ok                 32.5   1215.6     20.1     1.10     18.2       55/49ms
review fixtures: M6-F5                       ok                 26.8    928.4     21.2     1.04     20.3       65/54ms
review fixtures: M6-F6b                      ok                 51.2   1300.5     27.4     1.09     25.1       97/92ms
review fixtures: M6-F6                       ok                 23.8    925.3     20.5     1.04     19.7       62/54ms
review fixtures: M6-F7                       ok                 13.9    789.5     10.8     1.06     10.1       21/18ms
review fixtures: M6-flake2-f1                ok                 15.4    829.2     14.9     1.04     14.3       20/16ms
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok                 13.9    806.1      3.1     none      3.1        11/8ms
review fixtures: M6-flake7                   ok                 23.8    933.3     19.0     1.04     18.2       58/46ms
review fixtures: M6-flake8                   ok                 25.1    911.7     18.6     1.07     17.4       60/53ms
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok                 57.1   1363.5     30.0     1.10     27.1     136/134ms
review fixtures: M6-G4-r                     ok                 47.3   1176.8     26.6     1.08     24.5       92/84ms
review fixtures: M6-G4                       ok                 21.4    878.8     16.2     1.06     15.3       54/46ms
review fixtures: M6-G5                       ok                  6.8    733.8      5.6     none      5.6         9/9ms
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok                  0.6    715.7      0.5     none      0.5         0/0ms
review fixtures: M6-P1-f1-p7                 ok                 36.5   1306.2     17.4     1.11     15.6       74/68ms
review fixtures: M6-P1-f1                    ok                 24.1    936.0     20.0     1.04     19.2       53/41ms
review fixtures: M6-r12-f1                   ok                  0.3    715.9      0.2     none      0.2         0/0ms
review fixtures: M6-S1-f2                    ok                 91.4   1663.2     39.4     1.06     36.8     189/154ms
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f4                    ok                 31.2    964.8     12.7     1.08     11.7       43/35ms
review fixtures: M6-T1a                      ok                 32.5    716.4     29.3
review fixtures: M6-T1b                      ok                 19.1    858.5     15.2     1.07     14.2       40/36ms
review fixtures: M6-T1c                      ok                 28.0    980.8     20.6     1.08     19.1       57/45ms
review fixtures: M6-T1d                      ok                 49.8   1077.7     25.0     1.09     22.8     164/132ms
review fixtures: M6-T1e                      ok                 11.7    771.1      8.7     1.09      7.9       20/19ms
review fixtures: M6-T2a                      ok                 62.3   1514.5     26.8     1.07     24.8     129/108ms
review fixtures: M6-T2b                      ok                 14.5    804.4     11.6     none     11.6        12/9ms
review fixtures: M6-T2c                      ok                 20.7    879.3     16.3     1.06     15.4       51/44ms
review fixtures: M6-T2d-f1                   ok                 70.5   1571.7     40.5     1.09     37.2     178/158ms
review fixtures: M6-T2d                      ok                 51.7   1135.8     28.7     1.07     26.7     158/118ms
review fixtures: M6-T2f                      ok                 24.7    909.3     19.0     1.07     17.7       58/51ms
review fixtures: M6-T2g                      ok                 12.8    789.7     10.3     1.06      9.7       19/18ms
review fixtures: M6-T2h                      ok                  3.0    718.8      2.5     none      2.5         4/2ms
review fixtures: M6-T3a                      ok                 17.9    792.0     14.6     1.06     13.8       26/21ms
review fixtures: M6-T3b                      ok                 11.0    749.9      8.0     1.03      7.7       29/22ms
review fixtures: M6-T4a                      ok                 17.7    838.0     14.6     1.04     14.1       25/20ms
review fixtures: M6-T4b-f1                   ok                 19.3    884.4     16.6     1.06     15.6       49/39ms
review fixtures: M6-T4b                      ok                 58.4   1359.4     35.7     1.10     32.2     138/132ms
review fixtures: M6-T4c                      ok                 25.2   1202.1     13.8     1.10     12.5       47/44ms
review fixtures: M6-T4e                      ok                 42.3   1627.4     16.6     1.09     15.2       70/58ms
review fixtures: M6-T5                       ok                  4.7    726.8      3.4     1.04      3.3         6/3ms
review fixtures: M6-T6-act                   ok                 22.1   1003.0     17.0     1.07     15.8       48/43ms
review fixtures: M6-T6                       ok                 64.4   1579.2     28.2     1.09     25.8     172/153ms
review fixtures: M7-T1b                      ok                  1.8    718.6      1.5     none      1.5         1/0ms
review fixtures: M7-T8                       ok                 20.4    862.8     14.8     1.07     13.7       45/38ms
review fixtures: M8-F1                       ok                  0.0    716.6      0.0     none      0.0         1/0ms
review fixtures: M8-T1b                      ok                  8.9    746.2      6.4     1.03      6.1       18/14ms
review fixtures: M8-T5e                      ok                  9.0    737.1      5.7     none      5.7       13/12ms
review fixtures: M8-T5i                      ok (memoized)       0.0        -        -
review fixtures: M8-T5j                      ok (memoized)       0.0        -        -
review fixtures: M8-T5l                      ok (memoized)       0.0        -        -
review fixtures: M8-T5n                      ok (memoized)       0.0        -        -
build of generated code                      ok                528.4   1663.2    728.9
keys: the proof's reading of the reports     ok                 12.1    797.7     10.7
conformance --profile quick                  ok                  5.1   1632.6      3.9
determinism check (extract, lean twice, cmp) ok                 64.1   1451.5     20.9
near-miss quick (11 programs, all compilers) ok                  1.1    657.7      0.9
diff --profile quick, fixtures + generated   ok                 58.9   1134.7     99.3
evidence --all                               ok                 43.3   1075.6     79.3
coverage rule (achates coverage)             ok                  1.7   1794.0      0.9
licenses of the public fixtures (achates licenses check) ok                  4.7   1794.0      2.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok                 44.9    633.9     23.3     none     23.3         1/0ms
review fixtures: M5-T10b                     ok                 59.5    634.3     22.1     none     22.1         1/0ms
```
