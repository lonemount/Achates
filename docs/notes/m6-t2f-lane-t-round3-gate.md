# M6-T2f: lane-T gate after the activation, before round 3

Builder-trusted, 2026-10-23. The session checks the committed activation,
reads main and STATUS under rule 5, and runs one gate. A red is recorded
with its owner and ends the session without a repair.

## Preconditions and rule 5

Starting head: `8aedf080f`, clean, on branch `M6-T2f`. Before any tests:
`nproc` 4, `cpuset.cpus.effective` `0,2,4,6`, `cpu.max` `400000 100000`,
7 GiB memory. No other timed work is launched beside the sequential
foreground commands. The preflight process list is archived beside this
note; the only processes are the agent and its command wrappers.

Triage's line "M6-T2f triage, the activation done; the gate on lane T,
then round 3" is committed in `8aedf080f`. Its raw
`docs/runs/M6-T2f-act/ev.txt` records `evidence --all`: 12,815 methods
judged and passing, zero failures or pending, 87 recorded stops, and all
2,030 stored results equal. The activation removes only the U+K review
waiting line and adds its Done line and records; no source fixture,
golden, runtime or promise changes. The preceding dry run `a0b48c58a`
records every one of 136 sets passing alone (none over cap), unchanged
goldens, and the seven affected modules' deepTest passing.

`git merge-tree --write-tree --name-only HEAD main` exits 0, no conflict
file. Local main is `bb2d3a90b`, already merged by the reviewer at
`6cd39216f` after round 2 (`0571a7ce9`). `git merge main` reports
`Already up to date.` No new merge is manufactured.

The pre-edit `git diff main -- STATUS.md` has 393 additions and one
deletion. The additions are this task's builder, reviewer, gate and
triage history, its activation Done line and F1 finding. The deletion
is its U+K review waiting line. Main removed three nonblank group-S
waiting lines since the previous main `f25a12756`; none is in the
branch's added lines. No line removed by main was restored, so none
needs removal. The reviewer's earlier observation about the unioned
historical tables is retained; no other task's record changes. This
audit is committed separately before the gate.

After the STATUS edit, item 11's foreground command
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`:
**PASS, exit 0, W2.594 s**, up to date, no
MutationNativeTraceTest stop. Exact start/end times and load are in
`root-before-rule5.result.json`; the quiet output is archived as gzip.
The normal pre-commit hook's make t0 decides the audit commit.

## Gate result

Separate rule-5 audit commit / gate head: **`d627602ea`**
(`d627602eaca77866d4af61ce794db72c620c51f6`). The audit's normal hook
passed T0: W8.2/180 s, C10.0/f1.01 = judged9.8/240 CPU s, Q4/1.
No MutationNativeTraceTest stop.

**Counts as green under CLAUDE.md: budget-only failure, all checks ok.**
One foreground `make gate`, **2026-10-23 05:13:41Z–05:27:34Z**, **exit 2**,
raw `total FAILED, over budget`. The gate was not rerun.

| Result | Wall s (budget / limit) | CPU s | Factor | Judged CPU s (share) | Check rows | Review sets |
|---|---:|---:|---:|---:|---:|---:|
| Green by budget-only rule, exit 2 | 830.2 (600 / 1800) | 2590.1 | 1.00 | 2590.1 (2400) | 159 ok | 136 ok |

113 review sets ran fresh and 23 were memoized; all other 23 check rows
are ok. No set over cap, failed row, cancellation, wall-limit end or
rerun. The probe has 31 readings, factors 1.00 to 1.32. Host-load samples
(start / 600 s / end) are 9.83 / 18.80 / 16.70. The exact sampler output,
preflight and command result are archived beside this note. The gate's
wall figure is its own measured span; the Python wrapper's wall is
832.625 s, including supervisor launch/return, and is not substituted for
that figure. All commands were attached in the foreground until exit;
only the tier's own unchanged scheduler ran work concurrently.

The unchanged **review/M6-T2f** passes **78 ok, 0 failed**, W22.9 s,
C20.7/f1.17 = judged17.6/60 CPU s. The four brought sets also pass:

| Set | Wall s | CPU s | Factor | Judged CPU s |
|---|---:|---:|---:|---:|
| review/M6-T2a | 40.2 | 28.5 | 1.19 | 23.9 |
| review/M6-T2c | 25.8 | 18.2 | 1.22 | 14.9 |
| review/M6-T5 | 3.0 | 2.8 | 1.18 | 2.4 |
| review/M6-T6 | 40.4 | 30.6 | 1.18 | 25.9 |

The merged review/M6-T6 reports 41 ok, 0 failed; review/M6-T2c reports
84 ok, 0 failed. The main/branch resolution is retained as the reviewer
committed it; no set, pin or golden was edited here.

Gradle build passes (W338.1 s). Its wrapper emitted the same nonfatal
"under 1 CPU second in 120 seconds" stall diagnostic as earlier gates;
the build itself completed successfully. It did not reach the wall limit.
The table accounts separately for the Gradle daemon (19.4 CPU s) and the
gate's shell (413.7 CPU s). No MutationNativeTraceTest stop.

All 2,038 IR documents/manifests and 10,485 Lean module equals its golden.
Determinism compares 2,038 IR documents, 2,038 manifests and 11,590 package
files, all identical. Differential: 14,535/14,535 methods pass in 1,433
units, 2,862,349 rows, zero mismatches, timeouts, crashes or errors.
Evidence: 12,815/12,815 pass, 87 recorded stops, 2,030 stored results
all equal. Conformance: 139 operations, zero failures/timeouts/crashes.
The closure, generated code, keys check, near-miss, coverage and license
rows also pass. The gate's remaining milestone coverage requirements
remain listed work; this is the task's handoff, not the milestone close.

## Round-3 handoff

The current Done line is "M6-T2f · gate green on lane T after the
activation; round 3 next", followed by the exact table. Its historical
activation and separate audit records remain below it. Earlier progress
records are retained as history and point to Done for the current state.

`docs/reviews/M6-T2f.md` begins `status: requested`, range
`main...M6-T2f`. Round 3 is limited to `0571a7ce9..d627602ea` plus this
records-only handoff: the activation and everything after round 2's
approval, including the reviewer's merge of main. The earlier reviewer
step, round 1's rejection, F1's repair, round 2's approval, both-sides
merge resolution and triage's dry-run/activation records are retained.
There is no new implementation, fixture, golden, runtime or promise
change in this session. The final item-11 command runs once after the
STATUS edit; the hook's normal make t0 decides the handoff commit.

The T1 output and timings are recorded here within builder-trusted's
allowlist. `run-entry.patch` is an append-only entry for triage to carry
into `docs/runs/M6.md`, which this role cannot edit. No gate is rerun to
produce the entry.

## Final pre-commit validation

After the final STATUS edit, foreground item 11
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`:
**PASS, exit 0, W0.663 s**, quiet and up to date, no
MutationNativeTraceTest stop. Exact times and load are archived in
`root-before-handoff.result.json`, with the output in
`root-before-handoff.log.gz`. STATUS was not edited after this command.
The normal pre-commit hook runs make t0 and decides this records commit.

## Full table

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.7        -        -
install the achates command                  ok                  0.2   1797.1      0.3
achates fixtures lint                        ok                  0.3   1795.5      0.5
achates fixtures build                       ok                  1.2   1795.1      2.2
achates fixtures list                        ok                  0.7   1793.9      0.7
no forbidden keyword in AchatesExec          ok                  0.0   1793.1      0.0
mutation runner self-test                    ok                 49.1   1793.1     60.0
deep verdict judge self-test                 ok                  0.7   1743.9      1.2
make check-promise                           ok                  0.0   1743.1      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.6      0.0
gradle build                                 ok                338.1   1795.5      4.2
golden IR and Lean of the fixtures           ok                  2.0   1098.5      2.5
JDK/Kotlin model closure (49 roots)          ok                  1.2   1090.1      1.2
make check-roles                             ok                  1.3   1164.1      0.7
review fixtures: C1-codecache-f1             ok                 28.2   1383.8     26.5     1.17     22.5        17/3ms
review fixtures: C1-N1                       ok                 30.9   1306.0     28.1     1.19     23.4        32/8ms
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok                  8.4   1107.1      8.9     none      8.9         4/0ms
review fixtures: C1-S4                       ok                  8.7   1110.5      8.0     none      8.0         4/0ms
review fixtures: C1-S5-f1                    ok                 22.9   1274.9     20.6     1.18     17.4         4/1ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 12.4   1548.3     14.1     1.24     11.4         1/0ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                 19.3   1567.7     17.1
review fixtures: M1-T2                       ok                  9.3   1415.7     11.4     1.13     10.0         6/0ms
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 34.4   1450.2     20.2     1.19     16.8        11/2ms
review fixtures: M2-S1                       ok                 17.5   1167.3     19.9
review fixtures: M2-T1a                      ok                  0.1   1450.4      0.1
review fixtures: M2-T1c                      ok                  6.8   1382.3      7.4     none      7.4         6/1ms
review fixtures: M2-T1d                      ok                 16.7   1609.4     21.9
review fixtures: M2-T1e                      ok                 16.8   1629.2     21.0
review fixtures: M2-T2a                      ok                 20.5   1445.0     12.7     1.19     10.6         8/1ms
review fixtures: M2-T2b                      ok                 27.5   1457.4     24.8     1.19     20.7        10/1ms
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 20.6   1629.2     23.7     1.22     19.3        10/3ms
review fixtures: M2-T6a                      ok                 16.7   1197.0     16.4     none     16.4        17/6ms
review fixtures: M3-D2spike                  ok                 24.7   1336.0     25.3     1.15     21.9        19/4ms
review fixtures: M3-R2                       ok                 14.5   1133.5     12.2     none     12.2        13/4ms
review fixtures: M3-S1                       ok                 10.2   1135.8     11.9     1.16     10.2        11/3ms
review fixtures: M3-T11                      ok                 14.6   1125.4     11.2     1.15      9.6         9/1ms
review fixtures: M3-T12                      ok                 64.0   1450.4     13.9     1.13     12.2        24/4ms
review fixtures: M3-T13a                     ok                 37.1   1550.7     33.3     1.12     29.5         3/0ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2   1044.8      0.2     none      0.2         0/0ms
review fixtures: M3-T1a                      ok                 13.8   1044.5     20.4
review fixtures: M3-T1c                      ok                  9.8   1120.4     14.7     1.15     12.7         7/0ms
review fixtures: M3-T3a                      ok                 14.4   1044.8     13.2
review fixtures: M3-T3b                      ok                 41.8   1424.4     36.3     1.13     32.0        16/2ms
review fixtures: M3-T3c                      ok                 29.5   1089.5     24.0
review fixtures: M3-T4a                      ok                 23.9   1551.9     26.9     1.24     21.6         1/0ms
review fixtures: M3-T6                       ok                 38.8   1484.0     25.8     1.21     21.3       41/13ms
review fixtures: M4-F2                       ok                  0.3   1045.2      0.3
review fixtures: M4-F4                       ok                 13.8   1046.3     10.7
review fixtures: M4                          ok                 14.7   1048.2     11.6
review fixtures: M4-T15a                     ok                  3.7   1048.7      3.7
review fixtures: M4-T15b                     ok                  6.0   1051.4      5.5
review fixtures: M4-T16b                     ok                  0.1   1051.7      0.1
review fixtures: M4-T16c                     ok                 10.3   1118.8      8.2     1.15      7.1         7/0ms
review fixtures: M4-T16d                     ok                 17.9   1200.5     15.8     1.14     13.8        17/5ms
review fixtures: M4-T1a                      ok                  3.9   1052.3      3.5
review fixtures: M4-T1c                      ok                  4.7   1057.1      4.6
review fixtures: M4-T1d                      ok                  0.1   1057.4      0.1
review fixtures: M4-T1e                      ok                  5.2   1097.8      4.6     1.18      3.9         1/0ms
review fixtures: M4-T2a                      ok                 13.1   1059.7     12.2
review fixtures: M4-T2b                      ok                  0.1   1059.9      0.1
review fixtures: M4-T3a                      ok                 19.9   1167.3     14.7     1.25     11.7        19/3ms
review fixtures: M4-T3b                      ok                  3.8   1100.6      3.5     none      3.5         0/0ms
review fixtures: M4-T4a                      ok                 20.7   1202.4     20.8     1.14     18.1        18/5ms
review fixtures: M4-T4b                      ok                 28.5   1356.9     25.7     1.15     22.2         5/3ms
review fixtures: M4-T6                       ok                 11.4   1060.3     11.3
review fixtures: M4-T8e                      ok                  0.1   1060.6      0.1
review fixtures: M5-deeprow-f1               ok                 12.2   1119.5     10.0     1.15      8.6         7/0ms
review fixtures: M5-diffmemo                 ok                 14.9   1182.4     13.5     1.17     11.5        11/5ms
review fixtures: M5-F3a                      ok                 15.3   1177.6     14.7     none     14.7         1/0ms
review fixtures: M5-F3b-f1                   ok                  4.7   1095.1      3.9     1.18      3.3         2/0ms
review fixtures: M5-F3b-f2                   ok                 16.2   1162.0     20.2     1.25     16.1        21/3ms
review fixtures: M5-F3b-f3                   ok                 26.7   1311.1     27.2     1.17     23.1        34/9ms
review fixtures: M5-F3b                      ok                 48.8   1499.4     29.4     1.21     24.2       54/17ms
review fixtures: M5-F4                       ok                 26.9   1089.9     23.7
review fixtures: M5-t0warm                   ok                  4.0   1096.6      1.4     1.18      1.2         1/0ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok                 15.9   1213.1     15.5     1.14     13.5        12/1ms
review fixtures: M5-T1a                      ok                 10.3   1108.4      9.1     none      9.1         4/0ms
review fixtures: M5-T1b                      ok                  3.7   1096.3      3.5     1.18      3.0         1/0ms
review fixtures: M5-T1c                      ok                 15.8   1180.1     15.0     1.17     12.8         7/4ms
review fixtures: M5-T1d-d3                   ok                 10.5   1143.1     10.0     1.16      8.5         0/0ms
review fixtures: M5-T1d                      ok                 14.5   1145.7     12.1     1.16     10.3         2/2ms
review fixtures: M5-T1-f1                    ok                 29.0   1386.3     26.4     1.17     22.4        17/3ms
review fixtures: M5-T1-f2                    ok                 11.0   1062.9      9.4
review fixtures: M5-T2a                      ok                 24.0   1084.7     19.3
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok                 21.8   1535.7     27.4     1.12     24.4         2/0ms
review fixtures: M5-T2d                      ok                  0.1   1085.0      0.1
review fixtures: M5-T2-f1                    ok                 23.1   1260.1     18.9     1.20     15.7       32/11ms
review fixtures: M5-T7b                      ok                  0.0   1085.2      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  2.3   1092.5      2.3     1.18      1.9         1/0ms
review fixtures: M6-F1                       ok                 13.5   1147.2     13.6     1.16     11.6         3/1ms
review fixtures: M6-F2                       ok                 17.1   1277.3     18.5     1.18     15.6         2/0ms
review fixtures: M6-F4                       ok                 23.2   1300.7     21.5     1.19     17.9        17/4ms
review fixtures: M6-F5                       ok                 26.5   1352.2     24.0     1.15     20.7         6/3ms
review fixtures: M6-F6                       ok                 24.6   1325.5     23.5     1.17     19.9       35/10ms
review fixtures: M6-F7                       ok                 13.7   1149.7     11.5     none     11.5         7/3ms
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok (memoized)       0.0        -        -
review fixtures: M6-flake7                   ok                 24.6   1328.2     21.2     1.15     18.3        30/9ms
review fixtures: M6-flake8                   ok                 21.7   1284.2     20.2     1.18     17.0         3/0ms
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok                 28.3   1527.9     30.3     1.12     26.9         3/0ms
review fixtures: M6-G4-r                     ok                 31.0   1406.3     28.1     1.21     23.2        14/3ms
review fixtures: M6-G4                       ok                 19.4   1216.0     17.3     1.14     15.1        24/7ms
review fixtures: M6-G5                       ok                  6.5   1101.6      6.0     none      6.0         0/0ms
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok                  0.6   1086.1      0.6     none      0.6         0/0ms
review fixtures: M6-P1-f1-p7                 ok                 28.5   1280.2     18.4     1.18     15.5         5/1ms
review fixtures: M6-P1-f1                    ok                 23.3   1329.5     21.0     1.15     18.1        23/6ms
review fixtures: M6-r12-f1                   ok                  0.3   1086.5      0.2     none      0.2         0/0ms
review fixtures: M6-S1-f2                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f4                    ok                 45.8   1429.7     16.7     1.13     14.7        15/2ms
review fixtures: M6-T1a                      ok                 31.3   1088.8     30.3
review fixtures: M6-T1b                      ok                 19.9   1220.6     16.7     1.22     13.7       35/14ms
review fixtures: M6-T1c                      ok                 23.0   1303.5     20.8     1.19     17.3        23/5ms
review fixtures: M6-T1d                      ok                 29.3   1513.5     26.3     1.22     21.6        14/3ms
review fixtures: M6-T1e                      ok                  9.7   1110.5      9.5     none      9.5         4/0ms
review fixtures: M6-T2a                      ok                 40.2   1592.4     28.5     1.19     23.9      115/45ms
review fixtures: M6-T2b                      ok                 14.0   1181.6     12.6     1.17     10.8        11/5ms
review fixtures: M6-T2c                      ok                 25.8   1228.5     18.2     1.22     14.9       55/24ms
review fixtures: M6-T2d                      ok                 33.6   1262.2     19.5     1.20     16.2       65/21ms
review fixtures: M6-T2f                      ok                 22.9   1375.1     20.7     1.17     17.6        10/1ms
review fixtures: M6-T2g                      ok                 20.6   1236.9     11.7     1.22      9.6       68/27ms
review fixtures: M6-T2h                      ok                  2.8   1092.5      2.8     1.18      2.3         1/0ms
review fixtures: M6-T3a                      ok                 19.4   1162.7     15.8     1.25     12.6        22/5ms
review fixtures: M6-T3b                      ok                 10.2   1130.9      9.0     none      9.0        11/3ms
review fixtures: M6-T4a                      ok                 18.7   1196.5     17.0     1.17     14.5        23/9ms
review fixtures: M6-T4b-f1                   ok                 30.7   1251.5     19.2     1.20     15.9       83/30ms
review fixtures: M6-T4b                      ok                 39.2   1375.4     38.4     1.17     32.6        14/5ms
review fixtures: M6-T4c                      ok                 25.6   1355.3     23.7     1.19     19.9         4/3ms
review fixtures: M6-T5                       ok                  3.0   1092.5      2.8     1.18      2.4         1/0ms
review fixtures: M6-T6                       ok                 40.4   1608.4     30.6     1.18     25.9       66/25ms
build of generated code                      ok                 38.3   1629.2     50.3
keys: the proof's reading of the reports     ok                 12.7   1132.5     12.0
conformance --profile quick                  ok                  2.8   1612.3      4.1
determinism check (extract, lean twice, cmp) ok                 63.1   1513.7    103.9
near-miss quick (11 programs, all compilers) ok                  2.7   1089.4      2.3
diff --profile quick, fixtures + generated   ok                 39.8   1590.8     92.0
evidence --all                               ok                 38.5   1251.7     77.5
coverage rule (achates coverage)             ok                  2.0   1793.2      1.0
licenses of the public fixtures (achates licenses check) ok                  4.8   1793.1      2.5
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok                 55.3   1026.5     22.7     none     22.7         0/0ms
gradle daemons                               accounting            -        -     19.4
the gate's own shell                         accounting            -        -    413.7
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.9  factor 1.06
  at    170.7  took   0.9  cpu   1.0  factor 1.22
  at    191.7  took   0.9  cpu   1.0  factor 1.18
  at    212.7  took   1.6  cpu   1.0  factor 1.22
  at    234.4  took   1.8  cpu   1.0  factor 1.19
  at    256.2  took   1.0  cpu   1.0  factor 1.24
  at    277.3  took   0.8  cpu   0.9  factor 1.12
  at    298.1  took   1.0  cpu   1.0  factor 1.22
  at    319.2  took   2.1  cpu   1.1  factor 1.32
  at    341.6  took   1.1  cpu   1.0  factor 1.21
  at    362.7  took   3.0  cpu   1.0  factor 1.19
  at    385.8  took   1.4  cpu   0.9  factor 1.13
  at    407.3  took   1.1  cpu   1.0  factor 1.21
  at    428.4  took   1.0  cpu   0.9  factor 1.17
  at    449.5  took   1.2  cpu   1.0  factor 1.19
  at    470.7  took   1.1  cpu   0.9  factor 1.15
  at    491.8  took   1.3  cpu   0.9  factor 1.17
  at    513.3  took   1.3  cpu   1.0  factor 1.19
  at    534.6  took   1.0  cpu   1.0  factor 1.18
  at    555.6  took   2.0  cpu   1.0  factor 1.20
  at    577.6  took   2.1  cpu   1.0  factor 1.22
  at    599.8  took   1.1  cpu   0.9  factor 1.14
  at    620.9  took   1.2  cpu   0.9  factor 1.17
  at    642.2  took   1.7  cpu   1.0  factor 1.25
  at    664.0  took   1.1  cpu   0.9  factor 1.16
  at    685.1  took   1.3  cpu   0.9  factor 1.15
  at    706.5  took   1.2  cpu   1.0  factor 1.18
  at    727.7  took   1.6  cpu   0.9  factor 1.09
  at    749.4  took   1.2  cpu   0.9  factor 1.17
  at    770.6  took   0.6  cpu   0.9  factor 1.10
  at    830.2  took   1.7  cpu   0.8  factor 1.00
total FAILED, over budget wall=830.2 budget=600 limit=1800.0 C=2590.1 f=1.00 judged=2590.1 Q=4/1 S=2400.0 (wall over the budget)
```
