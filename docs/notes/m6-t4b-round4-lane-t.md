# M6-T4b — round-4 lane-T acceptance

2026-10-20, builder-trusted, continuing F6 repair `951c77ca` after the
round-3 rejection `bf000772`. **round 4, allowed by the person,
2026-10-19 about 18:08 -0700** (the operator's continuation instruction,
RUNBOOK section 6 / R10 (c)). Every earlier round and reviewer-step record
stays in `docs/reviews/M6-T4b.md`.

## Preflight and main

The first command printed nproc 4 and effective cpuset `0,2,4,6`.
`cpu.max` is `400000 100000`, `memory.max` `7516192768` (7 GiB), and
ACHATES_CACHE remains `/cache/achates`. No JVM-option environment override.
Nothing else timed beside the sequential commands. Resource snapshot:
`m6-t4b-round4-lane-t/preflight.json`.

Main remains `6c5698e06b9f0003a79c7a56413a6b30566c3b4a`, byte for byte
the second parent of the last main merge `7e2fc13e`. Thus main has not
moved since that merge and no new merge or separate rule-5 reading is
needed. The earlier merge and reading remain `7e2fc13e` / `675641f0`.
The item 11 root command runs once after this continuation's final STATUS
edit and before its commit, as the person's instruction requires.

## Acceptance

The unchanged set alone passed, exit 0, W22.353 s,
user23.885 + sys5.758 = **29.643 CPU s**:

```sh
ACHATES_NO_REBUILD=1 JAVA_OPTS='-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData' bash tests/fixtures/review/M6-T4b/run.sh .
```

96 documents, 256 expectations; the raw judge pin agrees byte for byte,
all 64 valid documents agree with the independent canonical writer, and
all 12 + 44 model outcomes are correct. g01's three methods build and
run with the expected results and unchanged post-states. **STALE F6 g01-dead-move**, no FAIL; the set ends `all ok`. b03/b03c remain the
separate nullable-refinement notes assigned by round 2. The builder edits
no review fixture, finding line, patch, golden or comparison.
Output and bash timing: `review.log` and `review.time` in the artifact
directory.

One foreground **make gate**, on `951c77ca`: **PASS, exit 0, total ok**.
All **124 check rows / 101 review sets ok**, 22 memoized. W486.2/600 s,
limit1800 s; raw C1434.8, f1.00, judged1422.0/2400 CPU s, Q4/1.
No set over its cap, cancellation, wall-limit end or rerun. The 124 rows
exclude the two accounting rows; their names equal round 3's table.
This task's row: W49.6 s, C32.6, f1.15, judged28.3 CPU s; g01 is STALE
there too. The earlier unrelated `review/M6-P1-f1-p7` blocker is green:
W22.5 s, C16.9, f1.11, judged15.2 CPU s.

Goldens equal: 1,910 IR documents, 1,910 manifests and 9,870 Lean modules.
Determinism: 1,910 documents/manifests and 10,763 package files identical
in two runs, for all 1,247 fixtures. Quick conformance: 125 operations,
0 failed. Quick differential: 14,189/14,189 methods pass in 1,338 units,
2,805,442 rows, 0 mismatches, timeouts, crashes, errors or stopped batches;
all methods memoized. Evidence: 12,312/12,312 pass, 0 pending/fail;
1,910 evidence records equal their goldens. Near-miss: 33 exact-code
rejections, 1,143 accepted controls/support methods, 0 failures. Coverage:
767/802 requirements met; the 35 missing requirements are M6's and listed
as the milestone rule says. Public licenses: 104 programs, 0 failing.

Gate output, table, exit and shell timing: `gate.log.gz`, `gate-table.txt`,
`gate-exit.txt`, `gate.time`. Sampled 1-minute host loads: 6.80 to 15.56,
with times and cgroup CPU readings in `gate-resources.jsonl`. The table
keeps every probe and review-set factor and throttling reading. The shell's
W486.724 s includes its wrapper; tier judgments use the table's numbers.

The repair's module and selected planting acceptance passes are retained,
not repeated: 1,622 regular + 24 gate-tagged module tests, zero failures,
errors or skips; all seven catalog patches touching Flow/Translator apply,
compile and change dumps. Their exact commands, timings and logs are in
`docs/notes/m6-t4b-repair-round4.md` and its artifact directory. The earlier
R6 one-per-path acceptance remains in `docs/notes/m6-t4b-lane-t.md`.

## Task and review record

M6-T4b moves from Tasks in progress to Done this milestone. Review request:
`docs/reviews/M6-T4b.md`, first line `status: requested`, range
`main...M6-T4b`, F6 repair `951c77ca`, the person's round-4 permission/time,
and every earlier round retained. The reviewer removes g01's finding line.
The review verdict and operator merge remain pending.

Implemented sections: PLAN 3 and 6–8; docs/ir-spec.md 2.6.1, 3.2.4, 3.3,
4.1, 6.1, 10f; docs/ownership.md 3.1, section 4 (Paths, Join, Uses),
section 8 item 7; docs/naming.md, Closed class trees (The test, Projection).
No producer or activation; **its affected deep is a stack's (M6-W<n>)**.
No affected deep runs here. Missing independent activation fixture: a dead
sibling move inside a loop (module regression covers it); earlier asks
remain in the consumer/round-3 notes.

The T1 run-record addition is supplied as `m6-t4b-round4-runs.patch` for
triage, whose allowlist owns docs/runs. No change outside this role's paths.

## Commit preparation

After the final STATUS edit, decision M4-S3 item 11's required once-only
foreground root command passed, exit 0, W2.516 s:

```sh
./gradlew -q -Pachates.t0=true test :frontend:cli:installDist
```

No MutationNativeTraceTest stop occurred. No build file changed. Its log
and bash timing are `root.log` / `root.time` in the artifact directory.
The client CPU excludes the Gradle daemon, so only elapsed time is used.
Explicit foreground make t0 passed, exit 0, all rows ok:

```text
total ok wall=6.7 budget=60 limit=180.0 C=8.3 f=1.19 judged=7.0 Q=4/1 S=240.0
```

There is no affected fixture or differential result since HEAD for this
records-only continuation. Full output and bash timing: `t0.log.gz` and
`t0.time` in the artifact directory. The unchanged normal pre-commit hook
also runs make t0 and decides the commit. No hook bypass.

## Complete gate table

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.6        -        -
install the achates command                  ok                  0.1   1797.1      0.2
achates fixtures lint                        ok                  0.3   1795.8      0.4
achates fixtures build                       ok                  1.0   1795.5      1.8
achates fixtures list                        ok                  0.4   1794.4      0.6
no forbidden keyword in AchatesExec          ok                  0.0   1793.9      0.0
mutation runner self-test                    ok                 26.3   1793.9     50.5
deep verdict judge self-test                 ok                  0.5   1767.5      1.1
make check-promise                           ok                  0.0   1767.0      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.6      0.0
gradle build                                 ok                190.9   1795.8      3.9
golden IR and Lean of the fixtures           ok                  2.8   1399.7      2.1
JDK model closure (35 roots)                 ok                  1.1   1385.6      1.1
make check-roles                             ok                  1.3   1444.9      0.7
review fixtures: C1-codecache-f1             ok                 31.8   1640.8     26.1     1.12     23.1       47/27ms
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok                  8.5   1408.0      7.4     1.10      6.7         5/1ms
review fixtures: C1-S5-f1                    ok                 16.4   1510.4     18.8     1.11     16.9         1/0ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 10.8   1635.7     10.8     none     10.8         0/0ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.0   1682.5      0.0
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 33.8   1604.4     21.2     1.15     18.4       33/14ms
review fixtures: M2-S1                       ok                 14.9   1477.5     18.0
review fixtures: M2-T1a                      ok                  0.2   1604.8      0.0
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.1   1697.3      0.0
review fixtures: M2-T1e                      ok                  0.1   1700.8      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 18.1   1700.9     21.7     1.18     18.4         0/0ms
review fixtures: M2-T6a                      ok                 10.1   1419.9     11.8     none     11.8         2/0ms
review fixtures: M3-D2spike                  ok                 38.6   1518.1     21.8     1.11     19.5        15/6ms
review fixtures: M3-R2                       ok                 13.4   1446.6     11.6     1.14     10.2         3/1ms
review fixtures: M3-S1                       ok                  9.6   1402.2      9.9     1.10      8.9        11/3ms
review fixtures: M3-T11                      ok                 12.8   1421.0     10.5     none     10.5         3/0ms
review fixtures: M3-T12                      ok                 47.0   1590.1     12.8     1.13     11.3        22/9ms
review fixtures: M3-T13a                     ok                 38.1   1697.1     27.0     1.13     23.9       39/19ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2   1383.9      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                  0.1   1446.8      0.0
review fixtures: M3-T1c                      ok                 10.4   1404.1     14.3     1.10     12.9        11/3ms
review fixtures: M3-T3a                      ok                  0.1   1447.1      0.0
review fixtures: M3-T3b                      ok                 18.0   1493.3     20.7     1.25     16.5        16/7ms
review fixtures: M3-T3c                      ok                 41.2   1682.3     29.8
review fixtures: M3-T4a                      ok                 28.3   1556.0     25.1     1.13     22.2        10/6ms
review fixtures: M3-T6                       ok                 21.1   1531.6     21.7     1.19     18.3         2/0ms
review fixtures: M4-F2                       ok                  0.3   1400.1      0.2
review fixtures: M4-F4                       ok                 10.7   1433.0      9.7
review fixtures: M4                          ok                  4.6   1393.4      4.8
review fixtures: M4-T15a                     ok                  3.3   1384.2      3.5
review fixtures: M4-T15b                     ok                  6.9   1399.3      5.0
review fixtures: M4-T16b                     ok                  0.1   1393.6      0.0
review fixtures: M4-T16c                     ok                  9.2   1409.7      7.7     1.10      6.9         4/1ms
review fixtures: M4-T16d                     ok                 15.0   1462.3     13.2     none     13.2         2/0ms
review fixtures: M4-T1a                      ok                  3.0   1389.2      3.0
review fixtures: M4-T1c                      ok                  0.1   1402.5      0.0
review fixtures: M4-T1d                      ok                  8.3   1384.4     11.4
review fixtures: M4-T1e                      ok                  5.6   1396.7      4.5     none      4.5         1/0ms
review fixtures: M4-T2a                      ok                  0.4   1493.9      0.4
review fixtures: M4-T2b                      ok                 15.8   1384.4     18.3
review fixtures: M4-T3a                      ok                 16.2   1463.1     12.9     none     12.9         2/0ms
review fixtures: M4-T3b                      ok                  3.2   1390.9      3.0     none      3.0         1/0ms
review fixtures: M4-T4a                      ok                 20.9   1498.6     20.4     1.25     16.3        14/6ms
review fixtures: M4-T4b                      ok                 25.1   1542.9     21.7     1.19     18.3         8/4ms
review fixtures: M4-T6                       ok                 11.3   1422.0     10.3
review fixtures: M4-T8e                      ok                  0.0   1384.5      0.0
review fixtures: M5-deeprow-f1               ok                 10.1   1433.0      9.3     1.13      8.2         1/0ms
review fixtures: M5-diffmemo                 ok                 14.9   1472.9     12.7     1.11     11.3        12/5ms
review fixtures: M5-F3a                      ok                 13.4   1433.6     12.4     1.13     11.0         3/0ms
review fixtures: M5-F3b-f1                   ok                  3.3   1392.1      2.9     none      2.9         0/0ms
review fixtures: M5-F3b-f2                   ok                 13.1   1457.7     18.3     none     18.3         2/1ms
review fixtures: M5-F3b-f3                   ok                 21.2   1540.0     24.2     1.19     20.3         8/4ms
review fixtures: M5-F3b                      ok                 33.4   1658.9     23.3     1.12     20.7       67/30ms
review fixtures: M5-F4                       ok                 22.8   1495.9     18.2
review fixtures: M5-t0warm                   ok                  3.7   1388.8      1.4     none      1.4         1/0ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok                 13.5   1446.6     13.2     1.14     11.6         3/1ms
review fixtures: M5-T1a                      ok                  9.6   1443.4      8.8     1.14      7.7         0/0ms
review fixtures: M5-T1b                      ok                  3.1   1392.6      3.2     none      3.2         0/0ms
review fixtures: M5-T1c                      ok                 16.1   1479.3     13.9     1.11     12.5        12/6ms
review fixtures: M5-T1d-d3                   ok                  7.8   1410.5      7.9     none      7.9         0/0ms
review fixtures: M5-T1d                      ok                 12.2   1444.5     11.4     1.14     10.0         1/0ms
review fixtures: M5-T1-f1                    ok                 27.3   1559.1     25.9     1.13     22.8         9/5ms
review fixtures: M5-T1-f2                    ok                  9.1   1527.3      7.5
review fixtures: M5-T2a                      ok                  0.1   1540.2      0.0
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok                 29.9   1570.3     27.0     1.13     23.8        10/4ms
review fixtures: M5-T2d                      ok                  0.1   1384.7      0.1
review fixtures: M5-T2-f1                    ok                 10.0   1422.7      9.6     1.13      8.4         4/0ms
review fixtures: M5-T7b                      ok                  0.0   1384.9      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  2.1   1387.5      2.2     none      2.2         0/0ms
review fixtures: M6-F1                       ok                 13.0   1458.2     12.5     none     12.5         2/1ms
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok                  0.5   1385.1      0.6     none      0.6         0/0ms
review fixtures: M6-P1-f1-p7                 ok                 22.5   1518.6     16.9     1.11     15.2         1/0ms
review fixtures: M6-P1-f1                    ok                 18.5   1517.3     20.2     1.11     18.1         1/0ms
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T1a                      ok                  0.2   1517.7      0.0
review fixtures: M6-T3a                      ok                  8.3   1412.6      8.1     none      8.1         0/0ms
review fixtures: M6-T4a                      ok                 16.9   1475.2     14.8     1.11     13.2        12/5ms
review fixtures: M6-T4b                      ok                 49.6   1608.8     32.6     1.15     28.3       47/19ms
review fixtures: M6-T5                       ok                  2.8   1388.5      2.6     none      2.6         1/0ms
build of generated code                      ok                 29.0   1700.9     40.0
keys: the proof's reading of the reports     ok                 10.9   1432.1     10.9
conformance --profile quick                  ok                  3.0   1700.6      4.1
determinism check (extract, lean twice, cmp) ok                 68.6   1624.7     82.2
near-miss quick (11 programs, all compilers) ok                  1.8   1386.0      1.9
diff --profile quick, fixtures + generated   ok                 35.8   1671.7     82.6
evidence --all                               ok                 35.1   1625.3     71.6
coverage rule (achates coverage)             ok                  1.7   1793.9      0.9
licenses of the public fixtures (achates licenses check) ok                  3.1   1793.9      2.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok                 51.9   1366.5     22.4     none     22.4         0/0ms
gradle daemons                               accounting            -        -     98.3
the gate's own shell                         accounting            -        -     96.8
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at     99.1  took   0.9  cpu   1.0  factor 1.18
  at    120.0  took   0.9  cpu   0.9  factor 1.13
  at    141.0  took   1.6  cpu   0.9  factor 1.15
  at    162.7  took   1.0  cpu   0.9  factor 1.12
  at    183.8  took   2.0  cpu   1.0  factor 1.18
  at    205.8  took   1.8  cpu   1.0  factor 1.21
  at    227.7  took   1.6  cpu   0.9  factor 1.15
  at    249.4  took   1.1  cpu   0.9  factor 1.13
  at    270.5  took   1.1  cpu   1.0  factor 1.19
  at    291.6  took   0.8  cpu   0.9  factor 1.11
  at    312.5  took   1.7  cpu   1.0  factor 1.25
  at    334.3  took   1.3  cpu   0.9  factor 1.11
  at    355.6  took   1.0  cpu   0.9  factor 1.14
  at    376.7  took   1.1  cpu   0.9  factor 1.13
  at    397.8  took   1.4  cpu   0.9  factor 1.10
  at    419.3  took   0.7  cpu   0.9  factor 1.08
total ok wall=486.2 budget=600 limit=1800.0 C=1434.8 f=1.00 judged=1422.0 Q=4/1 S=2400.0
```
