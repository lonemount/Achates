# M6-T4c: lane-T gate after round-2 F2 repair

2026-10-22, builder-trusted. The person's gate-only continuation before
round 3. Starting HEAD `5b79236172ccf11715f776a69779760de63cf6c7` is clean;
repair `8a705c137619532b8de1a7e3022f87853f4e5ec1` and round-3 request
`5b7923617` were checked committed first. The request's exact first line,
`status: requested (round 3)`, stays unchanged.

## Lane, main and the separate rule-5 audit

First checks pass: nproc 4, cpuset `0,2,4,6`, cpu.max `400000 100000`,
memory.max 7516192768 (7 GiB). No other validation command runs beside
the sequential foreground commands in this container.

The brief says main moved, but local main is still
`f25a127562625e3c622c5710f6f3dfcbd6ea46e9`, already merged at `d51b79f14`.
The required `git merge-tree --write-tree --name-only HEAD main` exits 0,
no conflict (tree `b6906a480272476d3d1521379c8f350c10012606`);
`git merge main` reports `Already up to date.` Main is unchanged at the
end of the gate. No new merge commit or resolution is needed.

Read `git diff main -- STATUS.md`: 418 added lines, 0 removed. They are
this branch's task, gate and reviewer history and its answered human route.
Main is the merge base; no line removed by main was restored by the union
driver, so none needs removing. The audit is committed alone in
`1e65ae9e75d5ba99b7f3b99304a3956d3f853e4b` (STATUS only).

After that STATUS edit, item 11 ran once in the foreground:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`,
exit 0, W2.464 s, silent. Standalone T0 passed (W8.0/180 s,
C/f9.7/240 CPU s, f1.00, Q4/1); the ordinary audit-commit hook T0 also
passed (W6.6/180 s, C/f8.3/240 CPU s, f1.00, Q4/1). No native-trace stop.

## One foreground gate: green; round 3 next

**Tested commit: `1e65ae9e75d5ba99b7f3b99304a3956d3f853e4b`.** Tracked files were clean at the start.
One foreground `make gate`, 23:25:06–23:37:18 UTC, **PASS, exit 0,
`total ok`**. All **158 check rows / 135 review sets ok**, 134 fresh rows
and 24 memoized. Tier W731.7/1800 s; C2305.2/f1.00 =
judged2305.2/2400 CPU s, Q4/1. Wall exceeds 600 s; CPU stays within its
share under CLAUDE.md and PLAN 10.3 item 8. No set over its cap,
cancellation or wall-limit end; no gate or individual-set rerun.

- `review/M6-T4c`: **8 ok, 0 failed**, all 23 judged method/compiler
  pairs pass, 18 differential results read and six controls equal.
  W25.0 s, CPU22.4/f1.11 = judged20.2 s. The unchanged set runs the
  repaired product without `--plant` or `--update`.
- `review/M6-T6`: **41 ok, 0 failed**, W30.0 s,
  CPU27.6/f1.07 = judged25.7 s.
- Goldens: 2,031 IR documents, 2,031 manifests and 10,450 Lean modules
  all equal. Differential: 14,517 methods pass, 2,859,663 rows,
  0 mismatches, timeouts or crashes. Evidence: 12,792 judged, all pass;
  the 87 recorded stops remain.
- Gradle build, generated code, determinism, quick conformance,
  near-misses, model closure, coverage, licenses and role checks all ok.
  Gradle emitted one 120-second stall diagnostic sampling its client
  waiting on its daemon; the build subsequently finished **ok**, W305.4 s.
  This is retained in the full log; no step ended by the limit.
- Prescribed start / 600 s / end load: **2.14 / 7.96 / 3.73**
  (`load.txt`). The foreground driver waits for make and samples load
  every 600 s; no extra validation runs beside it. No native-trace stop.

The exact line under the F2 repair in Tasks in progress is
“M6-T4c · gate green on lane T; round 3 next”, with the complete table.
The request records the tested commit and result, retains
`main...M6-T4c` and its first line, and keeps all earlier rounds. By the
person's specific continuation, the task stays in Tasks in progress for
round 3. The dry run, activation and affected deep remain later steps.

No implementation, fixture, rule, budget, cap, limit or count changed.
This record implements plan/M6-tasks.md “Every task”, rule 5, and the
person's round-3 gate handoff. The repair's implemented sections remain
ir-spec L1/L7/L30 and 2.5 with ownership 3.1; the full branch's scope is
retained in the request.

Records in `m6-t4c-gate4/`: exact heads/lane/exits/times in JSON;
original complete gate output in `gate.log.gz`; complete table in
`gate-table.txt`; merge preview/output and the rule-5 diff/audit;
item-11, standalone T0 and ordinary audit-hook logs; `load.txt`;
small excerpts of the two named reviewer sets. `run-entry.patch` is the
T1 record for triage to apply to `docs/runs/M6.md`, outside
builder-trusted's path allowlist.

The final required item-11 command ran once after the final STATUS edit:
exit 0, W0.552 s, silent, no native-trace stop (`item11-final.json` and
`item11-final.log.gz`). Final standalone `make t0` passes, exit 0:
W6.8/180 s, C/f8.5/240 CPU s, f1.00, Q4/1 (`final-t0.log.gz`).
The ordinary pre-commit hook still decides the record commit.

## Complete gate table

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.6        -        -
install the achates command                  ok                  0.1   1797.2      0.2
achates fixtures lint                        ok                  0.3   1795.6      0.5
achates fixtures build                       ok                  1.1   1795.2      2.1
achates fixtures list                        ok                  0.6   1794.1      0.7
no forbidden keyword in AchatesExec          ok                  0.0   1793.4      0.0
mutation runner self-test                    ok                 28.3   1793.4     50.2
deep verdict judge self-test                 ok                  0.7   1765.0      1.2
make check-promise                           ok                  0.0   1764.3      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.7      0.0
gradle build                                 ok                305.4   1795.6      3.8
golden IR and Lean of the fixtures           ok                  1.9   1153.4      2.4
JDK/Kotlin model closure (49 roots)          ok                  1.2   1139.5      1.2
make check-roles                             ok                  1.1   1201.2      0.6
review fixtures: C1-codecache-f1             ok                 25.2   1397.7     24.2     1.07     22.6       24/19ms
review fixtures: C1-N1                       ok                 21.2   1551.7     24.7     1.06     23.1         6/4ms
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok                  8.3   1155.3      8.2     1.06      7.7         4/4ms
review fixtures: C1-S4                       ok                  9.5   1163.0      7.5     none      7.5       14/11ms
review fixtures: C1-S5-f1                    ok                 20.5   1308.1     19.3     1.09     17.6       21/13ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 12.0   1571.4     13.1     1.04     12.5         0/0ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                 14.6   1586.1     15.5
review fixtures: M1-T2                       ok                  7.7   1432.1     10.5     none     10.5         3/1ms
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 19.7   1487.6     18.7     1.11     16.8       23/21ms
review fixtures: M2-S1                       ok                 15.1   1251.3     18.4
review fixtures: M2-T1a                      ok                  0.1   1487.8      0.1
review fixtures: M2-T1c                      ok                  5.9   1377.2      6.9     none      6.9         7/4ms
review fixtures: M2-T1d                      ok                 23.4   1609.7     20.1
review fixtures: M2-T1e                      ok                 23.5   1642.3     19.8
review fixtures: M2-T2a                      ok                  7.6   1467.9     11.6     1.10     10.4         6/3ms
review fixtures: M2-T2b                      ok                 20.5   1490.1     23.0     1.11     20.7       25/23ms
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 16.5   1659.0     21.4     1.06     20.1         6/4ms
review fixtures: M2-T6a                      ok                 14.6   1266.1     15.0     1.09     13.7       16/11ms
review fixtures: M3-D2spike                  ok                 22.4   1371.2     23.4     1.06     22.0       26/21ms
review fixtures: M3-R2                       ok                 11.4   1205.3     11.0     none     11.0        14/9ms
review fixtures: M3-S1                       ok                  9.1   1172.3     10.8     1.10      9.7         3/1ms
review fixtures: M3-T11                      ok                 10.7   1206.0     10.2     none     10.2        13/9ms
review fixtures: M3-T12                      ok                 48.4   1473.7     12.7     1.10     11.5       28/21ms
review fixtures: M3-T13a                     ok                 42.0   1594.9     31.5     1.04     30.1       48/33ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2   1137.9      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                 14.5   1235.1     19.9
review fixtures: M3-T1c                      ok                  9.5   1165.0     13.9     none     13.9        13/8ms
review fixtures: M3-T3a                      ok                 14.1   1220.3     12.7
review fixtures: M3-T3b                      ok                 37.2   1467.7     34.6     1.10     31.3       20/14ms
review fixtures: M3-T3c                      ok                 25.4   1397.5     23.7
review fixtures: M3-T4a                      ok                 37.3   1525.2     25.0     1.10     22.5      106/84ms
review fixtures: M3-T6                       ok                 22.8   1425.1     22.9     1.07     21.4       27/20ms
review fixtures: M4-F2                       ok                  0.4   1137.9      0.3
review fixtures: M4-F4                       ok                 11.6   1175.9     10.1
review fixtures: M4                          ok                 12.0   1188.9     11.0
review fixtures: M4-T15a                     ok                  0.1   1137.9      0.1
review fixtures: M4-T15b                     ok                  5.6   1151.2      5.1
review fixtures: M4-T16b                     ok                  0.1   1138.1      0.1
review fixtures: M4-T16c                     ok                  9.2   1174.2      7.7     1.10      6.9         3/1ms
review fixtures: M4-T16d                     ok                 16.1   1251.3     14.1     none     14.1       18/13ms
review fixtures: M4-T1a                      ok                  3.3   1144.0      3.2
review fixtures: M4-T1c                      ok                  4.7   1147.4      4.3
review fixtures: M4-T1d                      ok                  0.1   1138.1      0.1
review fixtures: M4-T1e                      ok                  4.9   1153.1      4.4     none      4.4         2/1ms
review fixtures: M4-T2a                      ok                 13.6   1221.4     11.7
review fixtures: M4-T2b                      ok                  0.1   1138.2      0.1
review fixtures: M4-T3a                      ok                 14.3   1290.8     13.3     none     13.3        13/7ms
review fixtures: M4-T3b                      ok                  3.5   1145.4      3.3     none      3.3         2/1ms
review fixtures: M4-T4a                      ok                 17.7   1269.2     17.9     1.09     16.3       21/14ms
review fixtures: M4-T4b                      ok                 24.6   1402.0     22.9     1.07     21.4       22/17ms
review fixtures: M4-T6                       ok                 11.7   1176.8     10.5
review fixtures: M4-T8e                      ok                  0.1   1138.4      0.1
review fixtures: M5-deeprow-f1               ok                  9.4   1182.0      9.3     none      9.3         8/4ms
review fixtures: M5-diffmemo                 ok                 15.8   1236.0     12.2     1.08     11.3       34/31ms
review fixtures: M5-F3a                      ok                 15.2   1253.6     13.2     1.09     12.1       18/14ms
review fixtures: M5-F3b-f1                   ok                  4.0   1148.1      3.5     1.06      3.3         1/0ms
review fixtures: M5-F3b-f2                   ok                 12.9   1226.2     17.5     none     17.5       19/21ms
review fixtures: M5-F3b-f3                   ok                 21.1   1323.9     23.9     1.09     21.9       22/15ms
review fixtures: M5-F3b                      ok                 28.1   1371.8     25.3     1.06     23.8       31/28ms
review fixtures: M5-F4                       ok                 25.1   1400.1     23.3
review fixtures: M5-t0warm                   ok                  3.4   1143.1      1.3     none      1.3         1/0ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok                 16.4   1270.2     14.8     none     14.8       20/13ms
review fixtures: M5-T1a                      ok                 11.5   1164.7      8.5     none      8.5       15/11ms
review fixtures: M5-T1b                      ok                  3.4   1146.7      3.3     1.06      3.1         2/1ms
review fixtures: M5-T1c                      ok                 16.7   1238.3     13.1     1.08     12.1       34/28ms
review fixtures: M5-T1d-d3                   ok                  9.1   1207.6      9.5     none      9.5        11/7ms
review fixtures: M5-T1d                      ok                 11.7   1213.0     10.8     1.03     10.4        12/9ms
review fixtures: M5-T1-f1                    ok                 26.4   1424.3     24.6     1.07     22.9       32/24ms
review fixtures: M5-T1-f2                    ok                 11.4   1193.7      9.0
review fixtures: M5-T2a                      ok                 19.0   1348.7     19.0
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok                 29.6   1460.1     27.1     1.10     24.4       14/11ms
review fixtures: M5-T2d                      ok                  0.1   1138.4      0.1
review fixtures: M5-T2-f1                    ok                 18.6   1302.7     17.9     1.09     16.4        15/9ms
review fixtures: M5-T7b                      ok                  0.0   1138.6      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  1.8   1139.5      2.0     none      2.0         2/1ms
review fixtures: M6-F1                       ok                 11.6   1195.1     12.5     1.09     11.4         3/2ms
review fixtures: M6-F2                       ok                 20.5   1311.4     17.7     1.09     16.2       18/11ms
review fixtures: M6-F4                       ok                 22.9   1328.4     19.9     1.09     18.2       18/11ms
review fixtures: M6-F5                       ok                 24.1   1372.3     21.7     1.06     20.5       27/21ms
review fixtures: M6-F6                       ok                 21.2   1329.5     21.2     1.09     19.4       15/10ms
review fixtures: M6-F7                       ok                 11.5   1198.2     10.8     1.09      9.9         7/6ms
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok (memoized)       0.0        -        -
review fixtures: M6-flake7                   ok                 21.7   1333.3     19.5     1.09     17.9       18/14ms
review fixtures: M6-flake8                   ok                 19.5   1348.0     18.9     1.07     17.5       17/17ms
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok                 32.5   1430.3     29.2     1.07     27.2       35/26ms
review fixtures: M6-G4-r                     ok                 27.4   1552.8     26.3     1.06     24.6       21/15ms
review fixtures: M6-G4                       ok                 17.7   1284.0     16.5     1.09     15.2       21/11ms
review fixtures: M6-G5                       ok                  6.1   1153.6      5.6     none      5.6         2/1ms
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok                  0.6   1139.3      0.6     none      0.6         2/1ms
review fixtures: M6-P1-f1-p7                 ok                 19.7   1353.2     16.8     1.07     15.6       21/20ms
review fixtures: M6-P1-f1                    ok                 21.5   1374.8     20.4     1.06     19.3       20/14ms
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-S1-f2                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f4                    ok                 37.0   1469.4     15.2     1.10     13.7       21/15ms
review fixtures: M6-T1a                      ok                 22.8   1559.3     29.4
review fixtures: M6-T1b                      ok                 17.1   1276.4     15.5     1.09     14.2       25/14ms
review fixtures: M6-T1c                      ok                 19.5   1343.5     18.9     1.07     17.5       14/10ms
review fixtures: M6-T1d                      ok                 29.6   1498.2     24.8     1.11     22.4       31/26ms
review fixtures: M6-T1e                      ok                  8.7   1183.2      8.6     none      8.6         9/6ms
review fixtures: M6-T2a                      ok                 37.9   1536.3     26.3     1.08     24.2      118/95ms
review fixtures: M6-T2b                      ok                 14.4   1219.9     11.7     1.03     11.3       15/15ms
review fixtures: M6-T2c                      ok                 17.2   1286.6     16.5     1.09     15.2        19/9ms
review fixtures: M6-T2d                      ok                 18.5   1305.4     17.9     1.09     16.4       17/12ms
review fixtures: M6-T2g                      ok                 10.9   1199.9     10.4     1.09      9.6         8/7ms
review fixtures: M6-T2h                      ok                  2.3   1141.8      2.5     none      2.5         1/0ms
review fixtures: M6-T3a                      ok                 17.6   1243.9     14.1     1.08     13.0       36/27ms
review fixtures: M6-T3b                      ok                 10.3   1164.1      8.2     none      8.2       15/11ms
review fixtures: M6-T4a                      ok                 15.0   1259.0     14.8     1.09     13.5       12/10ms
review fixtures: M6-T4b-f1                   ok                 17.0   1287.5     16.8     1.09     15.4        18/9ms
review fixtures: M6-T4b                      ok                 24.5   1576.5     32.9     1.04     31.4         1/1ms
review fixtures: M6-T4c                      ok                 25.0   1498.9     22.4     1.11     20.2       26/20ms
review fixtures: M6-T5                       ok                  2.9   1142.7      2.5     none      2.5         1/0ms
review fixtures: M6-T6                       ok                 30.0   1430.3     27.6     1.07     25.7       32/24ms
build of generated code                      ok                 34.4   1659.0     44.2
keys: the proof's reading of the reports     ok                 10.6   1186.6     10.8
conformance --profile quick                  ok                  8.7   1618.6      4.0
determinism check (extract, lean twice, cmp) ok                 63.9   1659.0     92.3
near-miss quick (11 programs, all compilers) ok                  1.9   1140.4      2.1
diff --profile quick, fixtures + generated   ok                 47.7   1624.4     86.6
evidence --all                               ok                 31.4   1530.4     70.2
coverage rule (achates coverage)             ok                  1.1   1793.4      0.9
licenses of the public fixtures (achates licenses check) ok                  3.2   1793.4      2.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok                 54.9   1124.1     21.8     none     21.8         0/0ms
gradle daemons                               accounting            -        -     13.5
the gate's own shell                         accounting            -        -    332.7
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    140.9  took   0.9  cpu   0.9  factor 1.06
  at    161.9  took   1.8  cpu   0.9  factor 1.10
  at    183.8  took   2.6  cpu   0.9  factor 1.16
  at    206.4  took   1.4  cpu   0.9  factor 1.11
  at    227.9  took   0.8  cpu   0.8  factor 1.04
  at    248.7  took   1.1  cpu   0.9  factor 1.06
  at    269.8  took   1.1  cpu   0.9  factor 1.08
  at    291.0  took   1.6  cpu   0.9  factor 1.10
  at    312.7  took   1.6  cpu   0.9  factor 1.11
  at    334.4  took   1.3  cpu   0.9  factor 1.10
  at    355.8  took   1.0  cpu   0.9  factor 1.10
  at    376.8  took   1.0  cpu   0.9  factor 1.07
  at    397.9  took   1.2  cpu   0.9  factor 1.07
  at    419.1  took   1.2  cpu   0.9  factor 1.07
  at    440.4  took   1.0  cpu   0.9  factor 1.06
  at    461.5  took   1.1  cpu   0.9  factor 1.07
  at    482.7  took   1.1  cpu   0.9  factor 1.09
  at    503.8  took   1.2  cpu   0.9  factor 1.09
  at    525.1  took   1.1  cpu   0.9  factor 1.09
  at    546.2  took   1.0  cpu   0.9  factor 1.09
  at    567.3  took   1.5  cpu   0.9  factor 1.08
  at    588.8  took   0.9  cpu   0.8  factor 1.03
  at    609.8  took   1.0  cpu   0.9  factor 1.09
  at    630.9  took   1.9  cpu   0.9  factor 1.10
  at    652.9  took   1.0  cpu   0.9  factor 1.06
total ok wall=731.7 budget=600 limit=1800.0 C=2305.2 f=1.00 judged=2305.2 Q=4/1 S=2400.0 (wall over the budget)
```
