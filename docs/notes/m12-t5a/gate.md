# Finished-tree gate at `bdd00a551`

Command: `make gate > build/m12-t5a/resume/gate.log 2>&1`, once, in the
foreground, lane T (cores 0,2,4,6). Make exit 2: wall limit, **accepted under
AGENTS.md's busy-host/progress rule**. No gate rerun.

187 steps passed (17 memoized), including all 165 review rows; no assertion
failure or set over its cap. Generated-code compilation reached the 1,800.5 s
tier wall limit while making progress: the captured process tree at the limit
has `clang` compiling `kotlinc/kotlin/spec/StaticTableLong/Main.c` and `ld.lld`
linking `kotlinc/kotlin/spec/StaticTableLinksOther/main`. Host load 4.65 at the
end; earlier persisted samples include 11.22. CPU/judged 6,923.4/2,400 s,
factor 1.00, Q=4/1. The build row ran 1,588.7 s after earlier work consumed
the tier's first 211 s.

**Not started because of that limit:** keys report reading, quick differential
testing over fixtures/generated inputs, and `evidence --all`. Their owner is
builder (the runner scripts); this records unfinished work under the allowed
limit exception, not a test pass for those rows. Gradle completed successfully
in 801.2 s; its earlier wrapper-CPU stall diagnostic is not a failure (work was
in its daemon/test worker). No MutationNativeTraceTest/M6-flake3 stop occurred.

Raw log stays under build: 321,684 bytes, SHA-256
`2b6db14b20389f8e9117e71dbc0bb9cc5d4ea6324841523af23c21b2f60318fb`. Re-run the command to regenerate it. Detailed process
diagnostics and sampled loads are under `build/m12-t5a/resume/gate-*`.
The final table below omits only the interleaved raw stack dumps.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.7   1799.4      1.0
content hash of the checkout                 ok                  0.9        -        -
install the achates command                  ok                  0.1   1797.2      0.2
achates fixtures lint                        ok                  0.3   1797.0      0.5
achates fixtures build                       ok                  1.2   1796.6      2.2
achates fixtures list                        ok                  1.0   1795.3      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.2   1794.2      0.0
mutation runner self-test                    ok                 48.1   1793.9     52.1
deep verdict judge self-test                 ok                  1.3   1745.7      1.2
make check-promise                           ok                  0.0   1744.3      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.7      0.0
gradle build                                 ok                801.2   1797.0      3.3
coverage rule (achates coverage)             ok                  2.0   1794.2      0.9
licenses of the public fixtures (achates licenses check) ok                  5.2   1794.2      2.3
build of generated code                      OVER LIMIT       1588.7   1588.7     38.5
keys: the proof's reading of the reports     not started           -        -        -
golden IR and Lean of the fixtures           ok                  4.7    281.3      3.0
JDK/Kotlin model closure (49 roots)          ok                  3.7    253.2      2.2
make check-roles                             ok                 10.0    542.6      4.3
proofs                                       ok                 24.0   1330.0     13.0
review fixtures: M8-T7-r9                    ok                 36.9    897.0     20.3     1.08     18.7             -
review fixtures: M8-T7-r8                    ok                  0.1    238.4      0.0     none      0.0             -
review fixtures: M8-T7-r7                    ok                  0.1    238.2      0.1     none      0.1             -
review fixtures: M8-T7-r6                    ok                  2.0    244.5      1.1     none      1.1             -
review fixtures: M8-T7-r5                    ok                 39.4    869.5     20.6     1.10     18.6             -
review fixtures: M8-T7-r12                   ok                  3.3    252.1      2.1     none      2.1             -
review fixtures: M8-T7-r11                   ok                  0.0    238.1      0.0     none      0.0             -
review fixtures: M8-T7-r10                   ok                  2.2    244.2      1.6     none      1.6             -
review fixtures: M8-T5u                      ok                 11.5    407.6      5.8     none      5.8             -
review fixtures: M8-T5t                      ok                  4.6    249.3      2.7     none      2.7             -
review fixtures: M8-T5q                      ok                  5.8    279.6      2.9     none      2.9             -
review fixtures: M8-T5n                      ok                 63.4   1494.7     31.3     1.09     28.6             -
review fixtures: M8-T5l                      ok                  3.6    242.3      1.8     1.08      1.7             -
review fixtures: M8-T5j                      ok                  9.2    329.5      3.9     1.12      3.5             -
review fixtures: M8-T5i                      ok                  4.8    277.2      2.7     none      2.7             -
review fixtures: M8-T5e                      ok                 10.6    301.6      6.0     none      6.0             -
review fixtures: M8-T3c                      ok                 19.1    453.6     11.6     1.11     10.5             -
review fixtures: M8-T3b                      ok                 16.3    320.0      8.8     1.08      8.1             -
review fixtures: M8-T3a                      ok                 18.7    407.1     10.4     1.11      9.3             -
review fixtures: M8-T1b                      ok                 12.9    300.9      6.8     none      6.8             -
review fixtures: M8-F1                       ok                  0.0    237.9      0.0     none      0.0             -
review fixtures: M7-T8                       ok                 18.4    511.0     14.7     1.02     14.4             -
review fixtures: M7-T1b                      ok                  2.8    242.0      1.5     1.08      1.4             -
review fixtures: M6-T6                       ok                 45.2    914.9     28.7     1.08     26.5             -
review fixtures: M6-T6-act                   ok                 30.5    639.8     18.3     1.10     16.5             -
review fixtures: M6-T5                       ok                  6.6    264.2      3.6     1.08      3.3             -
review fixtures: M6-T4e                      ok                 28.4    683.9     16.8     1.13     14.8             -
review fixtures: M6-T4c                      ok                 36.8    597.2     23.9     1.07     22.2             -
review fixtures: M6-T4b                      ok                 55.0   1430.4     40.6     1.10     36.6             -
review fixtures: M6-T4b-f1                   ok                 26.1    626.9     19.3     1.10     17.5             -
review fixtures: M6-T4a                      ok                 25.1    536.3     14.7     1.10     13.3             -
review fixtures: M6-T3b                      ok                 15.2    349.3      8.6     1.10      7.8             -
review fixtures: M6-T3a                      ok                 16.7    478.6     14.7     1.02     14.3             -
review fixtures: M6-T2h                      ok                  4.2    248.6      2.6     none      2.6             -
review fixtures: M6-T2g                      ok                 16.5    397.7     10.9     1.11      9.7             -
review fixtures: M6-T2f                      ok                 32.7    780.8     19.9     1.10     18.1             -
review fixtures: M6-T2d                      ok                 44.6   1137.9     28.8     1.09     26.3             -
review fixtures: M6-T2d-f1                   ok                 48.3   1250.9     40.2     1.07     37.4             -
review fixtures: M6-T2c                      ok                 26.2    579.2     17.3     1.07     16.1             -
review fixtures: M6-T2b                      ok                 21.8    448.6     12.0     1.11     10.8             -
review fixtures: M6-T2a                      ok                 45.3   1128.6     26.8     1.09     24.5             -
review fixtures: M6-T1e                      ok                 14.5    316.3      9.0     1.08      8.3             -
review fixtures: M6-T1d                      ok                 42.4    909.7     25.3     1.08     23.4             -
review fixtures: M6-T1c                      ok                 35.2    750.2     21.6     1.08     19.9             -
review fixtures: M6-T1b                      ok                 26.9    532.4     16.1     1.10     14.6             -
review fixtures: M6-T1a                      ok                 45.5   1093.0     30.7
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f2                    ok (memoized)       0.0        -        -
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1                    ok                 34.2    747.4     20.6     1.08     18.9             -
review fixtures: M6-P1-f1-p7                 ok                 32.3    682.6     17.6     1.08     16.2             -
review fixtures: M6-P1-f1-mw                 ok                  0.9    237.8      0.6     none      0.6             -
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-G5                       ok                  9.3    290.8      5.8     1.10      5.3             -
review fixtures: M6-G4                       ok                 27.5    570.3     16.7     1.07     15.6             -
review fixtures: M6-G4-r                     ok                 47.9   1083.1     26.8     1.07     24.9             -
review fixtures: M6-G3                       ok                 55.4   1306.8     29.9     1.09     27.3             -
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-flake7                   ok                 32.1    716.1     20.3     1.08     18.6             -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-F7                       ok                 19.8    438.6     11.3     1.11     10.2             -
review fixtures: M6-F6                       ok                 31.0    679.3     22.0     1.08     20.2             -
review fixtures: M6-F6b                      ok                 44.9   1227.7     27.9     1.10     25.2             -
review fixtures: M6-F5                       ok                 34.6    782.3     22.1     1.10     20.1             -
review fixtures: M6-F4                       ok                 31.6    747.9     20.0     1.08     18.4             -
review fixtures: M6-F2                       ok                 27.8    625.2     18.0     1.10     16.3             -
review fixtures: M6-F1                       ok                 18.7    434.3     12.7     none     12.7             -
review fixtures: M6-F1b                      ok                 29.8    655.3     18.4     1.08     16.9             -
review fixtures: M5-T8-f1                    ok                  3.4    241.7      2.2     1.08      2.0             -
review fixtures: M5-T7b                      ok                  0.0    237.6      0.0     none      0.0             -
review fixtures: M5-T2-f1                    ok                 29.6    609.0     18.9     1.09     17.3             -
review fixtures: M5-T2d                      ok                  0.3    237.3      0.1
review fixtures: M5-T2c                      ok                 43.7   1047.4     28.1     1.07     26.2             -
review fixtures: M5-T2b                      ok                 11.2    291.1      6.0     1.10      5.4             -
review fixtures: M5-T2a                      ok                 32.1    714.9     19.5
review fixtures: M5-T1-f2                    ok                 17.7    395.8      9.3
review fixtures: M5-T1-f1                    ok                 43.0    867.2     25.4     1.10     23.0             -
review fixtures: M5-T1d                      ok                 18.5    388.3     11.5     1.09     10.5             -
review fixtures: M5-T1d-d3                   ok                 15.4    364.9     10.1     1.10      9.2             -
review fixtures: M5-T1c                      ok                 19.8    473.6     13.8     1.10     12.5             -
review fixtures: M5-T1b                      ok                  5.0    264.0      3.4     1.08      3.1             -
review fixtures: M5-T1a                      ok                 14.5    360.9      8.7     1.10      7.9             -
review fixtures: M5-T10b-port                ok                 23.8    560.2     15.2     1.14     13.3             -
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                 44.6   1182.7     26.8
review fixtures: M5-F3b                      ok                 49.4   1178.3     27.8     1.10     25.3             -
review fixtures: M5-F3b-f3                   ok                 40.2    823.2     32.1     1.12     28.6             -
review fixtures: M5-F3b-f2                   ok                 19.2    426.6     18.4     1.12     16.4             -
review fixtures: M5-F3b-f1                   ok                  7.7    272.1      4.6     none      4.6             -
review fixtures: M5-F3a                      ok                 12.3    505.3     13.5     1.02     13.3             -
review fixtures: M5-diffmemo                 ok                 23.4    502.7     11.9     1.02     11.7             -
review fixtures: M5-deeprow-f1               ok                 15.9    381.0      9.8     1.09      8.9             -
review fixtures: M4-T8e                      ok                  0.3    236.8      0.1
review fixtures: M4-T6                       ok                 18.8    350.0     11.0
review fixtures: M4-T4b                      ok                 42.2   1393.5     24.9     1.11     22.3             -
review fixtures: M4-T4a                      ok                 36.5    859.9     25.8     1.10     23.4             -
review fixtures: M4-T3b                      ok                  6.3    260.3      3.4     none      3.4             -
review fixtures: M4-T3a                      ok                 23.7    472.5     13.8     1.10     12.5             -
review fixtures: M4-T2b                      ok                 67.8   1375.1     35.9
review fixtures: M4-T2a                      ok                  0.7    526.0      0.5
review fixtures: M4-T1e                      ok                  7.9    268.4      4.5     1.08      4.1             -
review fixtures: M4-T1d                      ok                 18.8    492.1     12.5
review fixtures: M4-T1c                      ok                  0.2    264.7      0.1
review fixtures: M4-T1a                      ok                  5.3    258.7      3.4
review fixtures: M4-T16d                     ok                 22.8    461.7     14.6     1.10     13.1             -
review fixtures: M4-T16c                     ok                 14.6    315.6      7.9     1.08      7.3             -
review fixtures: M4-T16b                     ok                  0.2    264.3      0.1
review fixtures: M4-T15b                     ok                  7.9    276.5      5.4
review fixtures: M4-T15a                     ok                  5.2    257.4      3.6
review fixtures: M4                          ok                 20.3    418.2     11.8
review fixtures: M4-F4                       ok                 17.0    378.0     10.9
review fixtures: M4-F2                       ok                  0.5    273.7      0.3
review fixtures: M3-T6                       ok                 38.2    788.7     24.0     1.10     21.8             -
review fixtures: M3-T4a                      ok                 60.5   1454.1     36.5     1.10     32.9             -
review fixtures: M3-T3c                      ok                 60.3   1305.7     32.8
review fixtures: M3-T18                      ok                  0.3    236.8      0.2     none      0.2             -
review fixtures: M3-T16b                     ok                 23.1    650.2     13.6     1.10     12.2             -
review fixtures: M3-T13a                     ok                 93.4   1588.7     40.5     1.07     37.8             -
review fixtures: M3-T11                      ok                 21.4    525.0     12.4     1.10     11.2             -
review fixtures: M3-S1                       ok                 14.9    346.3     12.0     none     12.0             -
review fixtures: M3-D2spike                  ok                 41.0    830.0     25.2     1.12     22.5             -
review fixtures: M2-T6a                      ok                 15.9    490.1     16.9     1.02     16.4             -
review fixtures: M2-T3b                      ok                 37.1   1498.0     25.3     1.12     22.5             -
review fixtures: M2-T3a                      ok                 14.4   1035.0      8.7     none      8.7             -
review fixtures: M2-T1e                      ok                  0.3   1495.1      0.1
review fixtures: M2-T1d                      ok                  1.1   1455.4      0.1
review fixtures: M2-S1                       ok                 26.8    552.8     20.9
review fixtures: M1-T3                       ok                 10.9    908.2      6.6     none      6.6             -
review fixtures: M1-T1d                      ok                  0.2   1351.1      0.1
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-S2                       ok                  8.0    648.0      7.7     none      7.7             -
review fixtures: M1-S1                       ok                 23.8   1202.4     14.7     1.10     13.3             -
review fixtures: M12-T4                      ok                 44.5   1020.4     28.8     1.07     26.8             -
review fixtures: M12-T3                      ok                 10.5    287.8      7.0     1.10      6.3             -
review fixtures: M12-T2b                     ok                  2.8    238.9      1.9     none      1.9             -
review fixtures: M12-T10b                    ok                  8.0    273.0      5.2     none      5.2             -
review fixtures: M12-F1                      ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok                 20.4   1350.6     11.5     1.12     10.2             -
review fixtures: M0-T5                       ok                 16.8   1245.0      9.5     1.07      8.9             -
review fixtures: M0-T4                       ok                  7.5    415.3      4.5     1.12      4.0             -
review fixtures: M0-T3b                      ok                  4.0    333.7      1.8     none      1.8             -
review fixtures: C1-S5-f1                    ok                 30.0    600.6     19.8     1.09     18.1             -
review fixtures: C1-S4                       ok                 12.3    303.6      7.8     none      7.8             -
review fixtures: C1-S4-f1                    ok                 15.3    331.1      8.6     1.12      7.6             -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-N1                       ok                 44.7   1003.4     27.4     1.10     24.7             -
review fixtures: C1-codecache-f1             ok                 42.7    824.1     25.3     1.10     23.0             -
conformance --profile quick                  ok                  5.1   1460.8      3.9
determinism check (extract, lean twice, cmp) ok                 90.4   1588.6    115.9
near-miss quick (11 programs, all compilers) ok                  3.6    245.8      2.3
review fixtures: M6-S1-f4                    ok                 52.5    962.4     13.9     1.10     12.5             -
review fixtures: M6-flake8                   ok                 33.3    712.9     19.5     1.08     18.0             -
review fixtures: M6-flake6                   ok (memoized)       0.0        -        -
review fixtures: M5-t0warm                   ok                  7.7    253.7      1.4     none      1.4             -
review fixtures: M3-T3b                      ok                 50.3    958.6     35.2     1.10     31.8             -
review fixtures: M3-T3a                      ok                  0.2    236.3      0.1
review fixtures: M3-T1c                      ok                 14.7    331.1     14.5     1.12     12.9             -
review fixtures: M3-T1a                      ok                  0.3    418.6      0.1
review fixtures: M3-T12                      ok                 60.6    975.6     11.7     1.10     10.6             -
review fixtures: M3-R2                       ok                 19.6    369.7     10.9     1.10      9.9             -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1a                      ok                  0.4    995.6      0.1
review fixtures: M1-T6                       ok                 32.3    994.9     22.8     1.11     20.4             -
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
diff --profile quick, fixtures + generated   not started           -        -        -
evidence --all                               not started           -        -        -
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    211.3  took   1.4  cpu   0.9  factor 1.07
  at    232.7  took   1.4  cpu   0.9  factor 1.10
  at    254.2  took   2.2  cpu   0.9  factor 1.15
  at    276.4  took   2.7  cpu   0.9  factor 1.17
  at    299.1  took   1.6  cpu   0.9  factor 1.12
  at    320.8  took   2.3  cpu   0.9  factor 1.12
  at    343.1  took   1.6  cpu   0.9  factor 1.09
  at    364.8  took   5.4  cpu   0.9  factor 1.10
  at    390.3  took   1.4  cpu   0.9  factor 1.11
  at    411.7  took   1.4  cpu   0.9  factor 1.11
  at    433.2  took   1.4  cpu   0.9  factor 1.11
  at    454.7  took   1.8  cpu   0.9  factor 1.12
  at    476.5  took   1.8  cpu   0.9  factor 1.12
  at    498.3  took   2.2  cpu   0.9  factor 1.12
  at    520.5  took   1.4  cpu   0.9  factor 1.09
  at    542.0  took   1.5  cpu   0.9  factor 1.09
  at    563.5  took   1.3  cpu   0.9  factor 1.07
  at    584.9  took   1.8  cpu   0.9  factor 1.13
  at    606.7  took   1.4  cpu   0.9  factor 1.10
  at    628.1  took   1.5  cpu   0.9  factor 1.10
  at    649.7  took   1.6  cpu   0.9  factor 1.10
  at    671.4  took   1.4  cpu   0.9  factor 1.09
  at    692.8  took   1.7  cpu   0.9  factor 1.10
  at    714.6  took   1.8  cpu   0.9  factor 1.12
  at    736.5  took   1.5  cpu   0.9  factor 1.07
  at    758.0  took   1.5  cpu   0.9  factor 1.09
  at    779.6  took   1.5  cpu   0.9  factor 1.07
  at    801.2  took   1.7  cpu   0.9  factor 1.10
  at    822.9  took   1.7  cpu   0.9  factor 1.11
  at    844.8  took   1.7  cpu   0.9  factor 1.10
  at    866.5  took   1.6  cpu   0.9  factor 1.12
  at    888.2  took   1.4  cpu   0.9  factor 1.11
  at    909.6  took   1.4  cpu   0.9  factor 1.08
  at    931.1  took   1.2  cpu   0.9  factor 1.11
  at    952.4  took   1.3  cpu   0.9  factor 1.10
  at    973.8  took   1.6  cpu   0.9  factor 1.12
  at    995.4  took   2.3  cpu   0.9  factor 1.12
  at   1017.8  took   2.0  cpu   0.9  factor 1.10
  at   1039.8  took   1.7  cpu   0.9  factor 1.10
  at   1061.6  took   1.3  cpu   0.9  factor 1.08
  at   1083.0  took   1.5  cpu   0.9  factor 1.10
  at   1104.6  took   1.2  cpu   0.9  factor 1.08
  at   1125.8  took   1.7  cpu   0.9  factor 1.13
  at   1147.5  took   1.7  cpu   0.9  factor 1.08
  at   1169.3  took   1.6  cpu   0.9  factor 1.10
  at   1191.0  took   1.4  cpu   0.9  factor 1.10
  at   1212.5  took   1.7  cpu   0.9  factor 1.09
  at   1234.2  took   1.5  cpu   0.9  factor 1.07
  at   1255.8  took   1.7  cpu   0.9  factor 1.14
  at   1277.6  took   1.6  cpu   0.9  factor 1.10
  at   1299.3  took   1.5  cpu   0.8  factor 1.02
  at   1320.8  took   0.8  cpu   0.8  factor 1.02
  at   1341.7  took   1.4  cpu   0.9  factor 1.10
  at   1363.2  took   1.5  cpu   0.9  factor 1.11
  at   1384.7  took   1.6  cpu   0.9  factor 1.12
  at   1406.4  took   1.7  cpu   0.9  factor 1.11
  at   1428.2  took   1.4  cpu   0.9  factor 1.09
  at   1449.6  took   1.5  cpu   0.9  factor 1.10
  at   1471.2  took   2.2  cpu   0.9  factor 1.12
  at   1493.4  took   1.4  cpu   0.9  factor 1.08
  at   1514.9  took   1.5  cpu   0.9  factor 1.10
  at   1536.5  took   1.7  cpu   0.9  factor 1.08
  at   1558.2  took   1.4  cpu   0.9  factor 1.08
  at   1579.7  took   0.7  cpu   0.9  factor 1.07
  at   1600.5  took   1.2  cpu   0.9  factor 1.11
  at   1621.7  took   1.0  cpu   0.9  factor 1.06
  at   1642.8  took   1.0  cpu   0.9  factor 1.07
  at   1663.9  took   1.0  cpu   0.9  factor 1.10
  at   1684.9  took   0.9  cpu   0.9  factor 1.08
  at   1705.9  took   1.0  cpu   0.9  factor 1.13
  at   1727.0  took   0.7  cpu   0.9  factor 1.08
  at   1747.7  took   0.7  cpu   0.8  factor 1.05
  at   1768.4  took   1.1  cpu   0.9  factor 1.09
  at   1789.6  took   0.9  cpu   0.9  factor 1.07
total FAILED, wall-clock limit wall=1800.5 limit=1800 C=6923.4 f=1.00 judged=6923.4 Q=4/1 S=2400.0 tier=gate host-load=4.65
```
