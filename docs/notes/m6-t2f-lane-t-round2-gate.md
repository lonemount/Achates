# M6-T2f: lane-T gate before round 2

Builder-trusted, 2026-10-22. Scope: the single gate after round 1's F1
repair, before round 2. No implementation, fixture, golden, promise,
waiting line or activation changes in this session.

## Preconditions and rule 5

The clean starting head was `5a15c6958`. F1's repair `ecb9dbc9d` and the
round-2 request `5a15c6958` were committed. The request's first line is
`status: requested (round 2)` and its range is `main...M6-T2f`; both stay.
The repair's acceptance and specification inspection are recorded in
[m6-t2f-f1-round2.md](m6-t2f-f1-round2.md).

Lane checked before any tests: `nproc` 4, `cpuset.cpus.effective`
`0,2,4,6`, `cpu.max` `400000 100000`, memory.max 7 GiB. Nothing else was
timed beside this session's commands. No background command or gate
rerun was launched; the shell waited on each command in the foreground.
The gate's own internal scheduling is unchanged.

`git merge-tree --write-tree HEAD main` exited 0, no conflict. Local
main was still `f25a12756`, already merged at `7d3be27d4`, rather than a
new head: `git merge main` reported `Already up to date.` Rule 5's
`git diff main -- STATUS.md` showed 204 additions and no deletion, all
this branch's task/reviewer/gate history and F1 finding. No line removed
by main was restored, so none needed removal. The reading was committed
on its own as `35014d53c`.

After that STATUS edit, item 11's foreground command
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` passed,
exit 0, W2.487 s (up to date), with no MutationNativeTraceTest stop.
The rule-5 commit's normal hook T0 passed: W8.1/180 s, C9.8, f1.00,
judged9.7/240 CPU s, Q4/1. Full outputs are archived beside this note.

## Gate result

Gate commit: **`35014d53c`**. One foreground `make gate`, from
**23:01:40Z to 23:14:35Z**, **PASS, exit 0**, `total ok`. Wall is over
its 600 s budget only; its CPU cost is within its share and its wall
is below the 1,800 s limit. No failed check, set over its cap,
cancellation, wall-limit end or rerun.

| Result | Wall s (budget / limit) | CPU s | Factor | Judged CPU s (share) | Check rows | Review sets |
|---|---:|---:|---:|---:|---:|---:|
| PASS, exit 0 | 773.8 (600 / 1800) | 2391.1 | 1.01 | 2351.1 (2400) | 158 ok | 135 ok |

The review sets comprise 111 fresh runs and 24 memoized passes; all 23
other check rows are ok. The probe has 28 readings, factors 1.01 to
1.26. Host 1-minute load was 0.72 at the start and 7.30 at the end;
15.74 was observed during the run. These are observations, not a
claim about the maximum. Preflight and end readings are archived.

The unchanged **review/M6-T2f** set passed **58 ok, 0 failed**: W24.2 s,
C14.7 s, f1.14, judged12.8/60 CPU s. In particular, the K argument read
from G's int instance field is refused despite its same-named static B
field; H's byte instance read links despite its static I field; the
program callee's int argument and witness are refused, while the proved
byte witness is accepted. The separate extraction without a K row also
refuses the unsound program call. No reviewer file was edited.

The four brought K-dependent sets passed too:

| Set | Wall s | CPU s | Factor | Judged CPU s |
|---|---:|---:|---:|---:|
| review/M6-T2a | 32.2 | 26.7 | 1.08 | 24.6 |
| review/M6-T2c | 18.9 | 17.2 | 1.10 | 15.5 |
| review/M6-T5 | 2.7 | 2.6 | none | 2.6 |
| review/M6-T6 | 28.0 | 27.0 | 1.08 | 25.0 |

Gradle build passed, W310.4 s. The log contains one nonfatal stall
diagnostic (`under 1 CPU second in 120 seconds`) for that step's
wrapper process tree; the daemon's work continued and the step finished
successfully, without a limit end. The gate's final table accounts for
the daemon separately. This diagnostic was not a failing verdict.
No MutationNativeTraceTest stop occurred.

All 2,031 IR documents/manifests and 10,451 Lean modules equal their
goldens. Determinism: 2,031 IR documents, 2,031 manifests and 11,563
package files identical. Differential: 14,517/14,517 methods pass,
2,859,663 rows, zero mismatches, timeouts, crashes or errors. Evidence:
12,792/12,792 pass, all 2,023 stored results equal; 87 stops as recorded
by the harness. Conformance: 139 operations, zero failures. Closure,
coverage, licenses, generated code, near-miss and every review set pass.
M6's 20 still-missing coverage requirements remain the gate's listed
milestone work, not failed checks.

The full foreground output is archived byte-for-byte as
[m6-t2f-lane-t-round2-gate/gate.log.gz](m6-t2f-lane-t-round2-gate/gate.log.gz),
with the exact table and preflight/end records beside it. This builder's
allowlist covers `docs/notes/`; triage can carry this T1 record into
`docs/runs/M6.md`.

## Handoff

STATUS keeps the task in progress, with the new sub-bullet
`M6-T2f · gate green on lane T; round 2 next` and the exact table below.
The request records this gate's commit and result; its first line and
diff range are unchanged. Round 1, its observations and all earlier
records are retained. Next is round 2; the affected deep, triage dry run
and activation remain separate later phases, as the lane-T brief says.
No Done line at this step and no push.

After the final STATUS edit, item 11's foreground root command passed
once before the handoff commit: exit 0, W0.619 s (up to date), no
MutationNativeTraceTest stop. Its output is archived beside this note.
The normal hook's make t0 decides the handoff commit.

## Exact gate table

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.6        -        -
install the achates command                  ok                  0.2   1797.2      0.2
achates fixtures lint                        ok                  0.3   1795.5      0.5
achates fixtures build                       ok                  1.1   1795.1      2.1
achates fixtures list                        ok                  0.6   1793.9      0.7
no forbidden keyword in AchatesExec          ok                  0.0   1793.2      0.0
mutation runner self-test                    ok                 33.0   1793.2     51.8
deep verdict judge self-test                 ok                  0.6   1760.1      1.1
make check-promise                           ok                  0.0   1759.4      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.7      0.0
gradle build                                 ok                310.4   1795.5      3.9
golden IR and Lean of the fixtures           ok                  2.9   1105.3      2.5
JDK/Kotlin model closure (49 roots)          ok                  1.3   1090.4      1.2
make check-roles                             ok                  0.6   1165.2      0.3
review fixtures: C1-codecache-f1             ok                 26.5   1276.9     25.1     1.13     22.0        14/8ms
review fixtures: C1-N1                       ok                 34.2   1375.8     26.4     1.11     23.7        11/7ms
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok                  8.5   1127.9      8.8     none      8.8         1/0ms
review fixtures: C1-S4                       ok                  8.2   1128.6      7.8     none      7.8         1/0ms
review fixtures: C1-S5-f1                    ok                 20.0   1282.4     19.7     1.09     18.0        10/6ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 13.5   1552.8     13.9     1.13     12.2         0/0ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                 11.7   1569.3     15.8
review fixtures: M1-T2                       ok                 29.3   1453.6     10.3     1.15      8.9         6/3ms
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 23.7   1478.0     18.8     1.10     16.9        11/6ms
review fixtures: M2-S1                       ok                 16.5   1201.3     19.2
review fixtures: M2-T1a                      ok                  0.1   1478.3      0.1
review fixtures: M2-T1c                      ok                  6.5   1372.9      7.2     none      7.2         3/2ms
review fixtures: M2-T1d                      ok                 19.6   1587.9     21.1
review fixtures: M2-T1e                      ok                 23.0   1638.0     20.3
review fixtures: M2-T2a                      ok                 10.8   1464.6     11.9     1.10     10.8         5/2ms
review fixtures: M2-T2b                      ok                 20.2   1484.8     22.9     1.08     21.2        16/8ms
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 16.5   1654.7     21.3     1.09     19.5         1/1ms
review fixtures: M2-T6a                      ok                 17.7   1184.6     15.7     1.09     14.4       22/11ms
review fixtures: M3-D2spike                  ok                 23.6   1337.7     24.2     1.13     21.3        12/5ms
review fixtures: M3-R2                       ok                 13.4   1165.6     11.6     none     11.6         9/7ms
review fixtures: M3-S1                       ok                 10.2   1115.7     11.4     1.18      9.6        10/5ms
review fixtures: M3-T11                      ok                 13.1   1166.7     10.8     none     10.8         9/7ms
review fixtures: M3-T12                      ok                 65.4   1455.1     12.6     1.11     11.3        11/8ms
review fixtures: M3-T13a                     ok                 55.0   1608.0     32.8     1.08     30.1       69/28ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2   1088.6      0.2     none      0.2         0/0ms
review fixtures: M3-T1a                      ok                 15.1   1180.4     20.5
review fixtures: M3-T1c                      ok                 10.9   1113.4     14.7     1.18     12.4        13/7ms
review fixtures: M3-T3a                      ok                 14.0   1215.6     13.3
review fixtures: M3-T3b                      ok                 51.9   1453.7     34.8     1.11     31.1         7/5ms
review fixtures: M3-T3c                      ok                 25.5   1401.5     24.3
review fixtures: M3-T4a                      ok                 31.0   1341.4     25.5     1.13     22.5        12/5ms
review fixtures: M3-T6                       ok                 28.2   1366.1     23.5     1.11     21.1         4/3ms
review fixtures: M4-F2                       ok                  0.3   1088.8      0.3
review fixtures: M4-F4                       ok                 11.3   1134.8     10.7
review fixtures: M4                          ok                 12.0   1159.3     11.3
review fixtures: M4-T15a                     ok                  0.1   1088.8      0.1
review fixtures: M4-T15b                     ok                  5.4   1102.3      5.2
review fixtures: M4-T16b                     ok                  0.1   1088.8      0.1
review fixtures: M4-T16c                     ok                 10.3   1119.3      7.9     1.18      6.7         4/3ms
review fixtures: M4-T16d                     ok                 16.6   1210.4     14.8     1.13     13.1         3/0ms
review fixtures: M4-T1a                      ok                  3.4   1095.1      3.3
review fixtures: M4-T1c                      ok                  4.9   1100.2      4.4
review fixtures: M4-T1d                      ok                  0.1   1089.0      0.1
review fixtures: M4-T1e                      ok                  5.0   1102.3      4.5     none      4.5         0/0ms
review fixtures: M4-T2a                      ok                 14.7   1164.3     12.3
review fixtures: M4-T2b                      ok                  0.1   1089.1      0.1
review fixtures: M4-T3a                      ok                 19.2   1193.5     14.3     1.13     12.6        15/6ms
review fixtures: M4-T3b                      ok                  3.7   1096.8      3.4     none      3.4         0/0ms
review fixtures: M4-T4a                      ok                 17.1   1231.1     17.9     1.12     15.9         7/5ms
review fixtures: M4-T4b                      ok                 27.4   1389.5     24.4     1.12     21.7         9/4ms
review fixtures: M4-T6                       ok                 11.6   1139.8     11.0
review fixtures: M4-T8e                      ok                  0.1   1089.1      0.1
review fixtures: M5-deeprow-f1               ok                 11.7   1120.2      9.7     1.18      8.2         5/3ms
review fixtures: M5-diffmemo                 ok                 15.8   1195.0     13.1     1.13     11.5        11/5ms
review fixtures: M5-F3a                      ok                 16.9   1197.5     14.0     1.13     12.4        11/5ms
review fixtures: M5-F3b-f1                   ok                  4.0   1097.1      3.7     none      3.7         0/0ms
review fixtures: M5-F3b-f2                   ok                 14.7   1174.2     18.8     1.09     17.2       25/16ms
review fixtures: M5-F3b-f3                   ok                 21.5   1320.2     25.8     1.17     21.9         6/1ms
review fixtures: M5-F3b                      ok                 23.8   1424.2     25.4     1.11     22.7         1/1ms
review fixtures: M5-F4                       ok                 26.3   1393.4     23.9
review fixtures: M5-t0warm                   ok                  3.5   1094.1      1.3     none      1.3         1/1ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok                 17.0   1227.5     15.0     1.12     13.4         8/5ms
review fixtures: M5-T1a                      ok                  9.7   1123.3      8.7     none      8.7         1/0ms
review fixtures: M5-T1b                      ok                  3.4   1097.7      3.4     none      3.4         0/0ms
review fixtures: M5-T1c                      ok                 15.2   1243.3     13.7     1.10     12.3         4/3ms
review fixtures: M5-T1d-d3                   ok                 13.1   1179.0     10.0     1.09      9.2       21/10ms
review fixtures: M5-T1d                      ok                 13.0   1141.7     11.5     1.17      9.7         1/0ms
review fixtures: M5-T1-f1                    ok                 27.3   1400.3     25.5     1.12     22.6         9/5ms
review fixtures: M5-T1-f2                    ok                 12.1   1137.1      9.4
review fixtures: M5-T2a                      ok                 22.4   1268.8     19.7
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok                 29.9   1485.3     26.6     1.08     24.6       21/11ms
review fixtures: M5-T2d                      ok                  0.2   1089.3      0.1
review fixtures: M5-T2-f1                    ok                 19.6   1288.6     18.3     1.09     16.7         6/1ms
review fixtures: M5-T7b                      ok                  0.0   1089.3      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  1.8   1090.2      2.0     none      2.0         0/0ms
review fixtures: M6-F1                       ok                 12.1   1147.1     12.7     none     12.7         1/0ms
review fixtures: M6-F2                       ok                 20.5   1291.0     17.9     1.09     16.3         6/1ms
review fixtures: M6-F4                       ok                 21.5   1298.6     19.1     1.09     17.4         6/2ms
review fixtures: M6-F5                       ok                 23.9   1367.0     21.9     1.11     19.6         4/3ms
review fixtures: M6-F6                       ok                 21.5   1304.0     21.7     1.17     18.4         6/2ms
review fixtures: M6-F7                       ok                 12.2   1149.5     11.0     none     11.0         1/0ms
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok (memoized)       0.0        -        -
review fixtures: M6-flake7                   ok                 21.6   1310.3     20.0     1.17     16.9         6/2ms
review fixtures: M6-flake8                   ok                 22.5   1342.8     19.5     1.11     17.5        10/5ms
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok                 28.4   1568.1     30.3     1.08     27.8         0/0ms
review fixtures: M6-G4-r                     ok                 34.6   1488.5     26.8     1.08     24.8       23/12ms
review fixtures: M6-G4                       ok                 18.4   1246.2     16.9     1.10     15.2         5/3ms
review fixtures: M6-G5                       ok                  7.8   1108.3      5.9     1.18      5.0         9/4ms
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok                  0.6   1090.2      0.6     none      0.6         0/0ms
review fixtures: M6-P1-f1-p7                 ok                 22.7   1313.8     17.8     1.17     15.1         6/2ms
review fixtures: M6-P1-f1                    ok                 23.3   1327.4     20.7     1.13     18.3        10/5ms
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-S1-f2                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f4                    ok                 60.6   1454.1     15.3     1.11     13.7         9/6ms
review fixtures: M6-T1a                      ok                 34.2   1361.8     30.7
review fixtures: M6-T1b                      ok                 17.5   1227.9     16.0     1.12     14.2         8/5ms
review fixtures: M6-T1c                      ok                 21.4   1270.3     19.8     1.13     17.4        12/8ms
review fixtures: M6-T1d                      ok                 29.3   1514.8     25.2     1.08     23.3       30/14ms
review fixtures: M6-T1e                      ok                 11.0   1108.8      9.2     1.18      7.8        10/4ms
review fixtures: M6-T2a                      ok                 32.2   1521.0     26.7     1.08     24.6       49/26ms
review fixtures: M6-T2b                      ok                 13.9   1229.6     11.9     1.12     10.6         6/4ms
review fixtures: M6-T2c                      ok                 18.9   1248.7     17.2     1.10     15.5         6/4ms
review fixtures: M6-T2d                      ok                 19.0   1250.2     18.7     1.10     16.8         6/4ms
review fixtures: M6-T2f                      ok                 24.2   1539.2     14.7     1.14     12.8       84/46ms
review fixtures: M6-T2g                      ok                 12.1   1152.0     10.7     1.12      9.5         6/2ms
review fixtures: M6-T2h                      ok                  2.6   1093.0      2.5     none      2.5         1/1ms
review fixtures: M6-T3a                      ok                 15.2   1210.4     14.9     none     14.9         3/0ms
review fixtures: M6-T3b                      ok                  8.9   1124.8      8.5     none      8.5         0/0ms
review fixtures: M6-T4a                      ok                 16.1   1213.7     15.8     none     15.8         4/1ms
review fixtures: M6-T4b-f1                   ok                 18.7   1262.3     18.0     1.13     15.8        10/5ms
review fixtures: M6-T4b                      ok                 36.3   1557.5     35.6     1.13     31.5       64/33ms
review fixtures: M6-T5                       ok                  2.7   1093.0      2.6     none      2.6         1/1ms
review fixtures: M6-T6                       ok                 28.0   1506.5     27.0     1.08     25.0        15/7ms
build of generated code                      ok                 35.4   1654.7     45.4
keys: the proof's reading of the reports     ok                 11.4   1153.2     11.1
conformance --profile quick                  ok                  6.7   1614.9      4.1
determinism check (extract, lean twice, cmp) ok                 66.7   1654.7     97.2
near-miss quick (11 programs, all compilers) ok                  2.1   1091.5      2.1
diff --profile quick, fixtures + generated   ok                 49.8   1619.2     91.2
evidence --all                               ok                 32.8   1539.4     73.5
coverage rule (achates coverage)             ok                  1.5   1793.2      0.9
licenses of the public fixtures (achates licenses check) ok                  4.1   1793.2      2.4
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok                 51.9   1079.1     22.6     none     22.6         0/0ms
gradle daemons                               accounting            -        -     14.8
the gate's own shell                         accounting            -        -    359.3
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.01
  at    145.2  took   1.0  cpu   0.9  factor 1.09
  at    166.2  took   2.0  cpu   0.9  factor 1.16
  at    188.3  took   3.1  cpu   1.0  factor 1.26
  at    211.4  took   1.7  cpu   0.9  factor 1.16
  at    233.2  took   0.9  cpu   0.9  factor 1.08
  at    254.2  took   1.0  cpu   0.9  factor 1.13
  at    275.2  took   1.9  cpu   0.9  factor 1.14
  at    297.2  took   0.9  cpu   0.9  factor 1.08
  at    318.1  took   1.6  cpu   0.9  factor 1.08
  at    339.7  took   1.3  cpu   0.9  factor 1.10
  at    361.1  took   9.9  cpu   0.9  factor 1.15
  at    391.0  took   1.9  cpu   0.9  factor 1.11
  at    413.0  took   1.0  cpu   0.9  factor 1.12
  at    434.0  took   1.1  cpu   0.9  factor 1.12
  at    455.1  took   2.6  cpu   0.9  factor 1.11
  at    477.8  took   1.2  cpu   0.9  factor 1.13
  at    499.0  took   1.4  cpu   0.9  factor 1.17
  at    520.5  took   1.1  cpu   0.9  factor 1.09
  at    541.6  took   1.2  cpu   0.9  factor 1.13
  at    562.9  took   1.2  cpu   0.9  factor 1.10
  at    584.2  took   1.1  cpu   0.9  factor 1.12
  at    605.3  took   1.1  cpu   0.9  factor 1.13
  at    626.5  took   1.3  cpu   0.9  factor 1.09
  at    647.9  took   1.1  cpu   0.9  factor 1.12
  at    669.0  took   1.2  cpu   0.9  factor 1.17
  at    690.3  took   1.5  cpu   1.0  factor 1.18
  at    711.9  took   0.5  cpu   0.8  factor 1.03
total ok wall=773.8 budget=600 limit=1800.0 C=2391.1 f=1.01 judged=2351.1 Q=4/1 S=2400.0 (wall over the budget)
```
