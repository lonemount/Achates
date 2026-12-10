# M6-S1-f4: the round-4 gate on lane T (merged tree)

> **Round 5 moved the init script.** Where this note says `scripts/gradle-install-ready.init.gradle`, the file is now `gradle/install-ready.init.gradle` (round 4's F5; `docs/notes/m6-s1-f4-round5-repair.md`). The text below is the record of its day.

Builder, 2026-10-22. Lane T (`nproc` 4, `cpuset.cpus.effective` `0,2,4,6`, read first; Q4/1). One `make gate`, started at
17:07:50Z on `4f8d0781f` (the merge of main `ddae3a8cc` at `97859e632`, rule 5's reading of `STATUS.md` alone at `2b9571555`, the
records of the pre-gate runs at `4f8d0781f`; the tree was clean). It was started detached (`setsid nohup make gate > /tmp/...`: the
Bash tool ends a call at 600 s) and waited for by its pid in the foreground (`tail --pid`), so nothing waited in the background.
Nothing else of this session ran beside it.

**Result: `total ok`**, `wall=746.2 budget=600 limit=1800.0 C=2327.8 f=1.00 judged=2309.3 Q=4/1 S=2400.0 (wall over the
budget)`. The log has no `make: ***` line and ends at that line, so the exit status was 0 (the detached start did not leave the
shell the status to read). **All 155 check rows ok, 132 review sets ok (15 memoized), 0 rows in any other state.** The wall is over
the budget and the judged CPU, 2309.3 of 2400, is within its share, so the gate counts (CLAUDE.md): every step finished and ok, no
set over its cap, nothing cancelled or ended by the limit, no missing verdict, no rerun. Probe factors read 1.00 to 1.18 over the
run; the host's 1-minute load read 5.27 at the start, 9.15 at 585 s and 4.18 at the end (other lanes' work: the container has its
own four cores, and the probe's factor carries it).

| Gate | Wall s (budget / limit) | CPU s | Factor | Judged CPU s (share) | Check rows | Review sets |
|---|---:|---:|---:|---:|---:|---:|
| PASS (wall over budget, CPU within share) | 746.2 (600 / 1800) | 2327.8 | 1.00 | 2309.3 (2400) | 155 ok | 132 ok |

What this gate adds to round 3's (`docs/notes/m6-s1-f4-round3-gate.md`, 144 rows / 120 sets, W623.4 s, judged 1847.4): main's
M6-F6 and the other merges since `84b6139d4` (12 more review sets and the work behind them); the wall and CPU differ with them
and with the host's load, not with this task.

## What it shows for this task

- **`gradle build` ran the merged words** (`bash -c '. scripts/gradle-env.sh && achates_gradle_locked_run "$PWD" bash -c "$0"'
  './gradlew -q --no-configuration-cache build -x :frontend:cli:installDist && bash scripts/gate.sh --check-gradle-reads'`) and
  passed: ok, 302.4 s. The wrapper added its own leading `--no-configuration-cache -I scripts/gradle-install-ready.init.gradle`
  (the variable was set by the install step), the lock was main's bounded one, and `--check-gradle-reads` ran inside it.
- `review fixtures: M6-S1-f4`: ok, W11.3 s, C8.6 s, in the gate (the set, unedited).
- Main's own lock check ran against the merged words in this gate: `review/M6-flake6`'s F1 line
  `gate.sh's gradle build step (bash -c . scripts/gradle-env.sh && achates_gradle_locked_run ...): exit 75 after 1032 ms, holder
  ... named` is in the log (it reads `gate.sh`'s `gradle_build` array, so the merged words are what it planted against).
- **One stall diagnostic** (main's M6-flake6 supervisor): the `gradle build` step printed a dump at 120 s, "under 1 CPU second in
  120 seconds", with the step's own process tree (the locking `bash`, `./gradlew`, the Gradle client JVM at 43 ticks) waiting;
  the work of a build is in the Gradle daemon, which is outside that tree. The step ended ok at 302.4 s; the dump is the
  supervisor's record, not a failure. Noted for the owner of
  that supervisor (not a task of this branch).
- Differential, quick profile: 14,517 of 14,517 methods pass, 2,859,663 rows, 0 mismatches, 0 JVM or model timeouts, 0 crashes.
  Evidence: 12,792 of 12,792 judged pass, 0 pending, 0 fail, 87 stops (milestone M6); 2,023 stored results equal, 0 differ, stale
  or missing. Conformance quick, determinism, near-miss quick, the coverage rule (782 of 802 requirements met; the 20 of M6's
  that are missing are listed, not failed), the licenses of the public fixtures and the build of the generated code: ok.

## The table

```
content hash of the checkout                 ok                  1.6        -        -
install the achates command                  ok                  0.1   1797.2      0.2
achates fixtures lint                        ok                  0.3   1795.7      0.5
achates fixtures build                       ok                  1.2   1795.3      2.1
achates fixtures list                        ok                  0.5   1794.1      0.6
no forbidden keyword in AchatesExec          ok                  0.0   1793.5      0.0
mutation runner self-test                    ok                 24.3   1793.5     50.6
deep verdict judge self-test                 ok                  0.5   1769.2      1.0
make check-promise                           ok                  0.0   1768.6      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.7      0.0
gradle build                                 ok                302.4   1795.7      3.9
golden IR and Lean of the fixtures           ok                  1.8   1181.1      2.3
JDK/Kotlin model closure (49 roots)          ok                  1.2   1164.7      1.2
make check-roles                             ok                  0.8   1247.3      0.5
review fixtures: C1-codecache-f1             ok                 27.8   1415.4     24.9     1.12     22.2        11/8ms
review fixtures: C1-N1                       ok                 30.5   1509.7     26.7     1.13     23.6        15/8ms
review fixtures: C1-S2-f2                    ok                  4.9   1179.2      4.2     none      4.2         1/0ms
review fixtures: C1-S4-f1                    ok                  9.7   1188.5      8.3     1.10      7.6         9/6ms
review fixtures: C1-S4                       ok                  9.2   1189.1      7.5     1.10      6.8         8/6ms
review fixtures: C1-S5-f1                    ok                 19.6   1274.5     19.4     1.07     18.1         3/1ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 12.4   1568.5     13.2     1.09     12.1         0/0ms
review fixtures: M1-S2                       ok                  6.5   1342.2      8.0     none      8.0       15/13ms
review fixtures: M1-T1a                      ok                  8.3   1595.5     12.1     1.05     11.5         2/1ms
review fixtures: M1-T1d                      ok                 13.2   1605.6     15.4
review fixtures: M1-T2                       ok                 12.3   1457.3     10.4     none     10.4         4/1ms
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 21.5   1479.0     19.8     1.15     17.2        10/5ms
review fixtures: M2-S1                       ok                 17.3   1305.7     18.5
review fixtures: M2-T1a                      ok                 21.7   1492.6     21.0
review fixtures: M2-T1c                      ok                  6.3   1414.5      7.2     none      7.2         2/0ms
review fixtures: M2-T1d                      ok                 12.3   1608.0     19.8
review fixtures: M2-T1e                      ok                 19.9   1630.9     19.7
review fixtures: M2-T2a                      ok                 10.4   1470.6     12.2     1.15     10.6         4/1ms
review fixtures: M2-T2b                      ok                 22.4   1493.2     24.0     1.17     20.4       16/10ms
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 17.1   1674.2     21.4     1.10     19.4         4/1ms
review fixtures: M2-T6a                      ok                 13.6   1254.8     15.0     1.07     14.0         0/0ms
review fixtures: M3-D2spike                  ok                 24.4   1417.2     24.2     1.12     21.6        10/8ms
review fixtures: M3-R2                       ok                 12.8   1328.6     11.1     none     11.1         3/2ms
review fixtures: M3-S1                       ok                  8.9   1189.1     10.6     1.10      9.6         8/6ms
review fixtures: M3-T11                      ok                 11.5   1226.3     10.2     none     10.2         0/0ms
review fixtures: M3-T12                      ok                 35.3   1470.6     12.8     1.11     11.5        10/4ms
review fixtures: M3-T13a                     ok                 36.5   1609.6     31.4     1.05     29.8         5/3ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2   1139.4      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                 14.9   1203.4     19.9
review fixtures: M3-T1c                      ok                  9.8   1209.1     14.1     1.18     11.9        12/5ms
review fixtures: M3-T3a                      ok                  8.6   1138.9     12.1
review fixtures: M3-T3b                      ok                 35.3   1480.7     34.9     1.15     30.3        14/7ms
review fixtures: M3-T3c                      ok                 30.5   1523.3     24.2
review fixtures: M3-T4a                      ok                 29.6   1385.6     25.3     1.11     22.6        10/4ms
review fixtures: M3-T6                       ok                 23.7   1387.5     23.4     1.11     21.0         8/3ms
review fixtures: M4-F2                       ok                  5.8   1179.8      5.9
review fixtures: M4-F4                       ok                 13.1   1213.1     10.2
review fixtures: M4                          ok                 11.7   1230.0     10.5
review fixtures: M4-T15a                     ok                  3.6   1169.6      3.6
review fixtures: M4-T15b                     ok                  5.2   1180.0      5.1
review fixtures: M4-T16b                     ok                  4.4   1174.1      4.2
review fixtures: M4-T16c                     ok                 10.5   1199.2      7.7     none      7.7         8/5ms
review fixtures: M4-T16d                     ok                 14.6   1334.1     14.1     1.06     13.3         4/3ms
review fixtures: M4-T1a                      ok                  3.3   1169.8      3.3
review fixtures: M4-T1c                      ok                  4.5   1174.5      4.3
review fixtures: M4-T1d                      ok                 10.2   1246.4     12.1
review fixtures: M4-T1e                      ok                  4.7   1178.5      4.4     none      4.4         1/0ms
review fixtures: M4-T2a                      ok                 12.0   1236.0     10.9
review fixtures: M4-T2b                      ok                 29.7   1140.0     32.5
review fixtures: M4-T3a                      ok                 17.4   1282.7     13.6     1.07     12.7        10/7ms
review fixtures: M4-T3b                      ok                  3.5   1170.3      3.3     none      3.3         0/0ms
review fixtures: M4-T4a                      ok                 17.8   1319.4     18.0     1.09     16.5         8/5ms
review fixtures: M4-T4b                      ok                 29.2   1510.2     24.3     1.13     21.5        15/8ms
review fixtures: M4-T6                       ok                 12.9   1213.3     10.7
review fixtures: M4-T8e                      ok                 18.7   1157.2     14.9
review fixtures: M5-deeprow-f1               ok                 11.0   1214.6      9.5     1.18      8.0         5/1ms
review fixtures: M5-diffmemo                 ok                 14.6   1284.6     12.5     1.07     11.6        14/9ms
review fixtures: M5-F3a                      ok                 16.2   1285.4     13.4     1.07     12.5        14/9ms
review fixtures: M5-F3b-f1                   ok                  3.8   1173.6      3.5     none      3.5         1/0ms
review fixtures: M5-F3b-f2                   ok                 13.4   1288.2     18.4     none     18.4       16/13ms
review fixtures: M5-F3b-f3                   ok                 21.6   1355.9     23.7     1.10     21.6       19/16ms
review fixtures: M5-F3b                      ok                 32.5   1555.9     25.9     1.09     23.6       49/30ms
review fixtures: M5-F4                       ok                 25.6   1165.8     23.1
review fixtures: M5-t0warm                   ok                  3.6   1169.6      1.3     none      1.3         0/0ms
review fixtures: M5-T10a                     ok                 21.2   1587.0      9.5     1.09      8.7         0/0ms
review fixtures: M5-T10b-port                ok                 16.1   1322.0     14.9     1.09     13.6         5/3ms
review fixtures: M5-T1a                      ok                  9.6   1236.1      8.4     1.05      8.0         1/1ms
review fixtures: M5-T1b                      ok                  3.4   1173.9      3.3     none      3.3         1/0ms
review fixtures: M5-T1c                      ok                 17.0   1299.9     13.2     1.09     12.1       28/20ms
review fixtures: M5-T1d-d3                   ok                  8.8   1218.1      9.0     none      9.0         0/0ms
review fixtures: M5-T1d                      ok                 11.6   1236.5     10.8     1.05     10.2         1/1ms
review fixtures: M5-T1-f1                    ok                 27.2   1435.2     25.0     1.09     22.9         8/5ms
review fixtures: M5-T1-f2                    ok                 10.6   1223.9      9.0
review fixtures: M5-T2a                      ok                 22.0   1161.6     19.1
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok                 37.3   1547.6     27.6     1.09     25.1      100/61ms
review fixtures: M5-T2d                      ok                  4.5   1161.8      4.0
review fixtures: M5-T2-f1                    ok                 20.0   1363.7     18.2     1.10     16.5         7/4ms
review fixtures: M5-T7b                      ok                  0.0   1162.0      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  2.1   1163.8      2.0     1.13      1.8         0/0ms
review fixtures: M6-F1                       ok                 12.9   1258.4     12.6     1.07     11.8         2/0ms
review fixtures: M6-F2                       ok                 19.7   1384.8     18.0     1.11     16.1         7/2ms
review fixtures: M6-F4                       ok                 21.3   1343.4     19.0     1.06     17.9       19/16ms
review fixtures: M6-F5                       ok                 22.6   1437.2     21.8     1.09     19.9         6/5ms
review fixtures: M6-F6                       ok                 21.3   1392.8     21.7     1.11     19.5         8/3ms
review fixtures: M6-F7                       ok                 10.8   1241.0     10.7     none     10.7         1/1ms
review fixtures: M6-flake2-f1                ok                 15.0   1300.5     15.2     1.09     13.9       23/17ms
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok                 13.5   1250.2      3.2     1.07      3.0         0/0ms
review fixtures: M6-flake7                   ok                 22.5   1364.9     19.7     1.10     17.9         7/4ms
review fixtures: M6-flake8                   ok                 22.8   1460.2     19.6     1.11     17.6         6/2ms
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok                 23.7   1592.3     28.1     1.05     26.7         2/1ms
review fixtures: M6-G4-r                     ok                 29.1   1444.8     26.6     1.09     24.3         7/5ms
review fixtures: M6-G4                       ok                 18.4   1335.4     16.6     1.06     15.7         5/3ms
review fixtures: M6-G5                       ok                  7.2   1188.4      5.6     1.10      5.1         8/6ms
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok                  0.6   1162.9      0.5     1.13      0.5         0/0ms
review fixtures: M6-P1-f1-p7                 ok                 22.8   1407.8     17.5     1.12     15.6         9/7ms
review fixtures: M6-P1-f1                    ok                 22.2   1408.0     20.6     1.12     18.3         9/7ms
review fixtures: M6-r12-f1                   ok                  0.4   1163.4      0.2     1.13      0.2         0/0ms
review fixtures: M6-S1-f2                    ok                 68.4   1674.2     40.1     1.10     36.4       77/43ms
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f4                    ok                 11.3   1224.8      8.6     none      8.6         0/0ms
review fixtures: M6-T1a                      ok                 27.3   1163.6     29.7
review fixtures: M6-T1b                      ok                 17.6   1265.0     15.8     1.07     14.7         2/0ms
review fixtures: M6-T1c                      ok                 21.6   1371.3     19.5     1.10     17.7         6/2ms
review fixtures: M6-T1d                      ok                 27.9   1445.2     25.0     1.09     22.8         7/5ms
review fixtures: M6-T1e                      ok                 10.5   1199.8      8.5     none      8.5         8/5ms
review fixtures: M6-T2a                      ok                 23.2   1565.7     25.8     1.09     23.5         0/0ms
review fixtures: M6-T2b                      ok                 16.6   1301.4     11.8     1.09     10.8       23/17ms
review fixtures: M6-T2d                      ok                 20.8   1349.6     18.7     1.06     17.6       19/16ms
review fixtures: M6-T2g                      ok                  9.2   1245.4     10.1     none     10.1         0/0ms
review fixtures: M6-T2h                      ok                  2.5   1166.4      2.5     none      2.5         1/1ms
review fixtures: M6-T3a                      ok                 15.5   1315.6     14.5     1.09     13.2         7/5ms
review fixtures: M6-T3b                      ok                 10.9   1200.3      8.2     none      8.2         9/5ms
review fixtures: M6-T4a                      ok                 16.1   1316.9     15.0     1.09     13.7         7/5ms
review fixtures: M6-T4b-f1                   ok                 18.8   1269.1     17.1     1.07     15.9         3/1ms
review fixtures: M6-T4b                      ok                 25.2   1573.0     33.3     1.09     30.5         0/0ms
review fixtures: M6-T5                       ok                  2.7   1166.7      2.5     none      2.5         1/1ms
build of generated code                      ok                 27.4   1674.2     43.9
keys: the proof's reading of the reports     ok                 11.2   1269.8     11.0
conformance --profile quick                  ok                  2.5   1610.7      4.0
determinism check (extract, lean twice, cmp) ok                 25.8   1656.9     19.4
near-miss quick (11 programs, all compilers) ok                  0.9   1165.8      0.9
diff --profile quick, fixtures + generated   ok                 36.8   1646.6     86.3
evidence --all                               ok                 32.4   1542.3     73.5
coverage rule (achates coverage)             ok                  1.1   1793.5      0.9
licenses of the public fixtures (achates licenses check) ok                  3.0   1793.5      2.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok                 44.4   1106.5     23.9     none     23.9         0/0ms
review fixtures: M5-T10b                     ok                 52.9   1107.2     22.4     none     22.4         0/0ms
```

Accounting rows of the same table: `gradle daemons` 3.5 CPU s, `the gate's own shell` 279.7 CPU s. The complete log (21,875
lines) was `/tmp/m6s1f4-gate.out` and is not kept: the gate's memo store holds each step's result.
