# M8-T5t round 3: gate and evidence

One foreground run, assigned cores 8,10, `cpu.max = 200000 100000`.
No budget, share, wall limit, probe setting or input count changed.

Command:
`LC_ALL=en_US.UTF-8 LANG=en_US.UTF-8 make gate > build/m8-t5t-r3-gate.log 2>&1`.
Started 2026-10-27T22:02:44Z; initial load `1.21 0.86 1.59 2/1171 14579`.
Final load: `4.11 4.73 3.96 2/1169 360507`.
All 178 step rows ok: 84 ran, 94 memoized; all 152 review sets ok.
The M8-T5t set ran: all 64 cases and source pins passed.
Gradle reports `44 Test tasks: 42 executed, 2 no-source`.
No cap exceeded, no limit stop, no stall diagnostic.
Make exits 2 solely over budget: wall 1017.1 s, judged CPU 1973.7 s
against the assigned two-core share 1200 s, factor 1.00; wall limit 1800 s.
This counts under CLAUDE.md's rule and is not rerun.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.3      0.0
lake callers (scripts/lake.sh --census)      ok                  0.1   1799.3      0.1
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  0.6   1797.9      0.6
achates fixtures lint                        ok                  0.5   1797.2      0.5
achates fixtures build                       ok                  2.3   1796.7      2.1
achates fixtures list                        ok                  1.1   1794.4      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.2   1793.1      0.0
mutation runner self-test                    ok                 56.9   1792.9     44.9
deep verdict judge self-test                 ok                  1.1   1735.9      0.9
make check-promise                           ok                  0.0   1734.8      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1798.3      0.0
gradle build                                 ok                878.8   1797.2      2.9
golden IR and Lean of the fixtures           ok                  2.4    804.8      2.4
JDK/Kotlin model closure (49 roots)          ok                  2.2    795.2      2.2
make check-roles                             ok                  0.1    837.4      0.1
proofs                                       ok (memoized)       0.0        -        -
review fixtures: C1-codecache-f1             ok (memoized)       0.0        -        -
review fixtures: C1-N1                       ok (memoized)       0.0        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok (memoized)       0.0        -        -
review fixtures: C1-S5-f1                    ok                 30.5   1092.4     18.5     1.02     18.0       50/34ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 19.7   1237.2     14.0     1.04     13.4       49/36ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.2   1327.2      0.1
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 20.5    918.2     17.2     1.06     16.2       31/18ms
review fixtures: M2-S1                       ok                 17.8    919.2     18.5
review fixtures: M2-T1a                      ok                  0.1    918.4      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.1   1431.5      0.1
review fixtures: M2-T1e                      ok                  0.1   1437.1      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok                 20.8    974.5     16.8     1.08     15.4       34/22ms
review fixtures: M3-D2spike                  ok                 35.2   1184.1     22.9     1.06     21.5       58/42ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                  9.4    814.4     10.4     1.07      9.6        12/8ms
review fixtures: M3-T11                      ok                  8.5    822.9      7.9     none      7.9         6/4ms
review fixtures: M3-T12                      ok                 24.2    875.8     10.5     1.05     10.0       17/11ms
review fixtures: M3-T13a                     ok                 59.8   1431.3     31.1     1.05     29.6       89/62ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2    788.9      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                  0.2    788.2      0.1
review fixtures: M3-T1c                      ok                 11.5    834.7     13.7     1.05     13.0       21/11ms
review fixtures: M3-T3a                      ok                  0.1    788.5      0.1
review fixtures: M3-T3b                      ok                 35.1    901.1     34.5     1.05     32.6       28/20ms
review fixtures: M3-T3c                      ok                 36.2   1010.9     24.9
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok                 38.1   1275.5     22.7     1.06     21.4       77/55ms
review fixtures: M4-F2                       ok                  0.3    788.9      0.3
review fixtures: M4-F4                       ok                 13.9    837.1     10.0
review fixtures: M4                          ok                  0.1    789.2      0.1
review fixtures: M4-T15a                     ok                  3.6    798.9      3.5
review fixtures: M4-T15b                     ok                  0.1    789.2      0.1
review fixtures: M4-T16b                     ok                  0.1    789.4      0.1
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  0.1    789.5      0.1
review fixtures: M4-T1c                      ok                  0.1    789.7      0.1
review fixtures: M4-T1d                      ok                  0.1    789.9      0.1
review fixtures: M4-T1e                      ok (memoized)       0.0        -        -
review fixtures: M4-T2a                      ok                  0.4    790.2      0.4
review fixtures: M4-T2b                      ok                  0.1    790.2      0.1
review fixtures: M4-T3a                      ok                 14.6    934.1     13.0     none     13.0       26/15ms
review fixtures: M4-T3b                      ok                  3.2    802.4      3.2     none      3.2         7/5ms
review fixtures: M4-T4a                      ok (memoized)       0.0        -        -
review fixtures: M4-T4b                      ok                 33.1   1217.4     22.6     1.08     20.7       70/48ms
review fixtures: M4-T6                       ok                  0.1    790.4      0.1
review fixtures: M4-T8e                      ok                  0.1    790.4      0.1
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok                 13.7    851.3     13.1     1.05     12.5        19/9ms
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                  1.3    792.5      1.3
review fixtures: M5-t0warm                   ok                  3.2    798.0      1.3     none      1.3         2/2ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok (memoized)       0.0        -        -
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok (memoized)       0.0        -        -
review fixtures: M5-T1d-d3                   ok                  9.2    823.0      9.0     none      9.0         7/5ms
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  0.1    790.7      0.1
review fixtures: M5-T2a                      ok                  0.1    790.7      0.1
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok (memoized)       0.0        -        -
review fixtures: M5-T2d                      ok                  0.1    791.0      0.1
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok                  0.0    791.0      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  2.0    794.8      2.0     none      2.0         2/0ms
review fixtures: M6-F1b                      ok (memoized)       0.0        -        -
review fixtures: M6-F1                       ok (memoized)       0.0        -        -
review fixtures: M6-F2                       ok (memoized)       0.0        -        -
review fixtures: M6-F4                       ok (memoized)       0.0        -        -
review fixtures: M6-F5                       ok (memoized)       0.0        -        -
review fixtures: M6-F6b                      ok (memoized)       0.0        -        -
review fixtures: M6-F6                       ok (memoized)       0.0        -        -
review fixtures: M6-F7                       ok (memoized)       0.0        -        -
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok (memoized)       0.0        -        -
review fixtures: M6-flake7                   ok (memoized)       0.0        -        -
review fixtures: M6-flake8                   ok                 20.4    865.8     18.8     1.05     17.9       23/14ms
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok (memoized)       0.0        -        -
review fixtures: M6-G4-r                     ok (memoized)       0.0        -        -
review fixtures: M6-G4                       ok (memoized)       0.0        -        -
review fixtures: M6-G5                       ok (memoized)       0.0        -        -
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-p7                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1                    ok (memoized)       0.0        -        -
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-S1-f2                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f4                    ok                 21.4    897.4     12.1     1.06     11.4       19/14ms
review fixtures: M6-T1a                      ok                  0.1    791.2      0.1
review fixtures: M6-T1b                      ok (memoized)       0.0        -        -
review fixtures: M6-T1c                      ok (memoized)       0.0        -        -
review fixtures: M6-T1d                      ok (memoized)       0.0        -        -
review fixtures: M6-T1e                      ok (memoized)       0.0        -        -
review fixtures: M6-T2a                      ok                 44.0   1371.4     25.6     1.05     24.2      101/69ms
review fixtures: M6-T2b                      ok (memoized)       0.0        -        -
review fixtures: M6-T2c                      ok (memoized)       0.0        -        -
review fixtures: M6-T2d-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T2d                      ok (memoized)       0.0        -        -
review fixtures: M6-T2f                      ok (memoized)       0.0        -        -
review fixtures: M6-T2g                      ok                 10.5    845.3     10.2     none     10.2        11/5ms
review fixtures: M6-T2h                      ok (memoized)       0.0        -        -
review fixtures: M6-T3a                      ok                 19.3    953.6     14.4     1.08     13.3       28/22ms
review fixtures: M6-T3b                      ok (memoized)       0.0        -        -
review fixtures: M6-T4a                      ok (memoized)       0.0        -        -
review fixtures: M6-T4b-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T4b                      ok (memoized)       0.0        -        -
review fixtures: M6-T4c                      ok                 22.6   1033.6     13.3     1.09     12.1       24/18ms
review fixtures: M6-T4e                      ok                 25.2   1117.8     15.5     1.05     14.6       26/17ms
review fixtures: M6-T5                       ok (memoized)       0.0        -        -
review fixtures: M6-T6-act                   ok                 27.9   1061.7     17.1     1.04     16.3       45/23ms
review fixtures: M6-T6                       ok                 51.0   1326.7     29.2     1.05     27.8      108/69ms
review fixtures: M7-T1b                      ok (memoized)       0.0        -        -
review fixtures: M7-T8                       ok (memoized)       0.0        -        -
review fixtures: M8-F1                       ok                  0.0    791.4      0.0     none      0.0         0/0ms
review fixtures: M8-T1b                      ok                  6.8    805.1      6.3     none      6.3         8/5ms
review fixtures: M8-T5e                      ok                  8.4    813.5      5.7     1.07      5.3        11/8ms
review fixtures: M8-T5i                      ok (memoized)       0.0        -        -
review fixtures: M8-T5j                      ok (memoized)       0.0        -        -
review fixtures: M8-T5l                      ok (memoized)       0.0        -        -
review fixtures: M8-T5n                      ok (memoized)       0.0        -        -
review fixtures: M8-T5q                      ok (memoized)       0.0        -        -
review fixtures: M8-T5t                      ok                  1.0    792.7      1.2     none      1.2         0/0ms
build of generated code                      ok                 46.7   1631.3     43.8
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  5.2   1436.9      3.7
determinism check (extract, lean twice, cmp) ok                 30.6   1148.6     18.9
near-miss quick (11 programs, all compilers) ok                  0.7    788.5      0.7
diff --profile quick, fixtures + generated   ok                 80.5   1584.3     94.8
evidence --all                               ok                 66.5   1503.7     76.7
coverage rule (achates coverage)             ok                  2.7   1793.2      0.9
licenses of the public fixtures (achates licenses check) ok                  7.5   1793.1      2.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -      3.9
the gate's own shell                         accounting            -        -   1151.7
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=200000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.6  cpu   0.8  factor 1.00
  at    362.8  took   1.2  cpu   0.9  factor 1.07
  at    384.1  took   1.5  cpu   0.8  factor 1.05
  at    405.6  took   1.6  cpu   0.9  factor 1.09
  at    427.3  took   1.9  cpu   0.9  factor 1.08
  at    449.2  took   1.8  cpu   0.9  factor 1.09
  at    471.1  took   1.7  cpu   0.8  factor 1.05
  at    492.8  took   2.2  cpu   0.9  factor 1.07
  at    515.2  took   1.7  cpu   0.8  factor 1.05
  at    536.9  took   2.1  cpu   0.9  factor 1.09
  at    559.0  took   1.6  cpu   0.9  factor 1.06
  at    580.6  took   1.3  cpu   0.8  factor 1.04
  at    602.0  took   1.6  cpu   0.9  factor 1.08
  at    623.7  took   1.7  cpu   0.9  factor 1.06
  at    645.5  took   1.7  cpu   0.8  factor 1.06
  at    667.2  took   1.7  cpu   0.9  factor 1.09
  at    689.0  took   1.7  cpu   0.8  factor 1.05
  at    710.7  took   1.5  cpu   0.8  factor 1.02
  at    732.3  took   1.3  cpu   0.9  factor 1.06
  at    753.6  took   1.4  cpu   0.8  factor 1.04
  at    775.1  took   1.7  cpu   0.9  factor 1.09
  at    796.9  took   1.7  cpu   0.9  factor 1.09
  at    818.7  took   1.6  cpu   0.9  factor 1.07
  at    840.3  took   1.3  cpu   0.9  factor 1.08
  at    861.6  took   1.5  cpu   0.9  factor 1.08
  at    883.2  took   1.3  cpu   0.9  factor 1.06
  at    904.6  took   1.4  cpu   0.9  factor 1.06
  at    926.0  took   1.4  cpu   0.8  factor 1.05
  at    947.5  took   1.1  cpu   0.8  factor 1.05
  at    968.7  took   1.7  cpu   0.8  factor 1.05
  at    990.4  took   1.7  cpu   0.9  factor 1.07
  at   1012.2  took   0.8  cpu   0.9  factor 1.06
  at   1017.1  took   0.6  cpu   0.9  factor 1.06
total FAILED, over budget wall=1017.1 budget=600 limit=1800.0 C=1973.7 f=1.00 judged=1973.7 Q=2/1 S=1200.0 (wall over the budget)
```

## Raw evidence

Not committed. Commands and interpretation are in `m8-t5t-r3.md`.
The real-Lake reproducer exits 1 when no plant runs, as expected here.

| Log under `build/` | Bytes | SHA-256 |
|---|---:|---|
| `m8-t5t-r3-warmup.log` | 0 | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `m8-t5t-r3-baseline.log` | 2203 | `6fc95d954b4617d8da1c7614065343677958861ef62848f3bd9eeef3e848e6b1` |
| `m8-t5t-r3-review.log` | 457 | `a15c94a7aa9049848aa602a514f57efe8a85b24cc76a8da5b0be32176f3308aa` |
| `m8-t5t-r3-reads.log` | 523 | `7a2d093ee732e27ee21a725a8052a8b2dfa9a1a079124652a4724e77d996d2ca` |
| `m8-t5t-r3-real-lake.log` | 2354 | `384b994dda8eda8077af0887a7a74a887eaebbfbf85bfb5245b1bad8646b4cf4` |
| `m8-t5t-r3-bytes.log` | 53 | `9769096649bd73a94d8d75c23c502fe431cb2bd28366c674b8b5137c72581bc6` |
| `m8-t5t-r3-emit.log` | 6277 | `05eb7f94de8252b0b5fdc74be9f6d4840562a62998567a1f38afece6d5b38085` |
| `m8-t5t-r3-gate.log` | 1564087 | `caea9316e1d889e38b2e0dae88296601e4333e3a75488c028e99cb8744db8be1` |
| `m8-t5t-r3-t0.log` | 2509 | `5b9a3ed8c232c0241f36fb4252a54057a720f3f338ba8b95272655537fd4c15a` |
