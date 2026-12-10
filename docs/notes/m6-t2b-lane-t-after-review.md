# M6-T2b: lane-T gate after the reviewer step

Builder-trusted, 2026-10-21. Records only in this continuation.

## Prerequisites and rule 5

Lane T matches: nproc 4, cpuset `0,2,4,6`, memory.max `12884901888`,
cpu.max `400000 100000` (Q4/1). Nothing else timed beside these commands.
The reviewer step is committed at `24ee6ea29`: `docs/reviews/M6-T2b.md`,
“Step before round 1”, explicitly finds no finding in Kotlin.lean's sealing.
It brings review/M3-D2spike to naming.md's sixth namespace and records
113/113 review sets passing alone. Its files are already committed.

Main `aa674a3e1cfc0a218e2b51e8c82301a997a17c0c` previewed cleanly with
`git merge-tree --write-tree --name-only HEAD main`: exit 0, tree
`cf7b3fce6f98321d680fbad4d4cd73ec2c73058b`, no conflict.
`git merge main` made clean merge `47780be4a4977f33781757b4948a81c9afa666a1`.

Rule 5: read `git diff main -- STATUS.md` after the merge. It adds only
this branch's three prior progress records (the red gate, the reviewer
step and the previous root-command stop). No main deletion is resurrected;
nothing needs removal. The exact diff is in `rule5-status.diff` beside
this note's artifacts. This reading and the renewed gate claim are committed
separately before the gate.

After the STATUS edit, run the required foreground item-11 command once:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`.
The normal commit hook's `make t0` decides the commit.
Acceptance is the Lean AchatesExec/AchatesProof build inside the single
foreground `make gate`. The person's order remains gate, reviewer round 1,
affected deep, operator finish. No affected deep in this session.

Artifacts: `docs/notes/m6-t2b-lane-t-after-review/`. Builder-trusted may
write notes, but not `docs/runs/**`; the gate record will include a patch
for triage to append to `docs/runs/M6.md`.

## Root command before the rule-5 commit

The once-required foreground command passed, exit 0, W164.075 s,
2026-10-21T11:24:14.068039+00:00 to 2026-10-21T11:26:58.143390+00:00.
CLI XML: 550 tests, 0 failures, 0 errors. No native-trace stop.
Host 1-minute load 6.28 to 4.01.
Output and timing: `root-rule5.log`, `root-rule5-result.json`.
The ordinary hook T0 follows.

## Rule-5 hook and once-only foreground gate

Rule-5 commit `d0db29b47175c2a29532cdbbd553aca529382197` passed
the normal hook T0: `total ok`, W19.2/180 s, C12.3 CPU s, f1.00,
judged12.3/240 CPU s, Q4/1. Output: `commit-rule5.log.gz`.

The gate ran once, in the foreground, on that commit, after the committed
reviewer step. Start 2026-10-21T11:27:37.010956+00:00; end
2026-10-21T11:47:42.840843+00:00. Make exited 2, and the supervisor says
`total FAILED, over budget`: **every one of 137 check rows passed,
including 114 review sets; 50 rows were memoized**. There is no check
failure, cap failure, cancellation, refusal or wall-limit end.
W1204.5/1800 s, C4041.3 CPU s, f1.00, judged4041.3/2400 CPU s, Q4/1.
The wrapper measured W1205.830 s. This is exclusively over budget.

**It counts as green under CLAUDE.md and the person's continuation brief.**
No gate rerun. The merge gate still decides the merge. The record preserves
the exit and supervisor's verdict rather than rewriting either to exit 0.
The full table is below and under this task's Done line in STATUS.

- Acceptance's Lean build `AchatesExec AchatesProof conformance`: 69 jobs, ok.
- `review/M3-D2spike`: ok, W35.0 s, raw24.4 CPU s, f1.09, judged22.2.
- Generated code: 1,538 packages, 134 with a recorded pass and 1,404 built
  without warning; each executable lists its registry. W892.4 s, C2251.8.
- Quick conformance: 125 operations pass, 0 failed; all 125 rows memoized
  from prior passes on the same key. No timeout, crash or unrun row.
- Quick differential: 14,340 methods in 1,372 units, 14,340 pass,
  2,829,631 rows, 0 mismatches, errors, not-modeled methods, timeouts or
  crashes; 0 memoized methods. W158.0 s, C438.6.
- Evidence: 12,428 methods judged, 12,428 pass, 0 pending/fail, 87 expected
  stops, 10,119 differential results read.
- Goldens, closure, determinism, near-misses, coverage, licenses, roles,
  promise and both self-tests passed. No golden, fixture or code changed here.

These are ordinary memoized gate semantics; no fresh flag or key change was
introduced. Earlier branch gates already supplied some current-key passes.
The 1,404 package rebuilds and every differential method did execute here.

Host load: start 3.03, s600 9.15, s1200 10.66, end 10.05 (1-minute load;
see the exact `gate-load.txt`, whose values govern if this prose rounds them).
Every 600 seconds the foreground wrapper sampled `/proc/loadavg`, with no
second timed command beside the gate. Active Java/Lean checks, then package
compilation/linking, continued throughout; nothing reached the wall limit.

`docs/reviews/M6-T2b.md` keeps first line `status: requested` and range
`main...M6-T2b`; its current scheduling prerequisite is satisfied by this
budget-only green gate. Earlier rounds and stops stay as history.
Per the person's order, the reviewer runs round 1 on lane T next, then
affected deep, then the operator's finish. The Done entry records this
gate handoff; it does not assert a completed deep or an approved review.

The full log is `gate.log.gz`; tested commit/resources are
`gate-preflight.json`; UTC/exit/counts are `gate-result.json`; the exact
table is `gate-table.txt`. `runs-entry.patch` is for triage to append this
T1 record to `docs/runs/M6.md`, outside builder-trusted's allowlist.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.5        -        -
install the achates command                  ok                  0.1   1797.3      0.2
achates fixtures lint                        ok                  0.3   1796.0      0.5
achates fixtures build                       ok                  2.2   1795.6      2.1
achates fixtures list                        ok                  0.7   1793.4      0.7
no forbidden keyword in AchatesExec          ok                  0.0   1792.5      0.0
mutation runner self-test                    ok                 32.9   1792.5     51.9
deep verdict judge self-test                 ok                  0.5   1759.6      1.1
make check-promise                           ok                  0.0   1759.0      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.8      0.0
gradle build                                 ok                659.7   1796.0      4.3
golden IR and Lean of the fixtures           ok                  3.0   1320.8      2.3
JDK/Kotlin model closure (49 roots)          ok                  2.1   1306.2      1.2
make check-roles                             ok                  0.7   1386.0      0.2
review fixtures: C1-codecache-f1             ok (memoized)       0.0        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok (memoized)       0.0        -        -
review fixtures: C1-S5-f1                    ok                 26.7   1529.8     20.3     1.12     18.1       26/16ms
review fixtures: M0-T3b                      ok                  4.4   1359.4      2.0     1.13      1.7        11/6ms
review fixtures: M0-T4                       ok                  7.1   1421.4      4.8     none      4.8        11/8ms
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 14.8   1632.0     13.4     1.12     11.9         5/2ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.1   1665.7      0.1
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 26.8   1136.0     20.1     1.17     17.2       36/27ms
review fixtures: M2-S1                       ok                 23.7   1427.6     19.0
review fixtures: M2-T1a                      ok                  0.2   1136.0      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.2   1678.7      0.1
review fixtures: M2-T1e                      ok                  0.1   1681.8      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 15.9   1681.8     21.5     1.04     20.5         2/0ms
review fixtures: M2-T6a                      ok                 17.9   1462.1     15.1     1.10     13.6         8/6ms
review fixtures: M3-D2spike                  ok                 35.0   1502.7     24.4     1.09     22.2       32/25ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                 13.7   1334.7     11.0     none     11.0       30/24ms
review fixtures: M3-T11                      ok                 19.7   1385.2     10.5     1.13      9.3       24/19ms
review fixtures: M3-T12                      ok                 54.5   1135.9     13.2     1.14     11.5       81/60ms
review fixtures: M3-T13a                     ok                 46.1   1678.2     28.7     1.13     25.3       18/17ms
review fixtures: M3-T16b                     ok                 18.7   1467.1     13.4     1.09     12.2        10/8ms
review fixtures: M3-T18                      ok                  0.2   1300.0      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                  0.3   1082.9      0.1
review fixtures: M3-T1c                      ok                 11.9   1089.5     15.1     1.20     12.5       22/18ms
review fixtures: M3-T3a                      ok                  0.3   1083.4      0.1
review fixtures: M3-T3b                      ok                 52.0   1135.7     36.4     1.14     31.7       76/54ms
review fixtures: M3-T3c                      ok                 44.5   1507.5     24.7
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok                 29.7   1537.3     23.2     1.12     20.7       26/17ms
review fixtures: M4-F2                       ok                  0.3   1300.5      0.1
review fixtures: M4-F4                       ok                 16.5   1376.1     10.4
review fixtures: M4                          ok                  0.2   1300.5      0.1
review fixtures: M4-T15a                     ok                  0.1   1300.8      0.1
review fixtures: M4-T15b                     ok                  0.2   1300.8      0.1
review fixtures: M4-T16b                     ok                  0.2   1301.1      0.1
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  0.2   1301.1      0.1
review fixtures: M4-T1c                      ok                  0.2   1301.6      0.1
review fixtures: M4-T1d                      ok                  0.2   1302.1      0.1
review fixtures: M4-T1e                      ok                  8.6   1317.7      4.7     1.21      3.9       21/16ms
review fixtures: M4-T2a                      ok                  0.8   1302.1      0.4
review fixtures: M4-T2b                      ok                  0.2   1302.6      0.1
review fixtures: M4-T3a                      ok                 27.7   1414.0     14.3     1.08     13.1       54/47ms
review fixtures: M4-T3b                      ok                  6.0   1312.5      3.3     none      3.3       14/13ms
review fixtures: M4-T4a                      ok                 23.7   1586.1     20.0     1.19     16.8       23/18ms
review fixtures: M4-T4b                      ok                 32.2   1562.2     24.9     1.17     21.1       29/21ms
review fixtures: M4-T6                       ok                  0.2   1302.6      0.1
review fixtures: M4-T8e                      ok                  0.2   1302.8      0.1
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok                 21.5   1443.1     13.8     1.13     12.2       34/23ms
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                  2.0   1305.3      1.2
review fixtures: M5-t0warm                   ok                 19.2   1109.0      1.6     1.14      1.4       30/20ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok                 17.2   1365.2      8.9     1.13      7.9       33/22ms
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok                 19.6   1447.4     14.1     1.10     12.7       26/18ms
review fixtures: M5-T1d-d3                   ok                 15.5   1341.2      9.3     1.13      8.2       24/18ms
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  0.1   1302.9      0.1
review fixtures: M5-T2a                      ok                  0.2   1303.1      0.1
review fixtures: M5-T2b                      ok                 12.9   1325.6      6.5     1.21      5.3       32/25ms
review fixtures: M5-T2c                      ok                 35.2   1608.3     27.8     1.10     25.1       25/20ms
review fixtures: M5-T2d                      ok                  0.2   1303.2      0.1
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok                  0.0   1303.4      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  3.3   1308.9      2.2     none      2.2        10/9ms
review fixtures: M6-F1                       ok (memoized)       0.0        -        -
review fixtures: M6-F2                       ok (memoized)       0.0        -        -
review fixtures: M6-F4                       ok (memoized)       0.0        -        -
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok (memoized)       0.0        -        -
review fixtures: M6-G5                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-p7                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1                    ok (memoized)       0.0        -        -
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-T1a                      ok                  0.3   1303.9      0.1
review fixtures: M6-T1b                      ok (memoized)       0.0        -        -
review fixtures: M6-T1d                      ok                 30.8   1617.0     25.4     1.10     22.9       17/12ms
review fixtures: M6-T1e                      ok                 13.0   1347.8      8.9     1.13      7.9       15/13ms
review fixtures: M6-T2a                      ok                 35.3   1572.8     26.3     1.17     22.3       35/26ms
review fixtures: M6-T2d                      ok (memoized)       0.0        -        -
review fixtures: M6-T2h                      ok (memoized)       0.0        -        -
review fixtures: M6-T3a                      ok                 13.5   1354.8      8.3     none      8.3       20/14ms
review fixtures: M6-T4a                      ok (memoized)       0.0        -        -
review fixtures: M6-T4b-f1                   ok                 27.4   1403.7     18.1     1.08     16.6       45/43ms
review fixtures: M6-T4b                      ok                 34.3   1665.4     36.1     1.13     31.8       17/17ms
review fixtures: M6-T5                       ok (memoized)       0.0        -        -
build of generated code                      ok                892.4   1681.8   2251.8
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  2.7   1681.5      3.7
determinism check (extract, lean twice, cmp) ok                 22.5   1630.9     18.5
near-miss quick (11 programs, all compilers) ok                  1.3   1300.0      0.8
diff --profile quick, fixtures + generated   ok                158.0    789.3    438.6
evidence --all                               ok                 18.4    631.1     65.4
coverage rule (achates coverage)             ok                  1.3   1792.6      0.9
licenses of the public fixtures (achates licenses check) ok                  3.9   1792.6      2.3
review fixtures: M1-T4b                      ok                 13.4    609.7     15.4     none     15.4         0/0ms
review fixtures: M3-T2                       ok                  4.3    610.3      4.2     none      4.2         0/0ms
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -      6.9
the gate's own shell                         accounting            -        -    558.5
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    118.1  took   0.7  cpu   0.8  factor 1.04
  at    138.9  took   1.0  cpu   0.9  factor 1.13
  at    160.0  took   1.2  cpu   0.9  factor 1.13
  at    181.2  took   1.2  cpu   0.9  factor 1.12
  at    202.4  took   1.3  cpu   0.9  factor 1.10
  at    223.8  took   1.4  cpu   1.0  factor 1.19
  at    245.2  took   1.5  cpu   0.9  factor 1.17
  at    266.7  took   1.3  cpu   0.9  factor 1.17
  at    288.1  took   1.5  cpu   0.9  factor 1.12
  at    309.7  took   1.3  cpu   0.9  factor 1.15
  at    331.0  took   1.9  cpu   0.9  factor 1.09
  at    352.9  took   2.9  cpu   0.9  factor 1.10
  at    375.8  took   1.5  cpu   0.9  factor 1.13
  at    397.4  took   1.5  cpu   0.9  factor 1.08
  at    418.9  took   1.6  cpu   0.9  factor 1.13
  at    440.5  took   1.7  cpu   0.9  factor 1.13
  at    462.3  took   1.4  cpu   0.9  factor 1.13
  at    483.7  took   1.8  cpu   1.0  factor 1.21
  at    505.6  took   1.3  cpu   0.9  factor 1.14
  at    527.0  took   1.0  cpu   0.9  factor 1.14
  at    548.0  took   1.0  cpu   0.9  factor 1.09
  at    569.1  took   1.3  cpu   0.9  factor 1.14
  at    590.4  took   1.1  cpu   0.9  factor 1.11
  at    611.6  took   1.1  cpu   0.9  factor 1.12
  at    632.7  took   0.9  cpu   0.9  factor 1.11
  at    653.7  took   0.9  cpu   0.9  factor 1.12
  at    674.7  took   1.8  cpu   0.9  factor 1.17
  at    696.5  took   1.4  cpu   0.9  factor 1.14
  at    718.0  took   1.4  cpu   1.0  factor 1.20
  at    739.4  took   0.8  cpu   0.9  factor 1.10
  at    760.3  took   0.9  cpu   0.9  factor 1.14
  at    781.2  took   1.1  cpu   1.0  factor 1.23
  at    802.4  took   0.9  cpu   0.9  factor 1.10
  at    823.3  took   0.9  cpu   0.9  factor 1.10
  at    844.3  took   0.8  cpu   0.9  factor 1.09
  at    865.1  took   0.8  cpu   0.9  factor 1.08
  at    886.0  took   0.9  cpu   0.9  factor 1.12
  at    907.0  took   0.8  cpu   0.9  factor 1.06
  at    928.0  took   0.8  cpu   0.8  factor 1.02
  at    948.9  took   1.0  cpu   0.9  factor 1.12
  at    969.9  took   0.8  cpu   0.9  factor 1.10
  at    990.7  took   1.0  cpu   0.9  factor 1.12
  at   1011.7  took   0.6  cpu   0.9  factor 1.06
  at   1032.4  took   0.9  cpu   0.9  factor 1.12
  at   1053.3  took   0.7  cpu   0.9  factor 1.08
  at   1074.1  took   0.8  cpu   1.0  factor 1.18
  at   1095.0  took   0.9  cpu   0.9  factor 1.10
  at   1116.0  took   1.5  cpu   1.0  factor 1.21
  at   1137.5  took   2.0  cpu   1.1  factor 1.30
  at   1159.6  took   1.5  cpu   1.2  factor 1.42
  at   1181.2  took   1.1  cpu   0.9  factor 1.14
  at   1204.5  took   0.5  cpu   0.8  factor 1.03
total FAILED, over budget wall=1204.5 budget=600 limit=1800.0 C=4041.3 f=1.00 judged=4041.3 Q=4/1 S=2400.0 (wall over the budget)
```

## Earlier progress records, retained as history

These four task lines moved out of Tasks in progress when the green gate
was recorded. Their original results are retained here and in prior commits.

```text
- M6-T2b · ready for its gate on lane T · builder-trusted, 2026-10-21 · Reviewer step committed at `24ee6ea29`, no finding; review/M3-D2spike brought to Jdk.Kotlin, 113/113 sets pass alone. Lane T verified: nproc 4, cpuset 0,2,4,6, memory.max 12884901888, Q4/1; nothing else timed beside it. Main `aa674a3e1` merged cleanly at `47780be4a`; merge-tree no conflict. Rule 5: git diff main -- STATUS.md adds only the branch's three prior progress records; no main deletion resurrected, nothing to remove. This reading is committed separately before the gate, after the once-required foreground item-11 command and normal hook T0. Results and exact diff: docs/notes/m6-t2b-lane-t-after-review.md and its data directory. Next: once-only foreground make gate; if green, reviewer round 1, affected deep, operator finish.
- M6-T2b · lane-T gate RED in reviewer-owned M3-D2spike; session stopped · builder-trusted, 2026-10-21 · Verified nproc 4, cpuset 0,2,4,6, memory.max 12884901888, Q4/1; nothing else timed beside it. Main `068797b70` merged cleanly at `05b47cd45`; rule 5 read separately at `007a83e1c` (no resurrected main deletions; item 11 PASS, W166.863 s, 535 CLI tests, zero failures/errors; hook T0 PASS, W10.7, judged10.0/240 CPU s). Once-only foreground `make gate` on `007a83e1c`: exit 2, total FAILED, W329.6/1800 s, C/f1082.8/2400 CPU s, f1.00, Q4/1. Exact failing row: `review fixtures: M3-D2spike FAILED (1) 33.3 1510.8 24.6` (wall, remaining wall limit, CPU seconds). Owner: reviewer, `tests/fixtures/review/M3-D2spike/`; `tools/Library.lean:237` reports 42 problems because `Jdk.Kotlin` is outside its five-class model list, followed by 21 failed checks. Lean acceptance (`AchatesExec AchatesProof conformance`, 69 jobs) and quick conformance passed; Gradle build, generated-code build and one other review set were cancelled, later checks not reached. This is a check failure, not budget-only or a wall-limit end. No repair, rerun, affected deep, Done move or renewed review readiness in this session. Table/log, exact diagnostics, loads (2.55 to 9.95) and result: docs/notes/m6-t2b-lane-t-gate.md and docs/notes/m6-t2b-lane-t-gate-20261021/. Review file remains `status: requested`, pending the gate prerequisite. Required final item-11 command and normal hook T0 results are in the accompanying note/commit. Next: reviewer-owned set handoff, then operator-directed continuation; round 1, affected deep and operator finish still pending.
- M6-T2b · step before round 1 DONE: review/M3-D2spike brought to `Jdk.Kotlin`; no finding · reviewer, 2026-10-21 (lane S2: nproc 4, cpuset 16-19, 7 GiB, Q4/1) · The set's rule (a `Jdk` holder is `Jdk.<C>.f` for a namespace of naming.md, declared by `AchatesExec.Jdk.<C>`; nothing else under `Jdk`) read against decision "D2 sealed" item 2 and PLAN §5 (`AchatesExec/Jdk/…,Kotlin}.lean`): `Kotlin.lean` keeps it, all 130 operations pass every check the 116 did. Brought, nothing loosened: `Kotlin` joins `jdkClasses`; check 2 compares the sealed models with both naming.md tables (29 + 14 = 43, floor 130) plus a missing-K-row plant; 14 wrappers, 31 JVM/kotlin-stdlib guards (`tools/M6Rows.java`) and `w_loopUnsigned` in `Compiled.lean`, the four identity constructors admitted only with their exact `JResult.ok` IR; 28 new assumption lists pinned (546); deep: two `Jdk.Kotlin` plants (eight, all named in scratch), JDK wrapper floor 49. The set alone: 0 failed, 43.8 CPU s; every set under tests/fixtures/review alone as a gate gives them: 113/113 ok (`docs/reviews/M6-T2b/sets-step.txt`). Record: `docs/reviews/M6-T2b.md`, 'Step before round 1'; first line stays `status: requested`. **Next: a continuation records a green lane-T gate after the request and this step; then round 1 on lane T, the affected deep, operator finish.**
- M6-T2b · **lane-T continuation stopped before its gate: root Gradle command red outside task, occurrence 2** · builder-trusted, 2026-10-20 · Lane T verified: nproc 4, cpuset 0,2,4,6, memory.max 12884901888, Q4/1. Main da7f45ae4 merged cleanly at 4823bd1e0; merge-tree named no conflict. Rule 5: git diff main -- STATUS.md added only this branch's handoff line, no resurrected line to remove; this is its separate reading/stop commit. Required foreground item-11 command ran once: exit 1, W178.089 s, 535 CLI tests, one failure in achates.cli.MutateCommandTest#selfTestUsesTheSameRunnerAsTheGate (StoreWalk layout missing-input probe: unnamed openat flags 524288, fd 9, file:///tmp/hsperfdata_agent/18788). Owner: builder, frontend/cli mutation self-test and mutation native trace; outside trusted runtime paths. This is occurrence 2 of the outside-task MutateCommandTest stop (S2's occurrence 1 remains in docs/notes/m6-t2b-unsigned-models.md); it is not the named MutationNativeTraceTest exception. No repair, gate, affected deep, Done move or renewed review request in this session. First ordinary commit hook: every t0 check passed, but judged244.5/240 CPU s (W168.3, C264.8, f1.08, Q4/1) was over budget only; no commit was created. CLAUDE.md permits a normal hook retry after low load; no test/trace rule is changed and the earlier root-command stop remains the session stop. The ordinary hook still decides this record; never bypassed. All fourteen approved unsigned scalar models and S2 acceptance remain as committed (130 sealed operations, ten probes, 898 cells and constructors; emitter/runtime-import tests green). Notes and failure artifacts: docs/notes/m6-t2b-lane-t-gate.md and its data directory. Next: after the owner's stop is addressed, continue the once-only lane-T gate; if green, round 1, then affected deep, then operator finish, as the person ordered.
```

## Final required root command

After the final STATUS edit, the item-11 command ran once in the foreground
and passed, exit 0, W3.953 s (quiet, warm),
2026-10-21T11:50:23.623486+00:00 to 2026-10-21T11:50:27.576499+00:00.
CLI reports: 550 tests, 0 failures, 0 errors. No native-trace stop.
Host 1-minute load 2.17 to 2.16. Output/timing: `root-final.log`,
`root-final-result.json`. The normal commit hook's make t0 still decides
the final commit; its transcript is retained in the ignored build directory
`build/m6-t2b-gate-resume/commit-final.log`. Nothing bypasses the hook.

Final structural check: one task line under Done, none under Tasks in
progress; every unrelated STATUS record is byte for byte unchanged.
Review first line/range and earlier rounds preserved. Only record changes
follow the tested gate commit.
