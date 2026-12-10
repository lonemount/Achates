# M6-T4e: lane-T gate before round 1

Builder-trusted, 2026-10-23. This session merges main, records rule 5's
STATUS reading separately, and runs the once-only gate before round 1.
The task remains in Tasks in progress; its group-B activation follows
the planned review and dry run.

## Preconditions and merge

Initial head `14255100b473584f3565c83d85bee764418b4968`, clean on
`M6-T4e`. The reviewer's line "M6-T4e reviewer, step before round 1 done;
the gate on lane T next" and the reviewer step are committed there.
Before any test: nproc 4, cpuset `0,2,4,6`; cpu.max `400000 100000`,
7 GiB memory. No other timed command is launched beside these sequential
foreground commands. The gate's preflight and process snapshot are archived.

`git merge-tree --write-tree HEAD main` exited 0 and named no conflict.
`git merge main` merged main `25251b89c` as `2423938bf`; no resolution
or product change is made by this session. The post-merge
`git diff main -- STATUS.md` adds only this branch's three task-history
lines and their separating blank line, removes nothing, and restores no
line removed by main. No cleanup is needed. The separate audit commit is
`a0762a538fa3e86935cfec433eb606c260800274`.

Item 11's root command ran once before that audit commit:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`,
**PASS, exit 0, W183.747 s**, quiet, no MutationNativeTraceTest stop.
The audit's ordinary pre-commit hook independently passed T0:
W8.7/180 s, C10.9/f1.00 = judged10.9/240 CPU s, Q4/1.
Its complete output is `rule5-commit.log.gz`.

## Gate result

One foreground `make gate` on **`a0762a538`**,
**2026-10-23 09:08:03Z–09:31:39Z**. **Green under CLAUDE.md's
budget-only rule**, raw exit **2**, `total FAILED, over budget`.
All **162 check rows / 139 review sets are ok** (122 fresh review sets,
17 memoized); no set over cap, failed/cancelled row, wall-limit end or
rerun. All checks completed before the fixed limit. The gate was not rerun.

| Result | Wall s (budget / limit) | CPU s | Factor | Judged CPU s (share) | Check rows | Review sets |
|---|---:|---:|---:|---:|---:|---:|
| Green by budget-only rule, exit 2 | 1415.0 (600 / 1800) | 4942.3 | 1.00 | 4942.3 (2400) | 162 ok | 139 ok |

The raw table, including every row, cap judgment and probe reading, is
[gate-table.txt](m6-t4e-lane-t-gate/gate-table.txt), reproduced below.
The complete log is [gate.log.gz](m6-t4e-lane-t-gate/gate.log.gz).
The Python wrapper measured W1416.237 s including supervisor launch/return;
the table's W1415.0 is the tier's own span and is used for its judgment.
Start / 600 s / 1200 s / end one-minute host loads:
**1.14 / 11.26 / 8.47 / 3.97**, in `gate-load.txt`.
The gate's scheduler alone runs its own steps concurrently.

The new **review/M6-T4e** set passes **4 ok, 0 failed**:
W21.7 s, C14.5/f1.15 = judged12.6/60 CPU s. Every brought reader also
passes: M1-S1, M3-T4a, M3-T16b, M4-T2a, M4-T4a, M4-T16d, M6-T1b,
M6-T4a and M6-T4b. The newly merged M6-F6b, M6-T2f and M6-T6-act sets
pass too. No reviewer set, pin or fixture is edited in this session.

Goldens: 2,038 IR, 2,038 manifests and 10,485 Lean modules equal.
Determinism: 2,038 IR, 2,038 manifests and 11,590 package files identical.
Quick differential: **18,935/18,935 methods in 1,433 units pass**, **3,827,779
rows**, zero mismatches, JVM/model timeouts, crashes, errors or unmodeled
methods; **0 memoized**. Evidence: **12,815/12,815 pass**, 87 recorded stops,
0 pending or failed; all **2,030** stored results equal, none stale/missing.
Conformance: **139 operations, 0 failed**. The generated-code build, model
closure (49 roots), keys, near-miss, coverage, licenses and role checks pass.
No MutationNativeTraceTest stop occurs in either root command or the gate.

The generated-code build is the largest table row: W838.0 s, C1348.9 CPU s;
the quick differential is W334.5 s, C939.7 CPU s. The raw table also
accounts for Gradle daemons (15.3 CPU s) and the gate's shell (481.6 CPU s).
No count, seed, profile, rule, comparison, cap or budget was changed.

## Round-1 handoff

`STATUS.md` retains the task in progress and records
"M6-T4e · gate green on lane T; round 1 next", with the exact gate table.
`docs/reviews/M6-T4e.md` retains first line `status: requested`, range
`main...M6-T4e`, the implemented sections and all earlier records. Its current
request names the gate head and budget-only green result. Group B's sole
waiting line remains. No Done line, activation or affected deep is claimed.

T1 output and timings are recorded within builder-trusted's allowlist here.
`run-entry.patch` is an append-only entry for triage to carry into
`docs/runs/M6.md`, which this role cannot edit. No gate is rerun for it.
The required final item-11 root command runs once after the STATUS edit;
the ordinary hook's make t0 decides the final records commit.

## Final pre-commit validation

After the final STATUS edit, item 11's foreground command
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`:
**PASS, exit 0, W0.527 s**, quiet and up to date; no
MutationNativeTraceTest stop. Exact times/result are archived in
`root-before-handoff.result.json`, with the output in
`root-before-handoff.log.gz`. The final ordinary hook enforces T0.

## Full gate table

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.6        -        -
install the achates command                  ok                  0.1   1797.2      0.2
achates fixtures lint                        ok                  0.3   1795.7      0.5
achates fixtures build                       ok                  1.1   1795.3      2.1
achates fixtures list                        ok                  0.8   1794.2      0.7
no forbidden keyword in AchatesExec          ok                  0.0   1793.3      0.0
mutation runner self-test                    ok                 44.4   1793.3     52.2
deep verdict judge self-test                 ok                  0.7   1748.8      1.1
make check-promise                           ok                  0.0   1748.1      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.7      0.0
gradle build                                 ok                326.2   1795.7      3.9
golden IR and Lean of the fixtures           ok                 16.7    827.1     14.8
JDK/Kotlin model closure (49 roots)          ok                  1.5    804.5      1.2
make check-roles                             ok                  0.6    896.4      0.2
review fixtures: C1-codecache-f1             ok                 31.2   1177.5     24.6     1.07     22.8       30/23ms
review fixtures: C1-N1                       ok                 36.9   1361.0     26.4     1.08     24.4       61/44ms
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok                 12.8    837.9      8.6     none      8.6       34/26ms
review fixtures: C1-S4                       ok                 11.4    838.6      7.7     1.10      7.0       33/25ms
review fixtures: C1-S5-f1                    ok                 28.3   1101.0     20.1     1.11     18.0       47/34ms
review fixtures: M0-T3b                      ok                  3.7    845.1      1.9     none      1.9         6/6ms
review fixtures: M0-T4                       ok                  6.2    885.4      4.5     1.12      4.0         9/5ms
review fixtures: M0-T5                       ok                 14.9   1477.1      9.5     1.09      8.7       17/10ms
review fixtures: M0-T6                       ok                 16.5   1521.9     11.5     1.12     10.3       27/19ms
review fixtures: M1-S1                       ok                 20.8   1415.5     13.8     1.09     12.6       39/31ms
review fixtures: M1-S2                       ok                  7.8   1037.3      8.0     1.10      7.3       17/12ms
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.1   1522.2      0.1
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok                  8.7   1252.1      6.5     1.11      5.8       19/10ms
review fixtures: M1-T6                       ok                 24.4   1468.8     18.8     1.09     17.2       26/18ms
review fixtures: M2-S1                       ok                 23.9    941.2     21.7
review fixtures: M2-T1a                      ok                  0.2   1469.3      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.2   1604.1      0.1
review fixtures: M2-T1e                      ok                  0.2   1635.9      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok                 13.3   1265.5      8.7     none      8.7       22/14ms
review fixtures: M2-T3b                      ok                 31.7   1635.9     22.0     1.04     21.1       70/49ms
review fixtures: M2-T6a                      ok                 20.7    943.6     15.5     1.10     14.1       38/28ms
review fixtures: M3-D2spike                  ok                 27.9   1183.3     23.4     1.06     21.9       27/20ms
review fixtures: M3-R2                       ok                 19.8    931.8     11.4     1.10     10.3       30/22ms
review fixtures: M3-S1                       ok                 14.1    852.1     11.0     1.10      9.9       29/26ms
review fixtures: M3-T11                      ok                 17.7    949.7     10.4     1.10      9.4       36/26ms
review fixtures: M3-T12                      ok                 52.8   1461.9     12.6     1.08     11.7       45/30ms
review fixtures: M3-T13a                     ok                 63.9   1603.6     31.7     1.10     28.7      112/76ms
review fixtures: M3-T16b                     ok                 17.4    901.6     13.3     none     13.3       29/19ms
review fixtures: M3-T18                      ok                  0.4    687.8      0.2     1.08      0.1         0/0ms
review fixtures: M3-T1a                      ok                  0.1    686.9      0.1
review fixtures: M3-T1c                      ok                 12.1    857.5     14.1     none     14.1       24/21ms
review fixtures: M3-T3a                      ok                  0.2    687.1      0.1
review fixtures: M3-T3b                      ok                 47.8   1408.9     35.4     1.09     32.4       94/77ms
review fixtures: M3-T3c                      ok                 27.8    806.0     23.5
review fixtures: M3-T4a                      ok                 37.9   1235.1     26.2     1.08     24.2       41/31ms
review fixtures: M3-T6                       ok                 35.8   1191.3     23.5     1.06     22.0       31/22ms
review fixtures: M4-F2                       ok                  6.1    688.5      5.8
review fixtures: M4-F4                       ok                 15.9    702.9     10.3
review fixtures: M4                          ok                 17.7    706.4     11.8
review fixtures: M4-T15a                     ok                  5.8    709.0      3.7
review fixtures: M4-T15b                     ok                  7.7    716.8      5.3
review fixtures: M4-T16b                     ok                  0.2    717.3      0.1
review fixtures: M4-T16c                     ok                 14.9    853.7      8.0     1.10      7.2       32/28ms
review fixtures: M4-T16d                     ok                 21.2    962.6     14.7     1.10     13.2       43/32ms
review fixtures: M4-T1a                      ok                  5.1    722.6      3.4
review fixtures: M4-T1c                      ok                  0.2    723.1      0.1
review fixtures: M4-T1d                      ok                 20.9    744.2     13.5
review fixtures: M4-T1e                      ok                  7.4    824.9      4.6     1.13      4.0        12/8ms
review fixtures: M4-T2a                      ok                 38.9    745.5     23.8
review fixtures: M4-T2b                      ok                 58.1    746.2     34.6
review fixtures: M4-T3a                      ok                 19.1   1196.8     13.5     1.06     12.7        15/7ms
review fixtures: M4-T3b                      ok                  5.0    812.5      3.4     none      3.4         9/7ms
review fixtures: M4-T4a                      ok                 24.0   1009.7     18.4     1.12     16.3       41/26ms
review fixtures: M4-T4b                      ok                 33.9   1255.8     23.8     1.08     21.9       52/33ms
review fixtures: M4-T6                       ok                 16.1    761.8     10.8
review fixtures: M4-T8e                      ok                  0.1    762.1      0.1
review fixtures: M5-deeprow-f1               ok                 13.6    879.9      9.6     none      9.6       27/19ms
review fixtures: M5-diffmemo                 ok                 16.9    902.5     12.6     1.09     11.6       27/18ms
review fixtures: M5-F3a                      ok                 19.8    963.7     13.8     1.10     12.4       37/28ms
review fixtures: M5-F3b-f1                   ok                  5.8    815.7      3.7     none      3.7         5/4ms
review fixtures: M5-F3b-f2                   ok                 18.4   1115.4     18.4     1.12     16.4       33/24ms
review fixtures: M5-F3b-f3                   ok                 29.9   1129.5     24.5     1.11     21.9       60/43ms
review fixtures: M5-F3b                      ok                 28.6   1444.3     25.8     1.08     23.9       24/17ms
review fixtures: M5-F4                       ok                 28.2    806.5     23.4
review fixtures: M5-t0warm                   ok                  5.8    821.7      1.4     1.13      1.2        10/6ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok                 21.6    985.5     15.0     1.13     13.2       29/18ms
review fixtures: M5-T1a                      ok                 13.8    866.2      8.7     1.10      7.8       23/20ms
review fixtures: M5-T1b                      ok                  4.6    817.4      3.4     1.13      3.0         3/1ms
review fixtures: M5-T1c                      ok                 19.6    969.5     13.8     1.13     12.2       35/24ms
review fixtures: M5-T1d-d3                   ok                 13.3    867.2      9.8     1.10      8.9       21/16ms
review fixtures: M5-T1d                      ok                 15.6    895.7     11.2     1.12     10.0       23/17ms
review fixtures: M5-T1-f1                    ok                 35.0   1243.3     25.2     1.08     23.3       38/30ms
review fixtures: M5-T1-f2                    ok                 17.6    764.0      9.3
review fixtures: M5-T2a                      ok                 32.0    776.3     19.5
review fixtures: M5-T2b                      ok                  9.9    841.2      6.0     1.10      5.4       24/23ms
review fixtures: M5-T2c                      ok                 40.0   1404.4     27.7     1.09     25.4       80/66ms
review fixtures: M5-T2d                      ok                  0.2    776.8      0.1
review fixtures: M5-T2-f1                    ok                 28.6   1046.1     18.4     1.10     16.6       52/38ms
review fixtures: M5-T7b                      ok                  0.1    777.0      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  2.6    807.3      2.1     none      2.1         3/3ms
review fixtures: M6-F1                       ok                 15.4    911.9     12.8     1.09     11.7       28/18ms
review fixtures: M6-F2                       ok                 28.4   1129.5     18.4     1.11     16.4       58/42ms
review fixtures: M6-F4                       ok                 24.7   1208.1     19.9     1.06     18.7       26/13ms
review fixtures: M6-F5                       ok                 30.5   1146.1     22.3     1.10     20.1       50/38ms
review fixtures: M6-F6b                      ok                 49.2   1284.5     27.9     1.11     25.0       89/57ms
review fixtures: M6-F6                       ok                 30.9   1066.1     22.3     1.09     20.3       57/44ms
review fixtures: M6-F7                       ok                 15.4    917.1     11.1     1.09     10.1       21/15ms
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok (memoized)       0.0        -        -
review fixtures: M6-flake7                   ok                 31.2   1068.8     20.4     1.09     18.6       59/46ms
review fixtures: M6-flake8                   ok                 33.1   1099.5     19.6     1.11     17.6       61/47ms
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok                 43.8   1495.3     29.7     1.09     27.2       63/39ms
review fixtures: M6-G4-r                     ok                 58.2   1323.8     27.5     1.07     25.6       92/58ms
review fixtures: M6-G4                       ok                 25.1   1017.4     17.0     1.07     15.8       39/24ms
review fixtures: M6-G5                       ok                  9.2    831.1      5.8     none      5.8       24/17ms
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok                  1.0    778.1      0.5     none      0.5         2/2ms
review fixtures: M6-P1-f1-p7                 ok                 25.5   1155.2     17.4     1.10     15.7       24/18ms
review fixtures: M6-P1-f1                    ok                 31.2   1364.1     20.5     1.08     18.9       59/46ms
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-S1-f2                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f4                    ok                 46.6   1451.2     15.5     1.08     14.3       42/26ms
review fixtures: M6-T1a                      ok                 35.4    799.6     30.0
review fixtures: M6-T1b                      ok                 22.3    992.0     15.9     1.12     14.1       28/20ms
review fixtures: M6-T1c                      ok                 28.0   1505.3     19.7     1.09     18.0       49/31ms
review fixtures: M6-T1d                      ok                 40.1   1372.8     25.2     1.08     23.3       77/61ms
review fixtures: M6-T1e                      ok                 11.9    869.6      8.9     1.10      8.1       23/16ms
review fixtures: M6-T2a                      ok                 47.7   1332.5     27.2     1.07     25.3       62/38ms
review fixtures: M6-T2b                      ok                 20.0    922.6     11.9     1.09     10.9       30/20ms
review fixtures: M6-T2c                      ok                 26.1   1072.4     17.3     1.09     15.8       50/43ms
review fixtures: M6-T2d                      ok                 28.0   1096.9     19.1     1.11     17.1       50/37ms
review fixtures: M6-T2f                      ok                 25.6   1155.2     19.4     1.10     17.6       24/18ms
review fixtures: M6-T2g                      ok                 14.2    883.9     10.6     1.12      9.4       26/18ms
review fixtures: M6-T2h                      ok                  3.4    809.7      2.6     none      2.6         4/3ms
review fixtures: M6-T3a                      ok                 20.6    983.4     14.6     1.13     12.9       31/19ms
review fixtures: M6-T3b                      ok                 11.6    879.0      8.4     none      8.4       24/17ms
review fixtures: M6-T4a                      ok                 22.9   1006.6     15.3     1.12     13.6       38/26ms
review fixtures: M6-T4b-f1                   ok                 22.7   1029.4     17.4     1.07     16.2       29/21ms
review fixtures: M6-T4b                      ok                 44.0   1539.5     36.0     1.12     32.1       57/37ms
review fixtures: M6-T4c                      ok                 30.2   1221.7     21.8     1.12     19.4       36/25ms
review fixtures: M6-T4e                      ok                 21.7   1394.5     14.5     1.15     12.6       37/27ms
review fixtures: M6-T5                       ok                  3.5    810.1      2.6     none      2.6         4/3ms
review fixtures: M6-T6-act                   ok                 25.1   1035.0     17.6     1.07     16.4       38/28ms
review fixtures: M6-T6                       ok                 34.4   1556.7     28.6     1.10     25.8       34/21ms
build of generated code                      ok                838.0   1635.9   1348.9
keys: the proof's reading of the reports     ok                 15.9    778.1     11.1
conformance --profile quick                  ok                 78.6   1635.4    177.9
determinism check (extract, lean twice, cmp) ok                 76.6   1332.7     93.4
near-miss quick (11 programs, all compilers) ok                  3.1    802.8      2.2
diff --profile quick, fixtures + generated   ok                334.5    797.7    939.7
evidence --all                               ok                 20.2    462.9     69.6
coverage rule (achates coverage)             ok                  1.9   1793.3      0.9
licenses of the public fixtures (achates licenses check) ok                  5.3   1793.3      2.3
review fixtures: M1-T4b                      ok                 13.9    438.5     15.5     none     15.5         0/0ms
review fixtures: M3-T2                       ok                  4.5    439.2      4.2     none      4.2         0/0ms
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok                 53.7    440.6     22.2     none     22.2         0/0ms
gradle daemons                               accounting            -        -     15.3
the gate's own shell                         accounting            -        -    481.6
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    164.0  took   0.8  cpu   0.8  factor 1.04
  at    184.9  took   1.7  cpu   0.9  factor 1.10
  at    206.6  took   1.6  cpu   0.9  factor 1.12
  at    228.3  took   2.1  cpu   0.9  factor 1.12
  at    250.5  took   1.1  cpu   0.9  factor 1.10
  at    271.6  took   1.4  cpu   0.9  factor 1.13
  at    293.1  took   1.4  cpu   0.9  factor 1.12
  at    314.5  took   1.5  cpu   0.9  factor 1.09
  at    336.1  took   1.3  cpu   0.9  factor 1.09
  at    357.4  took   1.2  cpu   0.9  factor 1.08
  at    378.7  took   1.3  cpu   0.9  factor 1.09
  at    400.0  took   1.3  cpu   0.9  factor 1.09
  at    421.4  took   1.6  cpu   0.9  factor 1.15
  at    443.1  took   1.3  cpu   0.9  factor 1.10
  at    464.5  took   1.3  cpu   0.9  factor 1.08
  at    485.9  took   1.2  cpu   0.9  factor 1.07
  at    507.2  took   2.3  cpu   0.9  factor 1.14
  at    529.5  took   2.3  cpu   0.9  factor 1.16
  at    551.9  took   1.2  cpu   0.9  factor 1.11
  at    573.2  took   1.1  cpu   0.9  factor 1.08
  at    594.4  took   1.4  cpu   0.9  factor 1.12
  at    615.8  took   2.0  cpu   0.9  factor 1.06
  at    637.8  took   1.4  cpu   0.9  factor 1.07
  at    659.3  took   1.4  cpu   0.9  factor 1.10
  at    680.7  took   1.3  cpu   0.9  factor 1.11
  at    702.0  took   1.6  cpu   0.9  factor 1.12
  at    723.7  took   1.5  cpu   0.9  factor 1.11
  at    745.2  took   1.4  cpu   0.9  factor 1.09
  at    766.7  took   1.4  cpu   0.9  factor 1.10
  at    788.2  took   1.2  cpu   0.9  factor 1.07
  at    809.5  took   1.3  cpu   0.9  factor 1.12
  at    830.9  took   1.8  cpu   0.9  factor 1.13
  at    852.7  took   1.4  cpu   0.9  factor 1.10
  at    874.2  took   1.8  cpu   0.9  factor 1.10
  at    896.1  took   1.4  cpu   0.9  factor 1.09
  at    917.6  took   1.4  cpu   0.9  factor 1.12
  at    939.0  took   1.3  cpu   0.9  factor 1.10
  at    960.4  took   1.4  cpu   0.9  factor 1.10
  at    981.8  took   1.5  cpu   0.9  factor 1.13
  at   1003.4  took   1.3  cpu   0.8  factor 1.05
  at   1024.8  took   1.7  cpu   0.9  factor 1.10
  at   1046.5  took   1.6  cpu   0.9  factor 1.10
  at   1068.1  took   1.5  cpu   0.9  factor 1.14
  at   1089.7  took   1.4  cpu   0.9  factor 1.10
  at   1111.1  took   1.3  cpu   0.9  factor 1.08
  at   1132.5  took   0.8  cpu   0.8  factor 1.05
  at   1153.3  took   0.8  cpu   0.9  factor 1.08
  at   1174.2  took   0.8  cpu   0.9  factor 1.06
  at   1195.0  took   0.8  cpu   0.9  factor 1.07
  at   1215.9  took   1.3  cpu   0.9  factor 1.10
  at   1237.2  took   0.8  cpu   0.8  factor 1.05
  at   1258.0  took   1.3  cpu   0.9  factor 1.10
  at   1279.4  took   0.9  cpu   0.9  factor 1.09
  at   1300.3  took   1.1  cpu   0.9  factor 1.11
  at   1321.4  took   1.2  cpu   0.9  factor 1.11
  at   1342.7  took   0.9  cpu   0.9  factor 1.11
  at   1415.0  took   0.5  cpu   0.8  factor 1.00
total FAILED, over budget wall=1415.0 budget=600 limit=1800.0 C=4942.3 f=1.00 judged=4942.3 Q=4/1 S=2400.0 (wall over the budget)
```
