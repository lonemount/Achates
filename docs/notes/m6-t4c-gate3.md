# M6-T4c: lane-T gate after round-1 F1 repair

2026-10-22, builder-trusted. The person's gate-only continuation before
round 2. Starting HEAD `6927efde2059719722aabc933b928128238013b4` is clean;
repair `633f2297d953142ab1709332f233479590f13e98` and round-2 request
`6927efde2` are committed ancestors. The request's exact first line is
`status: requested (round 2)` and is unchanged.

## Lane, main and separate rule-5 audit

First checks: nproc 4, cpuset `0,2,4,6`, cpu.max `400000 100000`,
memory.max 7516192768 (7 GiB). No other validation command runs in this
container; the required commands run sequentially in the foreground.

The brief says main moved, but local main is still
`f25a127562625e3c622c5710f6f3dfcbd6ea46e9`, already merged at `d51b79f14`.
`git merge-tree --write-tree --name-only HEAD main` exits 0, no conflict,
tree `29bb990bc196fe01b8b47a697ffe8775380d7b37`. The required
`git merge main` reports `Already up to date.` No new merge commit is
needed, and main is unchanged at the end of the gate.

Read `git diff main -- STATUS.md`: 217 added / 0 removed lines before
this continuation's edit. They are the branch's task, reviewer and gate
history plus its answered human route. Main has no intervening change;
no line removed by main was restored by the union driver, so none needs
removing. The rule-5 audit is a commit of its own:
`fa6bf4521c9acb7c333e006fc14f5d34f5c5b13a` (STATUS only).

Item 11 ran once in the foreground after that STATUS edit:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`;
completed silently, W2.49 s, no native-trace stop. The ordinary audit
commit hook T0 passed, exit 0: W8.1/180 s, C9.8/f1.00 =
judged9.8/240 CPU s, Q4/1. Every row ok; the hook was not bypassed.

## One foreground gate: green; round 2 next

**Tested commit: `fa6bf4521c9acb7c333e006fc14f5d34f5c5b13a`.** Tracked
files were clean at the start. One `make gate`, 22:21:04–22:33:09 UTC,
**PASS, exit 0, `total ok`**. All **158 check rows / 135 review sets ok**,
134 fresh rows, 24 memoized. Tier W724.4/1800 s, C2297.5/f1.00 =
judged2297.5/2400 CPU s, Q4/1. Wall exceeds 600 s; CPU is within its
share under CLAUDE.md and PLAN 10.3 item 8. No set over its cap,
cancellation or wall-limit end. No gate or set rerun.

- `review/M6-T4c`: **7 ok, 0 failed**, all 19 judged method/compiler
  pairs pass. W30.7 s, CPU20.4/f1.13 = judged17.9 s. The unchanged set
  runs the repaired product without `--plant` or `--update`.
- `review/M6-T6`: **41 ok, 0 failed**. W29.8 s,
  CPU28.0/f1.06 = judged26.4 s.
- Goldens: 2,031 IR documents, 2,031 manifests and 10,450 Lean modules
  equal. Differential: 14,517 methods pass, 2,859,663 rows,
  0 mismatches, timeouts or crashes. Evidence: 12,792 judged, all pass;
  its 87 recorded stops remain, no failed evidence.
- Gradle build, generated code, determinism, quick conformance,
  near-misses, model closure, coverage, licenses and role checks all ok.
- Prescribed start / 600 s / end load: **3.25 / 9.06 / 4.30** (`load.txt`).
  The foreground driver waits for make and samples load every 600 s;
  no extra test suite runs beside it. No native-trace stop occurred.

The STATUS line under the repair is exactly
“M6-T4c · gate green on lane T; round 2 next”, with the complete table.
The review request records this tested commit and result, retains
`main...M6-T4c` and its first line, and keeps all earlier rounds. By the
person's specific continuation, the task stays in Tasks in progress for
round 2. Its dry run, activation and affected deep remain later planned
steps; there is no Done line in this gate-only continuation.

No implementation, fixture, rule, budget or limit changed. This record
implements plan/M6-tasks.md “Every task”, rule 5, and the person's
round-2 gate handoff; the repair's implemented spec sections remain in
the request (ir-spec L1/L3/L30/L36 and 7/7.3; ownership 3.1).

Records in `m6-t4c-gate3/`: exact heads/lane/exits/times in the JSON files;
full gate output in `gate.log.gz`; table in `gate-table.txt`; merge
preview/output and the rule-5 diff/audit; item-11 and ordinary audit-hook
logs; `load.txt`. `run-entry.patch` is the T1 record for triage to apply to
`docs/runs/M6.md`, outside builder-trusted's path allowlist.

The required final item-11 command ran once after the final STATUS edit:
exit 0, W0.619 s, silent, no native-trace stop. Exact result and output:
`m6-t4c-gate3/item11-final.json` and `item11-final.log`. The ordinary hook
T0 still decides the final record commit.

## Complete gate table

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.6        -        -
install the achates command                  ok                  0.1   1797.2      0.2
achates fixtures lint                        ok                  0.3   1795.6      0.5
achates fixtures build                       ok                  1.1   1795.2      2.1
achates fixtures list                        ok                  0.6   1794.1      0.7
no forbidden keyword in AchatesExec          ok                  0.0   1793.5      0.0
mutation runner self-test                    ok                 23.3   1793.5     50.2
deep verdict judge self-test                 ok                  0.5   1770.1      1.2
make check-promise                           ok                  0.0   1769.6      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.7      0.0
gradle build                                 ok                301.0   1795.6      3.9
golden IR and Lean of the fixtures           ok                  2.7   1147.9      2.4
JDK/Kotlin model closure (49 roots)          ok                  1.3   1135.5      1.2
make check-roles                             ok                  0.9   1203.8      0.5
review fixtures: C1-codecache-f1             ok                 20.5   1569.5     23.9     1.13     21.1         3/2ms
review fixtures: C1-N1                       ok                 25.4   1431.9     25.7     1.04     24.7         8/1ms
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok                 10.9   1156.7      8.4     1.11      7.5        16/3ms
review fixtures: C1-S4                       ok                 10.0   1158.8      7.6     1.11      6.8        14/2ms
review fixtures: C1-S5-f1                    ok                 20.8   1327.6     19.5     1.07     18.2        20/4ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 12.9   1561.1     13.2     1.13     11.7         3/2ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                 10.8   1580.6     15.2
review fixtures: M1-T2                       ok                 11.2   1467.6     10.5     none     10.5         7/0ms
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 20.9   1488.6     19.6     1.11     17.5        19/3ms
review fixtures: M2-S1                       ok                 15.1   1240.9     18.6
review fixtures: M2-T1a                      ok                  0.1   1488.8      0.1
review fixtures: M2-T1c                      ok                  6.3   1423.2      7.1     none      7.1         0/0ms
review fixtures: M2-T1d                      ok                 16.7   1597.6     20.0
review fixtures: M2-T1e                      ok                 22.9   1648.8     20.0
review fixtures: M2-T2a                      ok                 11.1   1484.9     12.3     none     12.3        11/1ms
review fixtures: M2-T2b                      ok                 23.2   1494.4     23.9     1.10     21.6        24/4ms
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 16.7   1665.7     21.4     1.11     19.3         4/2ms
review fixtures: M2-T6a                      ok                 14.8   1263.3     15.1     1.08     14.0        10/4ms
review fixtures: M3-D2spike                  ok                 22.6   1379.2     23.4     1.10     21.1        22/6ms
review fixtures: M3-R2                       ok                 13.6   1208.8     11.2     1.14      9.8         7/1ms
review fixtures: M3-S1                       ok                  9.6   1160.3     10.8     1.11      9.7        10/1ms
review fixtures: M3-T11                      ok                 13.0   1211.7     10.4     none     10.4         6/1ms
review fixtures: M3-T12                      ok                 49.9   1473.6     12.9     1.04     12.4        23/4ms
review fixtures: M3-T13a                     ok                 56.0   1625.7     32.1     1.06     30.2      116/39ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2   1133.1      0.2     none      0.2         0/0ms
review fixtures: M3-T1a                      ok                 14.9   1226.8     20.3
review fixtures: M3-T1c                      ok                  9.5   1154.1     14.0     1.11     12.6        13/3ms
review fixtures: M3-T3a                      ok                 16.1   1233.5     12.8
review fixtures: M3-T3b                      ok                 34.8   1467.8     35.3     1.07     32.9        19/4ms
review fixtures: M3-T3c                      ok                 27.5   1425.2     23.8
review fixtures: M3-T4a                      ok                 22.0   1583.3     24.2     1.06     22.8         0/0ms
review fixtures: M3-T6                       ok                 24.3   1287.8     23.4     1.10     21.1         8/1ms
review fixtures: M4-F2                       ok                  0.5   1148.6      0.3
review fixtures: M4-F4                       ok                 10.9   1202.7     10.2
review fixtures: M4                          ok                 12.1   1176.0     11.2
review fixtures: M4-T15a                     ok                  0.1   1139.3      0.1
review fixtures: M4-T15b                     ok                  5.4   1145.6      5.1
review fixtures: M4-T16b                     ok                  0.1   1143.0      0.1
review fixtures: M4-T16c                     ok                  9.4   1163.8      7.8     none      7.8         4/0ms
review fixtures: M4-T16d                     ok                 15.8   1242.8     14.2     1.09     12.9        17/2ms
review fixtures: M4-T1a                      ok                  3.4   1139.8      3.3
review fixtures: M4-T1c                      ok                  4.6   1144.5      4.3
review fixtures: M4-T1d                      ok                  0.1   1173.9      0.1
review fixtures: M4-T1e                      ok                  4.9   1145.1      4.4     none      4.4         1/0ms
review fixtures: M4-T2a                      ok                 12.6   1245.0     11.8
review fixtures: M4-T2b                      ok                  0.1   1515.0      0.1
review fixtures: M4-T3a                      ok                 14.7   1248.4     13.4     1.09     12.2         6/0ms
review fixtures: M4-T3b                      ok                  3.6   1140.0      3.3     none      3.3         1/1ms
review fixtures: M4-T4a                      ok                 18.9   1313.4     18.2     1.08     16.7        15/3ms
review fixtures: M4-T4b                      ok                 25.4   1406.3     23.8     1.11     21.4        12/4ms
review fixtures: M4-T6                       ok                 11.1   1180.0     10.5
review fixtures: M4-T8e                      ok                  0.1   1133.1      0.1
review fixtures: M5-deeprow-f1               ok                  9.8   1166.5      9.5     none      9.5         1/0ms
review fixtures: M5-diffmemo                 ok                 14.4   1213.8     12.6     none     12.6         8/3ms
review fixtures: M5-F3a                      ok                 14.1   1255.2     13.3     none     13.3         2/0ms
review fixtures: M5-F3b-f1                   ok                  3.8   1140.0      3.6     none      3.6         1/1ms
review fixtures: M5-F3b-f2                   ok                 13.3   1217.2     18.1     1.08     16.7         8/2ms
review fixtures: M5-F3b-f3                   ok                 21.5   1315.3     24.3     1.08     22.3        16/3ms
review fixtures: M5-F3b                      ok                 27.9   1516.8     25.5     1.06     24.0        16/3ms
review fixtures: M5-F4                       ok                 25.7   1416.9     23.7
review fixtures: M5-t0warm                   ok                  3.4   1139.1      1.4     none      1.4         0/0ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok                 16.2   1259.1     14.8     1.08     13.7         5/2ms
review fixtures: M5-T1a                      ok                  9.6   1168.6      8.5     none      8.5         0/0ms
review fixtures: M5-T1b                      ok                  3.3   1142.8      3.3     none      3.3         1/1ms
review fixtures: M5-T1c                      ok                 18.2   1232.2     13.5     1.08     12.5       38/11ms
review fixtures: M5-T1d-d3                   ok                 13.3   1173.7     12.7     1.07     11.8         0/0ms
review fixtures: M5-T1d                      ok                 11.9   1186.0     10.9     1.07     10.1         0/0ms
review fixtures: M5-T1-f1                    ok                 26.7   1380.7     24.6     1.10     22.3        23/6ms
review fixtures: M5-T1-f2                    ok                 10.8   1186.8      9.0
review fixtures: M5-T2a                      ok                 19.8   1353.8     19.3
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok                 28.3   1397.5     27.2     1.11     24.5        17/7ms
review fixtures: M5-T2d                      ok                  0.1   1133.1      0.1
review fixtures: M5-T2-f1                    ok                 20.1   1275.5     18.3     1.08     16.9        10/3ms
review fixtures: M5-T7b                      ok                  0.0   1133.3      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  1.6   1134.0      2.0     none      2.0         0/0ms
review fixtures: M6-F1                       ok                 11.5   1187.7     12.6     none     12.6         2/0ms
review fixtures: M6-F2                       ok                 20.2   1333.8     17.9     1.07     16.7        18/4ms
review fixtures: M6-F4                       ok                 20.5   1356.5     19.8     1.12     17.6        16/5ms
review fixtures: M6-F5                       ok                 24.2   1403.6     22.2     1.11     20.0        12/4ms
review fixtures: M6-F6                       ok                 20.3   1335.8     21.4     1.07     20.0        19/6ms
review fixtures: M6-F7                       ok                 11.5   1191.6     10.9     none     10.9         4/0ms
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok (memoized)       0.0        -        -
review fixtures: M6-flake7                   ok                 20.5   1340.3     19.5     1.07     18.2        19/6ms
review fixtures: M6-flake8                   ok                 23.6   1319.6     19.4     1.08     17.8        16/2ms
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok                 40.8   1548.1     29.7     1.06     28.0      122/60ms
review fixtures: M6-G4-r                     ok                 29.1   1432.9     26.9     1.04     25.9         8/1ms
review fixtures: M6-G4                       ok                 18.4   1293.6     16.7     1.10     15.1        13/3ms
review fixtures: M6-G5                       ok                  7.3   1150.5      5.6     none      5.6         8/2ms
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok                  0.6   1133.8      0.6     none      0.6         0/0ms
review fixtures: M6-P1-f1-p7                 ok                 20.1   1360.6     17.0     1.12     15.1        14/4ms
review fixtures: M6-P1-f1                    ok                 21.1   1369.0     20.3     1.10     18.4        21/4ms
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-S1-f2                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f4                    ok                 38.7   1470.9     15.3     1.07     14.3        20/4ms
review fixtures: M6-T1a                      ok                 23.7   1569.7     29.7
review fixtures: M6-T1b                      ok                 16.7   1277.2     15.7     none     15.7         5/0ms
review fixtures: M6-T1c                      ok                 19.9   1347.7     19.1     1.12     17.0        17/5ms
review fixtures: M6-T1d                      ok                 30.7   1456.1     25.2     1.04     24.1        12/3ms
review fixtures: M6-T1e                      ok                  8.8   1195.0      8.7     1.14      7.6         4/0ms
review fixtures: M6-T2a                      ok                 30.1   1390.9     26.8     1.10     24.2        27/8ms
review fixtures: M6-T2b                      ok                 16.7   1225.7     12.0     1.08     11.1       28/10ms
review fixtures: M6-T2c                      ok                 18.5   1294.3     16.7     1.10     15.1        13/3ms
review fixtures: M6-T2d                      ok                 18.6   1296.0     18.0     1.10     16.3        16/4ms
review fixtures: M6-T2g                      ok                 11.5   1198.5     10.5     1.14      9.2         3/0ms
review fixtures: M6-T2h                      ok                  2.6   1136.1      2.5     none      2.5         0/0ms
review fixtures: M6-T3a                      ok                 15.0   1260.2     14.3     1.08     13.2         7/3ms
review fixtures: M6-T3b                      ok                  9.1   1175.8      8.2     1.07      7.7         0/0ms
review fixtures: M6-T4a                      ok                 15.8   1275.0     14.9     1.08     13.8         7/2ms
review fixtures: M6-T4b-f1                   ok                 18.5   1306.6     17.2     1.08     15.8        15/4ms
review fixtures: M6-T4b                      ok                 39.0   1507.0     35.6     1.10     32.2        33/6ms
review fixtures: M6-T4c                      ok                 30.7   1545.8     20.4     1.13     17.9      119/59ms
review fixtures: M6-T5                       ok                  2.8   1136.2      2.6     none      2.6         0/0ms
review fixtures: M6-T6                       ok                 29.8   1514.8     28.0     1.06     26.4        21/5ms
build of generated code                      ok                 35.0   1665.7     44.6
keys: the proof's reading of the reports     ok                 11.3   1199.2     11.0
conformance --profile quick                  ok                  4.4   1602.1      4.0
determinism check (extract, lean twice, cmp) ok                 63.4   1665.7     93.2
near-miss quick (11 programs, all compilers) ok                  2.2   1136.1      2.1
diff --profile quick, fixtures + generated   ok                 46.9   1630.4     87.3
evidence --all                               ok                 31.6   1548.7     71.3
coverage rule (achates coverage)             ok                  1.1   1793.5      0.9
licenses of the public fixtures (achates licenses check) ok                  3.0   1793.5      2.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok                 52.0   1128.6     22.3     none     22.3         0/0ms
gradle daemons                               accounting            -        -     13.5
the gate's own shell                         accounting            -        -    299.1
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    134.2  took   1.0  cpu   0.9  factor 1.11
  at    155.3  took   2.1  cpu   0.9  factor 1.15
  at    177.4  took   2.4  cpu   0.9  factor 1.17
  at    199.9  took   1.7  cpu   0.9  factor 1.13
  at    221.6  took   0.8  cpu   0.9  factor 1.06
  at    242.4  took   1.1  cpu   0.9  factor 1.13
  at    263.6  took   1.9  cpu   0.9  factor 1.13
  at    285.5  took   0.8  cpu   0.8  factor 1.06
  at    306.4  took   1.1  cpu   0.9  factor 1.10
  at    327.5  took   1.8  cpu   0.9  factor 1.11
  at    349.3  took   1.1  cpu   0.9  factor 1.07
  at    370.5  took   1.5  cpu   0.8  factor 1.04
  at    392.1  took   1.0  cpu   0.9  factor 1.09
  at    413.1  took   1.2  cpu   0.9  factor 1.11
  at    434.3  took   1.6  cpu   0.9  factor 1.10
  at    455.9  took   1.1  cpu   0.9  factor 1.12
  at    477.0  took   1.0  cpu   0.9  factor 1.07
  at    498.1  took   1.1  cpu   0.9  factor 1.08
  at    519.2  took   1.2  cpu   0.9  factor 1.10
  at    540.5  took   1.3  cpu   0.9  factor 1.08
  at    561.8  took   1.0  cpu   0.9  factor 1.09
  at    582.8  took   1.3  cpu   0.9  factor 1.08
  at    604.2  took   1.2  cpu   0.9  factor 1.14
  at    625.5  took   1.0  cpu   0.9  factor 1.07
  at    646.5  took   1.3  cpu   0.9  factor 1.11
  at    667.9  took   0.6  cpu   0.8  factor 1.03
total ok wall=724.4 budget=600 limit=1800.0 C=2297.5 f=1.00 judged=2297.5 Q=4/1 S=2400.0 (wall over the budget)
```
