# M6-T4b-f1: own affected deep after approval

Builder-trusted, lane T at 12 GB, 2026-10-20. The person directs this
approved branch's own affected deep, alone, under the plan's no-wait rule
(`plan/M6-tasks.md`, “M6-W<n>”). Round 1 approved at `67862a4f9` and the
limited merge round approved at `b5755b532`, recorded at `7a04a007c`.
No code or test is changed in this continuation. The review file remains
the reviewer's, and the run is recorded here for triage to publish later.

## Lane, merge and rule 5

First checks: nproc 4, cpuset `0,2,4,6`, memory.max `12884901888`,
cpu.max `400000 100000`. The starting branch was `7a04a007c`; main had
advanced from the previous merged snapshot `325f3d9a2` to `65ea3a18b`.
The preflight `git merge-tree --write-tree --name-only HEAD main`
exited 0 with tree `a7f795ac86ed2d253ccec88848a06498080a6b91` and no
conflicted file. Merge `2def0bee9` is that automatic tree, with no
resolution. Main adds no change to the reviewed trusted components or
the expected goldens. Its harness changes and records come with the merge.

Before the merge commit, one foreground
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`
passed, exit 0, W178.832 s. Its normal commit hook T0 passed:
`total ok wall=26.7 budget=60 limit=180.0 C=73.9 f=1.04 judged=70.5
Q=4/1 S=240.0`. No native-trace stop and no bypass.

Rule 5 is recorded in a separate commit after the merge. Read
`git diff main -- STATUS.md`: 26 added lines, no deleted line; every
added entry is this task's own planned row or history. Comparing main's
removals since `325f3d9a2` against the added lines found no restored
nonempty line. No union-driver cleanup was needed. The claim is added
under Tasks in progress. Item 11's foreground root command runs once
after that STATUS edit and before this record's commit.

Evidence: [preflight](m6-t4b-f1-deep/preflight.json),
[merge-tree](m6-t4b-f1-deep/merge-preflight.txt),
[STATUS diff](m6-t4b-f1-deep/status-after-merge.diff),
[rule-5 reading](m6-t4b-f1-deep/rule5-reading.json),
[root output](m6-t4b-f1-deep/merge-root.log),
[root result](m6-t4b-f1-deep/merge-root-result.json),
[merge hook](m6-t4b-f1-deep/merge-commit.log).

## Invocation

The one affected deep ran in the foreground, with bash pipefail:

```sh
DEEP_GENERATOR=later AFFECTED=1 make deep 2>&1 | tee docs/notes/m6-t4b-f1-deep/deep.log
```

A sampler recorded UTC time and `/proc/loadavg` at the start, every
600 seconds and at the end in `m6-t4b-f1-deep/load.txt`. It ended with
the foreground command. The deep includes the gate portion. The generator
row is `skipped (LATER)` under decision “M6-runs”, item 1(c).
No red row was rerun or repaired here; triage reads the red with its load.

Rule-5 commit validation: its required foreground root Gradle command
passed, exit 0, W158.180 s, with no native-trace stop.
[Output](m6-t4b-f1-deep/rule5-root.log) and
[timing](m6-t4b-f1-deep/rule5-root-result.json). The normal commit hook
runs T0 before committing this record; it is not bypassed.

## Result and triage handoff

**RED, pipeline/make exit 2, total FAILED.** This is one invocation on
`0a5274cd90bf545f06aaf869630a9f7bef251f4b`, from 23:22:59.531 to
23:32:49.063 UTC on 2026-10-20. The driver measured W589.532 s; the tier
printed W589.0 s, raw C2032.2, factor1.03, judged1967.3 CPU s, Q4/1.
Its printed deep budget/limit are 0/0; nothing was raised or changed.
Main remained `65ea3a18b1cd0efe509d077c7c83260547dcbd57` throughout.
This is a failed check, not a budget-only failure or a wall-limit end.

All **115 printed check rows** are below: **107 ok, one FAILED,
two cancelled, five skipped**, plus two accounting rows. Of the 87 printed
review-set rows, 84 passed, one failed and two were cancelled. The failed
row is `review fixtures: M3-T18` (W0.2 s):

```text
FAIL own-off-alias-store-params-borrowed: move() does not record its slot in movedSlots
FAIL own-off-alias-store-fresh-allocations: move() does not record its slot in movedSlots
patches: 103 java-patch entries, 103 patches parsed, 2 failure(s)
FAIL tools/patches.py
checkpatches --self-test: the pinned lines with exit 1 clean, an F2 note clean; 23 of 23 plants caught; 5 pins (4 not applicable, 1 harness error); 0 failure(s)
M3-T18 review set: 1 FAIL
```

That is the set's report, retained for triage; no cause is assigned and no
patch, test, fixture, comparison or product code is repaired here. The
`review fixtures: M4` and `M4-T2b` rows were cancelled. No row or whole tier
was rerun. No separate `make gate` repeats this failing gate portion.
The later affected `gradle deepTest`, deep conformance, deep differential
and deep near-miss steps did **not run** after the gate failure; there are
no passing deep results to claim for them. The printed generator row is
**skipped (LATER)**, as directed.

The completed gate rows include the root build, all 1,956 manifest and
10,108 Lean goldens, deterministic output for 1,373 fixtures (1,956 IR
and manifest documents and 11,093 package files), quick conformance,
quick differential (14,340/14,340 methods, 2,829,631 rows, all memoized,
zero mismatches/errors/timeouts/crashes), evidence (12,428 pass, zero
pending/fail, 87 stops), generated-code build and the task's own review
set (W22.9 s, C25.2, judged22.6 CPU s). These do not turn the failed
invocation into merge acceptance. Prior acceptance/gates and both code
approvals remain historical records; the review file is untouched.

The person requested a Done-line run record. It explicitly records RED
and the triage requirement before merge; it does not assert a green deep.
Earlier task records were moved intact from Tasks in progress to Earlier
branch validation. No session-authored change is made in `docs/reviews/`
or `docs/runs/`; main's automatic merge brought its own records.

## Load samples

The sampler was scheduled every 600 s with start/end samples. The run
ended before the first scheduled interval, so these are all samples:

```text
2026-10-20T23:22:59.533174+00:00 3.90 6.95 7.31 26/1262 48991
2026-10-20T23:32:49.063175+00:00 7.65 9.78 8.93 1/1152 421292
```

## Every printed row and probe reading

```text
tier deep: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.6        -        -
install the achates command                  ok                  0.2     none      0.5
achates fixtures lint                        ok                  0.5     none      1.3
achates fixtures build                       ok                  1.4     none      4.2
achates fixtures list                        ok                  0.7     none      1.8
no forbidden keyword in AchatesExec          ok                  0.0     none      0.0
mutation runner self-test                    ok                 34.4     none     52.7
deep verdict judge self-test                 ok                  0.6     none      1.1
make check-promise                           ok                  0.0     none      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1     none      0.0
review fixtures: M3-T18                      FAILED (1)          0.2     none      0.1
gradle build                                 ok                298.4     none      4.6
golden IR and Lean of the fixtures           ok                  3.1     none      5.3
JDK/Kotlin model closure (49 roots)          ok                  0.8     none      1.3
make check-roles                             ok                  1.4     none      0.7
review fixtures: C1-codecache-f1             ok                 25.1     none     24.8     1.09     22.6         9/7ms
review fixtures: C1-S4                       ok                  8.9     none      7.7     1.09      7.0         7/4ms
review fixtures: C1-S5-f1                    ok                 15.2     none     19.3     1.10     17.4         2/0ms
review fixtures: M0-T5                       ok                 10.1     none      9.5     1.06      8.9         3/4ms
review fixtures: M1-S1                       ok                 12.9     none     13.3     none     13.3         3/3ms
review fixtures: M1-T1d                      ok                 11.6     none     15.1
review fixtures: M1-T6                       ok                 19.3     none     19.7     1.10     17.8        10/7ms
review fixtures: M2-S1                       ok                 13.3     none     15.8
review fixtures: M2-T1a                      ok                 20.7     none     20.6
review fixtures: M2-T1d                      ok                 14.3     none     19.4
review fixtures: M2-T1e                      ok                 19.7     none     18.7
review fixtures: M2-T3b                      ok                 19.8     none     22.4     1.09     20.5       17/12ms
review fixtures: M2-T6a                      ok                 14.6     none     15.2     1.09     13.8        11/7ms
review fixtures: M3-D2spike                  ok                 23.6     none     24.4     1.14     21.3       19/16ms
review fixtures: M3-R2                       ok                 12.4     none     10.9     1.11      9.7       14/12ms
review fixtures: M3-S1                       ok                  9.6     none     10.8     none     10.8         8/6ms
review fixtures: M3-T11                      ok                 11.9     none     10.1     none     10.1        10/8ms
review fixtures: M3-T12                      ok                 62.9     none     20.3     1.10     18.3      113/83ms
review fixtures: M3-T13a                     ok                 35.3     none     28.4     1.03     27.5         8/4ms
review fixtures: M3-T1c                      ok                  9.7     none     14.4     1.09     13.1        13/9ms
review fixtures: M3-T3b                      ok                 47.0     none     35.1     1.11     31.4      106/78ms
review fixtures: M3-T3c                      ok                 23.7     none     21.6
review fixtures: M3-T4a                      ok                 24.8     none     24.6     1.06     23.1         5/4ms
review fixtures: M3-T6                       ok                 37.7     none     23.0     1.16     19.7      102/75ms
review fixtures: M4-F2                       ok                  5.0     none      4.9
review fixtures: M4-F4                       ok                  8.5     none      8.3
review fixtures: M4                          cancelled             -        -        -
review fixtures: M4-T15a                     ok                  3.4     none      3.5
review fixtures: M4-T15b                     ok                  4.7     none      4.7
review fixtures: M4-T16b                     ok                  3.6     none      3.6
review fixtures: M4-T16c                     ok                  9.5     none      7.8     1.09      7.1         6/4ms
review fixtures: M4-T16d                     ok                 18.3     none     14.6     none     14.6       23/18ms
review fixtures: M4-T1a                      ok                  2.9     none      2.9
review fixtures: M4-T1c                      ok                  4.0     none      3.8
review fixtures: M4-T1d                      ok                 12.1     none     12.1
review fixtures: M4-T1e                      ok                  5.3     none      5.6     none      5.6         5/4ms
review fixtures: M4-T2a                      ok                 11.3     none     10.2
review fixtures: M4-T2b                      cancelled             -        -        -
review fixtures: M4-T3a                      ok                 15.2     none     13.5     none     13.5       20/13ms
review fixtures: M4-T3b                      ok                  5.2     none      4.6     1.09      4.2         9/8ms
review fixtures: M4-T4a                      ok                 19.9     none     19.2     1.11     17.2       31/21ms
review fixtures: M4-T4b                      ok                 26.0     none     24.2     1.10     21.8       23/18ms
review fixtures: M4-T6                       ok                  9.0     none      9.3
review fixtures: M4-T8e                      ok                 14.4     none     13.6
review fixtures: M5-deeprow-f1               ok                 10.8     none      9.2     1.09      8.4         7/4ms
review fixtures: M5-diffmemo                 ok                 14.0     none     12.7     none     12.7        10/6ms
review fixtures: M5-F3a                      ok                 15.4     none     13.2     1.11     11.8       12/10ms
review fixtures: M5-F3b-f1                   ok                  3.3     none      3.0     none      3.0         2/1ms
review fixtures: M5-F3b-f2                   ok                 12.4     none     17.7     1.11     15.8       11/10ms
review fixtures: M5-F3b-f3                   ok                 21.6     none     23.9     1.11     21.4       31/23ms
review fixtures: M5-F3b                      ok                 23.9     none     23.0     1.09     21.0         6/5ms
review fixtures: M5-F4                       ok                 21.4     none     19.5
review fixtures: M5-t0warm                   ok                  5.0     none      2.3     none      2.3         6/3ms
review fixtures: M5-T10b-port                ok                 14.6     none     13.3     none     13.3       13/10ms
review fixtures: M5-T1a                      ok                 10.6     none      8.8     none      8.8         7/5ms
review fixtures: M5-T1b                      ok                  3.9     none      4.6     none      4.6         4/4ms
review fixtures: M5-T1c                      ok                 16.2     none     13.6     1.09     12.4       18/14ms
review fixtures: M5-T1d-d3                   ok                 11.3     none      9.2     none      9.2       16/13ms
review fixtures: M5-T1d                      ok                 14.3     none     12.0     1.09     10.9       15/12ms
review fixtures: M5-T1-f1                    ok                 26.6     none     25.3     1.10     22.8       15/12ms
review fixtures: M5-T1-f2                    ok                  9.5     none      8.5
review fixtures: M5-T2a                      ok                 19.5     none     18.8
review fixtures: M5-T2c                      ok                 29.6     none     27.5     1.09     25.0        13/9ms
review fixtures: M5-T2d                      ok                  4.8     none      4.0
review fixtures: M5-T2-f1                    ok                 18.8     none     18.6     1.14     16.3       16/13ms
review fixtures: M5-T7b                      ok                  0.0     none      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  2.1     none      2.0     none      2.0         2/1ms
review fixtures: M6-F1                       ok                 12.8     none     12.7     1.09     11.6       12/10ms
review fixtures: M6-F2                       ok                 18.4     none     17.8     1.10     16.0         9/7ms
review fixtures: M6-F4                       ok                 19.6     none     18.9     1.10     17.0        13/9ms
review fixtures: M6-G3                       ok                 26.0     none     28.6     1.03     27.7         1/0ms
review fixtures: M6-G5                       ok                  5.6     none      5.7     none      5.7         3/1ms
review fixtures: M6-P1-f1-mw                 ok                  0.7     none      0.6     none      0.6         1/0ms
review fixtures: M6-P1-f1-p7                 ok                 21.4     none     17.5     1.14     15.2       19/15ms
review fixtures: M6-P1-f1                    ok                 21.5     none     21.0     1.11     18.8         8/6ms
review fixtures: M6-T1a                      ok                 24.1     none     26.8
review fixtures: M6-T1b                      ok                 16.5     none     15.7     none     15.7       22/15ms
review fixtures: M6-T1d                      ok                 16.0     none     20.0     1.06     18.8         3/4ms
review fixtures: M6-T1e                      ok                 10.9     none     12.0     none     12.0         7/5ms
review fixtures: M6-T2a                      ok                 66.9     none     29.4     1.12     26.1      119/88ms
review fixtures: M6-T2d                      ok                 21.4     none     18.9     1.11     16.9       30/22ms
review fixtures: M6-T3a                      ok                  9.0     none      8.4     none      8.4        11/9ms
review fixtures: M6-T4a                      ok                 16.0     none     16.1     1.11     14.4       19/13ms
review fixtures: M6-T4b-f1                   ok                 22.9     none     25.2     1.11     22.6       30/18ms
review fixtures: M6-T4b                      ok                 30.0     none     46.7     1.03     45.2         1/0ms
review fixtures: M6-T5                       ok                  2.7     none      2.7     none      2.7         1/0ms
build of generated code                      ok                 40.0     none     57.6
keys: the proof's reading of the reports     ok                  9.8     none     12.4
conformance --profile quick                  ok                  3.6     none      5.1
determinism check (extract, lean twice, cmp) ok                 76.7     none    145.7
near-miss quick (11 programs, all compilers) ok                  3.0     none      5.0
diff --profile quick, fixtures + generated   ok                 59.9     none     90.7
evidence --all                               ok                 37.0     none     75.4
coverage rule (achates coverage)             ok                  2.9     none      2.7
licenses of the public fixtures (achates licenses check) ok                  4.2     none      3.3
generator at scale (9999 programs, fresh seed) skipped (LATER)        -        -        -
review fixtures, left-out paths and --deep   skipped (AFFECTED)        -        -        -
mutation analysis                            skipped (AFFECTED)        -        -        -
real-world corpora                           skipped (M7)          -        -        -
proof regression (make proofs)               skipped (M8)          -        -        -
gradle daemons                               accounting            -        -      4.8
the gate's own shell                         accounting            -        -    303.8
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at    123.3  took   1.2  cpu   0.9  factor 1.09
  at    144.5  took   1.1  cpu   0.9  factor 1.12
  at    165.7  took   3.7  cpu   1.0  factor 1.19
  at    189.5  took   3.6  cpu   1.3  factor 1.55
  at    213.1  took   1.8  cpu   0.9  factor 1.15
  at    235.0  took   0.7  cpu   0.8  factor 1.03
  at    255.7  took   1.1  cpu   0.9  factor 1.10
  at    276.8  took   0.8  cpu   0.9  factor 1.06
  at    297.7  took   1.1  cpu   0.9  factor 1.09
  at    318.9  took   1.2  cpu   0.9  factor 1.10
  at    340.1  took   2.3  cpu   0.9  factor 1.16
  at    362.4  took   1.0  cpu   0.9  factor 1.11
  at    383.5  took   0.9  cpu   0.9  factor 1.10
  at    404.5  took   1.1  cpu   0.9  factor 1.14
  at    425.6  took   1.3  cpu   0.9  factor 1.11
  at    446.9  took   1.0  cpu   0.9  factor 1.11
  at    468.0  took   1.1  cpu   0.9  factor 1.09
  at    489.1  took   1.2  cpu   0.9  factor 1.09
  at    510.4  took   1.7  cpu   0.9  factor 1.09
  at    532.1  took   1.0  cpu   0.8  factor 1.05
  at    553.2  took   1.0  cpu   0.9  factor 1.10
  at    574.2  took   1.0  cpu   0.9  factor 1.08
total FAILED wall=589.0 budget=0 limit=0.0 C=2032.2 f=1.03 judged=1967.3 Q=4/1 S=0.0
make: *** [Makefile:24: deep] Error 1
```

## Evidence and commit validation

[Full uncompressed output](m6-t4b-f1-deep/deep.log),
[exact table](m6-t4b-f1-deep/table.txt),
[driver result](m6-t4b-f1-deep/result.json),
[load samples](m6-t4b-f1-deep/load.txt),
[row census](m6-t4b-f1-deep/row-summary.json).
Rule-5 commit `0a5274cd9`'s normal hook T0 passed: W6.4 s, C7.9,
f1.03, judged7.7/240 CPU s; every row ok, no native-trace stop
([hook output](m6-t4b-f1-deep/rule5-commit.log)).

The required foreground root Gradle command runs once after the final
STATUS edit and before the run-record commit. Its result is appended
below. The normal pre-commit hook must still pass T0; it is never bypassed.

Final item-11 foreground command: PASS, exit 0, W0.560 s, up to date;
no native-trace stop. [Output](m6-t4b-f1-deep/final-root.log) and
[result](m6-t4b-f1-deep/final-root-result.json). No further STATUS edit
follows this required command. The final commit's hook decides T0.


## Second affected deep after review/M3-T18 (2026-10-21)

**PASS, pipeline/make exit 0, total ok.** This is the second invocation
explicitly requested by the person after the reviewer brought
`review/M3-T18` to the merged branch. The first RED run above and all its
evidence are retained unchanged. Starting HEAD was
`95d88c5eb4053c21e62785d8bcfe7b15cd132ec4`.

Prerequisites checked before claiming: the review first line is
`status: approved`; its section “review/M3-T18 at the merge” is committed
at `95d88c5eb`. The worktree began clean. Lane T is nproc 4, cpuset
`0,2,4,6`, memory.max `12884901888`, cpu.max `400000 100000`. No other
timed work was run beside the tier. Main is still
`65ea3a18b1cd0efe509d077c7c83260547dcbd57`, already merged before run 1.
`git merge-tree --write-tree HEAD main` exits 0 with tree
`b8433abbaaec93ef32ad02cac642524189f71091`; no merge was performed. HEAD
and main remain those revisions at the end. [Preflight](m6-t4b-f1-deep2/preflight.json)
and [merge-tree output](m6-t4b-f1-deep2/merge-preflight.txt).

The only deep invocation ran in the foreground with bash pipefail:

```sh
DEEP_GENERATOR=later AFFECTED=1 make deep 2>&1 | tee docs/notes/m6-t4b-f1-deep2/deep.log
```

A sampler recorded UTC time and `/proc/loadavg` at the start, every 600 s
and at the end, then joined before the foreground driver returned. Run:
00:51:24.736 to 01:14:47.038 UTC, 2026-10-21. Driver W1402.302 s; tier
W1401.7 s, raw C3846.7, f1.05, judged3632.4 CPU s, Q4/1. Deep prints
budget/limit/share 0/0/0; no budget, CPU share, limit, quiet probe or input
count changed. [Driver result](m6-t4b-f1-deep2/result.json).

All **145 check rows** are retained below: **140 ok (70 memoized), five
prescribed skips**, plus two accounting rows. All **113 review sets** pass
(68 memoized). `review/M3-T18` now passes, W0.1 s, C0.1; its plain form
reports all ok. This task's own review set is a retained passing memo row.
No failed/cancelled row, cap failure or limit end occurred. No red row was
rerun. This invocation includes the gate portion; no separate `make gate`
repeats it.

The checks the first run did not reach now complete:

- Affected `gradle deepTest`: PASS, W464.5 s. Judge: three modules (`own`,
  `emit`, `cli`), 18 entries, three files, 18 passing tests, exit 0;
  Gradle: `BUILD SUCCESSFUL in 7m 43s`.
- Affected deep conformance: PASS, W0.3 s, selects **0 of 125 operations**
  since main. No new deep operation cases were required.
- Affected deep differential: PASS, W459.7 s. **4,221 methods in 15 units**
  pass, **17,801,130 rows**, zero not modeled/errors/mismatches, zero
  JVM/model timeouts/crashes, zero model rows not run or stopped batches;
  zero memoized methods for this affected deep differential.
- Near-miss suite: PASS, W25.6 s, seed **1792545260**, 50 programs across
  javac, ECJ and kotlinc; 150 exact-code rejections, 5,310 accepted
  controls/support methods, zero failures or memoized compiler variants.

Generator: **skipped (LATER)**, as directed. Full review-set
`--deep`/left-out-path route and mutation analysis: **skipped (AFFECTED)**;
corpora/proof regression retain their M7/M8 skips. The reviewer's separately
routed stale full-`--deep` pins are not rerun by this route.

The gate portion also passes all 1,956 IR and manifest goldens and 10,108
Lean goldens; determinism on 1,373 fixtures (1,956 IR, 1,956 manifests and
11,093 package files); quick differential (14,340 methods, 2,829,631 rows,
all methods memoized, zero mismatches/errors/timeouts/crashes); evidence
(12,428 pass, zero pending/fail, 87 stops). No product code, fixture,
comparison, promise, docs/reviews or docs/runs record is edited here.

STATUS moves the completed reviewer handoff intact into this task's earlier
history and adds the successful second run under Done. Run 1's RED Done
line remains dated and intact. The required foreground item-11 root Gradle
command follows the final STATUS edit; its result is appended below. The
ordinary commit hook must pass T0; no hook is bypassed.

### Second-run load samples

```text
2026-10-21T00:51:24.736077+00:00 2.47 2.95 4.54 3/1415 377
2026-10-21T01:01:24.736374+00:00 5.59 8.08 7.12 5/1678 349301
2026-10-21T01:11:24.737069+00:00 10.41 8.25 7.40 213/1751 381522
2026-10-21T01:14:47.037812+00:00 5.65 7.88 7.50 2/1294 393098
```

### Second-run complete table and probe readings

```text
tier deep: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.6        -        -
install the achates command                  ok                  0.2     none      0.5
achates fixtures lint                        ok                  0.4     none      1.2
achates fixtures build                       ok                  1.5     none      4.2
achates fixtures list                        ok                  0.6     none      1.8
no forbidden keyword in AchatesExec          ok                  0.0     none      0.0
mutation runner self-test                    ok                 19.2     none     48.3
deep verdict judge self-test                 ok                  0.3     none      1.0
make check-promise                           ok                  0.0     none      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1     none      0.0
gradle build                                 ok (memoized)       0.0        -        -
golden IR and Lean of the fixtures           ok                  3.2     none      5.2
JDK/Kotlin model closure (49 roots)          ok                  0.8     none      1.3
make check-roles                             ok                  1.7     none      0.8
review fixtures: C1-codecache-f1             ok (memoized)       0.0        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok (memoized)       0.0        -        -
review fixtures: C1-S5-f1                    ok                 30.9     none     20.5     1.20     16.9       89/40ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 25.1     none     13.8     1.41      9.8       69/26ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                 25.6     none     16.2
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok                 13.6     none     16.1
review fixtures: M2-T1a                      ok                 33.0     none     22.5
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                 18.9     none     19.5
review fixtures: M2-T1e                      ok                 20.7     none     19.5
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok                 17.5     none     15.6     1.15     13.5        20/5ms
review fixtures: M3-D2spike                  ok                 56.0     none     26.1     1.20     21.6      107/26ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                 10.2     none     11.2     none     11.2        13/3ms
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok                 70.7     none     21.0     1.14     18.3      129/31ms
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.1     none      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                 10.9     none     19.9
review fixtures: M3-T1c                      ok                 21.2     none     15.2     1.22     12.4       47/11ms
review fixtures: M3-T3a                      ok                 12.6     none     12.3
review fixtures: M3-T3b                      ok                 60.2     none     35.4     1.18     30.0      150/46ms
review fixtures: M3-T3c                      ok                 23.3     none     21.9
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok                 36.1     none     23.2     1.41     16.4      122/50ms
review fixtures: M4-F2                       ok                  4.7     none      4.9
review fixtures: M4-F4                       ok                  8.5     none      8.4
review fixtures: M4                          ok                 10.0     none     10.0
review fixtures: M4-T15a                     ok                  3.5     none      3.4
review fixtures: M4-T15b                     ok                  4.6     none      4.5
review fixtures: M4-T16b                     ok                  3.6     none      3.6
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  2.8     none      2.6
review fixtures: M4-T1c                      ok                  4.2     none      3.8
review fixtures: M4-T1d                      ok                 12.1     none     12.0
review fixtures: M4-T1e                      ok (memoized)       0.0        -        -
review fixtures: M4-T2a                      ok                  9.6     none      9.4
review fixtures: M4-T2b                      ok                 65.8     none     65.6
review fixtures: M4-T3a                      ok                 25.9     none     14.2     1.20     11.7        35/7ms
review fixtures: M4-T3b                      ok                  5.2     none      4.8     1.15      4.2         8/1ms
review fixtures: M4-T4a                      ok (memoized)       0.0        -        -
review fixtures: M4-T4b                      ok (memoized)       0.0        -        -
review fixtures: M4-T6                       ok                  8.7     none      9.1
review fixtures: M4-T8e                      ok                 14.4     none     13.7
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok                 36.0     none     14.2     1.22     11.6       72/18ms
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                 19.3     none     17.5
review fixtures: M5-t0warm                   ok                  5.5     none      2.3     1.15      2.0         8/1ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok (memoized)       0.0        -        -
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok (memoized)       0.0        -        -
review fixtures: M5-T1d-d3                   ok                 11.7     none      9.1     none      9.1        14/4ms
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  8.9     none      8.3
review fixtures: M5-T2a                      ok                 20.6     none     18.9
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok (memoized)       0.0        -        -
review fixtures: M5-T2d                      ok                  4.4     none      3.9
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok (memoized)       0.0        -        -
review fixtures: M5-T8-f1                    ok                  2.1     none      2.1     1.15      1.8         1/0ms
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
review fixtures: M6-T1a                      ok                 25.4     none     27.3
review fixtures: M6-T1b                      ok (memoized)       0.0        -        -
review fixtures: M6-T1d                      ok (memoized)       0.0        -        -
review fixtures: M6-T1e                      ok (memoized)       0.0        -        -
review fixtures: M6-T2a                      ok                 40.5     none     29.2     1.20     24.2      100/44ms
review fixtures: M6-T2d                      ok (memoized)       0.0        -        -
review fixtures: M6-T3a                      ok                 26.9     none      9.1     1.25      7.2       59/14ms
review fixtures: M6-T4a                      ok (memoized)       0.0        -        -
review fixtures: M6-T4b-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T4b                      ok (memoized)       0.0        -        -
review fixtures: M6-T5                       ok (memoized)       0.0        -        -
build of generated code                      ok                 38.8     none     58.3
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  2.9     none      4.9
determinism check (extract, lean twice, cmp) ok                 79.6     none    152.9
near-miss quick (11 programs, all compilers) ok                  0.9     none      1.2
diff --profile quick, fixtures + generated   ok                 48.2     none     94.3
evidence --all                               ok                 35.9     none     75.7
coverage rule (achates coverage)             ok                  1.8     none      2.7
licenses of the public fixtures (achates licenses check) ok                  2.8     none      3.1
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok                 51.7     none     21.7     none     21.7         0/0ms
gradle deepTest (affected since main)        ok                464.5     none      2.9
conformance --profile deep --affected        ok                  0.3     none      0.8
diff --profile deep --affected               ok                459.7     none   1477.9
generator at scale (9999 programs, fresh seed) skipped (LATER)        -        -        -
review fixtures, left-out paths and --deep   skipped (AFFECTED)        -        -        -
near-miss suite (50 programs, fresh seed)    ok                 25.6     none     46.5
mutation analysis                            skipped (AFFECTED)        -        -        -
real-world corpora                           skipped (M7)          -        -        -
proof regression (make proofs)               skipped (M8)          -        -        -
gradle daemons                               accounting            -        -   1084.2
the gate's own shell                         accounting            -        -    110.3
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at    100.9  took   1.5  cpu   0.9  factor 1.14
  at    122.4  took   1.7  cpu   0.9  factor 1.17
  at    144.2  took   1.7  cpu   1.0  factor 1.18
  at    166.0  took   2.2  cpu   1.1  factor 1.30
  at    188.2  took   2.0  cpu   1.1  factor 1.41
  at    210.3  took   1.8  cpu   1.0  factor 1.20
  at    232.1  took   1.1  cpu   1.0  factor 1.20
  at    253.3  took   3.5  cpu   1.0  factor 1.25
  at    276.8  took   2.6  cpu   1.0  factor 1.22
  at    299.5  took   1.8  cpu   0.9  factor 1.15
  at    321.3  took   1.1  cpu   0.9  factor 1.13
  at    342.5  took   1.0  cpu   0.9  factor 1.08
  at    363.5  took   1.2  cpu   0.8  factor 1.06
  at    384.8  took   0.6  cpu   0.8  factor 1.05
total ok wall=1401.7 budget=0 limit=0.0 C=3846.7 f=1.05 judged=3632.4 Q=4/1 S=0.0
```

[Full uncompressed output](m6-t4b-f1-deep2/deep.log),
[exact table](m6-t4b-f1-deep2/table.txt),
[row census](m6-t4b-f1-deep2/row-summary.json),
[load samples](m6-t4b-f1-deep2/load.txt).

### Second-run commit validation

The required item-11 foreground root command
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`
passed, exit 0, W2.729 s, quiet; no native-trace stop.
[Output](m6-t4b-f1-deep2/final-root.log) and
[result](m6-t4b-f1-deep2/final-root-result.json). STATUS is unchanged since
that command (the result records its before/after SHA-256). The normal
pre-commit hook runs `make t0` and decides the record commit; it is never
bypassed. No push or new review request is made.

Evidence preservation: the captured stdout is byte for byte. The full
staged `git diff --check` reports nine trailing-space lines emitted by
the passing review/license probes in `deep2/deep.log`; they are retained
as raw evidence. The authored STATUS/note diff had no whitespace report.
