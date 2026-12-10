# M6-S1-f2: lane T before round 2

2026-10-20, builder. The committed prerequisites are F1/F2 repair
`3434e73eb`, F3 repair `c78f2f689`, and reviewer pin port `5473197e5`.
The reviewer's Before round 2 section records the pins ported and both
sets ok alone. Its round-2 deep judgment remains the reviewer's step.

Lane T: nproc4, effective cpuset `0,2,4,6`, quota `400000 100000`,
7 GiB. No other timed activity in this container; commands run sequentially
in the foreground. Companion data: `m6-s1-f2-round2-lane-t-data/`.

Main advanced to `afb69cb3e`. `git merge-tree --write-tree HEAD main`
reported no conflict; the automatic merge is committed as `dbd2be67a`.
The required foreground root command, before the merge commit:

```sh
./gradlew -q -Pachates.t0=true test :frontend:cli:installDist
```

PASS, W169.132/U1.088/S0.186 s (wrapper times, reused-daemon CPU excluded).
No MutationNativeTraceTest stop. Explicit `make t0`: total ok,
W33.1 s, judged71.5/240 CPU s. Merge hook: total ok, W23.2 s,
judged68.2/240 CPU s, f1.00, Q4/1.

Rule 5: read `git diff main -- STATUS.md` after the merge (saved in
`status-after-merge.diff.gz`). It contains this task's current and historical
records and an extra blank line only; no deleted task or waiting-fixture
line was restored. Nothing needs removal. This reading and the continuation
claim are recorded in their own commit before acceptance and the gate.
The item-11 root command runs again after the STATUS edit before that commit.

Acceptance is the complete gate self-test and the conformance module tests
already recorded at 209/209 (also included in the root Gradle command).
Then one foreground `make gate`, with its table recorded here, in STATUS.md
and in docs/runs/M6.md. No production code or review set is changed here.

## Acceptance and gate on `580b7221e`

Rule-5 commit: `580b7221e`. Its item-11 root command passed,
W151.985/U0.759/S0.077 s. Explicit T0 passed (W6.2 s, judged7.6/240
CPU s); its hook passed (W6.0 s, judged7.4/240 CPU s), f1.00, Q4/1.
No native-trace stop occurred in either root command or hook.

Full foreground `bash scripts/gate.sh --self-test`: PASS, exit0, all
347 top-level assertions pass; W87.915/U46.975/S14.325 s. Both CPU-0
checks, daemon observation/accounting and table cases pass.

One foreground `make gate`: PASS, exit0, **130 check rows / 107 review
sets ok**, 19 memoized. W552.4/600 s, limit1800 s, C1641.3, f1.00,
judged1641.3/2400 CPU s, Q4/1. Wrapper W552.965/U1358.126/S207.208 s.
No set over its cap, cancellation, wall-limit end or rerun. Host load
was 0.88 at its start and 3.57 at its end; intermediate readings reached
12.32. Commands ran sequentially; no other timed work in this container.

Both repaired reviewer sets pass. `review/M6-flake2-f1`: all four pins,
8/8 premise runs, control and three plants pass; W13.9 s, judged13.6
CPU s. `review/M6-S1-f2`: all five checks pass, including supervisor held
10.015 s (daemon final200000 us) and forced launcher order (final70000 us);
W23.1 s, judged13.5 CPU s. The reviewer's deep F2 judgment follows in
round 2 inside `ops/finish`.

Conformance: 125 operations, zero failures/timeouts/crashes. Differential:
14,212/14,212 pass in 1,350 units, 2,809,751 rows, zero mismatches,
errors, timeouts or crashes. Evidence: 12,375/12,375 pass, 1,932 files equal.
Public licenses: 104 programs, zero failures. Earlier conformance module
acceptance remains 209/209, zero failures/errors/skips.

The task moves to Done this milestone; the full table is beneath its line
and in docs/runs/M6.md. The round-2 request retains `status: requested`,
range `main...M6-S1-f2`, and names the validated commit. The operator
runs round 2 and the merge next. No push or merge into main.

Raw logs and the pre-merge STATUS diff are in the companion data directory;
large logs/diff are gzip-compressed without changing their contents.
The final STATUS edit is followed by the required foreground root Gradle
command, explicit T0 and the normal hook before the records commit.
Final root command PASS, W0.574/U0.633/S0.043 s; no native-trace stop.
Final explicit T0 PASS, W6.1 s, C/f7.5/240 CPU s, f1.00, Q4/1.
Logs: `root-final.log`, `t0-final.log`. The records commit still runs the
normal hook; none is bypassed.

## Gate table

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.5        -        -
install the achates command                  ok                  0.1   1797.2      0.2
achates fixtures lint                        ok                  0.3   1795.7      0.4
achates fixtures build                       ok                  1.2   1795.3      1.8
achates fixtures list                        ok                  0.4   1794.1      0.6
no forbidden keyword in AchatesExec          ok                  0.0   1793.6      0.0
mutation runner self-test                    ok                 23.1   1793.6     49.5
deep verdict judge self-test                 ok                  0.4   1770.4      1.1
make check-promise                           ok                  0.0   1769.9      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.6      0.0
gradle build                                 ok                290.8   1795.7      3.6
golden IR and Lean of the fixtures           ok                  2.3   1363.6      2.1
JDK model closure (35 roots)                 ok                  1.1   1351.1      1.0
make check-roles                             ok                  0.6   1431.6      0.4
review fixtures: C1-codecache-f1             ok                 18.4   1638.0     23.3     1.10     21.1         4/0ms
review fixtures: C1-S2-f2                    ok                  5.7   1361.1      4.2     1.08      3.8         8/1ms
review fixtures: C1-S4                       ok                  8.8   1372.1      7.2     none      7.2        11/2ms
review fixtures: C1-S5-f1                    ok                 19.7   1441.4     19.2     1.09     17.5        26/9ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 11.3   1644.7     10.5     1.10      9.5        17/5ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                 21.0   1665.9     15.5
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 34.5   1503.4     19.2     1.13     16.9        12/4ms
review fixtures: M2-S1                       ok                 12.0   1535.8     17.2
review fixtures: M2-T1a                      ok                 36.5   1504.7     21.3
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                 15.0   1681.0     19.7
review fixtures: M2-T1e                      ok                 13.8   1697.7     18.4
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 17.5   1697.7     20.7     1.06     19.5         6/3ms
review fixtures: M2-T6a                      ok                  9.4   1400.1     11.3     1.12     10.1        12/4ms
review fixtures: M3-D2spike                  ok                 20.1   1470.8     20.7     1.08     19.1         9/1ms
review fixtures: M3-R2                       ok                 12.6   1399.9     11.1     1.12      9.9        16/4ms
review fixtures: M3-S1                       ok                  7.2   1364.9      9.6     none      9.6         7/1ms
review fixtures: M3-T11                      ok                 11.6   1435.9     10.1     none     10.1        12/4ms
review fixtures: M3-T12                      ok                 47.0   1503.0     12.5     1.08     11.5        19/5ms
review fixtures: M3-T13a                     ok                 43.9   1680.0     27.1     1.10     24.5      106/45ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2   1317.9      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                 14.1   1377.9     19.8
review fixtures: M3-T1c                      ok                  9.8   1382.0     14.0     1.06     13.2        19/6ms
review fixtures: M3-T3a                      ok                  8.2   1316.6     12.0
review fixtures: M3-T3b                      ok                 31.5   1502.4     20.2     1.13     17.7        11/3ms
review fixtures: M3-T3c                      ok                 23.0   1584.8     26.7
review fixtures: M3-T4a                      ok                 21.1   1574.9     23.4     1.05     22.2         0/0ms
review fixtures: M3-T6                       ok                 21.8   1596.9     21.4     1.09     19.6       31/14ms
review fixtures: M4-F2                       ok                  5.9   1363.0      5.3
review fixtures: M4-F4                       ok                 10.5   1387.1      9.3
review fixtures: M4                          ok                  4.6   1357.0      4.4
review fixtures: M4-T15a                     ok                  3.6   1318.9      3.4
review fixtures: M4-T15b                     ok                  4.6   1319.4      4.8
review fixtures: M4-T16b                     ok                  3.9   1319.8      3.9
review fixtures: M4-T16c                     ok                 11.3   1376.4      7.6     1.06      7.2        22/6ms
review fixtures: M4-T16d                     ok                 13.8   1414.1     12.8     none     12.8        12/2ms
review fixtures: M4-T1a                      ok                  2.9   1322.9      2.9
review fixtures: M4-T1c                      ok                  4.6   1327.7      4.4
review fixtures: M4-T1d                      ok                 11.3   1329.3     11.5
review fixtures: M4-T1e                      ok                  4.7   1357.6      4.3     1.08      4.0         6/1ms
review fixtures: M4-T2a                      ok                 12.6   1331.6     12.3
review fixtures: M4-T2b                      ok                 18.9   1338.4     18.3
review fixtures: M4-T3a                      ok                 13.9   1402.6     12.6     1.12     11.2        16/4ms
review fixtures: M4-T3b                      ok                  3.3   1357.6      3.1     1.08      2.8         3/1ms
review fixtures: M4-T4a                      ok                 16.9   1520.6     17.6     1.08     16.3        15/3ms
review fixtures: M4-T4b                      ok                 17.7   1553.7     19.5     1.07     18.2         3/1ms
review fixtures: M4-T6                       ok                 10.4   1388.6      9.9
review fixtures: M4-T8e                      ok                 16.1   1344.0     14.9
review fixtures: M5-deeprow-f1               ok                 12.3   1376.6      9.0     1.06      8.5        23/7ms
review fixtures: M5-diffmemo                 ok                 13.6   1390.5     12.3     1.06     11.5        10/1ms
review fixtures: M5-F3a                      ok                 14.3   1421.5     11.8     1.09     10.8        19/4ms
review fixtures: M5-F3b-f1                   ok                  2.9   1354.3      2.9     none      2.9         3/0ms
review fixtures: M5-F3b-f2                   ok                 12.5   1424.0     17.6     1.09     16.1        16/5ms
review fixtures: M5-F3b-f3                   ok                 19.2   1447.3     23.1     1.09     21.1       33/12ms
review fixtures: M5-F3b                      ok                 22.1   1542.8     21.8     1.04     20.8         8/1ms
review fixtures: M5-F4                       ok                 19.6   1522.8     17.5
review fixtures: M5-t0warm                   ok                  3.4   1352.8      1.3     none      1.3         1/0ms
review fixtures: M5-T10a                     ok                 22.5   1635.8      9.5     1.05      9.0         5/1ms
review fixtures: M5-T10b-port                ok                 14.6   1428.0     12.9     1.09     11.8        13/3ms
review fixtures: M5-T1a                      ok                  8.7   1407.1      8.3     1.12      7.4         5/0ms
review fixtures: M5-T1b                      ok                  3.0   1355.1      3.2     none      3.2         3/0ms
review fixtures: M5-T1c                      ok                 10.9   1554.0     12.7     1.07     11.8         0/0ms
review fixtures: M5-T1d-d3                   ok                  7.3   1389.4      7.7     none      7.7         3/0ms
review fixtures: M5-T1d                      ok                 11.2   1411.4     10.7     none     10.7         8/0ms
review fixtures: M5-T1-f1                    ok                 21.2   1561.7     24.3     1.07     22.6         0/0ms
review fixtures: M5-T1-f2                    ok                 10.7   1349.2      8.7
review fixtures: M5-T2a                      ok                 19.7   1349.2     18.6
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok                 20.5   1574.7     25.6     1.05     24.3         0/0ms
review fixtures: M5-T2d                      ok                  5.0   1349.2      4.2
review fixtures: M5-T2-f1                    ok                 18.8   1450.6     17.7     1.09     16.2       32/10ms
review fixtures: M5-T7b                      ok                  0.0   1349.4      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  1.9   1352.0      2.0     none      2.0         1/0ms
review fixtures: M6-F1                       ok                 12.2   1453.9     12.3     none     12.3        14/4ms
review fixtures: M6-F2                       ok                 19.9   1455.9     17.4     1.09     15.9        27/8ms
review fixtures: M6-F4                       ok                 17.3   1540.3     18.0     1.04     17.2         7/1ms
review fixtures: M6-flake2-f1                ok                 13.9   1467.9     14.7     1.08     13.6         7/1ms
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G5                       ok                  6.2   1364.1      5.5     none      5.5         6/0ms
review fixtures: M6-P1-f1-mw                 ok                  0.4   1349.6      0.5     none      0.5         0/0ms
review fixtures: M6-P1-f1-p7                 ok                 21.3   1468.8     17.2     1.08     15.9        12/2ms
review fixtures: M6-P1-f1                    ok                 21.0   1523.6     20.7     1.08     19.1        16/3ms
review fixtures: M6-r12-f1                   ok                  0.2   1349.9      0.2     none      0.2         0/0ms
review fixtures: M6-S1-f2                    ok                 23.1   1633.2     14.3     1.05     13.5         5/1ms
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-T1a                      ok                 18.1   1349.9     21.2
review fixtures: M6-T3a                      ok                  8.7   1398.2      8.1     1.12      7.2        12/3ms
review fixtures: M6-T4a                      ok                 16.5   1430.7     15.0     1.09     13.7        18/6ms
review fixtures: M6-T4b                      ok                 35.1   1609.9     31.5     1.09     28.8       45/21ms
review fixtures: M6-T5                       ok                  2.4   1352.2      2.4     none      2.4         1/0ms
build of generated code                      ok                 28.3   1697.7     38.2
keys: the proof's reading of the reports     ok                 10.4   1413.2     10.5
conformance --profile quick                  ok                  2.5   1683.7      3.9
determinism check (extract, lean twice, cmp) ok                 22.5   1619.5     17.6
near-miss quick (11 programs, all compilers) ok                  0.8   1317.6      0.8
diff --profile quick, fixtures + generated   ok                 31.2   1669.4     78.2
evidence --all                               ok                 28.1   1613.1     66.3
coverage rule (achates coverage)             ok                  0.9   1793.6      0.8
licenses of the public fixtures (achates licenses check) ok                  3.2   1793.6      2.2
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok                 45.1   1300.5     25.7     none     25.7         0/0ms
review fixtures: M5-T10b                     ok                 52.7   1301.2     23.0     none     23.0         0/0ms
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -    206.5
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    102.2  took   0.9  cpu   0.8  factor 1.06
  at    123.1  took   1.1  cpu   0.9  factor 1.10
  at    144.2  took   1.2  cpu   0.9  factor 1.10
  at    165.5  took   0.8  cpu   0.9  factor 1.10
  at    186.3  took   0.6  cpu   0.8  factor 1.05
  at    207.0  took   1.6  cpu   0.9  factor 1.09
  at    228.6  took   0.8  cpu   0.8  factor 1.05
  at    249.4  took   0.8  cpu   0.9  factor 1.07
  at    270.3  took   0.8  cpu   0.8  factor 1.04
  at    291.2  took   1.1  cpu   0.9  factor 1.08
  at    312.3  took   4.6  cpu   0.9  factor 1.13
  at    336.9  took   1.4  cpu   0.9  factor 1.08
  at    358.4  took   1.2  cpu   0.9  factor 1.09
  at    379.6  took   1.4  cpu   0.9  factor 1.09
  at    401.1  took   1.4  cpu   0.9  factor 1.12
  at    422.5  took   1.0  cpu   0.9  factor 1.06
  at    443.6  took   1.0  cpu   0.9  factor 1.08
  at    464.6  took   0.9  cpu   0.8  factor 1.04
  at    485.5  took   0.6  cpu   0.8  factor 1.03
total ok wall=552.4 budget=600 limit=1800.0 C=1641.3 f=1.00 judged=1641.3 Q=4/1 S=2400.0
```
