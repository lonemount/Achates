# M5-T2-f1: own affected deep after round 2

Builder-trusted, 2026-10-20. Round 2 approved at `746809ce2`. No other trusted
branch is approved and waiting, so this is the task's own affected deep
(plan/M6-tasks.md, M6-W<n>; decision M6-runs item 1 (a)).

## Lane, merge and rule 5

Checked before any timed work: **nproc 4**, cpuset **0,2,4,6**, memory.max
**12884901888** (12 GiB), CPU quota **400000/100000**, Q4/1. Nothing else timed
beside this session. Resource metadata: `m5-t2f1-deep/preflight.json`.

`main` moved from the last merged base `2e6307c69` to `4375df17f`
(the two merges named in the brief). `git merge-tree --write-tree HEAD main`
exited 0 without a conflict, tree `fe2efae803ddc2f8ee1a2b14eb1fac6fe58fd387`.
`git merge main` completed as **`e99858ea4`**, with no manual resolution.
Before that merge, foreground `make t0` passed: W7.6/60 s, C9.0 CPU s,
f1.02, judged8.8/240 CPU s, Q4/1, all nine check rows ok.

Rule 5: read `git diff main -- STATUS.md`. Main since `2e6307c69` adds records
and removes no STATUS line (checked the deleted lines of its diff separately),
so there is no resurrected line to remove. The branch differences retain this
task's CF6 amendment, implementation, acceptance and review history. Main's
records and the M6 token stay. The reading and current task claim were committed
on their own before the deep as **`4575a6755`**. Its ordinary pre-commit hook
passed `make t0`: all nine check rows ok, W8.2/60 s, C9.9 CPU s, f1.00,
judged9.9/240 CPU s, Q4/1, exit 0. Full local diff: `build/m5-t2f1-deep/rule5-status.diff`.

Decision M4-S3 item 11's command ran once in the foreground after the STATUS
edit and before that commit:

```sh
./gradlew -q -Pachates.t0=true test :frontend:cli:installDist
```

**PASS, exit 0**, W157.515 s. Log and shell timing:
`m5-t2f1-deep/root-rule5.log`, status `root-rule5.exit`. Quiet success, no
MutationNativeTraceTest stop. The shell's CPU covers the launcher, so it is
not used as the suite's CPU total.

The ordinary pre-commit hook's `make t0` decides every commit. A stop only in
MutationNativeTraceTest is recorded as another known occurrence; no hook is
bypassed. No new API/spec behavior is inferred here; the implementation's
inspection records remain in `m5-t2-f1.md` and `m5-t2-f1-round2.md`.

## Invocation and result

Once, in the foreground on **`4575a6755`**, with `main` **`4375df17f`**
an ancestor (both full revisions in `m5-t2f1-deep/run.json`):

```sh
DEEP_GENERATOR=later AFFECTED=1 make deep 2>&1 | tee docs/notes/m5-t2f1-deep/deep.log
```

The foreground driver preserves the pipeline's status with `pipefail`, samples
`/proc/loadavg` with UTC time at the start, every 600 seconds and at completion
into `m5-t2f1-deep/load.txt`, and waits for the command to finish. The generator
row is **skipped (LATER)** by decision M6-runs item 1 (c), using the merged
switch; the near-miss row still runs. No red row is rerun or repaired here.
Every row, the load samples and the final result are recorded below.

The review file's last change remains the reviewer's, approved. No review or
run record is written by this continuation; triage publishes the run next.


## Result and acceptance

**PASS, `total ok`, exit 0.** Started 2026-10-20T05:23:13.609956+00:00;
finished 2026-10-20T05:45:14.425620+00:00. Tier W**1320.2 s**;
outer foreground driver W**1320.816 s**. C**3908.7 CPU s**, f**1.01**,
judged**3850.9 CPU s**, Q4/1. The deep tier prints budget=0 and limit=0;
its complete table is below, with no limit or cap changed.

**135 check rows: 130 ok (22 memoized), 5 skipped; none red.** All **102 review
sets** ok, including this task's **40 ok, 0 failed** (21.3 s wall, 18.1 CPU s,
f1.10, judged16.4 CPU s). No review set over its cap. No rerun, repair, stall,
wall-limit stop or MutationNativeTraceTest occurrence in this run.

The gate portion ran fresh as the deep command specifies. The prior standalone
lane-T gate remains `m5-t2-f1-round2-gate.md` (124 rows, all ok); no separate
gate is repeated by this continuation. The deep's acceptance outputs include:

- Fixture lint: **1,248 valid, 0 errors**. Goldens: **1,910 IR documents**, **1,910
  manifests** and **9,870 Lean modules** equal, none missing or failing.
- Evidence: **12,312 judged, 12,312 pass**, 0 pending/fail; **1,910 saved results
  equal**, none stale, different or missing.
- Affected Gradle deep selection since main: CLI, emit, IR, lift, own and
  structure; **6 modules, 49 selected entries, 6 worker files, 87 passing tests**,
  Gradle exit 0 and verdict judge **ok**. W677.3 s for the step. The per-step
  Gradle CPU column is the launcher, not the entire suite's CPU.
- Deep conformance: **0 of 125 operations affected**, exit 0.
- Deep differential: **4,221 of 14,189 methods**, 15 units; **4,221 pass**,
  **17,801,130 rows**, 0 mismatches, timeouts, crashes, errors, not modeled,
  model rows not run or batches stopped; all **4,221 memoized**. Each unit's
  result is in the full log immediately before the near-miss step.
- Generator at scale: **skipped (LATER)**, decision M6-runs item 1 (c).
- Near-miss suite: fresh seed **1792475088**, **50 programs**, all three
  compilers; **150 exact-code rejections**, **5,310 accepted controls/support
  methods**, 0 memoized compiler variants, **0 failures**. Each compiler has
  910 valid accepted methods and, in its mutated set, 860 accepted/50 rejected.
- The other skips are the affected route's left-out review/deep paths and
  mutation analysis, and the later milestones' real-world corpora and proof
  regression. No skip was added by this session.

HEAD and main did not move during the deep (`run.json` before/after revisions).
The review file's last change is still the reviewer's **`746809ce2`**, first line
`status: approved`; after the automatic merge, this continuation writes only
STATUS and docs/notes records. The task's active line moves to Done; previous
validation and review history are retained under Earlier branch validation.
Triage can publish this log and table next. No push or ops/finish is run here.

## Every table row and probe reading

Copied verbatim from the completed log, including the five skipped rows and
all accounting lines:

```text
tier deep: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.5        -        -
install the achates command                  ok                  0.2     none      0.5
achates fixtures lint                        ok                  0.5     none      1.1
achates fixtures build                       ok                  1.4     none      3.8
achates fixtures list                        ok                  0.6     none      1.7
no forbidden keyword in AchatesExec          ok                  0.0     none      0.0
mutation runner self-test                    ok                 24.6     none     50.5
deep verdict judge self-test                 ok                  0.5     none      1.1
make check-promise                           ok                  0.0     none      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1     none      0.0
gradle build                                 ok                179.3     none      4.3
golden IR and Lean of the fixtures           ok                  3.0     none      5.3
JDK model closure (35 roots)                 ok                  0.6     none      0.7
make check-roles                             ok                  1.3     none      0.9
review fixtures: C1-codecache-f1             ok                 25.0     none     23.9     1.01     23.6       33/22ms
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok                  9.7     none      7.7     1.06      7.3       17/10ms
review fixtures: C1-S5-f1                    ok                 20.7     none     19.6     1.11     17.6       27/17ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok                 11.9     none      9.4     1.15      8.1       32/21ms
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 11.7     none     10.1     none     10.1         9/6ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                 23.9     none     15.4
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 21.2     none     18.6     1.09     17.0        11/6ms
review fixtures: M2-S1                       ok                 12.2     none     15.2
review fixtures: M2-T1a                      ok                 27.8     none     20.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                 16.4     none     19.4
review fixtures: M2-T1e                      ok                 17.3     none     18.7
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 23.5     none     21.9     1.04     21.1       27/17ms
review fixtures: M2-T6a                      ok                  9.6     none     11.4     none     11.4       16/10ms
review fixtures: M3-D2spike                  ok                 33.1     none     22.3     1.39     16.0       48/30ms
review fixtures: M3-R2                       ok                 13.8     none     11.5     1.10     10.4         7/5ms
review fixtures: M3-S1                       ok                  8.1     none      9.6     none      9.6        12/6ms
review fixtures: M3-T11                      ok                 11.3     none      9.9     1.06      9.4         9/7ms
review fixtures: M3-T12                      ok                 71.4     none     20.6     1.11     18.6      120/70ms
review fixtures: M3-T13a                     ok                 46.4     none     26.5     1.10     24.0      129/84ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.1     none      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                  9.5     none     19.4
review fixtures: M3-T1c                      ok                  9.8     none     14.3     1.10     13.0         8/5ms
review fixtures: M3-T3a                      ok                 10.2     none     12.1
review fixtures: M3-T3b                      ok                 16.5     none     19.8     1.11     17.8       16/11ms
review fixtures: M3-T3c                      ok                 32.5     none     23.8
review fixtures: M3-T4a                      ok                 67.6     none     25.0     1.11     22.5      118/69ms
review fixtures: M3-T6                       ok                 20.0     none     21.2     1.11     19.0       20/13ms
review fixtures: M4-F2                       ok                  5.0     none      4.8
review fixtures: M4-F4                       ok                 11.3     none      8.8
review fixtures: M4                          ok                  4.5     none      4.2
review fixtures: M4-T15a                     ok                  3.3     none      3.3
review fixtures: M4-T15b                     ok                  4.6     none      4.5
review fixtures: M4-T16b                     ok                  3.9     none      3.6
review fixtures: M4-T16c                     ok                  9.9     none      7.8     none      7.8       16/10ms
review fixtures: M4-T16d                     ok                 13.5     none     13.1     1.06     12.4        11/9ms
review fixtures: M4-T1a                      ok                  3.0     none      2.7
review fixtures: M4-T1c                      ok                  4.1     none      3.9
review fixtures: M4-T1d                      ok                 11.2     none     11.2
review fixtures: M4-T1e                      ok                  5.8     none      5.5     1.06      5.2         7/4ms
review fixtures: M4-T2a                      ok                 11.2     none     10.7
review fixtures: M4-T2b                      ok                 18.8     none     18.2
review fixtures: M4-T3a                      ok                 17.3     none     13.0     1.11     11.7       17/12ms
review fixtures: M4-T3b                      ok                  4.1     none      4.6     none      4.6         3/1ms
review fixtures: M4-T4a                      ok                 19.6     none     19.5     1.11     17.6       19/13ms
review fixtures: M4-T4b                      ok                 20.8     none     19.7     1.01     19.4       23/15ms
review fixtures: M4-T6                       ok                  9.2     none      9.6
review fixtures: M4-T8e                      ok                 14.6     none     13.8
review fixtures: M5-deeprow-f1               ok                  9.5     none      9.0     none      9.0         1/1ms
review fixtures: M5-diffmemo                 ok                 14.6     none     12.6     1.10     11.4       18/13ms
review fixtures: M5-F3a                      ok                 14.2     none     11.7     1.10     10.6       25/16ms
review fixtures: M5-F3b-f1                   ok                  3.4     none      2.9     none      2.9         1/0ms
review fixtures: M5-F3b-f2                   ok                 12.7     none     17.8     none     17.8       22/15ms
review fixtures: M5-F3b-f3                   ok                 21.7     none     23.2     1.11     20.9       27/18ms
review fixtures: M5-F3b                      ok                 25.3     none     21.8     1.11     19.5       29/18ms
review fixtures: M5-F4                       ok                 14.8     none     13.9
review fixtures: M5-t0warm                   ok                  4.0     none      2.1     1.06      2.0         4/2ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok                 15.2     none     13.2     1.10     12.0       25/16ms
review fixtures: M5-T1a                      ok                 10.8     none      8.7     1.10      7.9         7/6ms
review fixtures: M5-T1b                      ok                  4.0     none      4.6     none      4.6         1/0ms
review fixtures: M5-T1c                      ok                 13.9     none     13.3     1.06     12.5       12/10ms
review fixtures: M5-T1d-d3                   ok                  9.7     none      7.7     1.06      7.3        16/9ms
review fixtures: M5-T1d                      ok                 12.6     none     11.8     none     11.8         5/4ms
review fixtures: M5-T1-f1                    ok                 26.3     none     24.6     1.05     23.3       17/12ms
review fixtures: M5-T1-f2                    ok                  9.5     none      8.3
review fixtures: M5-T2a                      ok                 19.8     none     18.3
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok                 28.4     none     26.6     1.01     26.2       37/25ms
review fixtures: M5-T2d                      ok                  4.7     none      3.8
review fixtures: M5-T2-f1                    ok                 21.3     none     18.1     1.10     16.4       29/19ms
review fixtures: M5-T7b                      ok                  0.0     none      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  1.9     none      2.0     none      2.0         2/1ms
review fixtures: M6-F1                       ok                 12.1     none     12.6     none     12.6        14/9ms
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok                  0.5     none      0.5     none      0.5         0/0ms
review fixtures: M6-P1-f1-p7                 ok                 19.9     none     16.8     1.11     15.1       21/13ms
review fixtures: M6-P1-f1                    ok                 21.6     none     20.6     1.01     20.3       30/20ms
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-T1a                      ok                 18.2     none     20.8
review fixtures: M6-T3a                      ok                  8.1     none      8.1     none      8.1       15/10ms
review fixtures: M6-T4a                      ok                 16.6     none     15.3     1.06     14.4       15/10ms
review fixtures: M6-T4b                      ok                 40.6     none     41.7     1.05     39.5       22/13ms
review fixtures: M6-T5                       ok                  2.8     none      2.7     none      2.7         1/0ms
build of generated code                      ok                 31.6     none     52.1
keys: the proof's reading of the reports     ok                  9.3     none     12.4
conformance --profile quick                  ok                  2.3     none      5.1
determinism check (extract, lean twice, cmp) ok                 71.3     none    132.6
near-miss quick (11 programs, all compilers) ok                  0.9     none      1.1
diff --profile quick, fixtures + generated   ok                 35.2     none     84.8
evidence --all                               ok                 48.7     none     74.2
coverage rule (achates coverage)             ok                  2.4     none      2.7
licenses of the public fixtures (achates licenses check) ok                  3.4     none      3.2
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok                 51.9     none     21.4     none     21.4         0/0ms
gradle deepTest (affected since main)        ok                677.3     none      3.1
conformance --profile deep --affected        ok                  0.3     none      0.8
diff --profile deep --affected               ok                 74.0     none    253.2
generator at scale (9999 programs, fresh seed) skipped (LATER)        -        -        -
review fixtures, left-out paths and --deep   skipped (AFFECTED)        -        -        -
near-miss suite (50 programs, fresh seed)    ok                 25.1     none     45.5
mutation analysis                            skipped (AFFECTED)        -        -        -
real-world corpora                           skipped (M7)          -        -        -
proof regression (make proofs)               skipped (M8)          -        -        -
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -   2095.9
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at    100.7  took   0.9  cpu   0.8  factor 1.04
  at    121.7  took   1.3  cpu   0.9  factor 1.10
  at    143.1  took   1.8  cpu   0.9  factor 1.10
  at    165.0  took   1.6  cpu   0.9  factor 1.15
  at    186.6  took   1.3  cpu   0.8  factor 1.05
  at    207.9  took   1.2  cpu   0.9  factor 1.09
  at    229.1  took   1.8  cpu   0.9  factor 1.11
  at    251.0  took   4.5  cpu   1.0  factor 1.22
  at    275.6  took   3.5  cpu   1.1  factor 1.39
  at    299.2  took   1.0  cpu   0.8  factor 1.01
  at    320.2  took   1.1  cpu   0.9  factor 1.11
  at    341.3  took   1.4  cpu   0.9  factor 1.11
  at    362.8  took   1.1  cpu   0.8  factor 1.06
  at    384.0  took   1.1  cpu   0.9  factor 1.10
  at    405.1  took   1.1  cpu   0.9  factor 1.10
  at    426.3  took   1.1  cpu   0.8  factor 1.06
  at    447.4  took   0.9  cpu   0.9  factor 1.06
  at    468.4  took   1.2  cpu   0.9  factor 1.10
total ok wall=1320.2 budget=0 limit=0.0 C=3908.7 f=1.01 judged=3850.9 Q=4/1 S=0.0
```

## Load samples

The foreground driver samples every **600 seconds**, plus start and finish.
The two periodic samples are at elapsed **600.000 s** and **1200.000 s**.
Full file: `m5-t2f1-deep/load.txt`.

```text
2026-10-20T05:23:13.610009+00:00 elapsed=0.000s start 2.08 4.18 5.18 1/1312 16309
2026-10-20T05:33:13.610070+00:00 elapsed=600.000s periodic 8.79 8.17 6.96 6/1514 533111
2026-10-20T05:43:13.610057+00:00 elapsed=1200.000s periodic 4.86 5.81 6.40 6/1569 697353
2026-10-20T05:45:14.425499+00:00 elapsed=1320.816s finish 6.90 6.49 6.59 6/1565 721613
```

## Final record validation

After the final STATUS edit, decision M4-S3 item 11's root Gradle command
ran once in the foreground before the record commit:

```sh
./gradlew -q -Pachates.t0=true test :frontend:cli:installDist
```

**PASS, exit 0**, W**0.529 s**, quiet output, no native-trace stop.
Log and status: `m5-t2f1-deep/root-final.log`, `root-final.exit`.

Explicit foreground **`make t0` PASS**, `total ok`, exit 0, all nine check
rows ok: W**6.1/60 s**, C**7.5 CPU s**, f**1.02**, judged**7.3/240 CPU s**,
Q4/1. Log and status: `m5-t2f1-deep/t0-final.log`, `t0-final.exit`.
No limit or known native-trace stop. The final record commit also runs the
ordinary pre-commit hook's `make t0`; it is never bypassed. The deep and its
gate portion are not rerun. `git diff --check` is clean.

Artifact hashes: `m5-t2f1-deep/SHA256SUMS`. The raw 1,749,329-byte `deep.log`
is retained in full, with its invocation driver, run metadata, all load samples
and the final root/t0 logs. No edits under docs/reviews or docs/runs after the
automatic merge; the approved review file equals its version at `746809ce2`.
