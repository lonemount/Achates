# M5-T2-f1: lane-T gate before round 2

Builder-trusted, 2026-10-20. Repair `49f8f4fd2`, round-2 request `a1632e895`.
This session merges main, records rule 5 separately, runs the gate once in the foreground,
and records its result. No code, fixture, review-set or comparison repair belongs to this session.

## Lane and merge

First command: `nproc` = **4**, `cpuset.cpus.effective` = **0,2,4,6**. Q4/1,
7 GiB. No other timed command beside the work. Preflight: `m5-t2-f1-round2-gate/preflight.json`.
`git merge-tree --write-tree HEAD main` exited 0, no conflict, tree
`1e055d9142de55ccc67b702877f4cdbdf21cb944`. Then `git merge main` exited 0:
main `2e6307c69`, merge `5b70f9b82`.

Rule 5 (decision M4-S3 items 10 and 11; plan/M5-tasks.md, Every task): read
`git diff main -- STATUS.md`. Main since the last merged base `6c5698e06` only adds
M6-T4b's records; it removes no line of STATUS. No resurrected line needs removal.
The branch differences are this task's CF6 task-list amendment and its implementation,
review and validation history. Keep those and main's records, and retain the M6 token.
The rule-5 reading is committed separately before the gate. Its required root Gradle
command and the ordinary commit hook are recorded below. The full diff read is kept
locally at `build/m5-t2-f1-round2-rule5-status.diff`.

No API or specification behavior is newly inferred in this gate session. The existing
J2/J3 and array-type API/spec reading is `m5-t2-f1-round2.md`; the implementation record
is `m5-t2-f1.md`. The round-2 request retains every previous review round.

## Rule-5 commit validation

After the STATUS edit, once in the foreground:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`: **exit 0**,
wall **172.177 s**. Quiet output, no native-trace stop or other failure.
JUnit ordinary-test totals: lift 612, structure 313, CLI 517, IR 177, own 428,
emit 126; every suite has 0 failures, errors or skipped tests. Logs and shell
elapsed timing: `m5-t2-f1-round2-gate/root-rule5.{log,time,exit}`. Shell CPU
counts only the launcher, not the Gradle daemon; it is not a tier CPU total.
Bash's `time` keyword records elapsed time (`/usr/bin/time` is absent; its
failed wrapper launched no Gradle command).

The separate rule-5 commit runs its ordinary pre-commit hook, including `make t0`.
Its result is recorded with the gate below, without bypassing or changing the hook.

## Gate result

The separate rule-5 commit is **`06516ef92`**. Its ordinary pre-commit hook passed
`make t0`: `total ok`, exit 0, W8.1/60 s (limit 180), C9.8 CPU s, f1.00,
judged9.8/240 CPU s, Q4/1, all nine check rows ok. Local hook log:
`build/m5-t2-f1-round2-rule5-commit.log`.

`make gate`, once, in the foreground, on **`06516ef92ec52d5ea89907ac4c4f2c4c723b533c`**:
**PASS, `total ok`, exit 0**, all **124 check rows / 101 review sets ok** (17 memoized). Wall **608.9/600 s** (limit 1,800); C **1,974.5 CPU s**, f **1.00**, judged **1,974.5/2,400 CPU s**, Q4/1. Wall over the nominal budget; judged CPU within its share, no set over its cap, nothing ended by the wall-clock limit. No rerun.

The host's 1-minute load was 2.12 before and 5.22 after; observations during the run
included 11.37, 14.12, 10.18 and 10.44. Test subprocesses continued to start and make
progress. The gate's printed probe factors range from 1.00 to 1.20. Its total uses
f1.00, so no reduction is needed for its CPU to fit S2,400. The shell's outer elapsed
time was 609.411 s; its CPU excludes the pre-existing daemon, so the gate's own
accounting is the tier CPU result.

`review/M5-T2-f1`, unchanged: **35 ok, 0 failed**. The 6,000-dimension `-Xint`
input on -Xmx32m gives the same refusal as the default compiler; the round-1 output
pin equals `expected/round1.txt`; F1 and O1 checks green. Row: 10.3 s wall,
10.0 CPU s, factor1.15, judged8.6 CPU s. Main's new `review/M6-T4b` is also ok
(35.5 s wall, 34.0 CPU s, factor1.12, judged30.4).

Complete output: `m5-t2-f1-round2-gate/gate.log.gz`; raw table `gate-table.txt`;
exit `gate.exit`, outer timing `gate.time`, before/after resources and head
`gate-resources.json`, row counts and result `gate-result.json`. No code or fixture
repair was made in this session. Round 2's request names this gate's commit and result,
retains its first line `status: requested`, its `main...M5-T2-f1` range and all earlier
rounds. The affected deep remains after an approval, alone or in a stack
(decision M6-runs item 1 (a)); it is not run in this gate-only session.

The table is also under this task's line in Tasks in progress, as the person's scoped
continuation requires. `docs/runs/` is outside builder-trusted's paths: the companion
`m5-t2-f1-round2-gate-runs.patch` provides the run record for triage to apply.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.5        -        -
install the achates command                  ok                  0.1   1797.3      0.2
achates fixtures lint                        ok                  0.3   1796.0      0.4
achates fixtures build                       ok                  1.6   1795.7      1.8
achates fixtures list                        ok                  0.8   1794.0      0.6
no forbidden keyword in AchatesExec          ok                  0.0   1793.1      0.0
mutation runner self-test                    ok                 39.0   1793.1     53.3
deep verdict judge self-test                 ok                  0.6   1754.0      1.2
make check-promise                           ok                  0.0   1753.3      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.8      0.0
gradle build                                 ok                474.5   1796.0      3.6
golden IR and Lean of the fixtures           ok                  1.7   1348.6      2.1
JDK model closure (35 roots)                 ok                  1.1   1339.5      1.1
make check-roles                             ok                  1.5   1384.2      0.8
review fixtures: C1-codecache-f1             ok                 25.4   1572.4     24.6     1.14     21.5         7/5ms
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok                  7.8   1348.8      7.4     1.06      6.9         3/0ms
review fixtures: C1-S5-f1                    ok                 20.5   1445.2     19.7     1.11     17.7         5/1ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 19.0   1593.6     11.0     1.11      9.8       57/26ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok                 16.8   1610.6     12.6     1.13     11.1       37/18ms
review fixtures: M1-T1d                      ok                 23.6   1634.4     16.1
review fixtures: M1-T2                       ok                  7.9   1298.7     10.4     1.12      9.2         7/2ms
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 22.1   1318.4     19.1     1.12     16.9        13/5ms
review fixtures: M2-S1                       ok                 14.3   1398.6     17.4
review fixtures: M2-T1a                      ok                 21.7   1319.4     20.6
review fixtures: M2-T1c                      ok                  6.6   1297.4      7.1     none      7.1         7/2ms
review fixtures: M2-T1d                      ok                 16.9   1651.5     19.9
review fixtures: M2-T1e                      ok                 16.2   1669.3     19.6
review fixtures: M2-T2a                      ok                 10.3   1313.6     12.0     none     12.0         5/1ms
review fixtures: M2-T2b                      ok                 22.6   1321.5     23.2     1.07     21.6        16/6ms
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 17.8   1687.1     22.3     1.12     19.9         1/0ms
review fixtures: M2-T6a                      ok                 10.2   1425.0     11.6     none     11.6         5/1ms
review fixtures: M3-D2spike                  ok                 19.5   1477.5     20.5     1.08     18.9        15/2ms
review fixtures: M3-R2                       ok                 15.7   1290.5     11.5     1.05     10.9        14/6ms
review fixtures: M3-S1                       ok                  8.1   1407.6     10.0     1.12      8.9         5/2ms
review fixtures: M3-T11                      ok                 12.7   1371.4     10.3     1.15      8.9         6/2ms
review fixtures: M3-T12                      ok                 39.0   1303.1     12.4     1.05     11.7        23/8ms
review fixtures: M3-T13a                     ok                 44.1   1603.6     27.0     1.11     24.1       77/33ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.1   1259.5      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                  9.9   1256.8     19.6
review fixtures: M3-T1c                      ok                  9.6   1290.7     14.2     none     14.2        13/5ms
review fixtures: M3-T3a                      ok                 11.5   1258.5     12.7
review fixtures: M3-T3b                      ok                 18.0   1296.1     20.1     1.05     19.0        21/8ms
review fixtures: M3-T3c                      ok                 46.7   1649.7     28.3
review fixtures: M3-T4a                      ok                 42.0   1546.9     24.7     1.11     22.1       42/17ms
review fixtures: M3-T6                       ok                 22.1   1480.4     21.4     1.08     19.7        18/3ms
review fixtures: M4-F2                       ok                  0.1   1259.8      0.1
review fixtures: M4-F4                       ok                 11.0   1448.3      9.6
review fixtures: M4                          ok                  5.0   1260.8      4.8
review fixtures: M4-T15a                     ok                  0.1   1261.1      0.0
review fixtures: M4-T15b                     ok                  5.4   1264.0      4.9
review fixtures: M4-T16b                     ok                  4.3   1264.2      3.9
review fixtures: M4-T16c                     ok                  8.5   1357.4      7.7     none      7.7         4/3ms
review fixtures: M4-T16d                     ok                 14.9   1409.9     13.1     1.12     11.7         6/2ms
review fixtures: M4-T1a                      ok                  3.3   1264.6      3.0
review fixtures: M4-T1c                      ok                  4.7   1269.0      4.1
review fixtures: M4-T1d                      ok                  0.1   1269.2      0.0
review fixtures: M4-T1e                      ok                  4.6   1348.2      4.4     none      4.4         1/0ms
review fixtures: M4-T2a                      ok                 14.3   1270.0     12.5
review fixtures: M4-T2b                      ok                  0.1   1270.3      0.1
review fixtures: M4-T3a                      ok                 15.9   1504.7     12.7     1.11     11.4         5/1ms
review fixtures: M4-T3b                      ok                  3.5   1343.2      3.1     1.06      2.9         3/0ms
review fixtures: M4-T4a                      ok                 16.9   1457.9     17.9     1.09     16.4        15/8ms
review fixtures: M4-T4b                      ok                 24.0   1504.7     20.3     1.11     18.2        10/2ms
review fixtures: M4-T6                       ok                  9.5   1274.4     10.1
review fixtures: M4-T8e                      ok                  0.1   1274.6      0.0
review fixtures: M5-deeprow-f1               ok                  9.7   1358.5      9.2     none      9.2         5/3ms
review fixtures: M5-diffmemo                 ok                 14.5   1399.4     12.4     none     12.4        11/3ms
review fixtures: M5-F3a                      ok                 12.8   1458.2     11.9     1.09     10.9        13/7ms
review fixtures: M5-F3b-f1                   ok                  3.0   1343.5      2.9     1.06      2.7         2/0ms
review fixtures: M5-F3b-f2                   ok                 13.2   1384.8     18.0     1.09     16.4        10/4ms
review fixtures: M5-F3b-f3                   ok                 18.5   1467.0     22.0     none     22.0        21/8ms
review fixtures: M5-F3b                      ok                 25.9   1574.5     22.2     1.14     19.4         7/5ms
review fixtures: M5-F4                       ok                 18.7   1338.2     17.3
review fixtures: M5-t0warm                   ok                 10.5   1281.0      1.4     1.05      1.4         1/0ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok                 15.8   1384.8     13.2     1.09     12.0        10/4ms
review fixtures: M5-T1a                      ok                  9.5   1357.9      8.4     none      8.4         4/3ms
review fixtures: M5-T1b                      ok                  3.2   1346.7      3.2     none      3.2         1/0ms
review fixtures: M5-T1c                      ok                 15.9   1414.6     13.4     1.12     11.9         7/2ms
review fixtures: M5-T1d-d3                   ok                  8.3   1418.3      8.1     none      8.1         4/0ms
review fixtures: M5-T1d                      ok                 13.9   1382.5     11.1     none     11.1        10/4ms
review fixtures: M5-T1-f1                    ok                 28.6   1506.3     24.6     1.11     22.1        13/2ms
review fixtures: M5-T1-f2                    ok                  8.5   1277.9      8.4
review fixtures: M5-T2a                      ok                 22.8   1336.7     18.8
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok                 41.8   1548.4     27.2     1.11     24.3       42/17ms
review fixtures: M5-T2d                      ok                  0.1   1336.9      0.1
review fixtures: M5-T2-f1                    ok                 10.3   1368.3     10.0     1.15      8.6         7/2ms
review fixtures: M5-T7b                      ok                  0.0   1337.1      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  2.1   1340.4      2.1     none      2.1         1/0ms
review fixtures: M6-F1                       ok                 11.7   1437.0     12.3     1.11     11.1         3/0ms
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok                  0.6   1338.0      0.6     none      0.6         0/0ms
review fixtures: M6-P1-f1-p7                 ok                 21.4   1488.6     17.1     1.08     15.8        12/2ms
review fixtures: M6-P1-f1                    ok                 22.5   1440.9     20.4     1.11     18.3         6/1ms
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T1a                      ok                 19.4   1338.0     21.4
review fixtures: M6-T3a                      ok                  9.7   1394.7      8.0     none      8.0        10/3ms
review fixtures: M6-T4a                      ok                 16.9   1424.6     14.9     none     14.9         7/2ms
review fixtures: M6-T4b                      ok                 35.5   1687.2     34.0     1.12     30.4         3/0ms
review fixtures: M6-T5                       ok                  2.7   1340.8      2.5     none      2.5         1/0ms
build of generated code                      ok                 29.2   1687.2     40.0
keys: the proof's reading of the reports     ok                 11.3   1369.0     11.0
conformance --profile quick                  ok                  3.2   1653.0      4.0
determinism check (extract, lean twice, cmp) ok                 54.4   1559.4     75.9
near-miss quick (11 programs, all compilers) ok                  2.3   1259.3      1.8
diff --profile quick, fixtures + generated   ok                 54.2   1657.8     99.8
evidence --all                               ok                 30.2   1602.8     66.7
coverage rule (achates coverage)             ok                  1.6   1793.1      0.9
licenses of the public fixtures (achates licenses check) ok                  4.8   1793.1      2.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok                 52.6   1244.2     21.6     none     21.6         0/0ms
gradle daemons                               accounting            -        -      6.3
the gate's own shell                         accounting            -        -    536.9
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    112.7  took   0.9  cpu   0.9  factor 1.12
  at    133.7  took   2.4  cpu   1.0  factor 1.20
  at    156.2  took   2.4  cpu   0.9  factor 1.13
  at    178.6  took   1.8  cpu   0.9  factor 1.12
  at    200.5  took   1.6  cpu   0.9  factor 1.13
  at    222.2  took   1.5  cpu   0.9  factor 1.11
  at    243.7  took   1.5  cpu   0.9  factor 1.14
  at    265.2  took   2.1  cpu   0.9  factor 1.17
  at    287.4  took   1.9  cpu   0.9  factor 1.11
  at    309.4  took   1.2  cpu   0.9  factor 1.11
  at    330.6  took   1.0  cpu   0.9  factor 1.08
  at    351.7  took   1.0  cpu   0.9  factor 1.09
  at    372.7  took   1.2  cpu   0.9  factor 1.11
  at    393.9  took   1.1  cpu   0.9  factor 1.12
  at    415.1  took   1.1  cpu   0.9  factor 1.09
  at    436.2  took   1.2  cpu   0.9  factor 1.15
  at    457.5  took   1.0  cpu   0.9  factor 1.06
  at    478.6  took   1.1  cpu   0.9  factor 1.07
  at    499.8  took   1.8  cpu   0.9  factor 1.12
  at    521.6  took   0.8  cpu   0.8  factor 1.05
  at    542.5  took   0.9  cpu   0.9  factor 1.09
total ok wall=608.9 budget=600 limit=1800.0 C=1974.5 f=1.00 judged=1974.5 Q=4/1 S=2400.0 (wall over the budget)
```

## Final record validation

After the STATUS update, once in the foreground before the record commit:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`: **exit 0**,
`wall=0.511 user=0.603 sys=0.042`. Quiet output, no failure or native-trace stop.
Logs: `m5-t2-f1-round2-gate/root-final.{log,time,exit}`. No source or test changes
followed the gate. The ordinary commit hook runs `make t0` and decides the commit;
its local log is `build/m5-t2-f1-round2-gate-record-commit.log`. No gate is rerun.

Gate-record commit: **`096805827`**, `Role: builder-trusted`. Its ordinary hook
passed `make t0`: `total ok`, exit 0, W6.1/60 s (limit 180), C7.4 CPU s, f1.00,
judged7.4/240 CPU s, Q4/1, all nine check rows ok (Gradle memoized). No native-trace
stop. The final documentation follow-up normalizes a blank context line in the
triage run-record patch: `git diff --check` is clean, and `git apply --check` still
accepts the patch. STATUS is unchanged after the gate-record commit, so no additional
item-11 root command is needed for this notes-only commit; its ordinary hook remains
required. No gate rerun.
