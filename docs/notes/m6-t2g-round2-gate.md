# M6-T2g: lane-T gate before round 2

2026-10-21, builder-trusted, lane T: nproc 4, effective cpuset
`0,2,4,6`, quota `400000 100000` (Q4/1), memory 7 GiB. Every long
command ran in the foreground, sequentially; no other timed command
ran beside it in this session.

## Prerequisites and merge

The initial tree was clean at `7abcdf990`, with no merge in progress.
The repair `e2d3bd73a` and request `74ebcd24f` were committed ancestors.
The builder's scan-test handoff and merge were committed in
`3c2da73f1`/`26de91981`; post-C1-N1 steps were committed in
`f9de4945c`/`0362cf7ff`, `cab250520`/`dd6a54dd2`, and reviewer step (3)
`7abcdf990`. The request's first line was `status: requested`.

Main had moved to `56ca80397` (including M6-T2b). The read-only
`git merge-tree --write-tree --name-only HEAD main` preflight exited 0,
no conflict or filename, tree `a97dd1a66f0db79eec0da34b95aa1922dee40189`.
`git merge --no-ff --no-commit main` made exactly that automatic tree;
the required foreground root Gradle command and normal T0 hook passed,
and the merge was committed as `b8cdd89e9`.

Rule 5: read the complete `git diff main -- STATUS.md` (225 lines,
archived as `status-rule5.diff.gz`). It contains only M6-T2g's history,
earlier gate and closed CLI handoff; no line deleted by main was
restored by the union driver, so no removal was needed. This reading
was committed separately, STATUS only, as `479762a1d`, after another
foreground item-11 command and the normal T0 hook. The gate preflight
confirmed a clean tree, main an ancestor, and the same lane resources.

## Acceptance and gate

| Command | Result | Wall seconds |
|---|---|---:|
| Required root Gradle command before merge commit | PASS, exit 0, no native-trace stop | 160.366 |
| Explicit `make t0` before merge commit | PASS, total ok; judged16.9/240 CPU s, f1.00 | 12.5 |
| Merge commit's normal T0 hook | PASS, total ok; judged14.7/240 CPU s, f1.00 | 10.5 |
| Required root Gradle command after rule-5 STATUS edit | PASS, exit 0 | 0.441 |
| Separate rule-5 commit's normal T0 hook | PASS, total ok; judged8.0/240 CPU s, f1.00 | 6.5 |
| `./gradlew -q :frontend:lift:test` | PASS, exit 0, up to date; 771 tests, zero failures/errors/skips | 0.354 |
| One foreground `make gate` on `479762a1d` | PASS, exit 0, total ok | 446.3 |

The root command is
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`.
The gate's external elapsed time was 446.853 s; the tier's own wall
measurement was 446.3/600 s (limit 1,800), raw and judged CPU
1,274.4/2,400 s, f1.00, Q4/1. All **142 check rows / 119 review sets**
are ok, 54 memoized. No cap failure, cancellation, wall-limit end or
rerun. Host 1-minute load was 0.81 at the gate's start, 8.79 at a
recorded intermediate sample, and 5.20 at command exit; sampled loads
are in `gate-load.txt` and exact command boundaries in `gate.json`.

The formerly red `review/M5-T1-f2` is ok (W21.9 s, C16.2 s).
M3-T1a, M3-T3a, M5-F3b-f3, M6-T2b and M6-T2g are all ok.
Goldens: 1,956 IR documents, 1,956 manifests and 10,108 Lean modules
all equal. Conformance: 125 operations, zero failures. Differential:
14,340/14,340 methods pass (all memoized), 2,829,631 rows, zero
mismatches/timeouts/crashes. Evidence: 12,428/12,428 pass, 87 stops,
10,119 differential results read. CLI XML: 553 ordinary and 43
gate-tagged tests, zero failures/errors/skips. No new M6-flake3 stop.

## Handoff and evidence

STATUS moves the builder task to Done as `M6-T2g · gate green on lane
T; round 2 next`, with the table below. `docs/reviews/M6-T2g.md` keeps
`status: requested` and `diff range: main...M6-T2g`, now naming the green
gate on `479762a1d`. Earlier rounds and stops remain as history.
The next step is round 2, then the planned affected deep after approval
(alone or in a stack under M6-runs). This session's edits are records;
no source or comparison changed after the gate.

The evidence directory `docs/notes/m6-t2g-round2-gate/` holds the full
compressed gate log, table, merge/gate preflight JSON, command results,
load samples, module counts and both commit-hook logs and tables.
`sha256.json` inventories the artifacts. `M6-run-entry.md` is prepared
for triage to append to `docs/runs/M6.md`, which is outside
builder-trusted's allowlist. The final item-11 command and explicit T0 are recorded below; the
ordinary, unmodified commit hook still decides this record commit.

## Gate table

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.5        -        -
install the achates command                  ok                  0.4   1796.6      0.3
achates fixtures lint                        ok                  0.7   1792.2      0.5
achates fixtures build                       ok                  1.8   1791.5      2.0
achates fixtures list                        ok                  0.6   1789.6      0.7
no forbidden keyword in AchatesExec          ok                  0.0   1789.0      0.0
mutation runner self-test                    ok                 32.2   1789.0     51.1
deep verdict judge self-test                 ok                  0.6   1756.7      1.1
make check-promise                           ok                  0.0   1756.1      0.0
lake build AchatesExec AchatesProof conformance ok                  7.6   1797.8     23.9
gradle build                                 ok                299.1   1792.2      3.7
golden IR and Lean of the fixtures           ok                  1.7   1416.8      2.2
JDK/Kotlin model closure (49 roots)          ok                  1.2   1410.7      1.2
make check-roles                             ok                  1.0   1446.3      0.5
review fixtures: C1-codecache-f1             ok (memoized)       0.0        -        -
review fixtures: C1-N1                       ok (memoized)       0.0        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok (memoized)       0.0        -        -
review fixtures: C1-S5-f1                    ok                 16.2   1529.3     18.8     1.04     18.0         4/1ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 16.3   1648.6     13.1     1.08     12.1       24/12ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.2   1649.0      0.1
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 18.3   1492.7     17.9     1.08     16.5         6/2ms
review fixtures: M2-S1                       ok                 17.5   1478.6     18.0
review fixtures: M2-T1a                      ok                  0.1   1493.0      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.4   1662.0      0.1
review fixtures: M2-T1e                      ok                  0.1   1665.5      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 16.4   1665.5     20.8     1.03     20.0         4/1ms
review fixtures: M2-T6a                      ok                 14.6   1461.0     14.9     1.07     13.9        20/4ms
review fixtures: M3-D2spike                  ok                 17.7   1561.8     22.4     1.05     21.3         0/0ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                  8.6   1432.0     10.4     none     10.4         5/1ms
review fixtures: M3-T11                      ok                 11.3   1443.5     10.0     1.04      9.5         1/0ms
review fixtures: M3-T12                      ok                 37.4   1487.0     12.1     1.07     11.3       42/17ms
review fixtures: M3-T13a                     ok                 43.1   1661.4     27.7     1.08     25.5       75/41ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2   1409.0      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                 14.8   1474.3     19.8
review fixtures: M3-T1c                      ok                  8.8   1425.7     14.1     none     14.1         8/1ms
review fixtures: M3-T3a                      ok                 12.6   1448.7     12.5
review fixtures: M3-T3b                      ok                 36.1   1481.3     34.5     1.07     32.0       46/16ms
review fixtures: M3-T3c                      ok                 24.2   1552.1     26.0
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok                 21.5   1600.0     22.1     1.08     20.3        11/1ms
review fixtures: M4-F2                       ok                  0.1   1409.0      0.1
review fixtures: M4-F4                       ok                 12.1   1432.3      9.9
review fixtures: M4                          ok                  0.2   1444.0      0.1
review fixtures: M4-T15a                     ok                  0.1   1409.0      0.1
review fixtures: M4-T15b                     ok                  0.1   1414.7      0.1
review fixtures: M4-T16b                     ok                  0.1   1409.2      0.1
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  0.1   1413.0      0.1
review fixtures: M4-T1c                      ok                  0.1   1414.9      0.1
review fixtures: M4-T1d                      ok                  0.1   1409.2      0.1
review fixtures: M4-T1e                      ok                  4.7   1414.5      4.4     1.08      4.0         6/1ms
review fixtures: M4-T2a                      ok                  0.5   1449.3      0.4
review fixtures: M4-T2b                      ok                  0.1   1409.3      0.1
review fixtures: M4-T3a                      ok                 16.0   1494.8     13.1     none     13.1         5/2ms
review fixtures: M4-T3b                      ok                  3.5   1414.5      3.2     1.08      3.0         6/1ms
review fixtures: M4-T4a                      ok                 16.6   1511.6     17.6     1.10     15.8        15/7ms
review fixtures: M4-T4b                      ok                 21.6   1532.2     22.6     1.04     21.7         5/1ms
review fixtures: M4-T6                       ok                  0.2   1432.7      0.1
review fixtures: M4-T8e                      ok                  0.1   1409.5      0.1
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok                 13.8   1501.1     13.0     1.10     11.7         3/0ms
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok                 14.3   1543.8     22.6     1.06     21.3         4/1ms
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                  1.9   1578.4      1.2
review fixtures: M5-t0warm                   ok                  3.4   1412.8      1.3     1.08      1.2         4/1ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok                  9.9   1423.2      8.3     none      8.3         7/1ms
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok                 15.3   1459.4     13.4     1.07     12.4        20/3ms
review fixtures: M5-T1d-d3                   ok                 10.1   1436.0      8.6     1.04      8.2         2/1ms
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                 21.9   1436.6     16.2
review fixtures: M5-T2a                      ok                  0.1   1544.0      0.1
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok                 28.6   1580.8     26.1     1.05     24.9       77/38ms
review fixtures: M5-T2d                      ok                  0.1   1409.5      0.1
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok                  0.0   1409.7      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  1.7   1411.0      1.9     none      1.9         0/0ms
review fixtures: M6-F1                       ok                 12.2   1445.0     12.3     1.04     11.8         3/0ms
review fixtures: M6-F2                       ok                 16.0   1527.9     17.1     1.04     16.4         4/1ms
review fixtures: M6-F4                       ok                 15.5   1547.8     17.6     1.06     16.6         3/1ms
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok (memoized)       0.0        -        -
review fixtures: M6-G5                       ok (memoized)       0.0        -        -
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-p7                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1                    ok (memoized)       0.0        -        -
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-T1a                      ok                  0.3   1581.3      0.1
review fixtures: M6-T1b                      ok (memoized)       0.0        -        -
review fixtures: M6-T1d                      ok                 31.9   1632.1     24.8     1.08     22.7       71/34ms
review fixtures: M6-T1e                      ok                  8.9   1420.1      8.5     1.08      7.9         9/2ms
review fixtures: M6-T2a                      ok                 28.4   1576.3     24.9     1.05     23.7       59/28ms
review fixtures: M6-T2b                      ok                 14.3   1495.8     11.6     none     11.6         5/2ms
review fixtures: M6-T2d                      ok (memoized)       0.0        -        -
review fixtures: M6-T2g                      ok                  9.1   1510.4      8.0     none      8.0        14/7ms
review fixtures: M6-T2h                      ok (memoized)       0.0        -        -
review fixtures: M6-T3a                      ok                  8.3   1445.0      8.0     none      8.0         3/0ms
review fixtures: M6-T4a                      ok (memoized)       0.0        -        -
review fixtures: M6-T4b-f1                   ok                 17.0   1513.0     16.7     1.10     15.1        15/7ms
review fixtures: M6-T4b                      ok                 29.3   1618.1     33.7     1.08     30.9        21/5ms
review fixtures: M6-T5                       ok (memoized)       0.0        -        -
build of generated code                      ok                 25.6   1665.5     40.6
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  3.0   1665.3      3.8
determinism check (extract, lean twice, cmp) ok                 20.0   1601.4     18.3
near-miss quick (11 programs, all compilers) ok                  0.5   1409.0      0.7
diff --profile quick, fixtures + generated   ok                 38.2   1639.8     78.8
evidence --all                               ok                 26.7   1588.7     65.3
coverage rule (achates coverage)             ok                  1.3   1789.0      0.9
licenses of the public fixtures (achates licenses check) ok                  3.8   1789.0      2.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok                 51.5   1405.6     21.8     none     21.8         0/0ms
gradle daemons                               accounting            -        -      6.1
the gate's own shell                         accounting            -        -    260.3
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    134.4  took   0.8  cpu   0.8  factor 1.03
  at    155.2  took   1.0  cpu   0.9  factor 1.08
  at    176.3  took   1.3  cpu   0.9  factor 1.15
  at    197.7  took   0.8  cpu   0.9  factor 1.08
  at    218.6  took   1.5  cpu   0.9  factor 1.08
  at    240.1  took   0.8  cpu   0.8  factor 1.05
  at    261.0  took   0.9  cpu   0.9  factor 1.06
  at    281.9  took   0.8  cpu   0.8  factor 1.04
  at    302.8  took   1.1  cpu   0.9  factor 1.10
  at    324.0  took   1.1  cpu   0.9  factor 1.08
  at    345.2  took   1.1  cpu   0.9  factor 1.07
  at    366.3  took   0.9  cpu   0.8  factor 1.04
  at    387.3  took   1.0  cpu   0.9  factor 1.08
total ok wall=446.3 budget=600 limit=1800.0 C=1274.4 f=1.00 judged=1274.4 Q=4/1 S=2400.0
```

## Final handoff validation

After the final STATUS edit, the required foreground root Gradle
command passed, exit 0, W0.583 s, quiet, with no native-trace stop.
Explicit foreground `make t0` passed, exit 0, `total ok`, W6.3/180 s,
C/f7.7/240 CPU s, f1.00, Q4/1. Its full log and table and the root
command's result are in the evidence directory. The final commit runs
the normal hook again, with no bypass. The gate is not repeated for
these documentation-only records.
