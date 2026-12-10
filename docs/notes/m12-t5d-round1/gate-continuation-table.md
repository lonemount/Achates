# Selected-source gate, 2026-11-09

Command: `taskset -c 12-15 make gate`. The tier reached its wall limit on a busy host; unstarted rows are retained.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.0      0.0
lake callers (scripts/lake.sh --census)      ok                  1.4   1799.0      2.0
content hash of the checkout                 ok                  1.8        -        -
install the achates command                  ok                  3.0   1794.7      2.7
achates fixtures lint                        ok                  1.1   1791.7      1.0
achates fixtures build                       ok                  2.7   1790.5      4.1
achates fixtures list                        ok                  1.1   1787.7      1.4
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  1.2   1786.5      0.9
semantics sentence citations                 ok                  0.8   1785.2      0.3
mutation runner self-test                    ok                111.4   1784.3    105.3
deep verdict judge self-test                 ok                  2.6   1672.8      2.3
make check-promise                           ok                  0.1   1670.1      0.0
lake build AchatesExec AchatesProof conformance ok               1119.7   1795.7   1030.7
gradle build                                 ok                840.6   1791.7      7.3
coverage rule (achates coverage)             ok                  2.2   1786.5      1.8
licenses of the public fixtures (achates licenses check) ok                  8.0   1786.5      4.1
build of generated code                      OVER LIMIT        428.0    428.0     73.2
keys: the proof's reading of the reports     not started           -        -        -
golden IR and Lean of the fixtures           not started           -        -        -
JDK/Kotlin model closure (49 roots)          not started           -        -        -
make check-roles                             not started           -        -        -
proofs                                       OVER LIMIT        167.9    167.8    187.8
review fixtures: M8-T7-r9                    ok                 84.1    381.0     61.6     1.95     31.5             -
review fixtures: M8-T7-r8                    not started           -        -        -
review fixtures: M8-T7-r7                    not started           -        -        -
review fixtures: M8-T7-r6                    not started           -        -        -
review fixtures: M8-T7-r5                    not started           -        -        -
review fixtures: M8-T7-r12                   not started           -        -        -
review fixtures: M8-T7-r11                   not started           -        -        -
review fixtures: M8-T7-r10                   not started           -        -        -
review fixtures: M8-T5u                      not started           -        -        -
review fixtures: M8-T5t                      not started           -        -        -
review fixtures: M8-T5q                      not started           -        -        -
review fixtures: M8-T5n                      ok                102.2    308.8     73.3     1.92     38.1             -
review fixtures: M8-T5l                      not started           -        -        -
review fixtures: M8-T5j                      not started           -        -        -
review fixtures: M8-T5i                      not started           -        -        -
review fixtures: M8-T5e                      not started           -        -        -
review fixtures: M8-T3c                      not started           -        -        -
review fixtures: M8-T3b                      not started           -        -        -
review fixtures: M8-T3a                      not started           -        -        -
review fixtures: M8-T1b                      not started           -        -        -
review fixtures: M8-F1                       not started           -        -        -
review fixtures: M7-T8                       not started           -        -        -
review fixtures: M7-T1b                      not started           -        -        -
review fixtures: M6-T6                       OVER LIMIT        104.3    104.3     32.6     2.01     16.2             -
review fixtures: M6-T6-act                   not started           -        -        -
review fixtures: M6-T5                       not started           -        -        -
review fixtures: M6-T4e                      not started           -        -        -
review fixtures: M6-T4c                      not started           -        -        -
review fixtures: M6-T4b                      ok                 88.3    387.7     77.8     1.95     39.8             -
review fixtures: M6-T4b-f1                   not started           -        -        -
review fixtures: M6-T4a                      not started           -        -        -
review fixtures: M6-T3b                      not started           -        -        -
review fixtures: M6-T3a                      not started           -        -        -
review fixtures: M6-T2h                      not started           -        -        -
review fixtures: M6-T2g                      not started           -        -        -
review fixtures: M6-T2f                      not started           -        -        -
review fixtures: M6-T2d                      not started           -        -        -
review fixtures: M6-T2d-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T2c                      not started           -        -        -
review fixtures: M6-T2b                      not started           -        -        -
review fixtures: M6-T2a                      not started           -        -        -
review fixtures: M6-T1e                      not started           -        -        -
review fixtures: M6-T1d                      not started           -        -        -
review fixtures: M6-T1c                      not started           -        -        -
review fixtures: M6-T1b                      not started           -        -        -
review fixtures: M6-T1a                      not started           -        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f2                    ok (memoized)       0.0        -        -
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1                    not started           -        -        -
review fixtures: M6-P1-f1-p7                 not started           -        -        -
review fixtures: M6-P1-f1-mw                 not started           -        -        -
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-G5                       not started           -        -        -
review fixtures: M6-G4                       not started           -        -        -
review fixtures: M6-G4-r                     ok (memoized)       0.0        -        -
review fixtures: M6-G3                       not started           -        -        -
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-flake7                   not started           -        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-F7                       not started           -        -        -
review fixtures: M6-F6                       not started           -        -        -
review fixtures: M6-F6b                      not started           -        -        -
review fixtures: M6-F5                       not started           -        -        -
review fixtures: M6-F4                       not started           -        -        -
review fixtures: M6-F2                       not started           -        -        -
review fixtures: M6-F1                       not started           -        -        -
review fixtures: M6-F1b                      not started           -        -        -
review fixtures: M5-T8-f1                    not started           -        -        -
review fixtures: M5-T7b                      not started           -        -        -
review fixtures: M5-T2-f1                    not started           -        -        -
review fixtures: M5-T2d                      not started           -        -        -
review fixtures: M5-T2c                      not started           -        -        -
review fixtures: M5-T2b                      not started           -        -        -
review fixtures: M5-T2a                      not started           -        -        -
review fixtures: M5-T1-f2                    not started           -        -        -
review fixtures: M5-T1-f1                    not started           -        -        -
review fixtures: M5-T1d                      not started           -        -        -
review fixtures: M5-T1d-d3                   not started           -        -        -
review fixtures: M5-T1c                      not started           -        -        -
review fixtures: M5-T1b                      not started           -        -        -
review fixtures: M5-T1a                      not started           -        -        -
review fixtures: M5-T10b-port                not started           -        -        -
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-F4                       not started           -        -        -
review fixtures: M5-F3b                      ok                101.8    206.4     52.8     1.93     27.2             -
review fixtures: M5-F3b-f3                   not started           -        -        -
review fixtures: M5-F3b-f2                   not started           -        -        -
review fixtures: M5-F3b-f1                   not started           -        -        -
review fixtures: M5-F3a                      not started           -        -        -
review fixtures: M5-diffmemo                 not started           -        -        -
review fixtures: M5-deeprow-f1               not started           -        -        -
review fixtures: M4-T8e                      not started           -        -        -
review fixtures: M4-T6                       not started           -        -        -
review fixtures: M4-T4b                      not started           -        -        -
review fixtures: M4-T4a                      not started           -        -        -
review fixtures: M4-T3b                      not started           -        -        -
review fixtures: M4-T3a                      not started           -        -        -
review fixtures: M4-T2b                      not started           -        -        -
review fixtures: M4-T2a                      not started           -        -        -
review fixtures: M4-T1e                      not started           -        -        -
review fixtures: M4-T1d                      not started           -        -        -
review fixtures: M4-T1c                      not started           -        -        -
review fixtures: M4-T1a                      not started           -        -        -
review fixtures: M4-T16d                     not started           -        -        -
review fixtures: M4-T16c                     not started           -        -        -
review fixtures: M4-T16b                     not started           -        -        -
review fixtures: M4-T15b                     not started           -        -        -
review fixtures: M4-T15a                     not started           -        -        -
review fixtures: M4                          not started           -        -        -
review fixtures: M4-F4                       not started           -        -        -
review fixtures: M4-F2                       not started           -        -        -
review fixtures: M3-T6                       not started           -        -        -
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T3c                      not started           -        -        -
review fixtures: M3-T18                      not started           -        -        -
review fixtures: M3-T16b                     not started           -        -        -
review fixtures: M3-T13a                     ok                119.0    428.0     73.1     1.87     38.9             -
review fixtures: M3-T11                      not started           -        -        -
review fixtures: M3-S1                       not started           -        -        -
review fixtures: M3-D2spike                  not started           -        -        -
review fixtures: M2-T6a                      not started           -        -        -
review fixtures: M2-T3b                      ok                 40.1    427.9     46.3     1.87     24.6             -
review fixtures: M2-T3a                      not started           -        -        -
review fixtures: M2-T1e                      ok                  0.3    388.4      0.2
review fixtures: M2-T1d                      ok                  0.4    381.4      0.2
review fixtures: M2-S1                       not started           -        -        -
review fixtures: M1-T3                       not started           -        -        -
review fixtures: M1-T1d                      ok                  0.3    296.7      0.2
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-S2                       not started           -        -        -
review fixtures: M1-S1                       not started           -        -        -
review fixtures: M12-T6a                     not started           -        -        -
review fixtures: M12-T5d                     not started           -        -        -
review fixtures: M12-T5c                     not started           -        -        -
review fixtures: M12-T5b                     not started           -        -        -
review fixtures: M12-T5a                     not started           -        -        -
review fixtures: M12-T4                      not started           -        -        -
review fixtures: M12-T4c                     not started           -        -        -
review fixtures: M12-T3                      not started           -        -        -
review fixtures: M12-T2b                     not started           -        -        -
review fixtures: M12-T10b                    not started           -        -        -
review fixtures: M12-F1                      not started           -        -        -
review fixtures: M0-T6                       ok                 29.0    204.4     20.3     1.93     10.5             -
review fixtures: M0-T5                       not started           -        -        -
review fixtures: M0-T4                       not started           -        -        -
review fixtures: M0-T3b                      not started           -        -        -
review fixtures: C1-S5-f1                    not started           -        -        -
review fixtures: C1-S4                       not started           -        -        -
review fixtures: C1-S4-f1                    not started           -        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-N1                       not started           -        -        -
review fixtures: C1-codecache-f1             not started           -        -        -
conformance --profile quick                  ok                  6.2    387.9      6.1
determinism check (extract, lean twice, cmp) OVER LIMIT        175.1    175.1    109.1
near-miss quick (11 programs, all compilers) not started           -        -        -
review fixtures: M6-S1-f4                    ok                130.9    299.1     55.7     1.92     28.9             -
review fixtures: M6-flake8                   not started           -        -        -
review fixtures: M6-flake6                   ok (memoized)       0.0        -        -
review fixtures: M5-t0warm                   not started           -        -        -
review fixtures: M3-T3b                      not started           -        -        -
review fixtures: M3-T3a                      not started           -        -        -
review fixtures: M3-T1c                      not started           -        -        -
review fixtures: M3-T1a                      not started           -        -        -
review fixtures: M3-T12                      ok                 91.6    296.2     26.5     1.92     13.7             -
review fixtures: M3-R2                       not started           -        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1a                      ok                  0.3    427.9      0.2
review fixtures: M1-T6                       ok                 38.9    427.4     40.7     1.87     21.6             -
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
diff --profile quick, fixtures + generated   not started           -        -        -
evidence --all                               not started           -        -        -
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.9  cpu   1.4  factor 1.68
  at   1371.9  took   1.6  cpu   1.5  factor 1.87
  at   1393.6  took   2.1  cpu   1.6  factor 1.97
  at   1415.8  took   2.8  cpu   1.6  factor 1.95
  at   1438.7  took   2.0  cpu   1.6  factor 1.95
  at   1460.8  took   2.9  cpu   1.6  factor 1.99
  at   1483.8  took   3.0  cpu   1.6  factor 2.00
  at   1506.9  took   2.4  cpu   1.6  factor 1.96
  at   1529.4  took   2.3  cpu   1.6  factor 1.92
  at   1551.7  took   2.3  cpu   1.6  factor 1.94
  at   1574.1  took   2.3  cpu   1.6  factor 1.96
  at   1596.4  took   3.1  cpu   1.7  factor 2.06
  at   1619.6  took   2.3  cpu   1.6  factor 1.93
  at   1641.9  took   2.4  cpu   1.6  factor 1.96
  at   1664.4  took   2.7  cpu   1.6  factor 2.00
  at   1687.2  took   5.5  cpu   1.7  factor 2.05
  at   1712.7  took   5.9  cpu   1.7  factor 2.11
  at   1738.7  took   6.7  cpu   1.7  factor 2.05
  at   1765.5  took   5.6  cpu   1.7  factor 2.07
  at   1791.1  took   4.1  cpu   1.7  factor 2.01
total FAILED, wall-clock limit wall=1800.5 limit=1800 C=5207.7 f=1.68 judged=3086.9 Q=4/1 S=2400.0 tier=gate host-load=19.22
make: *** [Makefile:22: gate] Error 1
```
