# M8-T5t round 2: foreground gate records

Repair range: `6576ef9a8..M8-T5t`; code in
`frontend/emit/src/test/java/achates/emit/LeanScratch.java`.
Both runs used the assigned cores 8,10, `cpu.max = 200000 100000`.
The session cannot use lane T's four cores; no CPU setting, budget,
cap, probe quiet CPU or wall limit was changed. The operator/triage
can copy this record to `docs/runs/M8.md` (outside builder-trusted's
allowlist).

## Gate A: inherited locale refused by the existing verifier

Command: `make gate > build/m8-t5t-r2-gate.log 2>&1`, inherited
`LC_ALL=C.UTF-8`, started 2026-10-27T21:17:33Z; load `2.03 1.25 2.09 1/1184 16274`.
Exit 2 from make, a real failure rather than a budget failure:
11 of 48 CLI gate tests and 1 of 6 emitter gate tests failed because
Gradle's fresh configuration supplied bare `-Duser.country`, which the
existing JVM-input allowlist rejects. The decisive assertion, inspected
in the emitter XML before the rerun replaced it:

```text
LiftedClosedTreesRunTest.theLiftedChainBuildsAndAgreesWithTheJvm(Path)
achates extract: p.A$S: the JVM's verifier refuses this JVM input argument: -Duser.country
expected: <0> but was: <2>
```

One Gradle stall diagnostic preceded the completed failing test run.
The gate stopped after the failed Gradle build, cancelling the generated
code build. This gate is not counted as passed. The locale correction
and its evidence are in `docs/notes/m8-t5t-r2.md`; no check was changed.
Raw log, not committed: `build/m8-t5t-r2-gate.log`, 291494 bytes, SHA-256 `f63758b6e0a6988da7e813c81886e801e6f3190f00cda1480a0339c39d9a5eb0`.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.3      0.0
lake callers (scripts/lake.sh --census)      ok                  0.1   1799.3      0.1
content hash of the checkout                 ok                  0.7        -        -
install the achates command                  ok                  1.8   1797.9      0.6
achates fixtures lint                        ok                  0.5   1796.1      0.5
achates fixtures build                       ok                  3.1   1795.5      2.2
achates fixtures list                        ok                  1.1   1792.4      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.2   1791.3      0.0
mutation runner self-test                    ok                 55.6   1791.0     44.8
deep verdict judge self-test                 ok                  1.0   1735.3      0.9
make check-promise                           ok                  0.0   1734.3      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1798.4      0.0
gradle build                                 FAILED (1)        369.0   1796.1      0.6
build of generated code                      cancelled             -        -        -
coverage rule (achates coverage)             ok                  2.7   1791.3      0.9
licenses of the public fixtures (achates licenses check) ok                  7.3   1791.3      2.3
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -    687.3
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=200000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.6  cpu   0.8  factor 1.01
total FAILED wall=378.3 budget=600 limit=1800.0 C=741.4 f=1.01 judged=729.7 Q=2/1 S=1200.0
```

## Gate B: documented locale, every step ok, over budget only

Command:
`LC_ALL=en_US.UTF-8 LANG=en_US.UTF-8 make gate > build/m8-t5t-r2-gate-en-us.log 2>&1`.
Started 2026-10-27T21:24:34Z; initial load `3.56 4.38 3.35 1/1179 108725`.
All 178 step rows ok: 85 ran and 93 memoized, including 152 review
sets. The M8-T5t set ran and passed all 49 cases and its source pins.
Gradle reports `44 Test tasks: 42 executed, 2 no-source`.
No set exceeded its cap, no step ended by the limit, no stall diagnostic.
Exit 2 from make solely over budget: wall 1034.3 s, judged CPU 1970.4 s
against the two-core share 1200 s, factor 1.00, wall limit 1800 s.
Counted under CLAUDE.md's rule; not rerun.
Raw log, not committed: `build/m8-t5t-r2-gate-en-us.log`, 1576214 bytes, SHA-256 `d4bc286322d4a5d46cecebf7b695fe41df9f8c717c8d93171a2b4d18ccd7c759`.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.3      0.0
lake callers (scripts/lake.sh --census)      ok                  0.1   1799.3      0.1
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  0.2   1797.9      0.2
achates fixtures lint                        ok                  0.5   1797.7      0.5
achates fixtures build                       ok                  2.1   1797.1      2.1
achates fixtures list                        ok                  0.7   1794.9      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.2   1794.1      0.0
mutation runner self-test                    ok                 55.7   1793.9     44.6
deep verdict judge self-test                 ok                  1.0   1738.1      0.9
make check-promise                           ok                  0.0   1737.1      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1798.4      0.0
gradle build                                 ok                889.9   1797.7      3.0
golden IR and Lean of the fixtures           ok                  2.3    804.5      2.4
JDK/Kotlin model closure (49 roots)          ok                  2.2    798.6      2.2
make check-roles                             ok                  0.1    839.7      0.0
proofs                                       ok                  3.5   1306.2      1.4
review fixtures: C1-codecache-f1             ok (memoized)       0.0        -        -
review fixtures: C1-N1                       ok (memoized)       0.0        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok (memoized)       0.0        -        -
review fixtures: C1-S5-f1                    ok                 28.4   1048.6     18.3     1.06     17.3       41/24ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 24.6   1269.8     13.9     1.04     13.3       61/39ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.1   1306.5      0.1
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 17.5    907.5     17.2     1.06     16.1        16/7ms
review fixtures: M2-S1                       ok                 20.7    930.8     21.1
review fixtures: M2-T1a                      ok                  0.1    907.7      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.2   1441.8      0.1
review fixtures: M2-T1e                      ok                  0.1   1446.2      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok                 21.7    973.2     16.5     1.03     16.0       20/13ms
review fixtures: M3-D2spike                  ok                 32.8   1118.2     22.5     1.04     21.4       70/41ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                  9.4    815.2     10.3     1.08      9.5         3/1ms
review fixtures: M3-T11                      ok                 10.7    815.5      8.0     1.08      7.4         5/3ms
review fixtures: M3-T12                      ok                 27.2    895.2     10.4     1.04      9.9        11/5ms
review fixtures: M3-T13a                     ok                 55.7   1502.0     32.3     1.05     30.5       39/26ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.1    776.5      0.1     none      0.1         1/0ms
review fixtures: M3-T1a                      ok                  0.2    775.0      0.1
review fixtures: M3-T1c                      ok                 11.6    833.9     13.6     1.05     12.9       24/13ms
review fixtures: M3-T3a                      ok                  0.1    775.3      0.1
review fixtures: M3-T3b                      ok                 33.7    867.8     34.1     1.02     33.2       47/30ms
review fixtures: M3-T3c                      ok                 21.9    792.4     22.7
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok                 36.4   1085.2     22.2     1.04     21.2       67/49ms
review fixtures: M4-F2                       ok                  0.3    776.9      0.3
review fixtures: M4-F4                       ok                 11.2    788.3     10.1
review fixtures: M4                          ok                  0.1    788.5      0.1
review fixtures: M4-T15a                     ok                  3.7    796.1      3.5
review fixtures: M4-T15b                     ok                  0.1    788.7      0.1
review fixtures: M4-T16b                     ok                  0.1    788.9      0.1
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  0.1    789.1      0.1
review fixtures: M4-T1c                      ok                  0.1    789.4      0.1
review fixtures: M4-T1d                      ok                  0.1    789.6      0.1
review fixtures: M4-T1e                      ok (memoized)       0.0        -        -
review fixtures: M4-T2a                      ok                  0.5    790.2      0.5
review fixtures: M4-T2b                      ok                  0.1    790.4      0.1
review fixtures: M4-T3a                      ok                 20.3    951.3     13.3     1.05     12.5       40/25ms
review fixtures: M4-T3b                      ok                  3.3    802.1      3.2     none      3.2         3/1ms
review fixtures: M4-T4a                      ok (memoized)       0.0        -        -
review fixtures: M4-T4b                      ok                 35.0   1176.2     22.5     1.02     22.0       51/30ms
review fixtures: M4-T6                       ok                  0.1    790.6      0.1
review fixtures: M4-T8e                      ok                  0.1    790.9      0.1
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok                 14.5    909.9     13.1     none     13.1        15/6ms
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                  1.4    793.8      1.3
review fixtures: M5-t0warm                   ok                  3.2    799.4      1.3     none      1.3         2/2ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok (memoized)       0.0        -        -
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok (memoized)       0.0        -        -
review fixtures: M5-T1d-d3                   ok                 10.5    826.1      9.1     none      9.1       15/11ms
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  0.1    791.1      0.1
review fixtures: M5-T2a                      ok                  0.1    791.3      0.1
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok (memoized)       0.0        -        -
review fixtures: M5-T2d                      ok                  0.1    791.5      0.1
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok                  0.0    791.7      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  2.1    796.1      2.0     none      2.0         3/1ms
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
review fixtures: M6-flake8                   ok                 21.2    861.1     18.6     1.02     18.2       35/23ms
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
review fixtures: M6-S1-f4                    ok                 28.5    889.7     11.9     1.04     11.4        15/7ms
review fixtures: M6-T1a                      ok                  0.1    792.0      0.1
review fixtures: M6-T1b                      ok (memoized)       0.0        -        -
review fixtures: M6-T1c                      ok (memoized)       0.0        -        -
review fixtures: M6-T1d                      ok (memoized)       0.0        -        -
review fixtures: M6-T1e                      ok (memoized)       0.0        -        -
review fixtures: M6-T2a                      ok                 45.3   1441.4     25.8     1.04     24.6       79/53ms
review fixtures: M6-T2b                      ok (memoized)       0.0        -        -
review fixtures: M6-T2c                      ok (memoized)       0.0        -        -
review fixtures: M6-T2d-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T2d                      ok (memoized)       0.0        -        -
review fixtures: M6-T2f                      ok (memoized)       0.0        -        -
review fixtures: M6-T2g                      ok                 13.3    839.5     10.3     1.05      9.8       22/12ms
review fixtures: M6-T2h                      ok (memoized)       0.0        -        -
review fixtures: M6-T3a                      ok                 20.7    994.1     14.3     1.07     13.3       30/16ms
review fixtures: M6-T3b                      ok (memoized)       0.0        -        -
review fixtures: M6-T4a                      ok (memoized)       0.0        -        -
review fixtures: M6-T4b-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T4b                      ok (memoized)       0.0        -        -
review fixtures: M6-T4c                      ok                 22.7   1141.0     13.1     1.04     12.6       46/30ms
review fixtures: M6-T4e                      ok                 29.5   1245.1     16.7     1.02     16.2       55/37ms
review fixtures: M6-T5                       ok (memoized)       0.0        -        -
review fixtures: M6-T6-act                   ok                 25.8   1020.2     16.6     1.06     15.6       44/25ms
review fixtures: M6-T6                       ok                 37.6   1214.0     26.5     1.02     25.9       82/56ms
review fixtures: M7-T1b                      ok (memoized)       0.0        -        -
review fixtures: M7-T8                       ok (memoized)       0.0        -        -
review fixtures: M8-F1                       ok                  0.0    792.2      0.0     none      0.0         0/0ms
review fixtures: M8-T1b                      ok                  6.8    822.2      6.3     none      6.3         9/8ms
review fixtures: M8-T5e                      ok                  6.0    805.6      5.6     none      5.6        11/9ms
review fixtures: M8-T5i                      ok (memoized)       0.0        -        -
review fixtures: M8-T5j                      ok (memoized)       0.0        -        -
review fixtures: M8-T5l                      ok (memoized)       0.0        -        -
review fixtures: M8-T5n                      ok (memoized)       0.0        -        -
review fixtures: M8-T5q                      ok (memoized)       0.0        -        -
review fixtures: M8-T5t                      ok                  1.3   1215.4      1.0     none      1.0         2/2ms
build of generated code                      ok                 43.8   1629.1     43.5
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  4.0   1445.9      3.7
determinism check (extract, lean twice, cmp) ok                 32.4   1302.5     19.3
near-miss quick (11 programs, all compilers) ok                  0.8    776.1      0.7
diff --profile quick, fixtures + generated   ok                 82.9   1585.1     94.7
evidence --all                               ok                 89.3   1395.9     78.0
coverage rule (achates coverage)             ok                  2.6   1794.2      0.9
licenses of the public fixtures (achates licenses check) ok                  6.5   1794.1      2.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -   1000.4
the gate's own shell                         accounting            -        -    152.9
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=200000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.6  cpu   0.8  factor 1.00
  at    297.9  took   1.4  cpu   0.9  factor 1.06
  at    319.4  took   1.4  cpu   1.0  factor 1.27
  at    340.8  took   1.3  cpu   0.8  factor 1.05
  at    362.2  took   2.1  cpu   0.9  factor 1.07
  at    384.4  took   1.4  cpu   0.8  factor 1.04
  at    405.8  took   1.7  cpu   0.9  factor 1.06
  at    427.6  took   2.3  cpu   0.9  factor 1.07
  at    450.0  took   2.3  cpu   0.9  factor 1.07
  at    472.3  took   2.3  cpu   0.9  factor 1.09
  at    494.6  took   1.9  cpu   0.9  factor 1.09
  at    516.6  took   1.7  cpu   0.8  factor 1.05
  at    538.3  took   1.8  cpu   0.8  factor 1.04
  at    560.2  took   1.4  cpu   0.8  factor 1.02
  at    581.7  took   1.5  cpu   0.8  factor 1.03
  at    603.2  took   1.5  cpu   0.8  factor 1.02
  at    624.8  took   1.5  cpu   0.8  factor 1.04
  at    646.3  took   1.6  cpu   0.8  factor 1.02
  at    668.0  took   1.5  cpu   0.8  factor 1.04
  at    689.6  took   1.6  cpu   0.8  factor 1.04
  at    711.2  took   1.5  cpu   0.8  factor 1.05
  at    732.8  took   1.8  cpu   0.8  factor 1.04
  at    754.6  took   1.8  cpu   0.8  factor 1.06
  at    776.4  took   1.8  cpu   0.9  factor 1.07
  at    798.3  took   1.7  cpu   0.8  factor 1.06
  at    820.0  took   1.7  cpu   0.9  factor 1.07
  at    841.8  took   1.4  cpu   0.8  factor 1.03
  at    863.3  took   1.6  cpu   0.8  factor 1.05
  at    884.9  took   1.4  cpu   0.8  factor 1.01
  at    906.4  took   1.3  cpu   0.9  factor 1.06
  at    927.8  took   0.9  cpu   0.8  factor 1.04
  at    948.8  took   1.2  cpu   0.8  factor 1.02
  at    970.1  took   1.6  cpu   0.8  factor 1.05
  at    991.7  took   1.4  cpu   0.9  factor 1.08
  at   1013.2  took   1.2  cpu   0.8  factor 1.04
  at   1034.3  took   0.6  cpu   0.8  factor 1.00
total FAILED, over budget wall=1034.3 budget=600 limit=1800.0 C=1970.4 f=1.00 judged=1970.4 Q=2/1 S=1200.0 (wall over the budget)
```
