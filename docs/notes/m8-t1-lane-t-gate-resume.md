# M8-T1: lane T gate accepted after M8-T8b (2026-10-25)

Lane T: `nproc` 4; `/sys/fs/cgroup/cpuset.cpus.effective` `0,2,4,6`.
Commands ran in the foreground, sequentially, with no other timed command
started beside the gate. Branch before integration: `b9686bc84`.
`main`: `2292caddd` (`Merge M8-T8b`, including M8-T4).

## Integration and acceptance

`git merge-tree --write-tree HEAD main` exited 0, no conflict, tree
`81c44e286b25b0bae3e7c12f0b659b94df885074`.
`git merge --no-commit main` merged cleanly. The merge stays staged until
the required checks pass; its commit also records completion below.

The first required foreground root Gradle command passed (real 2m51.939s):
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`.
An initial attempt to invoke `/usr/bin/time` exited 127 because that binary
is absent; it started no Gradle process. Bash's `time` timed the actual run.

The first explicit `make t0` reached its wall limit while the cold smoke
comparison was building generated Lean models (1,482 of 1,482 affected
fixtures after integration). All earlier rows passed. The final output still
showed successful model builds; host load was 6.81. This is the retryable
busy-host limit case in CLAUDE.md, not a failed assertion. No hook was
bypassed or failed. The full gate ran on the merged tree before the commit;
`make t0` must pass before committing.

`env -C lean lake build AchatesProof` passed (real 0.144s; 59 jobs),
including 130 sealed-operation specs, all stepping shapes and the audit of
259 theorems. One theorem-local native dependency, in the bit-level carry
example, is reported separately, as in `docs/notes/m8-t1.md`.

## Gate result

Command: `make gate > build/m8-t1-resume-gate.log 2>&1`.
The command exited 2 solely for the tier budget: all **167** check rows are
ok (**71** memoized), including **143** reviewer sets. No set exceeded its
cap, and nothing ended at the wall-clock limit. Under CLAUDE.md this counts
as the task's gate; it is not rerun.

- Wall 1,198.8 s; budget 600 s; wall-clock limit 1,800.0 s.
- CPU 4,398.4 s; factor 1.00; judged 4,398.4 s; Q 4/1; share 2,400.0 s.
- Gradle: 44 test tasks, 42 executed and 2 no-source, no reused test pass.
- Proofs: ok, 37.6 s; generated-code build: ok, 984.1 s.
- Quick differential: 19,598 methods in 1,486 units, all pass;
  3,954,786 rows, zero mismatches, errors, crashes or timeouts (all 19,598
  method results memoized).
- Host 1-minute load samples: 3.40 before the gate, 13.44 during it,
  3.98 after it. No M6-flake3 occurrence.

M8-T1 moves to Done on this accepted result. The branch relative to `main`
changes only `AchatesProof` and its own records, so no runtime/fixture/bridge
review-request trigger applies. M8-T1's kernel-checked acceptance explicitly
requires no reviewer round; the macros belong to M8-T5's promise review.
The incoming M8-T4 interface request in STATUS.md is preserved for its owner;
this validation-only session makes no repair.

## Gate table (unchanged)

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  0.7        -        -
install the achates command                  ok                  0.1   1798.1      0.2
achates fixtures lint                        ok                  0.3   1797.9      0.5
achates fixtures build                       ok                  1.1   1797.6      2.1
achates fixtures list                        ok                  0.6   1796.4      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.0   1795.7      0.0
mutation runner self-test                    ok                 46.8   1795.7     52.6
deep verdict judge self-test                 ok                  1.0   1748.9      1.1
make check-promise                           ok                  0.0   1747.7      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1798.6      0.0
gradle build                                 ok                743.8   1797.9      3.0
golden IR and Lean of the fixtures           ok                  2.9   1140.9      2.6
JDK/Kotlin model closure (49 roots)          ok                  3.8   1137.4      2.2
make check-roles                             ok                  0.2   1157.8      0.0
proofs                                       ok                 37.6   1413.8     24.4
review fixtures: C1-codecache-f1             ok (memoized)       0.0        -        -
review fixtures: C1-N1                       ok (memoized)       0.0        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok (memoized)       0.0        -        -
review fixtures: C1-S5-f1                    ok                 35.4   1521.3     20.3     1.14     17.6       44/14ms
review fixtures: M0-T3b                      ok                  4.0   1154.7      1.8     1.15      1.6         7/3ms
review fixtures: M0-T4                       ok                  7.5   1157.4      4.6     1.15      4.0        15/7ms
review fixtures: M0-T5                       ok                 15.9   1375.9      9.6     1.08      8.8        32/8ms
review fixtures: M0-T6                       ok                 12.0   1459.5     10.5     1.06      9.9         3/1ms
review fixtures: M1-S1                       ok (memoized)       0.0        -        -
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.2   1485.7      0.1
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok                 12.5   1307.7      6.6     1.11      6.0       32/11ms
review fixtures: M1-T6                       ok                 24.6   1054.0     19.3     1.14     16.9       30/10ms
review fixtures: M2-S1                       ok                  1.9   1218.3      1.0
review fixtures: M2-T1a                      ok                  0.2   1054.0      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.2   1578.5      0.1
review fixtures: M2-T1e                      ok                  0.3   1583.9      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok                 15.5   1323.8      8.8     none      8.8       37/14ms
review fixtures: M2-T3b                      ok                 29.2   1607.9     21.5     1.12     19.2       67/26ms
review fixtures: M2-T6a                      ok (memoized)       0.0        -        -
review fixtures: M3-D2spike                  ok                 27.8   1403.8     23.6     1.10     21.4       42/15ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                 13.1   1168.0     11.0     none     11.0        18/8ms
review fixtures: M3-T11                      ok                 16.0   1214.9     10.5     none     10.5       32/13ms
review fixtures: M3-T12                      ok                 56.4   1053.9     11.6     1.12     10.3       89/40ms
review fixtures: M3-T13a                     ok                 69.2   1653.2     29.5     1.08     27.2      133/52ms
review fixtures: M3-T16b                     ok                 22.9   1181.0     13.6     1.08     12.6       31/10ms
review fixtures: M3-T18                      ok (memoized)       0.0        -        -
review fixtures: M3-T1a                      ok                  0.2    976.3      0.1
review fixtures: M3-T1c                      ok                 13.9    997.3     14.2     none     14.2        25/5ms
review fixtures: M3-T3a                      ok                  0.2    976.3      0.1
review fixtures: M3-T3b                      ok                 52.8   1029.2     35.3     1.12     31.5      104/43ms
review fixtures: M3-T3c                      ok                  2.1   1406.0      1.4
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok (memoized)       0.0        -        -
review fixtures: M4-F2                       ok                  0.6   1141.6      0.3
review fixtures: M4-F4                       ok                  0.6   1181.8      0.3
review fixtures: M4                          ok                  0.3   1182.8      0.1
review fixtures: M4-T15a                     ok                  0.2   1142.0      0.1
review fixtures: M4-T15b                     ok                  0.2   1150.2      0.1
review fixtures: M4-T16b                     ok                  0.2   1149.8      0.1
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  0.2   1137.9      0.1
review fixtures: M4-T1c                      ok                  0.1   1150.5      0.1
review fixtures: M4-T1d                      ok                  0.2   1215.4      0.1
review fixtures: M4-T1e                      ok                  7.7   1149.8      4.5     none      4.5        20/8ms
review fixtures: M4-T2a                      ok                  0.6   1216.2      0.4
review fixtures: M4-T2b                      ok                  0.2   1583.4      0.1
review fixtures: M4-T3a                      ok                 22.6   1219.8     14.0     1.13     12.4       50/20ms
review fixtures: M4-T3b                      ok                  5.2   1138.5      3.3     none      3.3        11/1ms
review fixtures: M4-T4a                      ok                 29.7   1297.2     18.7     1.12     16.6       53/17ms
review fixtures: M4-T4b                      ok                 34.0   1440.3     23.4     1.10     21.1        17/5ms
review fixtures: M4-T6                       ok                  0.1   1198.7      0.1
review fixtures: M4-T8e                      ok                  0.2   1308.1      0.1
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                  1.4   1441.9      1.3
review fixtures: M5-t0warm                   ok                  6.8    983.3      1.4     1.13      1.3        16/6ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok                 14.1   1197.0      8.7     1.08      8.0       30/10ms
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok                 20.8   1375.7     13.8     1.08     12.8       41/11ms
review fixtures: M5-T1d-d3                   ok (memoized)       0.0        -        -
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  0.2   1182.3      0.1
review fixtures: M5-T2a                      ok                  0.2   1354.7      0.1
review fixtures: M5-T2b                      ok                 10.4   1149.3      6.0     none      6.0        22/9ms
review fixtures: M5-T2c                      ok                 33.3   1447.3     26.6     1.10     24.0        15/6ms
review fixtures: M5-T2d                      ok                  0.1   1138.8      0.1
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok                  0.0   1133.2      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  3.0   1133.4      2.2     1.13      1.9         7/2ms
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
review fixtures: M6-flake8                   ok                 32.3   1004.1     19.8     1.13     17.5       51/14ms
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
review fixtures: M6-S1-f4                    ok                 49.4   1053.7     13.5     1.12     12.0       83/38ms
review fixtures: M6-T1a                      ok                  0.4   1460.1      0.2
review fixtures: M6-T1b                      ok (memoized)       0.0        -        -
review fixtures: M6-T1c                      ok (memoized)       0.0        -        -
review fixtures: M6-T1d                      ok                 43.1   1485.3     25.3     1.06     23.7       36/12ms
review fixtures: M6-T1e                      ok                 14.0   1182.3      9.1     1.08      8.4        22/6ms
review fixtures: M6-T2a                      ok                 49.7   1510.0     27.4     1.13     24.2       62/20ms
review fixtures: M6-T2b                      ok                 20.6   1239.1     12.1     1.11     10.8       44/18ms
review fixtures: M6-T2c                      ok                 27.9   1267.2     17.2     1.11     15.5       38/10ms
review fixtures: M6-T2d-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T2d                      ok (memoized)       0.0        -        -
review fixtures: M6-T2f                      ok                 31.6   1359.9     20.2     1.10     18.2       62/22ms
review fixtures: M6-T2g                      ok                 15.8   1198.5     11.0     1.08     10.1       36/12ms
review fixtures: M6-T2h                      ok (memoized)       0.0        -        -
review fixtures: M6-T3a                      ok                 22.1   1242.0     15.4     1.11     13.8       43/17ms
review fixtures: M6-T3b                      ok (memoized)       0.0        -        -
review fixtures: M6-T4a                      ok (memoized)       0.0        -        -
review fixtures: M6-T4b-f1                   ok                 28.1   1295.0     17.8     1.12     15.8       50/17ms
review fixtures: M6-T4b                      ok                 67.4   1577.6     36.2     1.10     32.7       93/34ms
review fixtures: M6-T4c                      ok                 24.5   1266.8     14.0     1.12     12.4        35/9ms
review fixtures: M6-T4e                      ok                 30.2   1354.3     16.7     1.09     15.2       59/22ms
review fixtures: M6-T5                       ok (memoized)       0.0        -        -
review fixtures: M6-T6-act                   ok                 30.6   1328.0     18.1     1.09     16.5       74/28ms
review fixtures: M6-T6                       ok                 56.5   1578.0     28.9     1.10     26.1       82/30ms
review fixtures: M7-T1b                      ok (memoized)       0.0        -        -
review fixtures: M7-T8                       ok (memoized)       0.0        -        -
build of generated code                      ok                984.1   1653.2   2151.9
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  5.2   1583.0      3.9
determinism check (extract, lean twice, cmp) ok                 45.2   1653.2     20.6
near-miss quick (11 programs, all compilers) ok                  2.0   1132.9      1.0
diff --profile quick, fixtures + generated   ok                 26.8    669.0     92.7
evidence --all                               ok                 20.9    642.1     75.8
coverage rule (achates coverage)             ok                  1.8   1795.7      0.9
licenses of the public fixtures (achates licenses check) ok                  5.0   1795.7      2.3
review fixtures: M1-T4b                      ok                 13.6    617.9     16.0     none     16.0         0/0ms
review fixtures: M3-T2                       ok                  3.9    618.3      4.1     none      4.1         0/0ms
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -     15.5
the gate's own shell                         accounting            -        -   1235.2
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    146.8  took   1.5  cpu   0.9  factor 1.08
  at    168.3  took   2.1  cpu   0.9  factor 1.12
  at    190.5  took   1.8  cpu   0.9  factor 1.12
  at    212.3  took   1.7  cpu   0.9  factor 1.12
  at    234.1  took   2.1  cpu   0.9  factor 1.12
  at    256.2  took   1.6  cpu   0.9  factor 1.10
  at    277.9  took   2.0  cpu   0.9  factor 1.14
  at    299.9  took   2.1  cpu   0.9  factor 1.15
  at    322.0  took   2.5  cpu   0.9  factor 1.13
  at    344.7  took   1.4  cpu   0.9  factor 1.06
  at    366.1  took   1.2  cpu   0.9  factor 1.10
  at    387.3  took   1.3  cpu   0.9  factor 1.11
  at    408.7  took   1.4  cpu   0.9  factor 1.10
  at    430.1  took   1.3  cpu   0.9  factor 1.08
  at    451.5  took   1.6  cpu   0.9  factor 1.10
  at    473.2  took   1.5  cpu   0.9  factor 1.09
  at    494.7  took   1.4  cpu   0.9  factor 1.11
  at    516.2  took   1.8  cpu   0.9  factor 1.12
  at    538.1  took   1.8  cpu   0.9  factor 1.12
  at    559.9  took   1.5  cpu   0.9  factor 1.11
  at    581.4  took   1.5  cpu   0.9  factor 1.13
  at    603.0  took   1.2  cpu   0.9  factor 1.08
  at    624.3  took   1.2  cpu   0.9  factor 1.08
  at    645.6  took   1.5  cpu   0.9  factor 1.15
  at    667.2  took   1.7  cpu   0.9  factor 1.13
  at    688.9  took   0.9  cpu   0.9  factor 1.06
  at    709.9  took   0.9  cpu   0.9  factor 1.08
  at    730.9  took   1.0  cpu   0.9  factor 1.10
  at    751.9  took   1.5  cpu   0.9  factor 1.14
  at    773.5  took   1.4  cpu   0.9  factor 1.12
  at    795.0  took   1.7  cpu   0.9  factor 1.14
  at    816.7  took   1.5  cpu   0.9  factor 1.13
  at    838.3  took   0.8  cpu   0.9  factor 1.11
  at    859.1  took   0.9  cpu   0.9  factor 1.14
  at    880.1  took   1.0  cpu   0.9  factor 1.11
  at    901.1  took   1.0  cpu   0.9  factor 1.09
  at    922.2  took   0.9  cpu   0.9  factor 1.08
  at    943.1  took   0.9  cpu   0.9  factor 1.11
  at    964.1  took   0.9  cpu   0.9  factor 1.10
  at    985.0  took   1.0  cpu   0.9  factor 1.10
  at   1006.1  took   1.8  cpu   0.9  factor 1.11
  at   1028.9  took   1.0  cpu   0.9  factor 1.09
  at   1050.1  took   0.9  cpu   0.9  factor 1.13
  at   1071.0  took   0.8  cpu   0.9  factor 1.06
  at   1091.9  took   0.9  cpu   0.9  factor 1.10
  at   1112.8  took   0.8  cpu   0.9  factor 1.08
  at   1133.6  took   0.5  cpu   0.8  factor 1.00
  at   1154.2  took   1.0  cpu   0.9  factor 1.09
  at   1175.3  took   0.9  cpu   0.9  factor 1.06
  at   1198.8  took   0.5  cpu   0.8  factor 1.00
total FAILED, over budget wall=1198.8 budget=600 limit=1800.0 C=4398.4 f=1.00 judged=4398.4 Q=4/1 S=2400.0 (wall over the budget)
```

## Initial t0 table (unchanged)

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  0.7        -        -
gradle test (excluding deep, gate)           ok                  0.5    177.4      0.3
install the achates command                  ok                  1.5    176.4      1.7
achates fixtures lint                        ok                  0.3    174.8      0.5
achates fixtures build (--affected)          ok                  1.1    174.5      2.2
achates fixtures list                        ok                  0.5    173.3      0.6
golden IR and Lean of the fixtures (--affected) ok                  1.5    172.8      2.7
lake build AchatesExec                       ok                  0.1    178.6      0.0
achates diff --affected --profile smoke      OVER LIMIT        171.3    171.2    576.4
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
total FAILED, wall-clock limit wall=180.3 limit=180 C=595.2 f=1.00 judged=595.2 Q=4/1 S=240.0 tier=t0 host-load=6.81
```

## Local evidence

- `build/m8-t1-resume-merge-tree.log`: 41 bytes; SHA-256 `8389238cfdbd8835b313fb1747342a37b19d21b708ed88881fb0bfd659be4cb6`.
- `build/m8-t1-resume-merge-root-gradle.log`: 43 bytes; SHA-256 `c21f4b29734d6ed50ca941a0d813cf2e1bcfe32bfc000e1d3605f6422e846831`.
- `build/m8-t1-resume-merge-t0.log`: 413,787 bytes; SHA-256 `7ef14313015703139ddb899d99d32dd54f14fb7dedce3875c90c2bdb4f0c3942`.
- `build/m8-t1-resume-acceptance.log`: 30,130 bytes; SHA-256 `b7bdd6ba34e3be393141aee6abd0439939d1daf1da6c4d7541d699693a45e679`.
- `build/m8-t1-resume-gate.log`: 1,618,877 bytes; SHA-256 `69ae56e764246f103c1774d3e240e0353a2b009df6d24788f1208a4d7773f161`.

Raw logs stay under `build/`; the gate log exceeds 1 MB and is not committed.
The commands above reproduce the substantive checks; timing and paths vary.

## Commit validation

The required foreground root Gradle command passed again (0.548 s).
After the budget-only smoke run recorded below, host 1-minute load dropped
to 3.08 and the required `make t0` retry **passed**:

```text
total ok wall=28.3 budget=60 limit=180.0 C=83.2 f=1.00 judged=83.2 Q=4/1 S=240.0
```

All 19,598 smoke methods pass, 971,777 rows, zero mismatches, errors,
timeouts or crashes (all method results memoized). The hook runs `make t0`
again and decides the completion commit. `git diff --check` passes.

- `build/m8-t1-resume-final-root-gradle.log`: 42 bytes; SHA-256 `dc1d8193f3a5dd547c417c1a761a19231bb651aa7e763a6734005811868cfac3`.
- `build/m8-t1-resume-final-t0-retry.log`: 367,709 bytes; SHA-256 `2ae81363e07a3dd6cef0f55d2c323560c457992fe797ebbb4bb911bfd48fd2c1`.

## Completed smoke run before the final t0 retry

After the gate, the foreground root Gradle command passed again (0.548 s).
The next explicit `make t0` completed every check, including the smoke
comparison, with no failed assertion, cap or limit. It failed only over its
budget, so CLAUDE.md requires waiting for low 1-minute host load and rerunning
it; it must pass before the commit. No hook has failed.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  0.7        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.1    176.8      0.2
achates fixtures lint                        ok                  0.3    176.6      0.5
achates fixtures build (--affected)          ok                  1.1    176.2      2.2
achates fixtures list                        ok                  0.5    175.1      0.6
golden IR and Lean of the fixtures (--affected) ok                  1.5    174.6      2.7
lake build AchatesExec                       ok                  0.1    178.6      0.0
achates diff --affected --profile smoke      ok                132.9    173.0    433.1
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -      9.1
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    140.2  took   0.5  cpu   0.8  factor 1.00
total FAILED, over budget wall=140.2 budget=60 limit=180.0 C=448.8 f=1.00 judged=448.8 Q=4/1 S=240.0 (wall over the budget)
```

`build/m8-t1-resume-final-t0.log`: 399,943 bytes; SHA-256
`785df0ff3154023bf417e424f2eb5c41dc292f243e87813657a2ed77ae0b18ae`. Raw evidence stays in `build/`.

## Earlier task record

The implementation and API notes are `docs/notes/m8-t1.md`; the prior gate's
lost-stderr stop is `docs/notes/m8-t1-lane-t-gate.md`. The in-progress record,
retained here when the task moves to Done:

- M8-T1 · claimed (builder-trusted, 2026-10-25, lane S2, cores 16–19; branch `M8-T1` from `eb089f0b1`): items 1–5 of `plan/M8-tasks.md`, spec coverage by enumeration, `jstep`, bit-vector normalization, template macros and proof ergonomics evidence. The templates draft exists on `M8-T5` and is read only. Build and `make t0` here; gate on lane T in the operator's later session.
  - Required cold root Gradle command passed in the foreground; claim `make t0` passed (14.5 s, judged CPU 23.4 s). Implementation in progress; no gate on S2.
  - Items 1–5 implemented in `lean/AchatesProof/`: generated and registered specs for all 130 sealed operations; `jstep`/`jstep*`, scoped priority/specificity/name ties, join points, pure binds and distinct tuple names; `java_bv` normalization; the four macros from M8-T5's read-only draft, with checked witnesses. **Code committed; gate on lane T next**, in the operator's later session (implementation checkpoint `ebca63859`; the final commit adds the `JInt` countdown evidence and this handoff). Final `env -C lean lake build AchatesProof` passes (7.649 s after rebuilding the countdown evidence), including shapes and the audit (259 theorems; standard assumptions, one theorem-local native `bv_decide` dependency in the carry example); all four fingerprints still match M8-T5 at `3daffc9d9`. Explicit implementation `make t0`: 11.0 s; commit hook: 10.1 s, both passed. Evidence and the M8-T4 interface: `docs/notes/m8-t1.md`. No M6-flake3 occurrence, runtime/fixture/promise changes, or reviewer round for this kernel-checked task. Resume with `make gate` on lane T, then move M8-T1 to Done only on the accepted gate result.
  - **Lane T gate stopped, 2026-10-25** (builder-trusted; `2757a5417`; `nproc` 4, cpuset `0,2,4,6`, nothing else timed beside it; `main` still `eb089f0b1`, already an ancestor, no merge needed). Acceptance `env -C lean lake build AchatesProof` passed again (130 specs, 259 audited theorems). Gate row: `gradle build FAILED (1) 360.0 1796.3 0.7`; `:frontend:conformance:test`, 210 tests, one failure: `BatchProcessTest.aProcessThatNeverStartsAnswersNothingAndEveryRowIsACrash`, line 131, expected stderr to contain `oops`. **Owner builder, M8-T8b**, the lost-stderr race already classified by M8-T8a under "Failures under triage". `total FAILED wall=368.0 budget=600 limit=1800.0 C=1329.9 f=1.01 judged=1308.9 Q=4/1 S=2400.0`: a test failure, not budget-only; no reviewer set failed. Full unchanged table, load samples, commands and evidence checksums: `docs/notes/m8-t1-lane-t-gate.md`. No repair, gate rerun or M6-flake3 occurrence. M8-T1 remains in progress; the owner resolves the failure before the next lane T gate.
  - **Lane T gate resumed, 2026-10-25** (builder-trusted; `nproc` 4, cpuset `0,2,4,6`, no other timed command beside it): `git merge-tree --write-tree HEAD main` reported no conflict; merging `main` at `2292caddd` (`Merge M8-T8b`) cleanly before validation. Required foreground root Gradle command and `make t0` before the merge commit; then acceptance `env -C lean lake build AchatesProof` and one foreground `make gate`, recording any red with its owner and stopping without repairs.
