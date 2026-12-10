# M6-T4b — round-3 lane-T acceptance

2026-10-20, builder-trusted, continuing F5 repair `bc336339` after the
round-2 rejection `a6a33d17`. F1 to F4 remain accepted by round 2.
Earlier rounds and all reviewer steps stay in `docs/reviews/M6-T4b.md`.

## Main merge and rule 5

The first command printed nproc 4 and effective cpuset `0,2,4,6`.
Nothing else timed beside this session's commands. `git merge-tree
--write-tree HEAD main` reported no conflict. `git merge main` merged
`6c5698e0` at `7e2fc13e` without a resolution. This brings the four
repairs named in the continuation: M6-flake2-f1, M6-runs-f1,
M6-flake4-f1 and M6-r12-f1.

Read `git diff main -- STATUS.md` after the merge: six added lines in
two hunks, all this branch's own task/reviewer records and its earlier
validation. No line removed by main was restored by the union driver;
no removal is needed. The header, task list, other tasks and waiting
lines are main's. This separate commit records rule 5's reading and
claims the lane-T continuation. It changes only STATUS and these notes.

Before this commit, run decision M4-S3 item 11's command once in the
foreground, then ordinary make t0 and the normal commit hook. The next
commands are the unchanged review/M6-T4b alone and one foreground gate.
No affected deep here: its affected deep is a stack's (M6-W<n>).

Item 11's command passed, exit 0, W164.816 s:

```sh
./gradlew -q -Pachates.t0=true test :frontend:cli:installDist
```

Log: `m6-t4b-round3-lane-t/root-rule5.log.gz`. The client shell's CPU
reading excludes the Gradle daemon, so only wall time is reported.
The image has no `/usr/bin/time`; that initial wrapper attempt failed
before Gradle started. The recorded command used bash's `time` keyword.

Ordinary make t0 passed on its first run: `total ok`, W14.7/60 s,
limit 180 s, C10.1, f1.03, judged9.8/240 CPU s, Q4/1. Every row ok.
Log: `m6-t4b-round3-lane-t/t0-rule5.log.gz`. The unchanged normal hook
still decides the commit.

The rule-5 commit is `675641f0`. Its unchanged normal hook passed:
`total ok`, W6.0/60 s, C/f7.4/240 CPU s, f1.00, Q4/1.
Log: `m6-t4b-round3-lane-t/rule5-commit.log.gz`.

## M6-T4b — round-3 lane-T acceptance, 2026-10-20

Builder-trusted, F5 repair `bc336339`, gate on `675641f0`, main `6c5698e0`.
First CPU check: nproc 4, cpuset `0,2,4,6`; cpu.max `400000 100000`,
memory.max `7516192768` (7 GiB), unchanged ACHATES_CACHE=/cache/achates.
Nothing else timed beside the sequential commands.

Main merged cleanly at `7e2fc13e`; separate rule-5 reading `675641f0`
found only this branch's additions, no restored main deletion. Item 11's
root command passed once before that commit (W164.816 s); ordinary T0
and its normal hook passed (W14.7/6.0 s, judged9.8/7.4 CPU s).

Unchanged review/M6-T4b alone: PASS, exit 0, W16.721 s,
user20.095 + sys5.195 = 25.290 CPU s. Both F5 lines (`f01-dead-arms`,
`f02-dead-same-name`) print STALE, no FAIL. 95 documents, 247
expectations, all 12 + 41 model outcomes correct, 63 valid documents
canonicalized byte for byte. b03/b03c remain independent nullable-
refinement notes assigned by round 2; no fixture or pin changed.

One foreground make gate: **PASS, exit 0, total ok**. All **125 check
rows / 101 review sets ok**, 22 rows/sets memoized; W514.6/600 s,
limit1800 s, raw C1584.7, f1.00, judged1581.5/2400 CPU s, Q4/1.
No set over its cap, cancellation or wall-limit end; no gate rerun.
review/M6-T4b: W28.2 s, C27.3, f1.13, judged24.1 CPU s; both F5
lines STALE again. The earlier unrelated red row review/M6-P1-f1-p7
is green: W24.1 s, C17.4, f1.10, judged15.7 CPU s.

Goldens equal: 1,910 IR documents, 1,910 manifests, 9,870 Lean modules
and 1,910 evidence results. Conformance: 125 operations, 0 failed.
Quick differential: 14,189 methods in 1,338 units, all pass (memoized),
2,805,442 rows, 0 mismatches/errors. Evidence: 12,312/12,312 pass,
0 pending/fail, 9,968 stored differential results read. Near-miss:
33 exact-code refusals, 1,143 accepted controls/support methods,
0 failures. Determinism: 1,910 documents/manifests and 10,763 package
files identical for all 1,247 fixtures. Gradle, runtime/proof/conformance
and generated-code builds, roles, promise, model closure, coverage and
licenses all pass. Module tests and planting already passed on the F5
repair (1,621 regular + 24 gate-tagged; three touching java-patches
apply, compile and change their dump), recorded in m6-t4b-repair-round3.md;
no repeated planting or full catalog here.

Start/end load: 5.84 8.23 9.44 / 7.95 10.12 9.97; interim read-only
observations include 15.30 10.22 9.82. Resource timestamps and the full
probe readings are retained. Full log, table and resources:
`docs/notes/m6-t4b-round3-lane-t/`; record:
`docs/notes/m6-t4b-round3-lane-t.md`.

M6-T4b moves to Done, requesting round 3 in docs/reviews/M6-T4b.md,
range main...M6-T4b, with F5's repair commit and earlier rounds kept.
No affected deep here: **its affected deep is a stack's (M6-W<n>)**.
No producer or activation; missing independent activation fixtures
remain in STATUS and the consumer/F5 notes.

## F5 and review scope

F5 is repaired by `bc336339`, using the unreachable snapshot form
already required by the texts. A concrete root remains concrete; an
impossible sibling path is read at its local's snapshot type and never
descended or reconstructed. Liveness and emission use the same access
decision. The invariant, JVMS reading, implementation and module
regressions are in `m6-t4b-repair-round3.md`. F1 to F4 remain closed by
round 2; this session changes records only, and requests the reviewer's
round-3 decision on F5. Both earlier verdicts and every reviewer step
are preserved.

Implemented sections: PLAN 3 and 6–8; ir-spec 2.6.1, 3.2.4, 3.3, 4.1,
6.1 and 10f; ownership 3.1, section 4 (Paths, Join, Uses), section 8
item 7; naming, Closed class trees (The test, Projection).

`docs/runs/` belongs to triage under agents/paths.toml. The companion
`m6-t4b-round3-runs.patch` supplies the T1 summary and complete table
for docs/runs/M6.md, following the previous continuation's convention.
It does not edit a path outside builder-trusted's allowlist.

## Complete gate table

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.5        -        -
install the achates command                  ok                  0.1   1797.3      0.2
achates fixtures lint                        ok                  0.3   1796.1      0.4
achates fixtures build                       ok                  1.5   1795.7      1.9
achates fixtures list                        ok                  0.4   1794.2      0.6
no forbidden keyword in AchatesExec          ok                  0.0   1793.6      0.0
mutation runner self-test                    ok                 23.8   1793.6     50.6
deep verdict judge self-test                 ok                  0.5   1769.8      1.1
make check-promise                           ok                  0.0   1769.3      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.8      0.0
gradle build                                 ok                178.2   1796.1      3.6
golden IR and Lean of the fixtures           ok                  1.9   1410.0      2.2
JDK model closure (35 roots)                 ok                  1.1   1402.8      1.1
make check-roles                             ok                  1.0   1447.2      0.6
review fixtures: C1-codecache-f1             ok                 30.7   1624.4     25.9     1.17     22.1        13/6ms
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok                  8.0   1412.3      7.6     none      7.6         6/2ms
review fixtures: C1-S5-f1                    ok                 24.7   1520.3     20.0     1.10     18.1       57/39ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 18.9   1665.5     11.2     1.25      8.9       61/41ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                 17.0   1682.7     15.8
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 31.3   1606.2     21.0     1.17     17.9        14/7ms
review fixtures: M2-S1                       ok                 14.4   1461.1     17.7
review fixtures: M2-T1a                      ok                 23.1   1617.7     21.4
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                 15.1   1684.1     19.6
review fixtures: M2-T1e                      ok                 13.6   1700.6     18.5
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 17.8   1700.6     21.4     1.06     20.2         4/2ms
review fixtures: M2-T6a                      ok                 10.1   1428.5     11.7     1.13     10.3         5/4ms
review fixtures: M3-D2spike                  ok                 22.3   1646.4     20.9     1.09     19.1       28/16ms
review fixtures: M3-R2                       ok                 15.3   1454.2     11.5     1.17      9.7        14/5ms
review fixtures: M3-S1                       ok                  8.0   1418.3     10.1     none     10.1        12/6ms
review fixtures: M3-T11                      ok                 14.2   1461.5     10.3     none     10.3       20/10ms
review fixtures: M3-T12                      ok                 50.2   1594.4     12.5     1.06     11.7        13/6ms
review fixtures: M3-T13a                     ok                 44.5   1669.0     27.0     1.09     24.7       91/58ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.1   1353.2      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                 11.9   1353.0     20.0
review fixtures: M3-T1c                      ok                  9.9   1446.6     14.6     1.17     12.3         9/3ms
review fixtures: M3-T3a                      ok                 12.6   1353.0     13.1
review fixtures: M3-T3b                      ok                 19.8   1562.1     19.9     1.08     18.3        14/7ms
review fixtures: M3-T3c                      ok                 29.1   1399.4     27.5
review fixtures: M3-T4a                      ok                 28.3   1556.4     24.1     1.08     22.1       21/12ms
review fixtures: M3-T6                       ok                 21.6   1542.1     21.4     1.10     19.3        13/7ms
review fixtures: M4-F2                       ok                  0.2   1353.4      0.2
review fixtures: M4-F4                       ok                 11.2   1354.1      9.6
review fixtures: M4                          ok                  5.0   1355.1      5.0
review fixtures: M4-T15a                     ok                  3.6   1357.2      3.5
review fixtures: M4-T15b                     ok                  5.3   1359.5      5.1
review fixtures: M4-T16b                     ok                  4.5   1359.8      4.1
review fixtures: M4-T16c                     ok                  9.2   1421.7      7.9     1.13      6.9         8/3ms
review fixtures: M4-T16d                     ok                 16.1   1463.8     13.2     none     13.2       21/11ms
review fixtures: M4-T1a                      ok                  3.1   1363.1      3.0
review fixtures: M4-T1c                      ok                  4.7   1368.0      4.4
review fixtures: M4-T1d                      ok                 12.8   1370.1     12.2
review fixtures: M4-T1e                      ok                  4.7   1404.3      4.4     1.07      4.1         5/3ms
review fixtures: M4-T2a                      ok                 13.7   1373.4     12.7
review fixtures: M4-T2b                      ok                 20.3   1373.6     18.9
review fixtures: M4-T3a                      ok                 15.9   1477.3     13.2     1.09     12.0         3/2ms
review fixtures: M4-T3b                      ok                  3.1   1404.0      2.9     1.07      2.7         5/3ms
review fixtures: M4-T4a                      ok                 19.6   1521.5     18.4     1.10     16.7       33/22ms
review fixtures: M4-T4b                      ok                 19.0   1574.9     19.9     1.06     18.7         0/0ms
review fixtures: M4-T6                       ok                  9.7   1377.9     10.0
review fixtures: M4-T8e                      ok                  0.0   1378.2      0.0
review fixtures: M5-deeprow-f1               ok                 10.5   1423.4      9.3     1.13      8.2        10/7ms
review fixtures: M5-diffmemo                 ok                 14.2   1478.1     12.9     1.09     11.7         1/0ms
review fixtures: M5-F3a                      ok                 14.5   1436.5     12.4     1.13     10.9         5/4ms
review fixtures: M5-F3b-f1                   ok                  3.1   1401.5      2.9     1.07      2.7         0/0ms
review fixtures: M5-F3b-f2                   ok                 13.0   1467.3     18.2     1.09     16.6        15/9ms
review fixtures: M5-F3b-f3                   ok                 18.6   1527.9     22.9     none     22.9       17/10ms
review fixtures: M5-F3b                      ok                 31.1   1593.5     22.7     1.06     21.3         4/1ms
review fixtures: M5-F4                       ok                 19.1   1400.7     17.4
review fixtures: M5-t0warm                   ok                  3.7   1408.0      1.4     none      1.4         2/0ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok                 23.5   1501.8     13.4     1.13     11.8       81/53ms
review fixtures: M5-T1a                      ok                 10.1   1438.8      8.7     none      8.7         3/1ms
review fixtures: M5-T1b                      ok                  3.3   1401.5      3.2     1.07      3.0         0/0ms
review fixtures: M5-T1c                      ok                 21.1   1495.5     13.9     1.13     12.2       58/37ms
review fixtures: M5-T1d-d3                   ok                  8.2   1412.7      8.2     none      8.2         7/3ms
review fixtures: M5-T1d                      ok                 14.3   1447.6     11.5     1.17      9.7        10/4ms
review fixtures: M5-T1-f1                    ok                 27.5   1555.6     24.6     1.08     22.6       21/12ms
review fixtures: M5-T1-f2                    ok                  7.8   1381.4      7.1
review fixtures: M5-T2a                      ok                 20.8   1394.5     18.7
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok                 28.4   1634.8     26.8     1.17     22.7         7/3ms
review fixtures: M5-T2d                      ok                  0.1   1394.8      0.1
review fixtures: M5-T2-f1                    ok                 11.2   1445.9     10.2     1.17      8.6         9/3ms
review fixtures: M5-T7b                      ok                  0.0   1395.0      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  1.9   1404.9      2.1     none      2.1         4/2ms
review fixtures: M6-F1                       ok                 12.5   1474.2     12.9     1.09     11.7         2/1ms
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok                  0.7   1395.9      0.6     none      0.6         0/0ms
review fixtures: M6-P1-f1-p7                 ok                 24.1   1527.9     17.4     1.10     15.7       31/18ms
review fixtures: M6-P1-f1                    ok                 22.2   1544.0     20.6     1.10     18.6       18/10ms
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T1a                      ok                 19.9   1398.2     21.5
review fixtures: M6-T3a                      ok                  8.9   1476.5      8.5     none      8.5         0/0ms
review fixtures: M6-T4a                      ok                 25.9   1503.5     14.6     1.13     12.8       88/58ms
review fixtures: M6-T4b                      ok                 28.2   1433.2     27.3     1.13     24.1       18/11ms
review fixtures: M6-T5                       ok                  2.4   1404.0      2.4     none      2.4         5/3ms
build of generated code                      ok                 31.3   1700.7     39.5
keys: the proof's reading of the reports     ok                 11.0   1434.6     10.9
conformance --profile quick                  ok                  2.4   1686.8      3.9
determinism check (extract, lean twice, cmp) ok                 67.4   1624.0     80.4
near-miss quick (11 programs, all compilers) ok                  2.1   1398.2      1.8
diff --profile quick, fixtures + generated   ok                 34.3   1669.2     80.8
evidence --all                               ok                 32.5   1509.1     67.5
coverage rule (achates coverage)             ok                  1.0   1793.7      0.8
licenses of the public fixtures (achates licenses check) ok                  3.0   1793.7      2.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok                 52.0   1337.7     22.5     none     22.5         0/0ms
gradle daemons                               accounting            -        -      3.6
the gate's own shell                         accounting            -        -    196.0
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at     99.3  took   0.9  cpu   0.8  factor 1.06
  at    120.2  took   1.2  cpu   0.9  factor 1.16
  at    141.5  took   1.8  cpu   1.0  factor 1.25
  at    163.4  took   1.3  cpu   0.9  factor 1.09
  at    184.7  took   1.2  cpu   0.9  factor 1.17
  at    206.0  took   1.6  cpu   0.9  factor 1.17
  at    227.6  took   1.3  cpu   0.9  factor 1.06
  at    249.0  took   1.2  cpu   0.9  factor 1.08
  at    270.2  took   1.0  cpu   0.9  factor 1.10
  at    291.3  took   1.5  cpu   0.9  factor 1.10
  at    312.9  took   1.8  cpu   0.9  factor 1.13
  at    334.7  took   1.0  cpu   0.9  factor 1.09
  at    355.8  took   1.5  cpu   0.9  factor 1.17
  at    377.3  took   1.1  cpu   0.9  factor 1.13
  at    398.5  took   0.9  cpu   0.9  factor 1.07
  at    419.4  took   1.4  cpu   0.9  factor 1.08
  at    440.9  took   1.2  cpu   0.9  factor 1.16
total ok wall=514.6 budget=600 limit=1800.0 C=1584.7 f=1.00 judged=1581.5 Q=4/1 S=2400.0
```

## Final commit checks

After the final STATUS edit, item 11's root command ran once in the
foreground and passed, exit 0, W0.611 s (incremental):

```sh
./gradlew -q -Pachates.t0=true test :frontend:cli:installDist
```

Ordinary make t0 passed on its first run: `total ok`, W6.2/60 s,
limit180 s, raw C7.6, f1.04, judged7.3/240 CPU s, Q4/1. Logs:
`root-final.log.gz` and `t0-final.log.gz` in the artifact directory.
No further STATUS edit followed that root command. The unchanged normal
hook still decides the commit. The acceptance gate above is not repeated.
