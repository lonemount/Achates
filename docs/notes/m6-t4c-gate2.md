# M6-T4c: lane-T gate after the repaired recipe

2026-10-22, builder-trusted. The person’s gate-only continuation before
round 1. Starting HEAD `24c5466d03f28bd159e5c4fb60cfc7359defd66c` is clean
and contains the required committed reviewer line:
“M6-T4c reviewer, review/M6-T6 green on the repaired recipe; the gate on lane T next”.
It answers the stop in `ef29ef71c`, whose STATUS line and words are kept.
The earlier red gate and its records remain history in `m6-t4c-gate.md`.

## Main merge and rule 5

Lane T checked: nproc 4, cpuset `0,2,4,6`, cpu.max `400000 100000`,
memory.max 7516192768 (7 GiB). The container holds no other validation
command. All commands run sequentially in the foreground.

`git merge-tree --write-tree --name-only HEAD main` exited 0, with no
conflict file, tree `6b6652976e2113df094b09aa4e4bf9ceef0589f9`.
Main `f25a127562625e3c622c5710f6f3dfcbd6ea46e9` merged automatically at
`d51b79f14`; no manual resolution or edit is in that merge.

Read `git diff main -- STATUS.md` after the merge: 19 added lines, no
deleted line. They are this branch’s task and handoff history and its
answered human route. Main removed no unique nonblank STATUS line since
the merge base `dae958042`; none was restored by the union driver.
Nothing needs removing. The audit and claim are committed separately
before the gate, as rule 5 requires.

The foreground item-11 root command before the merge commit passed once:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, exit 0,
W167.01 s. An initial timer invocation failed before starting Gradle
(`/usr/bin/time` is absent); the shell’s `time -p` measured the sole run.
The merge commit’s ordinary pre-commit T0 passed: total ok, W28.1/180 s,
C78.5/f1.00 = judged78.5/240 CPU s, Q4/1; all rows ok, 14,517 smoke
methods pass, no mismatches/timeouts/crashes. No MutationNativeTraceTest
stop. The required root command runs once again after the audit’s STATUS
edit and before its commit; the ordinary hook still decides the commit.

The audit’s foreground item-11 command passed once, exit 0, W162.91 s;
no MutationNativeTraceTest stop. Its ordinary hook result is retained in
`m6-t4c-gate2/rule5-commit.log.gz`.

The audit commit is `063c93b02dd4abf1c818bbedde6bc3893c532b15`.
Its ordinary hook T0 passed: total ok, W6.7/180 s, C8.3/f1.00 =
judged8.3/240 CPU s, Q4/1; every row ok, no native-trace stop.

## Gate: green; round 1 next

Exactly one foreground `make gate` ran on
`063c93b02dd4abf1c818bbedde6bc3893c532b15`, with main
`f25a127562625e3c622c5710f6f3dfcbd6ea46e9` merged and tracked files clean.
Start 2026-10-22 21:04:11 UTC, end 21:16:28 UTC. Exit 0, `total ok`.

- **157 check rows / 134 review sets all ok**, 134 fresh rows and 23 memoized.
- W736.7 s, budget 600 s, wall limit 1800 s; C2313.6, f1.00,
  judged2313.6 of 2400 CPU s, Q4/1. Wall is over the budget, CPU within
  its share. This is green under CLAUDE.md and PLAN §10.3 item 8.
- No set over its cap, cancelled row, wall-limit end or reader refusal.
  No gate or individual row rerun.
- `review/M6-T6`: **41 ok, 0 failed**, W22.3 s, CPU26.6/f1.06 =
  judged24.9 s. The earlier red is answered by the committed recipe/text
  repair, the reviewer's green handoff and this gate; its history is kept.
- Golden comparison: 2,031 IR documents, 2,031 manifests and 10,450 Lean
  modules all equal. Differential: 14,517 methods pass, 2,859,663 rows,
  0 mismatches, timeouts or crashes. Generated code, determinism, quick
  conformance, near-misses, evidence, coverage and model closure all ok.
- Start / 600 s / end host load: **1.28 / 7.50 / 3.06** (`load.txt`).
  The sampler runs beside the foreground command, with no other validation
  running in this container.

The task stays in Tasks in progress with the person's exact line:
“M6-T4c · gate green on lane T; round 1 next”. The complete table is
also placed under that line. The review request's first line remains
`status: requested`, range `main...M6-T4c`, with the tested commit and
result. This session makes no implementation, fixture, rule, budget or
limit change. Round 1, the triage dry run, activation and affected deep
remain later steps; no Done line or activation is claimed.

Records under `m6-t4c-gate2/`:

- `gate.log.gz`: full original gate output, compressed without alteration.
- `gate-table.txt`: complete table, accounting and probe readings.
- `preflight.json`, `gate-preflight.json`, `result.json`, `summary.json`:
  checked heads and lane, times, exit, row counts.
- `merge-tree.txt`, `status-v-main-before-audit.diff.gz`, `status-audit.json`:
  merge preview and the rule-5 reading.
- `item11-merge.log`, `item11-rule5.log`, `merge-commit.log.gz`,
  `rule5-commit.log.gz`: required foreground commands and ordinary hooks.
- `load.txt`: prescribed start / 600 s / end host-load samples.
- `run-entry.patch`: T1 record for triage to apply to `docs/runs/M6.md`,
  which is outside builder-trusted's path allowlist.

The required foreground item-11 command after the final STATUS edit passed
once, exit 0, W0.62 s; no MutationNativeTraceTest stop. Its original
output is `m6-t4c-gate2/item11-final.log`. The ordinary pre-commit T0
still decides the final record commit; no hook is bypassed.

## Complete gate table

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.6        -        -
install the achates command                  ok                  0.1   1797.2      0.2
achates fixtures lint                        ok                  0.3   1795.7      0.5
achates fixtures build                       ok                  1.1   1795.3      2.0
achates fixtures list                        ok                  0.5   1794.2      0.7
no forbidden keyword in AchatesExec          ok                  0.0   1793.6      0.0
mutation runner self-test                    ok                 32.1   1793.6     51.3
deep verdict judge self-test                 ok                  0.6   1761.4      1.1
make check-promise                           ok                  0.0   1760.7      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.7      0.0
gradle build                                 ok                315.2   1795.7      3.9
golden IR and Lean of the fixtures           ok                  2.0   1182.9      2.3
JDK/Kotlin model closure (49 roots)          ok                  1.3   1173.5      1.2
make check-roles                             ok                  0.6   1231.3      0.3
review fixtures: C1-codecache-f1             ok                 25.6   1401.2     24.4     1.09     22.3       23/17ms
review fixtures: C1-N1                       ok                 32.3   1481.7     25.8     1.08     23.8       35/24ms
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok                  8.2   1187.7      8.1     1.08      7.4         5/2ms
review fixtures: C1-S4                       ok                  7.8   1190.2      7.4     none      7.4         6/2ms
review fixtures: C1-S5-f1                    ok                 20.9   1337.9     19.4     1.07     18.1       30/23ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 16.3   1574.2     13.2     1.06     12.4       24/22ms
review fixtures: M1-S2                       ok                  5.3   1300.6      7.5     none      7.5        10/7ms
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                 11.3   1585.8     15.1
review fixtures: M1-T2                       ok                 20.6   1449.2     10.2     1.10      9.2        11/9ms
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 20.9   1472.4     18.6     1.08     17.2       31/22ms
review fixtures: M2-S1                       ok                 16.9   1259.5     18.4
review fixtures: M2-T1a                      ok                  0.2   1472.6      0.1
review fixtures: M2-T1c                      ok                  6.5   1398.5      7.1     1.09      6.5         6/4ms
review fixtures: M2-T1d                      ok                 15.4   1637.5     20.1
review fixtures: M2-T1e                      ok                 15.4   1655.9     19.1
review fixtures: M2-T2a                      ok                 22.7   1457.0     11.7     1.10     10.6         9/6ms
review fixtures: M2-T2b                      ok                 23.0   1480.3     22.9     1.08     21.2       26/18ms
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 18.7   1655.9     21.2     1.06     20.0       15/14ms
review fixtures: M2-T6a                      ok                 13.2   1242.3     15.0     none     15.0        10/5ms
review fixtures: M3-D2spike                  ok                 19.2   1540.9     23.1     1.11     20.6         8/6ms
review fixtures: M3-R2                       ok                 11.8   1216.3     11.0     none     11.0       14/11ms
review fixtures: M3-S1                       ok                  8.9   1196.3     10.6     none     10.6        10/8ms
review fixtures: M3-T11                      ok                 13.9   1204.3     10.2     1.08      9.4       21/15ms
review fixtures: M3-T12                      ok                 49.8   1451.3     12.4     1.09     11.3       29/21ms
review fixtures: M3-T13a                     ok                 50.6   1637.1     31.2     1.03     30.2     156/134ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2   1143.9      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                 11.7   1140.7     19.8
review fixtures: M3-T1c                      ok                  9.0   1201.6     13.9     1.08     12.8       13/10ms
review fixtures: M3-T3a                      ok                 12.6   1141.1     12.3
review fixtures: M3-T3b                      ok                 42.2   1456.0     34.2     1.10     30.9       28/23ms
review fixtures: M3-T3c                      ok                 20.5   1586.4     22.9
review fixtures: M3-T4a                      ok                 27.2   1402.2     24.5     1.09     22.4       25/18ms
review fixtures: M3-T6                       ok                 36.7   1492.8     23.2     1.08     21.4       43/29ms
review fixtures: M4-F2                       ok                  0.3   1144.3      0.3
review fixtures: M4-F4                       ok                 11.4   1208.0     10.1
review fixtures: M4                          ok                 15.5   1144.3     14.9
review fixtures: M4-T15a                     ok                  3.6   1144.6      3.6
review fixtures: M4-T15b                     ok                  5.4   1145.0      5.1
review fixtures: M4-T16b                     ok                  0.1   1145.2      0.1
review fixtures: M4-T16c                     ok                  9.3   1192.4      7.7     none      7.7         8/4ms
review fixtures: M4-T16d                     ok                 18.5   1259.8     14.2     1.08     13.1       20/14ms
review fixtures: M4-T1a                      ok                  3.3   1148.8      3.2
review fixtures: M4-T1c                      ok                  4.4   1149.0      4.3
review fixtures: M4-T1d                      ok                  0.1   1149.2      0.1
review fixtures: M4-T1e                      ok                  4.7   1180.9      4.4     1.08      4.0         3/4ms
review fixtures: M4-T2a                      ok                 11.5   1155.9     10.8
review fixtures: M4-T2b                      ok                  0.1   1156.1      0.1
review fixtures: M4-T3a                      ok                 15.5   1276.1     13.4     1.06     12.6       17/16ms
review fixtures: M4-T3b                      ok                  3.8   1182.2      3.3     1.08      3.0         1/1ms
review fixtures: M4-T4a                      ok                 16.9   1276.7     17.8     1.06     16.7       19/17ms
review fixtures: M4-T4b                      ok                 24.6   1413.7     23.4     1.09     21.4       16/10ms
review fixtures: M4-T6                       ok                 11.1   1160.1     10.4
review fixtures: M4-T8e                      ok                  0.1   1160.4      0.1
review fixtures: M5-deeprow-f1               ok                 11.8   1199.7      9.4     none      9.4       16/13ms
review fixtures: M5-diffmemo                 ok                 13.0   1234.4     12.3     1.05     11.6        11/7ms
review fixtures: M5-F3a                      ok                 16.1   1247.5     13.2     1.08     12.3        16/9ms
review fixtures: M5-F3b-f1                   ok                  3.5   1178.1      3.4     none      3.4         5/5ms
review fixtures: M5-F3b-f2                   ok                 12.6   1260.4     17.5     none     17.5        11/8ms
review fixtures: M5-F3b-f3                   ok                 20.5   1341.2     23.8     1.07     22.1       35/27ms
review fixtures: M5-F3b                      ok                 30.6   1557.8     25.2     1.11     22.6       67/44ms
review fixtures: M5-F4                       ok                 24.4   1180.7     23.1
review fixtures: M5-t0warm                   ok                  3.2   1176.1      1.3     none      1.3         2/1ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok                 17.5   1266.2     14.8     1.06     13.9       21/20ms
review fixtures: M5-T1a                      ok                  9.3   1217.4      8.4     none      8.4       11/10ms
review fixtures: M5-T1b                      ok                  3.2   1179.4      3.2     none      3.2         3/4ms
review fixtures: M5-T1c                      ok                 14.1   1290.3     13.1     1.07     12.2         9/7ms
review fixtures: M5-T1d-d3                   ok                  9.6   1218.5      9.4     none      9.4       11/10ms
review fixtures: M5-T1d                      ok                 11.5   1229.0     10.7     1.05     10.1        12/7ms
review fixtures: M5-T1-f1                    ok                 39.6   1521.5     25.2     1.12     22.4       39/24ms
review fixtures: M5-T1-f2                    ok                 10.1   1170.6      8.7
review fixtures: M5-T2a                      ok                 21.2   1170.6     19.1
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok                 34.1   1527.0     27.1     1.17     23.0       25/15ms
review fixtures: M5-T2d                      ok                  0.1   1170.9      0.1
review fixtures: M5-T2-f1                    ok                 17.7   1292.9     17.6     1.07     16.5       13/11ms
review fixtures: M5-T7b                      ok                  0.0   1171.1      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  1.9   1172.6      2.0     none      2.0         2/0ms
review fixtures: M6-F1                       ok                 14.0   1248.6     12.5     1.08     11.6        14/7ms
review fixtures: M6-F2                       ok                 19.7   1320.5     17.7     1.09     16.2       19/10ms
review fixtures: M6-F4                       ok                 21.7   1352.2     19.7     1.07     18.3       36/26ms
review fixtures: M6-F5                       ok                 22.3   1374.8     21.6     1.05     20.5       14/11ms
review fixtures: M6-F6                       ok                 21.2   1330.5     21.2     1.07     19.7       21/14ms
review fixtures: M6-F7                       ok                 11.8   1230.5     10.8     1.05     10.2        11/7ms
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok (memoized)       0.0        -        -
review fixtures: M6-flake7                   ok                 20.5   1354.7     19.3     1.07     17.9       31/23ms
review fixtures: M6-flake8                   ok                 20.1   1361.5     18.9     1.07     17.5       21/15ms
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok                 29.5   1428.4     29.0     1.09     26.5       19/14ms
review fixtures: M6-G4-r                     ok                 34.6   1565.8     26.5     1.11     23.8       85/62ms
review fixtures: M6-G4                       ok                 18.0   1295.0     16.6     1.07     15.5       16/15ms
review fixtures: M6-G5                       ok                  6.2   1187.3      5.6     1.08      5.2         5/2ms
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok                  0.6   1171.8      0.5     none      0.5         1/0ms
review fixtures: M6-P1-f1-p7                 ok                 20.5   1375.4     17.0     1.05     16.1       15/12ms
review fixtures: M6-P1-f1                    ok                 20.6   1358.8     20.2     1.07     18.8       25/18ms
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-S1-f2                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f4                    ok                 31.6   1434.1     14.8     1.09     13.5       26/21ms
review fixtures: M6-T1a                      ok                 27.5   1172.0     29.4
review fixtures: M6-T1b                      ok                 16.0   1282.5     15.5     none     15.5        10/7ms
review fixtures: M6-T1c                      ok                 21.1   1334.0     19.0     1.07     17.7       22/16ms
review fixtures: M6-T1d                      ok                 27.3   1388.9     24.8     1.05     23.6       22/17ms
review fixtures: M6-T1e                      ok                  8.8   1208.7      8.6     1.08      8.0        15/8ms
review fixtures: M6-T2a                      ok                 36.0   1622.0     26.4     1.03     25.6     149/128ms
review fixtures: M6-T2b                      ok                 13.4   1241.1     11.7     none     11.7        10/5ms
review fixtures: M6-T2c                      ok                 18.8   1309.2     16.7     1.09     15.2       28/22ms
review fixtures: M6-T2d                      ok                 19.6   1312.7     18.6     1.09     17.0       29/20ms
review fixtures: M6-T2g                      ok                 11.0   1212.8     10.4     1.08      9.6       16/11ms
review fixtures: M6-T2h                      ok                  2.4   1174.3      2.5     none      2.5         1/0ms
review fixtures: M6-T3a                      ok                 15.2   1275.1     14.3     1.06     13.5       17/16ms
review fixtures: M6-T3b                      ok                  8.4   1221.4      8.2     none      8.2        11/8ms
review fixtures: M6-T4a                      ok                 15.6   1298.3     14.9     1.07     13.9       18/17ms
review fixtures: M6-T4b-f1                   ok                 18.2   1316.8     17.0     1.09     15.5       24/14ms
review fixtures: M6-T4b                      ok                 33.0   1392.0     34.1     1.05     32.4       24/19ms
review fixtures: M6-T5                       ok                  2.5   1176.0      2.5     none      2.5         2/1ms
review fixtures: M6-T6                       ok                 22.3   1590.9     26.6     1.06     24.9         2/1ms
build of generated code                      ok                 31.8   1655.9     43.4
keys: the proof's reading of the reports     ok                 11.0   1227.6     10.8
conformance --profile quick                  ok                  2.6   1640.4      3.9
determinism check (extract, lean twice, cmp) ok                 58.1   1530.9     90.8
near-miss quick (11 programs, all compilers) ok                  2.3   1143.6      2.2
diff --profile quick, fixtures + generated   ok                 33.1   1624.0     82.7
evidence --all                               ok                 27.4   1568.5     69.1
coverage rule (achates coverage)             ok                  1.3   1793.6      0.9
licenses of the public fixtures (achates licenses check) ok                  3.8   1793.6      2.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok                 51.8   1116.9     22.6     none     22.6         0/0ms
gradle daemons                               accounting            -        -     15.1
the gate's own shell                         accounting            -        -    356.0
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    144.0  took   0.8  cpu   0.9  factor 1.06
  at    164.9  took   1.5  cpu   0.9  factor 1.14
  at    186.4  took   1.6  cpu   0.9  factor 1.10
  at    208.0  took   0.9  cpu   0.8  factor 1.03
  at    229.0  took   0.8  cpu   0.9  factor 1.06
  at    249.9  took   1.5  cpu   0.9  factor 1.11
  at    271.4  took   1.1  cpu   0.9  factor 1.11
  at    292.6  took   2.0  cpu   0.9  factor 1.17
  at    314.6  took   2.1  cpu   0.9  factor 1.12
  at    336.8  took   1.3  cpu   0.9  factor 1.08
  at    358.2  took   8.3  cpu   0.9  factor 1.10
  at    386.5  took   0.9  cpu   0.9  factor 1.09
  at    407.4  took   1.1  cpu   0.9  factor 1.09
  at    428.5  took   1.2  cpu   0.8  factor 1.05
  at    449.7  took   0.9  cpu   0.9  factor 1.07
  at    470.7  took   0.9  cpu   0.9  factor 1.07
  at    491.7  took   1.1  cpu   0.9  factor 1.09
  at    512.8  took   1.0  cpu   0.9  factor 1.07
  at    533.9  took   1.0  cpu   0.9  factor 1.06
  at    555.0  took   1.5  cpu   0.9  factor 1.08
  at    576.5  took   1.0  cpu   0.8  factor 1.05
  at    597.6  took   1.0  cpu   0.9  factor 1.08
  at    618.6  took   1.0  cpu   0.9  factor 1.08
  at    639.6  took   1.1  cpu   0.8  factor 1.05
  at    660.8  took   0.8  cpu   0.8  factor 1.03
total ok wall=736.7 budget=600 limit=1800.0 C=2313.6 f=1.00 judged=2313.6 Q=4/1 S=2400.0 (wall over the budget)
```
