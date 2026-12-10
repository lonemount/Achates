# M6-flake9: the fixtures build's missing unit directory (builder, 2026-10-24, lane T)

Cause, test and fix: `docs/notes/m6-flake9.md`, decision "M6-flake9". Base `9d540d604`; the fix `5f7985698`, the notes `0867ff644`.

## The test, red before and green after

`LeanOutputSharingTest` (tag `gate`; a real `lake`), `./gradlew -q :frontend:cli:gateTest --tests achates.cli.LeanOutputSharingTest`:

- On `9d540d604`'s code with the test added: 1 test, 1 failed, 17 s Gradle (1 m 3 s with the daemon's start). The assertion:
  ``the unit's build ran in its package ==> expected: <the model was built> but was: <L2: `lake build` failed in /tmp/junit-3066172089940695568/build/fixtures-lean/javac/java/spec/A:`` then
  ``java.io.IOException: Cannot run program "lake" (in directory "/tmp/junit-3066172089940695568/build/fixtures-lean/javac/java/spec/A"): Exec failed, error: 2 (No such file or directory)>``
  (the gate's row of M6-S2 and M6-F8, with the detail that its set drops).
- With the fix: 1 test, 0 failed, 2.9 s.

## Other runs

- The root command of decision "M4-S3", item 11 (`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`): first run red in `StopFixtureTest.p5…` (the new `.packages` file in the output of `fixtures lean` for a stop unit; the test now says the list is the one file and it is empty), then 2 m 43 s, exit 0.
- The hook's `make t0` on `5f7985698`: ok, wall 31.8 s, 57.4 CPU s of 240, factor 1.00. On `0867ff644` (docs): ok, wall 6.8 s, 8.4 CPU s.
- `./gradlew -q :frontend:cli:test` (the CLI module with its gate tests): 4 m 33 s, exit 0; `test` 570 tests, `gateTest` 45 tests, 0 failures.
- `bash scripts/build-generated.sh --self-test`: all ok, with the two new cases.

## `make gate` on lane T (cores 0,2,4,6, nproc 4)

Two runs, because the tool that ran the first ends a command at its time limit (the session cannot hold a foreground command for more than 10 minutes):

1. 06:32 to 06:53 UTC, ended by that limit (`make: *** Error 143`), not by the gate: every pool step that had started was done and ok except "build of generated code", started 06:35, 1,050 of its 1,631 packages built. The cause of its length: `base_key` of `scripts/build-generated.sh` hashes the script itself (`sha256sum < "$script"`), so my edit of the script makes every package's recorded pass (the store is `/cache/achates/gate`, shared by the lanes) a miss, once. The passes it had recorded stand.
2. 06:54 to 07:11 UTC, `build/flake9-gate2.txt`, the rest: 1,017 s wall. Load 1-minute 9 to 10 at the start of the poll (the host's other lanes); the probe's factor 1.04 to 1.16 over the run.

The second run's table (the 29 `ok (memoized)` rows, all of which print 0.0 s, are left out; the rest as printed):

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.6        -        -
install the achates command                  ok                  0.1   1797.2      0.2
achates fixtures lint                        ok                  0.3   1795.4      0.5
achates fixtures build                       ok                  1.1   1795.1      2.1
achates fixtures list                        ok                  0.5   1794.0      0.7
no forbidden keyword in AchatesExec          ok                  0.0   1793.4      0.0
make check-promise                           ok                  0.0   1793.4      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.7      0.0
gradle build                                 ok                  4.7   1795.5      3.7
golden IR and Lean of the fixtures           ok                  3.5    981.9      2.6
JDK/Kotlin model closure (49 roots)          ok                  3.6    977.1      2.3
make check-roles                             ok                  0.1   1055.7      0.0
review fixtures: C1-codecache-f1             ok                 32.1   1367.1     25.0     1.12     22.2        10/6ms
review fixtures: C1-N1                       ok                 35.2   1402.4     26.4     1.09     24.1        16/3ms
review fixtures: C1-S4-f1                    ok                 14.1   1035.0      8.5     1.13      7.5        20/6ms
review fixtures: C1-S4                       ok                 12.1   1007.2      7.7     1.13      6.7        11/6ms
review fixtures: C1-S5-f1                    ok                 29.3   1241.2     20.0     1.10     18.1       22/14ms
review fixtures: M0-T5                       ok                 13.6   1568.9      9.4     1.09      8.7       11/11ms
review fixtures: M1-S1                       ok                 20.9   1564.8     14.6     1.10     13.3       19/13ms
review fixtures: M1-T1d                      ok                  0.1   1614.6      0.1
review fixtures: M1-T6                       ok                 20.6   1674.4     18.6     1.05     17.6         7/2ms
review fixtures: M2-S1                       ok                  1.5   1071.7      1.0
review fixtures: M2-T1a                      ok                  0.1   1674.4      0.1
review fixtures: M2-T1d                      ok                  0.1   1669.6      0.1
review fixtures: M2-T1e                      ok                  0.2   1674.1      0.1
review fixtures: M2-T3b                      ok                 20.6   1674.4     21.3     1.05     20.2         7/2ms
review fixtures: M2-T6a                      ok                 26.1   1098.0     17.4     1.11     15.6       22/16ms
review fixtures: M3-D2spike                  ok                 34.4   1275.9     24.0     1.11     21.6       29/17ms
review fixtures: M3-R2                       ok                 19.8   1055.5     11.6     1.09     10.6         9/4ms
review fixtures: M3-S1                       ok                 12.9    994.9     11.0     1.13      9.6        10/2ms
review fixtures: M3-T11                      ok                 18.2   1284.8     10.5     1.13      9.2        18/9ms
review fixtures: M3-T12                      ok                 38.6   1669.4     12.6     1.04     12.0        12/6ms
review fixtures: M3-T13a                     ok                 53.4   1614.4     31.8     1.07     29.5       47/30ms
review fixtures: M3-T18                      ok                  0.3    962.7      0.2     none      0.2         0/0ms
review fixtures: M3-T1a                      ok                  0.2    962.2      0.1
review fixtures: M3-T1c                      ok                 12.5   1033.6     14.2     1.13     12.4        13/3ms
review fixtures: M3-T3a                      ok                  0.2    962.2      0.1
review fixtures: M3-T3b                      ok                 45.7   1653.6     34.8     1.04     33.2       21/14ms
review fixtures: M3-T3c                      ok                  2.3    968.0      1.5
review fixtures: M3-T4a                      ok                 44.8   1517.6     31.9     1.11     28.5       21/11ms
review fixtures: M3-T6                       ok                 30.1   1332.7     23.6     1.08     21.7       19/11ms
review fixtures: M4-F2                       ok                  0.6    962.8      0.3
review fixtures: M4-F4                       ok                  0.5    962.8      0.3
review fixtures: M4                          ok                  0.2    963.1      0.1
review fixtures: M4-T15a                     ok                  0.2    963.1      0.1
review fixtures: M4-T15b                     ok                  0.2    963.1      0.1
review fixtures: M4-T16b                     ok                  0.1    963.4      0.1
review fixtures: M4-T16c                     ok                 14.1   1002.7      8.1     none      8.1         9/2ms
review fixtures: M4-T16d                     ok                 23.9   1100.9     14.7     1.11     13.2       20/15ms
review fixtures: M4-T1a                      ok                  0.2    963.4      0.1
review fixtures: M4-T1c                      ok                  0.2    963.7      0.1
review fixtures: M4-T1d                      ok                  0.2    963.7      0.1
review fixtures: M4-T1e                      ok                  7.5    981.9      4.5     none      4.5         9/3ms
review fixtures: M4-T2a                      ok                  0.7    964.0      0.5
review fixtures: M4-T2b                      ok                  0.3    964.0      0.1
review fixtures: M4-T3a                      ok                 22.9   1058.1     14.0     1.09     12.8        11/6ms
review fixtures: M4-T3b                      ok                  6.4    988.4      3.4     1.13      2.9         8/2ms
review fixtures: M4-T4a                      ok                 25.5   1145.3     18.6     1.12     16.4       22/12ms
review fixtures: M4-T4b                      ok                 33.1   1412.1     24.0     1.13     21.2        15/6ms
review fixtures: M4-T6                       ok                  0.3    964.1      0.1
review fixtures: M4-T8e                      ok                  0.3    964.4      0.1
review fixtures: M5-deeprow-f1               ok                 17.4   1035.5      9.7     1.13      8.5        22/6ms
review fixtures: M5-diffmemo                 ok                 19.6   1149.2     12.8     1.12     11.3       19/11ms
review fixtures: M5-F3a                      ok                 20.8   1076.8     13.8     1.13     12.2       18/10ms
review fixtures: M5-F3b-f1                   ok                  5.9    978.3      3.7     none      3.7         6/2ms
review fixtures: M5-F3b-f2                   ok                 18.6   1167.9     18.7     1.14     16.4        13/6ms
review fixtures: M5-F3b-f3                   ok                 30.3   1203.8     24.9     1.10     22.6       26/18ms
review fixtures: M5-F3b                      ok                 37.5   1531.3     26.2     1.11     23.4       23/11ms
review fixtures: M5-F4                       ok                  2.1    967.5      1.3
review fixtures: M5-t0warm                   ok                  5.5    982.8      1.4     none      1.4         5/1ms
review fixtures: M5-T10b-port                ok                 24.7   1110.0     15.1     1.11     13.5       22/16ms
review fixtures: M5-T1a                      ok                 15.0   1018.0      8.8     1.13      7.7       10/10ms
review fixtures: M5-T1b                      ok                  5.0    973.2      3.4     none      3.4         0/0ms
review fixtures: M5-T1c                      ok                 21.2   1119.4     13.9     1.12     12.4        15/9ms
review fixtures: M5-T1d-d3                   ok                 14.6   1020.6      9.5     1.13      8.4        10/9ms
review fixtures: M5-T1d                      ok                 17.4   1302.5     11.3     1.10     10.2        13/7ms
review fixtures: M5-T1-f1                    ok                 36.0   1472.7     25.9     1.11     23.2        15/6ms
review fixtures: M5-T1-f2                    ok                  0.3    964.4      0.1
review fixtures: M5-T2a                      ok                  0.2    964.9      0.1
review fixtures: M5-T2c                      ok                 36.3   1605.3     26.9     1.07     25.0       38/23ms
review fixtures: M5-T2d                      ok                  0.3    965.0      0.1
review fixtures: M5-T2-f1                    ok                 31.0   1183.9     18.5     1.10     16.8        18/8ms
review fixtures: M5-T7b                      ok                  0.0    965.2      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  2.9    974.1      2.1     none      2.1         0/0ms
review fixtures: M6-F1b                      ok                 26.6   1302.7     18.4     1.10     16.7       21/10ms
review fixtures: M6-F1                       ok                 17.1   1127.4     12.4     1.12     11.0        10/5ms
review fixtures: M6-F2                       ok                 27.0   1085.1     18.2     1.13     16.1       24/15ms
review fixtures: M6-F4                       ok                 29.0   1304.2     20.3     1.10     18.4       22/10ms
review fixtures: M6-F5                       ok                 30.4   1334.8     22.0     1.08     20.3       22/12ms
review fixtures: M6-F6b                      ok                 39.1   1342.0     27.4     1.08     25.2       24/12ms
review fixtures: M6-F6                       ok                 29.8   1233.9     22.1     1.10     20.1       22/13ms
review fixtures: M6-F7                       ok                 18.4   1209.5     11.2     1.11     10.0       18/13ms
review fixtures: M6-flake7                   ok                 31.3   1240.9     20.3     1.10     18.4       23/15ms
review fixtures: M6-flake8                   ok                 27.1   1555.1     19.5     1.10     17.7        18/5ms
review fixtures: M6-G3                       ok                 40.9   1491.7     30.1     1.11     26.9        13/6ms
review fixtures: M6-G4-r                     ok                 38.0   1436.6     27.3     1.13     24.1       29/18ms
review fixtures: M6-G4                       ok                 22.7   1425.5     17.0     1.13     15.1       17/11ms
review fixtures: M6-G5                       ok                 10.2    993.2      5.8     1.13      5.1         7/2ms
review fixtures: M6-P1-f1-mw                 ok                  1.0    965.3      0.6     1.12      0.5         1/1ms
review fixtures: M6-P1-f1-p7                 ok                 26.4   1378.8     17.5     1.09     16.0        11/3ms
review fixtures: M6-P1-f1                    ok                 32.4   1266.4     20.6     1.11     18.6       26/16ms
review fixtures: M6-S1-f4                    ok                 29.4   1560.9     15.5     1.10     14.0       21/11ms
review fixtures: M6-T1a                      ok                  0.3    965.6      0.2
review fixtures: M6-T1b                      ok                 25.2   1152.8     16.2     1.12     14.3       25/14ms
review fixtures: M6-T1c                      ok                 33.9   1275.0     21.6     1.11     19.4       29/17ms
review fixtures: M6-T1d                      ok                 35.4   1398.3     25.4     1.09     23.2        16/4ms
review fixtures: M6-T1e                      ok                 13.4   1020.8      9.0     1.13      7.9         8/7ms
review fixtures: M6-T2a                      ok                 38.2   1450.5     27.4     1.12     24.4       27/15ms
review fixtures: M6-T2b                      ok                 20.3   1070.0     12.1     1.09     11.0        16/8ms
review fixtures: M6-T2c                      ok                 27.5   1211.6     17.2     1.11     15.4       24/18ms
review fixtures: M6-T2d-f1                   ok                 42.6   1607.6     42.2     1.07     39.3       42/25ms
review fixtures: M6-T2d                      ok                 36.0   1527.8     28.2     1.11     25.2       22/13ms
review fixtures: M6-T2f                      ok                 25.9   1543.6     19.7     1.12     17.5        14/7ms
review fixtures: M6-T2g                      ok                 15.6   1049.5     10.7     none     10.7        13/6ms
review fixtures: M6-T2h                      ok                  4.2    971.0      2.6     none      2.6         2/1ms
review fixtures: M6-T3a                      ok                 19.3   1352.3     15.1     none     15.1         9/5ms
review fixtures: M6-T3b                      ok                 12.4   1005.7      8.4     none      8.4        11/4ms
review fixtures: M6-T4a                      ok                 23.0   1191.0     15.3     1.10     13.8        14/8ms
review fixtures: M6-T4b-f1                   ok                 27.9   1173.3     17.7     1.14     15.5        17/7ms
review fixtures: M6-T4b                      ok                 38.8   1653.6     34.9     1.04     33.3       20/13ms
review fixtures: M6-T4c                      ok                 20.5   1362.8     13.9     1.12     12.4         5/4ms
review fixtures: M6-T4e                      ok                 24.9   1630.5     16.2     1.10     14.7        14/8ms
review fixtures: M6-T5                       ok                  4.3    972.1      2.6     none      2.6         1/0ms
review fixtures: M6-T6-act                   ok                 28.5   1129.5     18.0     1.12     16.1       20/11ms
review fixtures: M6-T6                       ok                 38.2   1463.9     29.0     1.11     25.9        20/9ms
build of generated code                      ok                783.9   1674.4   1453.1
keys: the proof's reading of the reports     ok                 10.5    890.4     10.7
conformance --profile quick                  ok                  3.9   1673.7      3.8
determinism check (extract, lean twice, cmp) ok                 29.5   1493.6     19.7
near-miss quick (11 programs, all compilers) ok                  1.1    966.7      0.8
diff --profile quick, fixtures + generated   ok                 28.5    890.4     93.7
evidence --all                               ok                 21.5    861.8     76.3
coverage rule (achates coverage)             ok                  0.9   1793.4      0.9
licenses of the public fixtures (achates licenses check) ok                  2.3   1793.4      2.2
review fixtures: M5-T10b                     ok                 52.0    838.2     22.6     none     22.6         0/0ms
gradle daemons                               accounting            -        -      9.2
the gate's own shell                         accounting            -        -    260.4
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  (the probe readings: 41, one about every 21 s, factor 1.00 to 1.16)
total FAILED, over budget wall=1015.9 budget=600 limit=1800.0 C=3417.6 f=1.00 judged=3417.6 Q=4/1 S=2400.0 (wall over the budget)
```

Judged by CLAUDE.md's rule: **every step finished and ok, no set over its cap, nothing ended by the limit; the total is FAILED only over its budget** (wall 1,015.9 of 600 s; judged 3,417.6 CPU s of the 2,400 share, factor 1.00). It counts, and is not rerun. The excess is the one-time rebuild of the package passes: "build of generated code" 783.9 s, 1,453.1 CPU s in this run, and about as much again in the first. With the passes now recorded under the new script's hash, a gate on this tree, the merge gate included when it shares `/cache`, finds them (`N with a recorded pass`). `review fixtures: M6-T4e` ran in this gate: ok, 24.9 s, 14.7 judged CPU s, beside "build of generated code" (the interleaving of the two failures; not forced here, forced by the test).
