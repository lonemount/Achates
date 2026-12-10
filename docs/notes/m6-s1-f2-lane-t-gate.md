# M6-S1-f2: repaired lane-T acceptance

2026-10-20, builder. Repair `7b1d7d37f` was committed before this session.
Lane preflight: nproc4, effective cpuset `0,2,4,6`, quota `400000 100000`,
7 GiB. Commands ran sequentially in the foreground, no other timed work
beside them. Raw resource/process samples: companion data `preflight.log`,
`gate-start.log`, `gate-end.log`.

`git merge-tree --write-tree HEAD main` reported a clean merge. Main
`fbc3c8e60` merged in `b916e485c`. Rule 5: `git diff main -- STATUS.md`
held only this task's five existing lines, no deleted line restored by the
union driver; its reading was separately committed in `0fd1feb75`.
The first root Gradle warm-up passed in W158.847/U0.982/S0.144 s;
the second, after the STATUS reading edit, passed in
W157.523/U0.758/S0.079 s. No native-trace stop occurred.

The conformance module's earlier 209/209 acceptance and 33 isolated JUnit
executions remain the records; all 78 isolated shell executions stand.
The required root Gradle commands in this continuation also run module tests.

On **`0fd1feb75`**, once each, in the foreground:

```sh
bash scripts/gate.sh --self-test
make gate
```

Full self-test: **exit 0, all 347 top-level assertions pass**, including
`prelude work and detached CPU are counted before E` and both CPU-0
mask checks. W81.244/U44.145/S6.818 s.

Gate: **exit 0, total ok**, all **127 check rows / 104 review sets ok**,
18 memoized. W520.1/600 s, limit1800 s; C1668.3, f1.00,
judged1668.3/2400 CPU s, Q4/1. Bash time W520.617/U1350.084/S193.183 s.
No set over its cap, cancellation, wall-limit end or rerun. Conformance:
125 operations, zero failures. Differential: 14,212/14,212 pass,
2,809,751 rows, zero mismatches/errors/timeouts/crashes. Evidence:
12,362/12,362 pass; all 1,922 result files equal. Public licenses:
104 programs, zero failures. Coverage's gate step passes with the waiting
constructs accounted for. No production or fixture changes in this session.

The task moves to Done this milestone, with its full table beneath its
line; `docs/runs/M6.md` also holds the table. The review request remains
`status: requested`, range `main...M6-S1-f2`, with the gate commit and result.
The operator's reviewer step is next; no push or merge into main.

## Gate table

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.5        -        -
install the achates command                  ok                  0.5   1796.6      0.3
achates fixtures lint                        ok                  0.6   1792.8      0.5
achates fixtures build                       ok                  1.4   1792.1      1.9
achates fixtures list                        ok                  0.4   1790.7      0.6
no forbidden keyword in AchatesExec          ok                  0.0   1790.2      0.0
mutation runner self-test                    ok                 30.5   1790.2     51.4
deep verdict judge self-test                 ok                  0.6   1759.6      1.2
make check-promise                           ok                  0.0   1758.9      0.0
lake build AchatesExec AchatesProof conformance ok                  6.7   1797.6     21.2
gradle build                                 ok                183.0   1792.8      3.6
golden IR and Lean of the fixtures           ok                  1.6   1407.9      2.1
JDK model closure (35 roots)                 ok                  1.0   1401.0      1.0
make check-roles                             ok                  0.2   1437.4      0.1
review fixtures: C1-codecache-f1             ok                 22.1   1564.8     24.3     1.07     22.6         2/0ms
review fixtures: C1-S2-f2                    ok                  5.3   1408.5      4.2     none      4.2         0/0ms
review fixtures: C1-S4                       ok                  8.3   1413.7      7.4     none      7.4         4/4ms
review fixtures: C1-S5-f1                    ok                 19.6   1537.5     19.3     1.07     18.0       13/14ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 10.6   1625.1     10.5     none     10.5         4/4ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                 17.5   1674.6     15.5
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 18.8   1595.3     18.4     1.12     16.4        10/7ms
review fixtures: M2-S1                       ok                 15.7   1466.6     17.3
review fixtures: M2-T1a                      ok                 19.2   1609.6     20.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                 15.4   1675.6     19.6
review fixtures: M2-T1e                      ok                 14.0   1692.5     18.6
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 17.8   1692.5     21.0     1.05     19.8       13/10ms
review fixtures: M2-T6a                      ok                  9.3   1444.4     11.2     1.05     10.6         5/1ms
review fixtures: M3-D2spike                  ok                 18.7   1614.3     20.1     1.04     19.2       17/13ms
review fixtures: M3-R2                       ok                 14.4   1440.5     10.9     1.05     10.4       23/19ms
review fixtures: M3-S1                       ok                  7.6   1414.5      9.9     1.08      9.1         4/4ms
review fixtures: M3-T11                      ok                 12.5   1470.1     10.0     1.06      9.4       20/18ms
review fixtures: M3-T12                      ok                 30.9   1592.1     12.0     1.07     11.2         6/4ms
review fixtures: M3-T13a                     ok                 35.0   1626.1     26.6     1.04     25.5       27/23ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2   1349.4      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                 11.4   1347.2     19.7
review fixtures: M3-T1c                      ok                  9.6   1434.9     13.9     none     13.9       20/18ms
review fixtures: M3-T3a                      ok                 11.6   1347.9     12.5
review fixtures: M3-T3b                      ok                 15.1   1517.7     19.7     none     19.7       22/22ms
review fixtures: M3-T3c                      ok                 29.9   1401.8     27.8
review fixtures: M3-T4a                      ok                 22.4   1573.6     23.8     1.07     22.1         1/0ms
review fixtures: M3-T6                       ok                 31.5   1656.8     21.7     1.07     20.3      108/89ms
review fixtures: M4-F2                       ok                  5.2   1349.6      5.0
review fixtures: M4-F4                       ok                 10.4   1351.9      9.4
review fixtures: M4                          ok                  4.5   1351.9      4.5
review fixtures: M4-T15a                     ok                  3.6   1353.2      3.4
review fixtures: M4-T15b                     ok                  5.2   1355.1      4.8
review fixtures: M4-T16b                     ok                  4.2   1357.6      3.9
review fixtures: M4-T16c                     ok                  9.1   1417.8      7.7     1.08      7.1         6/6ms
review fixtures: M4-T16d                     ok                 13.6   1446.4     12.5     1.05     11.9        12/6ms
review fixtures: M4-T1a                      ok                  3.0   1358.2      2.9
review fixtures: M4-T1c                      ok                  4.6   1362.4      4.2
review fixtures: M4-T1d                      ok                 11.6   1363.8     11.6
review fixtures: M4-T1e                      ok                  4.7   1406.8      4.4     none      4.4         0/0ms
review fixtures: M4-T2a                      ok                 13.4   1371.8     12.5
review fixtures: M4-T2b                      ok                 19.7   1371.9     18.6
review fixtures: M4-T3a                      ok                 14.0   1549.1     12.6     1.07     11.8         3/1ms
review fixtures: M4-T3b                      ok                  4.3   1412.4      3.1     none      3.1         4/4ms
review fixtures: M4-T4a                      ok                 25.6   1502.4     18.3     1.07     17.0       58/48ms
review fixtures: M4-T4b                      ok                 22.4   1522.4     19.9     1.07     18.6       25/26ms
review fixtures: M4-T6                       ok                 10.2   1372.7     10.2
review fixtures: M4-T8e                      ok                 17.2   1381.1     15.3
review fixtures: M5-deeprow-f1               ok                  9.3   1421.9      9.1     1.08      8.4         2/2ms
review fixtures: M5-diffmemo                 ok                 13.1   1450.6     12.0     none     12.0         7/3ms
review fixtures: M5-F3a                      ok                 13.0   1510.9     11.8     1.07     11.0       10/11ms
review fixtures: M5-F3b-f1                   ok                  2.9   1404.1      2.9     none      2.9         2/1ms
review fixtures: M5-F3b-f2                   ok                 15.6   1476.5     17.7     none     17.7       43/32ms
review fixtures: M5-F3b-f3                   ok                 19.5   1530.6     22.3     1.07     20.9       24/25ms
review fixtures: M5-F3b                      ok                 23.3   1560.9     22.2     1.07     20.8         3/1ms
review fixtures: M5-F4                       ok                 19.3   1402.0     17.8
review fixtures: M5-t0warm                   ok                  3.7   1425.9      1.3     none      1.3         1/0ms
review fixtures: M5-T10a                     ok                 27.1   1576.4      9.6     1.07      8.9         1/0ms
review fixtures: M5-T10b-port                ok                 16.6   1457.3     12.8     1.06     12.0       17/12ms
review fixtures: M5-T1a                      ok                  9.1   1423.0      8.4     1.08      7.7         2/2ms
review fixtures: M5-T1b                      ok                  3.3   1405.2      3.2     none      3.2         0/0ms
review fixtures: M5-T1c                      ok                 23.9   1490.4     13.6     1.13     12.0       72/55ms
review fixtures: M5-T1d-d3                   ok                  7.3   1425.2      7.7     none      7.7         1/0ms
review fixtures: M5-T1d                      ok                 13.5   1458.0     10.4     1.06      9.8       15/10ms
review fixtures: M5-T1-f1                    ok                 25.8   1590.8     24.7     1.12     22.0         5/3ms
review fixtures: M5-T1-f2                    ok                  9.7   1382.6      8.6
review fixtures: M5-T2a                      ok                 20.4   1392.4     18.9
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok                 26.5   1618.8     25.9     1.04     24.8       25/21ms
review fixtures: M5-T2d                      ok                  5.5   1398.2      4.2
review fixtures: M5-T2-f1                    ok                 19.1   1534.9     17.8     1.07     16.7       15/14ms
review fixtures: M5-T7b                      ok                  0.0   1398.4      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  2.0   1406.2      2.0     none      2.0         0/0ms
review fixtures: M6-F1                       ok                 13.8   1437.0     12.8     1.05     12.1       23/19ms
review fixtures: M6-F4                       ok                 20.0   1542.6     18.5     1.07     17.3       11/11ms
review fixtures: M6-flake2-f1                ok                 14.1   1460.6     13.9     1.06     13.1       13/10ms
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G5                       ok                  6.0   1420.7      5.5     1.08      5.0         2/2ms
review fixtures: M6-P1-f1-mw                 ok                  0.6   1399.3      0.6     none      0.6         0/0ms
review fixtures: M6-P1-f1-p7                 ok                 25.1   1515.6     17.1     1.07     15.9       40/39ms
review fixtures: M6-P1-f1                    ok                 20.1   1551.0     20.3     1.07     19.0         6/3ms
review fixtures: M6-r12-f1                   ok                  0.2   1399.7      0.2     none      0.2         0/0ms
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-T1a                      ok                 19.0   1400.3     21.6
review fixtures: M6-T3a                      ok                  8.3   1466.4      7.8     none      7.8         9/7ms
review fixtures: M6-T4a                      ok                 27.3   1497.6     15.8     1.13     13.9       77/59ms
review fixtures: M6-T4b                      ok                 41.1   1660.1     32.0     1.07     29.8      115/95ms
review fixtures: M6-T5                       ok                  2.5   1403.1      2.4     none      2.4         2/1ms
build of generated code                      ok                 30.0   1692.6     40.3
keys: the proof's reading of the reports     ok                 11.9   1432.6     10.6
conformance --profile quick                  ok                  2.4   1678.3      3.8
determinism check (extract, lean twice, cmp) ok                 16.5   1590.2     16.6
near-miss quick (11 programs, all compilers) ok                  0.8   1348.9      0.8
diff --profile quick, fixtures + generated   ok                 36.1   1662.3     79.9
evidence --all                               ok                 33.1   1499.9     66.7
coverage rule (achates coverage)             ok                  1.4   1790.2      0.8
licenses of the public fixtures (achates licenses check) ok                  3.9   1790.2      2.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok                 44.2   1332.5     23.1     none     23.1         0/0ms
review fixtures: M5-T10b                     ok                 52.7   1333.3     22.2     none     22.2         0/0ms
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -    237.4
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    107.4  took   0.8  cpu   0.8  factor 1.05
  at    128.2  took   1.2  cpu   0.9  factor 1.11
  at    149.5  took   1.7  cpu   0.9  factor 1.10
  at    171.3  took   1.1  cpu   0.9  factor 1.07
  at    192.4  took   1.1  cpu   0.8  factor 1.04
  at    213.5  took   2.8  cpu   0.9  factor 1.12
  at    236.4  took   0.8  cpu   0.9  factor 1.07
  at    257.3  took   1.0  cpu   0.9  factor 1.07
  at    278.3  took   1.0  cpu   0.9  factor 1.07
  at    299.4  took   1.0  cpu   0.9  factor 1.07
  at    320.4  took   1.8  cpu   0.9  factor 1.13
  at    342.3  took   1.1  cpu   0.9  factor 1.06
  at    363.4  took   0.9  cpu   0.8  factor 1.05
  at    384.3  took   1.1  cpu   0.9  factor 1.08
  at    405.4  took   1.2  cpu   0.9  factor 1.11
  at    426.7  took   1.0  cpu   0.9  factor 1.07
  at    447.8  took   1.0  cpu   0.9  factor 1.11
total ok wall=520.1 budget=600 limit=1800.0 C=1668.3 f=1.00 judged=1668.3 Q=4/1 S=2400.0
```

## Earlier claim and stop history

The preceding Tasks in progress entry is retained here verbatim. Its pending
steps refer to those earlier points; the acceptance above completes them.

- M6-S1-f2 · the lane-T self-test stop repaired; the gate on lane T next · builder, 2026-10-20, lane L1 (cores 8,10). Ξ1: the detached burner publishes only after its own CPU ticks reach 0.1 s, using getconf CLK_TCK; the assertion and every limit remain unchanged. The affected self-test alone passed three times on L1 and once under taskset on CPU 8, C=0.2 in all four runs. No gate on L1; task remains in progress for lane T. Earlier acceptance and census: docs/notes/m6-s1-f2.md and companion data; reviewer request remains pending in docs/reviews/M6-S1-f2.md.
  - Repaired lane-T continuation, builder, 2026-10-20: repair committed in `7b1d7d37f`; `nproc` 4, effective cpuset `0,2,4,6`, quota 4, nothing else timed beside the commands. `git merge-tree --write-tree HEAD main` clean; main `fbc3c8e60` merged in `b916e485c`. Rule 5: `git diff main -- STATUS.md` contains only this task's five existing lines, no removed line restored by the union driver. This STATUS reading is a commit of its own. Foreground item-11 root command passed (W158.847 s); explicit T0 and merge-hook T0 passed (W15.3/C/f24.3 and W12.5/C/f22.7, share240 CPU s). Full self-test and one foreground gate next; no repair or tier retry in this session.
  - Lane T continuation, builder, 2026-10-20: `nproc` 4, effective cpuset `0,2,4,6`, quota 4; nothing else timed beside validation. Clean `git merge-tree`; merged `main` at `4375df17f` in `6b6430493`. Rule 5 reading of `git diff main -- STATUS.md`: only this task's line, no stale lines restored by the union driver. Required foreground item-11 root Gradle command passed, then explicit T0 and the merge hook passed (W14.8/C/f19.3 and W12.2/C/f20.7, share 240 CPU s). Full self-test and the once-only gate next; reviewer request remains pending.
  - Lane-T acceptance on `d6c7f93ec`: foreground `bash scripts/gate.sh --self-test` **exit 1**, W81.006/U44.594/S6.941 s; **346 checks pass, one fails**: `self-test FAIL: prelude work and detached CPU are counted before E` (`scripts/gate-budget-test.sh:193–194`, builder-owned supervisor/self-test accounting). Both CPU-0 mask checks pass, as do positive adopted-daemon CPU, detached cleanup and baseline liveness. Post-failure host sample: `6.35 6.08 5.99 5/1571 62314`. Stopped at this red as instructed: no repair, no retry, no `make gate`, hence no gate table or green claim. Full output, timing, ownership and stop: docs/notes/m6-s1-f2-lane-t.md and companion data; reviewer request stays `status: requested`. Final required foreground item-11 command and commit-hook T0 still apply to the record commit.
  - Lane-L1 repair continuation from `2ed3f4646`: the burner previously published at one tick, which can still display C=0.0 on fast cores. It now waits for `(utime + stime) * 10 >= CLK_TCK` before publication (100 ticks/s here, hence at least 10 ticks). Four isolated executions retained every detached-case assertion; adopted-daemon measurements 130000, 140000, 130000 and 120000 microseconds; all totals ok with C=0.2. The fourth run used `taskset -c 8`. No timeout, retry, skip, assertion or production change. Selection driver and raw outputs: docs/notes/m6-s1-f2-data/lane-t-repair/. The full self-test and gate belong to the next lane-T continuation.

## Commit checks

| Commit/check | Root Gradle wall s | Explicit T0 wall / judged CPU s | Hook T0 wall / judged CPU s |
|---|---:|---:|---:|
| Main merge `b916e485c` | 158.847 | 15.3 / 24.3 | 12.5 / 22.7 |
| Rule-5 reading `0fd1feb75` | 157.523 | 6.2 / 7.3 | 6.2 / 7.3 |
| Final acceptance record, before commit | 0.583 | 6.1 / 7.4 | normal hook runs at commit |

Every completed check passed, each T0 against share240 CPU s and limit180 s.
The final root command ran once in the foreground after the final STATUS
edit; no MutationNativeTraceTest stop occurred in any root run. No hook
was bypassed. Logs are in the companion data: `root-{merge,rule5,final}.log`,
`t0-{merge,rule5,final}.log` (merge log compressed), and
`{merge,rule5}-commit.log` (merge compressed). Full gate transcript:
`gate.log.gz`; exact table: `gate-table.txt`; full self-test: `self-test.log`.
