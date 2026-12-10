# M6-S1-f4: the round-5 gate on lane T (merged tree)

Builder, 2026-10-22. Lane T (`nproc` 4, `cpuset.cpus.effective` `0,2,4,6`, read first; Q4/1). One `make gate`, started at
19:14:27Z on `7766eb61c` (round 4's F5 repair `e621d4af9`, the round-5 request `2e6e8569e`, the merge of main `dae958042` at
`34dd35196`, rule 5's reading of `STATUS.md` alone at `7766eb61c`; the tree was clean before and after). It was started detached
(`setsid nohup make gate > /tmp/...`: the Bash tool ends a call at 600 s) and waited for by its pid in the foreground (a
`kill -0` loop in 570 s calls), so nothing waited in the background. Nothing else of this session ran beside it.

**Result: `total ok`**, `wall=743.6 budget=600 limit=1800.0 C=2260.2 f=1.03 judged=2181.6 Q=4/1 S=2400.0 (wall over the
budget)`. The log has no `make: ***` line and ends at that line, so the exit status was 0 (the detached start did not leave the
shell the status to read). **All 157 check rows ok, 134 review sets ok (22 memoized), 0 rows in any other state.** The wall is over
the budget and the judged CPU, 2181.6 of 2400, is within its share, so the gate counts (CLAUDE.md): every step finished and ok, no
set over its cap, nothing cancelled or ended by the limit, no missing verdict, no rerun. The 27 probe readings give factors 1.03
to 1.20; the host's 1-minute load read 2.55 at the start, 11.95 at about 590 s and 6.88 at the end (other lanes' work: the
container has its own four cores, and the probe's factor carries it).

| Gate | Wall s (budget / limit) | CPU s | Factor | Judged CPU s (share) | Check rows | Review sets |
|---|---:|---:|---:|---:|---:|---:|
| PASS (wall over budget, CPU within share) | 743.6 (600 / 1800) | 2260.2 | 1.03 | 2181.6 (2400) | 157 ok | 134 ok |

What this gate adds to round 4's (`docs/notes/m6-s1-f4-round4-gate.md`, 155 rows / 132 sets, W746.2 s, judged 2309.3): main's
merges since `ddae3a8cc` (56 commits: two more review sets, `M6-T2c` and `M6-T6`, and the work behind them) and the F5 repair; the
wall and CPU differ with them and with the host's load, not with this task.

## What it shows for this task

- **`review fixtures: M6-S1-f4` ran, unedited, and passed:** ok, W24.2 s, C13.6 s, in the gate. Its check **9a** (the gate's
  `gradle build` memo key changes when `gradle/install-ready.init.gradle` changes), **9b** (the declarations of M1-T2, M1-T6,
  M2-T1c, M2-T2a, M2-T2b and M3-T12 select it; 6 of 6 read), **9c** and **9d** (through the gate's own `gradle build` words and
  main's bounded lock, Gradle gets the wrapper's words `--no-configuration-cache -I gradle/install-ready.init.gradle` and then the
  row's, untouched) are `ok` in the log, with checks 1 to 6 and 5g. The same set was red at 9a and 9b on `893be66b4`.
- **`gradle build` ran the merged words** (`bash -c '. scripts/gradle-env.sh && achates_gradle_locked_run "$PWD" bash -c "$0"'
  './gradlew -q --no-configuration-cache build -x :frontend:cli:installDist && bash scripts/gate.sh --check-gradle-reads'`) and
  passed: ok, 295.5 s. The wrapper added its own leading `--no-configuration-cache -I gradle/install-ready.init.gradle` (the
  variable was set by the install step), the lock was main's bounded one, and `--check-gradle-reads` ran inside it.
- **One stall diagnostic** (main's M6-flake6 supervisor), as in round 4: the `gradle build` step printed a dump at 120 s, "under 1
  CPU second in 120 seconds", with the step's own process tree (the locking `bash`, `./gradlew`, the Gradle client JVM) waiting;
  the work of a build is in the Gradle daemon, which is outside that tree. The step ended ok at 295.5 s; the dump is the
  supervisor's record, not a failure. Noted again for the owner of that supervisor (not a task of this branch).
- Differential, quick profile: 14,517 of 14,517 methods pass, 2,859,663 rows, 0 mismatches, 0 JVM or model timeouts, 0 crashes.
  Evidence: 12,792 of 12,792 judged pass, 0 pending, 0 fail, 87 stops (milestone M6); 2,023 stored results equal, 0 differ, stale
  or missing. Conformance quick, determinism, near-miss quick, the coverage rule (782 of 802 requirements met; the 20 of M6's
  that are missing are listed, not failed), the licenses of the public fixtures and the build of the generated code: ok.

## The table

```
content hash of the checkout                 ok                  1.6        -        -
install the achates command                  ok                  0.2   1797.1      0.3
achates fixtures lint                        ok                  0.4   1795.6      0.5
achates fixtures build                       ok                  1.1   1795.2      2.1
achates fixtures list                        ok                  0.6   1794.0      0.7
no forbidden keyword in AchatesExec          ok                  0.0   1793.4      0.0
mutation runner self-test                    ok                 24.5   1793.4     51.2
deep verdict judge self-test                 ok                  0.5   1768.8      1.1
make check-promise                           ok                  0.0   1768.3      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.7      0.0
gradle build                                 ok                295.5   1795.6      3.9
golden IR and Lean of the fixtures           ok                  2.1   1176.2      2.5
JDK/Kotlin model closure (49 roots)          ok                  1.3   1163.5      1.2
make check-roles                             ok                  0.9   1232.7      0.7
review fixtures: C1-codecache-f1             ok                 27.6   1503.4     24.9     1.08     22.8       17/11ms
review fixtures: C1-N1                       ok                 28.6   1372.2     25.9     1.12     23.1         8/4ms
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok                  8.8   1181.5      8.7     none      8.7         3/1ms
review fixtures: C1-S4                       ok                  8.5   1177.7      7.7     1.10      7.0         3/2ms
review fixtures: C1-S5-f1                    ok                 20.4   1353.7     19.6     1.12     17.5         7/3ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 19.7   1584.5     13.7     1.14     12.0       58/33ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                 15.6   1602.7     15.6
review fixtures: M1-T2                       ok                 38.9   1458.7     10.9     1.15      9.5        10/3ms
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 34.5   1482.7     20.0     1.08     18.4        11/5ms
review fixtures: M2-S1                       ok                 16.3   1299.6     18.7
review fixtures: M2-T1a                      ok                 31.7   1490.7     21.0
review fixtures: M2-T1c                      ok                 27.8   1447.8      7.5     1.15      6.5         9/2ms
review fixtures: M2-T1d                      ok                 20.5   1634.5     20.3
review fixtures: M2-T1e                      ok                 16.1   1654.6     20.0
review fixtures: M2-T2a                      ok                 15.1   1475.7     12.2     none     12.2         4/1ms
review fixtures: M2-T2b                      ok                 24.1   1499.9     23.6     1.08     21.7       17/11ms
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 17.0   1671.7     21.5     1.09     19.7         0/0ms
review fixtures: M2-T6a                      ok                 17.0   1248.2     15.9     1.19     13.3        11/3ms
review fixtures: M3-D2spike                  ok                 24.1   1377.9     24.0     1.12     21.4         6/3ms
review fixtures: M3-R2                       ok                 11.8   1227.3     11.2     none     11.2         1/0ms
review fixtures: M3-S1                       ok                  9.1   1196.4     11.0     1.15      9.5         8/3ms
review fixtures: M3-T11                      ok                 10.8   1231.1     10.4     none     10.4         0/0ms
review fixtures: M3-T12                      ok                 61.4   1460.4     12.9     1.09     11.7        20/6ms
review fixtures: M3-T13a                     ok                 50.3   1646.8     31.7     1.14     27.8      103/53ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2   1123.4      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                  9.5   1123.0     19.5
review fixtures: M3-T1c                      ok                 10.2   1211.1     14.4     none     14.4        10/4ms
review fixtures: M3-T3a                      ok                  0.1   1123.0      0.1
review fixtures: M3-T3b                      ok                 52.1   1475.7     34.9     1.15     30.3        12/3ms
review fixtures: M3-T3c                      ok                 29.3   1613.9     23.5
review fixtures: M3-T4a                      ok                 27.0   1530.5     25.7     1.10     23.3         5/1ms
review fixtures: M3-T6                       ok                 23.8   1369.5     23.2     1.12     20.7         5/2ms
review fixtures: M4-F2                       ok                  5.2   1125.7      5.8
review fixtures: M4-F4                       ok                 12.0   1197.2     10.4
review fixtures: M4                          ok                 11.6   1189.4     10.6
review fixtures: M4-T15a                     ok                  3.7   1126.8      3.6
review fixtures: M4-T15b                     ok                  5.6   1173.9      5.2
review fixtures: M4-T16b                     ok                  4.3   1127.9      4.2
review fixtures: M4-T16c                     ok                  8.7   1185.0      7.9     none      7.9         4/0ms
review fixtures: M4-T16d                     ok                 15.8   1265.3     14.7     1.17     12.6         3/3ms
review fixtures: M4-T1a                      ok                  3.5   1129.4      3.2
review fixtures: M4-T1c                      ok                  4.5   1134.0      4.3
review fixtures: M4-T1d                      ok                 12.5   1139.5     12.4
review fixtures: M4-T1e                      ok                  5.2   1172.6      4.5     1.10      4.0         1/1ms
review fixtures: M4-T2a                      ok                 11.6   1139.7     10.8
review fixtures: M4-T2b                      ok                 35.2   1149.5     32.9
review fixtures: M4-T3a                      ok                 15.9   1281.4     13.9     1.14     12.1         5/3ms
review fixtures: M4-T3b                      ok                  3.5   1168.2      3.3     none      3.3         1/0ms
review fixtures: M4-T4a                      ok                 17.7   1304.6     18.0     1.06     16.9        13/5ms
review fixtures: M4-T4b                      ok                 27.3   1370.5     23.4     1.12     20.9         7/4ms
review fixtures: M4-T6                       ok                 11.4   1187.1     11.0
review fixtures: M4-T8e                      ok                  0.2   1150.0      0.1
review fixtures: M5-deeprow-f1               ok                  9.1   1231.7      9.6     none      9.6         0/0ms
review fixtures: M5-diffmemo                 ok                 13.8   1241.3     13.1     1.19     10.9         4/0ms
review fixtures: M5-F3a                      ok                 14.7   1270.5     13.7     1.17     11.7         3/3ms
review fixtures: M5-F3b-f1                   ok                  3.7   1168.6      3.5     none      3.5         1/0ms
review fixtures: M5-F3b-f2                   ok                 15.2   1249.3     19.4     1.19     16.2        11/3ms
review fixtures: M5-F3b-f3                   ok                 21.7   1343.4     24.8     1.12     22.1        11/7ms
review fixtures: M5-F3b                      ok                 31.8   1587.0     25.8     1.10     23.3       68/39ms
review fixtures: M5-F4                       ok                 24.8   1164.6     23.0
review fixtures: M5-t0warm                   ok                  3.4   1167.1      1.3     none      1.3         1/0ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok                 15.7   1276.4     15.0     none     15.0         4/4ms
review fixtures: M5-T1a                      ok                 11.0   1200.6      8.9     1.15      7.7         9/3ms
review fixtures: M5-T1b                      ok                  3.3   1169.0      3.3     none      3.3         0/0ms
review fixtures: M5-T1c                      ok                 18.5   1251.4     14.7     1.19     12.2        11/3ms
review fixtures: M5-T1d-d3                   ok                  9.3   1190.9      9.3     none      9.3         5/1ms
review fixtures: M5-T1d                      ok                 12.9   1220.1     11.2     1.10     10.1         3/1ms
review fixtures: M5-T1-f1                    ok                 28.5   1511.3     25.5     1.12     22.7        15/8ms
review fixtures: M5-T1-f2                    ok                 10.1   1160.2      8.7
review fixtures: M5-T2a                      ok                 20.6   1160.2     19.0
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok                 29.6   1419.9     27.3     1.09     24.9        12/3ms
review fixtures: M5-T2d                      ok                  0.1   1160.5      0.1
review fixtures: M5-T2-f1                    ok                 18.9   1314.0     18.1     1.06     17.0         5/1ms
review fixtures: M5-T7b                      ok                  0.0   1160.7      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  1.9   1162.9      2.0     none      2.0         0/0ms
review fixtures: M6-F1                       ok                 14.0   1255.6     12.9     none     12.9         7/2ms
review fixtures: M6-F2                       ok                 20.1   1321.6     18.1     1.14     15.7         4/1ms
review fixtures: M6-F4                       ok                 21.8   1345.5     19.3     1.12     17.2         9/5ms
review fixtures: M6-F5                       ok                 24.6   1515.4     22.4     1.12     20.0         7/3ms
review fixtures: M6-F6                       ok                 20.4   1390.2     22.3     1.20     18.5         8/3ms
review fixtures: M6-F7                       ok                 12.0   1260.5     11.1     1.17      9.5         2/1ms
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok                 13.4   1234.0      3.3     none      3.3         0/0ms
review fixtures: M6-flake7                   ok                 21.2   1391.8     20.2     1.20     16.8         7/3ms
review fixtures: M6-flake8                   ok                 23.8   1343.0     19.7     1.12     17.5        11/6ms
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok                 27.5   1564.7     29.5     1.09     27.1         2/1ms
review fixtures: M6-G4-r                     ok                 31.3   1423.4     27.3     1.09     24.9        14/4ms
review fixtures: M6-G4                       ok                 18.8   1323.5     16.9     1.14     14.7         6/3ms
review fixtures: M6-G5                       ok                  6.7   1175.6      5.8     1.10      5.2         3/2ms
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok                  0.4   1160.9      0.5     none      0.5         0/0ms
review fixtures: M6-P1-f1-p7                 ok                 25.9   1398.4     17.9     1.20     14.8         7/1ms
review fixtures: M6-P1-f1                    ok                 21.2   1419.6     21.0     1.09     19.1        10/3ms
review fixtures: M6-r12-f1                   ok                  0.3   1161.1      0.2     none      0.2         0/0ms
review fixtures: M6-S1-f2                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f4                    ok                 24.2   1215.3     13.6     1.10     12.3        18/7ms
review fixtures: M6-T1a                      ok                 27.8   1162.0     29.7
review fixtures: M6-T1b                      ok                 17.6   1283.1     16.2     1.14     14.1         5/3ms
review fixtures: M6-T1c                      ok                 20.8   1398.8     19.7     1.20     16.3         7/1ms
review fixtures: M6-T1d                      ok                 25.5   1537.0     25.4     1.10     23.0         4/1ms
review fixtures: M6-T1e                      ok                 10.4   1206.9      9.2     none      9.2         9/3ms
review fixtures: M6-T2a                      ok                 25.4   1540.9     26.7     1.10     24.1         4/1ms
review fixtures: M6-T2b                      ok                 13.7   1265.3     12.1     1.17     10.3         3/3ms
review fixtures: M6-T2c                      ok                 19.0   1333.1     17.2     1.14     15.0         8/5ms
review fixtures: M6-T2d                      ok                 19.1   1318.9     18.5     1.06     17.4         3/1ms
review fixtures: M6-T2g                      ok                 11.7   1220.3     10.6     1.10      9.6         2/0ms
review fixtures: M6-T2h                      ok                  2.4   1164.8      2.5     none      2.5         0/0ms
review fixtures: M6-T3a                      ok                 16.0   1286.6     14.8     1.14     12.9         8/4ms
review fixtures: M6-T3b                      ok                 11.0   1208.3      8.7     none      8.7        10/4ms
review fixtures: M6-T4a                      ok                 18.2   1294.9     15.8     1.14     13.7        15/6ms
review fixtures: M6-T4b-f1                   ok                 19.8   1301.3     17.3     1.06     16.3        16/6ms
review fixtures: M6-T4b                      ok                 26.6   1567.8     34.1     1.09     31.3         2/1ms
review fixtures: M6-T5                       ok                  2.5   1165.7      2.5     none      2.5         1/0ms
review fixtures: M6-T6                       ok                 24.3   1555.0     27.3     1.09     25.0         5/2ms
build of generated code                      ok                 31.1   1671.7     44.5
keys: the proof's reading of the reports     ok                 11.1   1222.4     11.1
conformance --profile quick                  ok                  3.6   1638.4      4.0
determinism check (extract, lean twice, cmp) ok                 24.8   1671.7     19.7
near-miss quick (11 programs, all compilers) ok                  0.9   1162.2      0.9
diff --profile quick, fixtures + generated   ok                 37.7   1640.5     86.2
evidence --all                               ok                 28.4   1596.4     70.5
coverage rule (achates coverage)             ok                  1.1   1793.4      0.9
licenses of the public fixtures (achates licenses check) ok                  3.2   1793.4      2.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok                 52.0   1109.4     22.5     none     22.5         0/0ms
```

Accounting rows of the same table: `gradle daemons` 4.9 CPU s, `the gate's own shell` 284.0 CPU s. The complete log (20,419
lines) was `/tmp/m6s1f4-r5-gate.log` and is not kept: the gate's memo store holds each step's result.
