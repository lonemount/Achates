# M6-T4c: lane-T gate after the activation

2026-10-23, builder-trusted. This is the person's gate-only continuation
before round 4. Starting HEAD `89dbacf300f8e3051d0c9621f3a60add38ee7a7d`
was clean. The first checks confirmed nproc 4 and effective cpuset
`0,2,4,6`; cpu.max is `400000 100000`, memory.max 7516192768 (7 GiB).
No other validation ran beside the sequential foreground commands.

## Committed handoff and main

The required triage activation line is committed at `89dbacf30`.
Its committed `docs/runs/M6-T4c-act/evidence.txt` records 2,030 stored
results equal and 12,815 methods judged and passing, zero pending/fail,
87 recorded stops. The activation adds 56 expected files after the
reviewer's F3 step, writes group S's Done line and removes its three
waiting lines. The activation and dry-run records are in docs/runs/M6.md.

The clean `git merge-tree --write-tree --name-only HEAD main` preview
exits 0, tree `e6089fb212b922743e87de9ee7fdcc703d12e028`, no conflict file.
Contrary to the brief's premise, local main is still
`f25a127562625e3c622c5710f6f3dfcbd6ea46e9`, merged at `d51b79f14`.
`git merge main` reports `Already up to date.` Main is unchanged at gate end.

Rule 5 reads 621 additions / 3 removals against main in STATUS:
this branch's task, reviewer and gate history, answered route, and the
activation's three waiting-line removals. No intervening main change,
no line removed by main restored by the union driver; nothing to remove.
The audit is committed separately, STATUS only, at
`f3bdee815f04e7369c7e8d06706fbd59030dfc1b`. Item 11 ran once in the foreground after the
STATUS edit: exit 0, W2.471 s, silent. Its ordinary commit hook T0 passes,
W8.1/180 s, C9.9/f1.00 = judged9.9/240 CPU s, Q4/1; no native-trace stop.

## One foreground gate: green

Tested commit: `f3bdee815f04e7369c7e8d06706fbd59030dfc1b`. Tracked files clean at start.
Exactly one foreground `make gate`, 03:11:41–03:18:40 UTC, exit 0:

- **158 check rows / 135 review sets all ok**, 93 fresh, 65 memoized.
- W419.0/1800 s, budget600; C1257.7/f1.00 = judged1257.7/2400 CPU s,
  Q4/1. Both wall budget and CPU share met; no set over its cap, failed
  or cancelled row, wall-limit end, gate or individual-set rerun.
- review/M6-T4c: **8 ok / 0 failed**, all 23 method/compiler pairs pass,
  18 differential results and six controls equal. W21.9 s,
  C20.5/f1.02 = judged20.1 s. No `--plant` or `--update`.
- review/M3-T4a W42.6, C25.7/f1.10 = judged23.4 s;
  review/M4-T2a W24.3, C22.3; both green. review/M6-T6: 41 ok, 0 failed.
- All 2,038 IR and manifest goldens and 10,485 Lean modules equal.
  Evidence: 2,030 stored results equal, 12,815 judged and passing,
  zero pending/fail, 87 recorded stops. Differential: 14,535 methods
  pass, 2,862,349 rows, zero mismatches/timeouts/crashes.
- Gradle build, generated-code build, quick conformance, determinism,
  near-misses, model closure, coverage, licenses and role checks green.
- Prescribed host-load samples: 0.24 start, 5.58 end. The gate ended
  before 600 s, so no intermediate sample was due (`load.txt`).

The full table is under “M6-T4c · gate green on lane T after the
activation; round 4 next” in Done this milestone, and in gate-table.txt.
Round 4 is requested with exact first line `status: requested`, full range
`main...M6-T4c`, limited tested diff `1cea4bcb9..f3bdee815` and subsequent
records. This comprises the dry run, reviewer reader steps, F3 naming
repair and its reviewer step, activation, and audit/gate. No new main
merge. Round 3's approved product is unchanged (`git diff` of that range
on frontend, lean, generator and bridges is empty). All earlier requests,
rounds 1 to 3, gates and steps remain in the review file and STATUS.
No implementation, fixture, golden, rule, budget, cap, limit or count
was edited by this session. The task is Done for the builder; round 4 next.

Current scope implements docs/naming.md “Closed class trees” / “Inline
spelling”, ir-spec 2.6.1 and 4.1, ownership 3.1, fixture-format 3.1 and 10,
and plan/M6-tasks.md's activation, dry-run and rule-5 procedures.

The final item-11 root command follows the final STATUS edit, then the
ordinary hook T0 decides the record commit. Never bypassed; never pushed.

## Records

`m6-t4c-gate5/` contains exact heads/lane/times/exits in JSON, the complete
original logs compressed without alteration, complete gate table, pre-audit
STATUS diff, summary and load samples.
`run-entry.patch` is the T1 output/timing entry for triage to apply to
`docs/runs/M6.md`, outside builder-trusted's path allowlist (as in earlier
gate continuations). No new API or specification assumption was needed.

## Complete gate table

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.6        -        -
install the achates command                  ok                  0.1   1797.2      0.2
achates fixtures lint                        ok                  0.3   1795.6      0.5
achates fixtures build                       ok                  1.1   1795.2      2.1
achates fixtures list                        ok                  0.6   1794.1      0.7
no forbidden keyword in AchatesExec          ok                  0.0   1793.5      0.0
mutation runner self-test                    ok                 18.8   1793.5     46.4
deep verdict judge self-test                 ok                  0.4   1774.6      1.0
make check-promise                           ok                  0.0   1774.2      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.7      0.0
gradle build                                 ok                  6.4   1795.6      3.7
golden IR and Lean of the fixtures           ok                  2.3   1404.7      2.4
JDK/Kotlin model closure (49 roots)          ok                  1.2   1400.0      1.2
make check-roles                             ok                  2.0   1439.2      1.3
review fixtures: C1-codecache-f1             ok (memoized)       0.0        -        -
review fixtures: C1-N1                       ok (memoized)       0.0        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok (memoized)       0.0        -        -
review fixtures: C1-S5-f1                    ok                 20.3   1503.7     18.9     1.06     17.7       30/26ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 23.4   1598.4     13.5     1.10     12.1       76/66ms
review fixtures: M1-S2                       ok                  5.6   1489.0      7.6     none      7.6       12/11ms
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.2   1644.1      0.1
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok                 14.8   1454.4     18.2
review fixtures: M2-T1a                      ok                  0.1   1667.1      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.2   1662.9      0.1
review fixtures: M2-T1e                      ok                  0.1   1666.8      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 22.8   1667.1     21.0     1.08     19.4        14/9ms
review fixtures: M2-T6a                      ok                 13.6   1439.7     14.9     1.09     13.6       13/11ms
review fixtures: M3-D2spike                  ok                 23.9   1516.8     22.9     1.06     21.6       22/16ms
review fixtures: M3-R2                       ok                 11.7   1424.7     10.9     none     10.9       13/10ms
review fixtures: M3-S1                       ok                  9.8   1414.7     10.6     1.09      9.7       15/12ms
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok                 36.8   1662.4     12.4     1.11     11.1       22/12ms
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2   1396.9      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                  0.1   1439.4      0.1
review fixtures: M3-T1c                      ok                 10.3   1412.8     13.8     1.09     12.6       15/12ms
review fixtures: M3-T3a                      ok                  0.1   1439.4      0.1
review fixtures: M3-T3b                      ok                 49.8   1599.5     34.6     1.10     31.2     174/135ms
review fixtures: M3-T3c                      ok                 26.4   1544.3     24.8
review fixtures: M3-T4a                      ok                 42.6   1641.3     25.7     1.10     23.4      123/85ms
review fixtures: M3-T6                       ok                 25.0   1517.8     22.9     1.06     21.6       24/18ms
review fixtures: M4-F2                       ok                  0.2   1397.0      0.3
review fixtures: M4-F4                       ok                 10.2   1425.8     10.0
review fixtures: M4                          ok                  0.3   1437.1      0.1
review fixtures: M4-T15a                     ok                  0.1   1397.2      0.1
review fixtures: M4-T15b                     ok                  0.1   1404.1      0.1
review fixtures: M4-T16b                     ok                  0.1   1397.2      0.1
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  0.1   1401.1      0.1
review fixtures: M4-T1c                      ok                  0.1   1402.2      0.1
review fixtures: M4-T1d                      ok                  0.1   1397.2      0.1
review fixtures: M4-T1e                      ok                  4.4   1402.4      4.4     none      4.4         2/1ms
review fixtures: M4-T2a                      ok                 24.3   1439.2     22.3
review fixtures: M4-T2b                      ok                  0.1   1397.4      0.1
review fixtures: M4-T3a                      ok                 16.9   1447.6     13.3     1.09     12.2       26/20ms
review fixtures: M4-T3b                      ok                  3.3   1401.9      3.2     none      3.2         1/0ms
review fixtures: M4-T4a                      ok                 16.6   1471.2     17.4     none     17.4       15/10ms
review fixtures: M4-T4b                      ok                 23.8   1532.3     22.7     1.06     21.4       18/11ms
review fixtures: M4-T6                       ok                  0.1   1426.0      0.1
review fixtures: M4-T8e                      ok                  0.1   1397.5      0.1
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok                 14.7   1454.4     13.0     1.04     12.5       27/20ms
review fixtures: M5-F3b-f1                   ok                  3.7   1403.8      3.5     none      3.5         0/0ms
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                 25.0   1549.6     23.1
review fixtures: M5-t0warm                   ok                  3.1   1400.9      1.3     none      1.3         2/1ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok                  8.7   1430.3      8.2     none      8.2        10/9ms
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok                 14.3   1468.9     13.1     none     13.1        12/8ms
review fixtures: M5-T1d-d3                   ok                 11.3   1415.5      9.1     1.09      8.3       18/14ms
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  0.1   1430.5      0.1
review fixtures: M5-T2a                      ok                 21.0   1492.5     19.0
review fixtures: M5-T2b                      ok                  8.3   1409.5      5.8     1.09      5.3         7/6ms
review fixtures: M5-T2c                      ok                 35.2   1574.9     26.7     1.11     24.1      102/73ms
review fixtures: M5-T2d                      ok                  0.1   1397.5      0.1
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok                  0.0   1397.7      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  1.6   1398.6      2.0     none      2.0         1/0ms
review fixtures: M6-F1                       ok                 11.8   1436.7     12.4     1.09     11.4       13/11ms
review fixtures: M6-F2                       ok                 19.1   1508.2     17.4     1.06     16.3       21/16ms
review fixtures: M6-F4                       ok                 20.0   1523.9     19.5     1.06     18.3        16/9ms
review fixtures: M6-F5                       ok                 22.7   1539.6     21.4     1.02     21.0       22/14ms
review fixtures: M6-F6                       ok (memoized)       0.0        -        -
review fixtures: M6-F7                       ok (memoized)       0.0        -        -
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok (memoized)       0.0        -        -
review fixtures: M6-flake7                   ok (memoized)       0.0        -        -
review fixtures: M6-flake8                   ok                 19.6   1483.3     18.6     1.03     18.0       24/20ms
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok (memoized)       0.0        -        -
review fixtures: M6-G4-r                     ok (memoized)       0.0        -        -
review fixtures: M6-G4                       ok (memoized)       0.0        -        -
review fixtures: M6-G5                       ok (memoized)       0.0        -        -
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-p7                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1                    ok (memoized)       0.0        -        -
review fixtures: M6-r12-f1                   ok                  0.2   1397.7      0.2     none      0.2         0/0ms
review fixtures: M6-S1-f2                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f4                    ok                 37.7   1625.4     15.0     1.10     13.7     146/106ms
review fixtures: M6-T1a                      ok                  0.2   1524.3      0.1
review fixtures: M6-T1b                      ok (memoized)       0.0        -        -
review fixtures: M6-T1c                      ok                 20.1   1492.7     18.6     1.03     17.9       30/25ms
review fixtures: M6-T1d                      ok (memoized)       0.0        -        -
review fixtures: M6-T1e                      ok (memoized)       0.0        -        -
review fixtures: M6-T2a                      ok                 44.0   1643.7     26.5     1.10     24.1      122/86ms
review fixtures: M6-T2b                      ok                 14.6   1454.4     11.7     1.04     11.2       27/20ms
review fixtures: M6-T2c                      ok                 17.8   1472.4     16.5     none     16.5       17/14ms
review fixtures: M6-T2d                      ok (memoized)       0.0        -        -
review fixtures: M6-T2g                      ok                 11.7   1421.5     10.4     1.09      9.5       14/10ms
review fixtures: M6-T2h                      ok (memoized)       0.0        -        -
review fixtures: M6-T3a                      ok                 14.2   1483.3     14.1     1.03     13.6       20/17ms
review fixtures: M6-T3b                      ok (memoized)       0.0        -        -
review fixtures: M6-T4a                      ok                 15.6   1463.4     15.0     1.04     14.4       18/13ms
review fixtures: M6-T4b-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T4b                      ok (memoized)       0.0        -        -
review fixtures: M6-T4c                      ok                 21.9   1554.3     20.5     1.02     20.1       19/11ms
review fixtures: M6-T5                       ok (memoized)       0.0        -        -
review fixtures: M6-T6                       ok                 43.1   1587.6     27.8     1.10     25.1     138/108ms
build of generated code                      ok                 37.4   1667.1     49.6
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  3.5   1666.6      3.9
determinism check (extract, lean twice, cmp) ok                 25.6   1667.0     23.0
near-miss quick (11 programs, all compilers) ok                  0.7   1398.4      0.8
diff --profile quick, fixtures + generated   ok                 40.8   1629.5     84.0
evidence --all                               ok                 34.0   1588.4     69.8
coverage rule (achates coverage)             ok                  1.1   1793.5      0.9
licenses of the public fixtures (achates licenses check) ok                  2.7   1793.5      2.2
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -      4.9
the gate's own shell                         accounting            -        -    196.1
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    132.8  took   1.1  cpu   0.9  factor 1.08
  at    154.0  took   1.5  cpu   0.9  factor 1.11
  at    175.5  took   1.7  cpu   0.9  factor 1.12
  at    197.3  took   1.6  cpu   0.9  factor 1.10
  at    219.0  took   1.8  cpu   0.9  factor 1.10
  at    240.8  took   1.9  cpu   0.9  factor 1.11
  at    262.8  took   1.0  cpu   0.8  factor 1.02
  at    283.8  took   1.0  cpu   0.8  factor 1.06
  at    304.9  took   1.1  cpu   0.9  factor 1.06
  at    326.0  took   1.0  cpu   0.8  factor 1.03
  at    347.1  took   0.9  cpu   0.8  factor 1.04
  at    368.1  took   1.0  cpu   0.9  factor 1.09
  at    389.1  took   2.2  cpu   0.9  factor 1.09
total ok wall=419.0 budget=600 limit=1800.0 C=1257.7 f=1.00 judged=1257.7 Q=4/1 S=2400.0
```

## Final commit checks

After the final STATUS edit, item 11 ran once in the foreground: exit 0,
W0.526 s, silent, no MutationNativeTraceTest stop. Final standalone
`make t0` passes, exit 0: tier W6.8/180 s, C8.4/f1.00 =
judged8.4/240 CPU s, Q4/1; all rows ok, no affected result. Complete
outputs and exact times are retained in item11-final and final-t0 logs/JSON.
The ordinary final commit hook still decides the commit.
