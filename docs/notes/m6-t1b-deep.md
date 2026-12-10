# M6-T1b: affected deep alone, 2026-10-20

The continuation starts at round 2's approval, `022d0bb67`, with no finding.
The module, R12 and R6 acceptance and the once-only lane-T gate are already
green in `m6-t1b-acceptance-20261020.md`, `m6-t1b-f1.md` and
`m6-t1b-round2-gate.md`. No other approved trusted branch is waiting, so this
member runs its own affected deep, by `plan/M6-tasks.md`, "M6-W<n>".

Lane T checked first: nproc 4, cpuset `0,2,4,6`, memory.max `12884901888`
(12 GiB). The person's instruction reserves the lane for this run, with
nothing else timed beside it. All long commands run in the foreground.
No limit, cap, count, profile, probe or comparison changes.

## Main and rule 5

Main advanced from the last merged `afb69cb3e` to `174d5acb8`.
`git merge-tree --write-tree --name-only HEAD main` exited 0 and reported
tree `4ab726bab5a329447cd56f6cfb4f2d482d20b0f8`, with no conflicting path.
The merge commit `3639c10cb` is git's automatic result without a resolution.
Its item 11 command passed quietly, exit 0, W165.669 s. Its normal T0 hook
passed: W23.9/180 s, C44.6/f1.00 = judged44.6/240 CPU s, Q4/1, all rows ok.
No native-trace stop occurred.

Read `git diff main -- STATUS.md` after the merge. Its two hunks add only
this branch's three reviewer records and its gate Done line and table. No
line removed on main came back, so nothing needs removing. Main's header,
task list, waiting lines and other tasks' records remain its own. The exact
diff is `m6-t1b-deep/status-after-merge.diff`. This reading and the deep's
claim are committed separately from the merge. Before that commit, item 11
passed quietly once: exit 0, W156.988 s, no native-trace stop. Its normal
T0 hook decides the commit.

Before each commit following a STATUS edit, item 11's command runs once:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`. Its outputs
and timing/exit records are retained in `m6-t1b-deep/`. Each normal hook
must pass `make t0`; none is bypassed.

## Invocation and record

The foreground supervisor `m6-t1b-deep/run.py` checks the lane again,
requires a clean committed tree with main as an ancestor, and invokes:

```sh
DEEP_GENERATOR=later AFFECTED=1 make deep 2>&1 | tee docs/notes/m6-t1b-deep/deep.log
```

The shell uses `pipefail`, preserving a failure of `make`. The supervisor
samples `/proc/loadavg` with UTC time at the start, every 600 seconds while
the command runs, and at its end, into `m6-t1b-deep/load.txt`. It records the
exact heads, times and exit in `deep-result.json`. The generator row is
`skipped (LATER)`, by decision "M6-runs", item 1 (c). Any red row is recorded
once for triage; this continuation neither reruns nor repairs it.

The review file's last change stays the reviewer's. This continuation writes
no `docs/reviews/` or `docs/runs/` file; triage records the deep in its own
run record later.

## Completed run

The separate rule-5 commit is `24d6b7a8f`; its normal T0 hook passed:
W6.3/180 s, C7.7/f1.01 = judged7.6/240 CPU s, Q4/1, every row ok. The
hook's complete log is `m6-t1b-deep/rule5-commit.log`.

The one foreground deep ran on `24d6b7a8fed532eb92e86e05ea90dd277f61a715`,
with main `174d5acb8602d90d68bd98fecc4ec11d7cee23a9` as an ancestor,
18:53:03–19:12:43 UTC: **PASS, exit 0, total ok**. Wrapper wall time was
1180.092 s; the tier reported W1179.5 s, C3340.4, f1.02, judged3268.5 CPU s,
Q4/1. Deep has no tier budget or wall limit (`budget=0`, `limit=0.0`);
its printed share of zero is not a T0 or gate budget failure. The printed
judged CPU is authoritative; the displayed factor is rounded.

All 136 check rows / 109 review sets are ok, 24 memoized. Five rows are
planned skips; two rows account for daemons and the shell. No red row,
set-cap failure, cancellation, wall-limit end or new native-trace stop
occurred. No tier or result was rerun or repaired.

- Affected modules: `cli`, `emit`, `kotlin`, `own`; Gradle successful in
  7m27s, and the verdict judge reports 4 modules, 18 selected entries,
  4 worker files, 18 passing tests, exit 0, ok.
- Deep conformance: 0 of 125 operations affected.
- Deep differential: 4221/4221 methods in 15 units, 17801130 rows,
  zero mismatches, JVM/model timeouts, crashes, stopped batches or unrun
  rows; all 4221 method results memoized.
- Generator at scale: **skipped (LATER)**, exactly as instructed.
- Fresh near-miss suite: seed `1792523538`, 50 programs under all three
  compilers, 150 exact-code rejections and 5346 accepted control/support
  methods, no memoized compiler variants, zero failures.
- The gate portion: all 1945 IR documents and manifests and 10053 Lean
  modules equal; deterministic 1945 IR, 1945 manifests and 11030 package
  files in two runs; quick differential 14227/14227 methods in 1363 units,
  2815329 rows, zero mismatches or timeouts, all memoized. Evidence
  12390/12390 judgments pass, 87 stop judgments. The task's review set
  passes all 76 checks, zero skipped.

The ordinary native-trace report from pre-deep item 11 remains 60/60, no
failures/errors/skips (42.062 s). The gate's guard plants passed 2/2
(120.824 s). Their unchanged XML reports are retained as `native-test.xml`
and `native-gateTest.xml` beside the log.

### Load samples

Start, every 600 seconds, and end, from `m6-t1b-deep/load.txt`:

```text
2026-10-20T18:53:03.663202+00:00	start	4.96 5.91 4.86 3/1513 64237
2026-10-20T19:03:03.663783+00:00	600s	6.51 9.32 7.59 2/1343 473082
2026-10-20T19:12:43.753334+00:00	end	5.35 5.21 6.02 1/1364 534725
```

The run ended before a second 600-second interval elapsed. Main still names
the same head after the deep. `docs/reviews/M6-T1b.md` is byte for byte its
round-2 approval at `022d0bb67`; its last change stays the reviewer's.
STATUS now has the completed result under Done, with the three reviewer
history lines moved there verbatim and the active deep claim removed.

### Complete table

Every printed row, including skips, accounting, probe readings and total;
also retained separately as `m6-t1b-deep/deep-table.txt`:

```text
tier deep: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.5        -        -
install the achates command                  ok                  0.2     none      0.5
achates fixtures lint                        ok                  0.5     none      1.2
achates fixtures build                       ok                  2.1     none      4.3
achates fixtures list                        ok                  1.4     none      1.9
no forbidden keyword in AchatesExec          ok                  0.0     none      0.0
mutation runner self-test                    ok                 36.1     none     54.2
deep verdict judge self-test                 ok                  0.6     none      1.2
make check-promise                           ok                  0.0     none      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1     none      0.0
gradle build                                 ok                321.9     none      4.5
golden IR and Lean of the fixtures           ok                  2.8     none      5.3
JDK/Kotlin model closure (49 roots)          ok                  0.9     none      1.3
make check-roles                             ok                  0.9     none      0.4
review fixtures: C1-codecache-f1             ok                 26.5     none     24.3     1.16     20.9        14/2ms
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok                  8.8     none      7.8     1.09      7.1         1/0ms
review fixtures: C1-S5-f1                    ok                 16.3     none     18.9     none     18.9         0/0ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 10.3     none     10.2     1.11      9.1         2/0ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                 24.3     none     29.0
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 21.7     none     19.2     1.14     16.8         9/4ms
review fixtures: M2-S1                       ok                 22.0     none     25.5
review fixtures: M2-T1a                      ok                 22.0     none     20.4
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                 15.7     none     20.5
review fixtures: M2-T1e                      ok                 18.5     none     20.2
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 24.1     none     23.1     1.14     20.1        19/4ms
review fixtures: M2-T6a                      ok                 11.3     none     12.3     none     12.3         8/0ms
review fixtures: M3-D2spike                  ok                 20.0     none     21.6     1.10     19.6        14/4ms
review fixtures: M3-R2                       ok                 14.6     none     11.0     1.08     10.2        16/1ms
review fixtures: M3-S1                       ok                  9.7     none     10.9     none     10.9         7/1ms
review fixtures: M3-T11                      ok                 12.2     none     10.2     1.11      9.2         6/0ms
review fixtures: M3-T12                      ok                 46.2     none     20.4     1.02     20.0        15/4ms
review fixtures: M3-T13a                     ok                 42.8     none     27.6     1.10     25.1       67/32ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.3     none      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                 17.7     none     38.5
review fixtures: M3-T1c                      ok                 10.4     none     14.4     none     14.4         7/1ms
review fixtures: M3-T3a                      ok                 11.3     none     12.5
review fixtures: M3-T3b                      ok                 30.5     none     19.9     1.02     19.5        10/0ms
review fixtures: M3-T3c                      ok                 28.0     none     24.2
review fixtures: M3-T4a                      ok                 26.0     none     23.7     1.14     20.8        10/4ms
review fixtures: M3-T6                       ok                 19.4     none     21.9     1.10     19.9         2/0ms
review fixtures: M4-F2                       ok                  5.8     none      5.4
review fixtures: M4-F4                       ok                 12.8     none     10.9
review fixtures: M4                          ok                  6.7     none      6.0
review fixtures: M4-T15a                     ok                  3.6     none      3.5
review fixtures: M4-T15b                     ok                  4.7     none      4.7
review fixtures: M4-T16b                     ok                  4.0     none      3.8
review fixtures: M4-T16c                     ok                  9.8     none      7.9     1.09      7.2         4/0ms
review fixtures: M4-T16d                     ok                 14.5     none     13.3     1.07     12.4         2/0ms
review fixtures: M4-T1a                      ok                  3.1     none      3.0
review fixtures: M4-T1c                      ok                  6.5     none      6.1
review fixtures: M4-T1d                      ok                 12.1     none     11.9
review fixtures: M4-T1e                      ok                  6.2     none      5.8     none      5.8         4/1ms
review fixtures: M4-T2a                      ok                 14.8     none     13.1
review fixtures: M4-T2b                      ok                 20.2     none     18.9
review fixtures: M4-T3a                      ok                 14.3     none     12.6     1.09     11.5         4/1ms
review fixtures: M4-T3b                      ok                  4.3     none      4.7     none      4.7         2/1ms
review fixtures: M4-T4a                      ok                 17.4     none     18.8     1.16     16.2        11/2ms
review fixtures: M4-T4b                      ok                 20.1     none     19.9     1.02     19.5         1/0ms
review fixtures: M4-T6                       ok                 17.8     none     17.9
review fixtures: M4-T8e                      ok                 16.5     none     14.4
review fixtures: M5-deeprow-f1               ok                 11.1     none      9.2     none      9.2         6/1ms
review fixtures: M5-diffmemo                 ok                 15.2     none     12.8     1.08     11.8        16/1ms
review fixtures: M5-F3a                      ok                 12.8     none     11.9     1.07     11.0         1/0ms
review fixtures: M5-F3b-f1                   ok                  4.1     none      3.1     none      3.1         1/0ms
review fixtures: M5-F3b-f2                   ok                 13.3     none     18.0     1.08     16.7        14/1ms
review fixtures: M5-F3b-f3                   ok                 21.3     none     22.9     1.13     20.2        26/8ms
review fixtures: M5-F3b                      ok                 49.3     none     22.7     1.17     19.2       83/21ms
review fixtures: M5-F4                       ok                 24.7     none     23.8
review fixtures: M5-t0warm                   ok                  4.2     none      2.3     none      2.3         2/1ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok                 14.6     none     13.4     none     13.4        10/1ms
review fixtures: M5-T1a                      ok                 11.0     none      8.8     1.09      8.1         3/0ms
review fixtures: M5-T1b                      ok                  4.6     none      4.7     none      4.7         3/0ms
review fixtures: M5-T1c                      ok                 15.5     none     13.6     1.07     12.6         7/3ms
review fixtures: M5-T1d-d3                   ok                 10.5     none      9.3     1.11      8.3         8/0ms
review fixtures: M5-T1d                      ok                 13.1     none     11.9     1.08     11.0        12/0ms
review fixtures: M5-T1-f1                    ok                 55.5     none     26.2     1.10     23.7      106/27ms
review fixtures: M5-T1-f2                    ok                 14.7     none     11.8
review fixtures: M5-T2a                      ok                 41.2     none     37.8
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok                 25.4     none     26.5     1.02     25.9         4/0ms
review fixtures: M5-T2d                      ok                  5.0     none      4.1
review fixtures: M5-T2-f1                    ok                 21.7     none     18.5     1.13     16.3        21/4ms
review fixtures: M5-T7b                      ok                  0.0     none      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  2.0     none      2.1     none      2.1         0/0ms
review fixtures: M6-F1                       ok                 13.0     none     12.8     none     12.8         8/1ms
review fixtures: M6-F2                       ok                 18.9     none     17.8     none     17.8         8/1ms
review fixtures: M6-F4                       ok                 18.8     none     18.4     1.09     16.8         3/1ms
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok                 40.3     none     29.2     1.10     26.5       57/28ms
review fixtures: M6-G5                       ok                  6.0     none      5.7     1.09      5.2         1/0ms
review fixtures: M6-P1-f1-mw                 ok                  0.6     none      0.6     none      0.6         0/0ms
review fixtures: M6-P1-f1-p7                 ok                 22.8     none     17.2     1.16     14.8        16/2ms
review fixtures: M6-P1-f1                    ok                 21.0     none     20.6     1.09     18.8         4/1ms
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-T1a                      ok                 19.7     none     22.4
review fixtures: M6-T1b                      ok                 18.7     none     16.0     1.09     14.7         8/1ms
review fixtures: M6-T2d                      ok                 19.8     none     18.6     1.07     17.3         7/3ms
review fixtures: M6-T3a                      ok                  8.3     none      8.4     1.11      7.5         7/0ms
review fixtures: M6-T4a                      ok                 18.3     none     15.3     1.13     13.4        25/8ms
review fixtures: M6-T4b                      ok                 31.4     none     41.8     1.10     37.9        13/4ms
review fixtures: M6-T5                       ok                  3.0     none      2.8     none      2.8         2/1ms
build of generated code                      ok                 36.5     none     57.7
keys: the proof's reading of the reports     ok                 10.4     none     13.0
conformance --profile quick                  ok                  2.4     none      5.0
determinism check (extract, lean twice, cmp) ok                 67.7     none    140.6
near-miss quick (11 programs, all compilers) ok                  3.0     none      4.8
diff --profile quick, fixtures + generated   ok                 33.5     none     85.3
evidence --all                               ok                 28.1     none     71.9
coverage rule (achates coverage)             ok                  3.4     none      2.8
licenses of the public fixtures (achates licenses check) ok                  4.9     none      3.2
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok                 51.7     none     21.9     none     21.9         0/0ms
gradle deepTest (affected since main)        ok                448.5     none      2.9
conformance --profile deep --affected        ok                  0.3     none      0.8
diff --profile deep --affected               ok                 71.3     none    247.1
generator at scale (9999 programs, fresh seed) skipped (LATER)        -        -        -
review fixtures, left-out paths and --deep   skipped (AFFECTED)        -        -        -
near-miss suite (50 programs, fresh seed)    ok                 24.6     none     45.0
mutation analysis                            skipped (AFFECTED)        -        -        -
real-world corpora                           skipped (M7)          -        -        -
proof regression (make proofs)               skipped (M8)          -        -        -
gradle daemons                               accounting            -        -      3.8
the gate's own shell                         accounting            -        -   1300.5
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at    119.8  took   1.0  cpu   0.9  factor 1.14
  at    140.8  took   0.8  cpu   0.9  factor 1.15
  at    161.7  took   1.5  cpu   0.9  factor 1.12
  at    183.3  took   1.3  cpu   0.9  factor 1.10
  at    204.6  took   1.0  cpu   0.9  factor 1.11
  at    225.7  took   0.9  cpu   0.9  factor 1.10
  at    246.6  took   1.5  cpu   0.9  factor 1.10
  at    268.3  took   3.7  cpu   0.9  factor 1.17
  at    292.0  took   4.0  cpu   1.0  factor 1.22
  at    316.1  took   1.3  cpu   0.9  factor 1.09
  at    337.4  took   1.2  cpu   0.9  factor 1.14
  at    358.6  took   0.8  cpu   0.8  factor 1.02
  at    379.5  took   1.5  cpu   0.9  factor 1.16
  at    401.0  took   1.9  cpu   0.9  factor 1.13
  at    423.0  took   0.9  cpu   0.9  factor 1.07
  at    443.9  took   1.2  cpu   0.9  factor 1.08
  at    465.2  took   1.2  cpu   0.9  factor 1.11
  at    486.4  took   1.0  cpu   0.9  factor 1.09
  at    507.5  took   1.1  cpu   0.9  factor 1.13
  at    528.6  took   1.3  cpu   0.9  factor 1.13
  at    549.9  took   1.0  cpu   0.9  factor 1.09
  at    571.0  took   0.8  cpu   0.8  factor 1.04
total ok wall=1179.5 budget=0 limit=0.0 C=3340.4 f=1.02 judged=3268.5 Q=4/1 S=0.0
```

## Final record checks

After the final STATUS edit, item 11 ran once in the foreground, quietly:
exit 0, W0.454 s (`final-item11.json` and `final-item11.log` beside the
other data). The review file remains unchanged from `022d0bb67`; the three
reviewer STATUS lines were moved verbatim. Only this task's STATUS records
and its notes changed after the automatic merge. No product, fixture,
reviewer pin, comparison, budget or limit was edited. The normal pre-commit
hook's `make t0` decides the final record commit; no hook is bypassed.
