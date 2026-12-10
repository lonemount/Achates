# M6-T4b — own affected deep after round-4 approval

2026-10-20, builder-trusted, lane T at 12 GiB, continuing approved
reviewer head `57de79c8b2f75ebfbc7a68f10cce83b07bbc2f72`.
The person directed this task's own affected deep: no other eligible
member was approved, so the plan's no-wait rule applies. No trusted code,
fixture, assertion, patch, golden, budget, count or limit changes here.

## Preflight and command

The session's first checks printed nproc 4, effective cpuset `0,2,4,6`
and memory.max `12884901888`; cpu.max is `400000 100000`.
ACHATES_CACHE stays `/cache/achates`. Main is
`6c5698e06b9f0003a79c7a56413a6b30566c3b4a`, already merged at
`7e2fc13e`; no new main merge or rule-5 cleanup is needed. The earlier
separate rule-5 reading is `675641f0`.
`m6-t4b-deep/preflight.json` records these observations.

One foreground command, without another timed command beside it:

```sh
DEEP_GENERATOR=later AFFECTED=1 make deep 2>&1 | tee docs/runs/M6-T4b-deep.log
```

The foreground driver uses bash pipefail, retains the pipeline exit
status, and samples `/proc/loadavg` with UTC timestamps at the start,
every 600 seconds, and the end, into
`docs/runs/M6-T4b-deep-load.txt`. Its sampler ends with the foreground
command. No whole tier, row or failed test is rerun. The deep includes
its gate portion; the earlier standalone gate on `951c77ca` remains the
round-4 acceptance record.

## Record ownership

The requested live log paths are retained under `docs/runs/`. The
unchanged `agents/paths.toml` and normal pre-commit hook give this role
`docs/notes/**`, while `docs/runs/**` belongs to triage. As in this
branch's earlier acceptance records, complete archival copies and a
run-record patch for `docs/runs/M6.md` are committed under
`docs/notes/`; triage can publish that patch and the live logs using its
own role. No role override or hook bypass is used. The archival log's
uncompressed bytes and the load copy are checked against the live files.

## Results

**PASS, exit 0, total ok**, one run on approved head `57de79c8`,
main still `6c5698e0`. Tier W1636.7 s; raw C4805.8, factor1.04,
judged4590.0 CPU s, Q4/1. The deep tier has budget0/limit0 as printed;
no budget or limit was changed. The foreground driver measured
W1637.295 s, 02:12:09 to 02:39:27 UTC. No failed or cancelled row,
cap failure, wall-limit end or rerun.

Every one of the **133 check rows** is recorded below: **128 ok**
(59 memoized) and **5 skipped**. The gate portion's **124 check rows**,
including all **101 review sets**, passed. The two accounting rows are
additional. The gate was included in the deep, not run separately again.
The earlier standalone round-4 gate and module/planting acceptance remain
in the round-4 notes.

| Deep row | Result | Wall s | Counts / reason |
|---|---|---:|---|
| gradle deepTest (affected since main) | ok | 732.6 | 6 modules, 45 selection entries, 6 worker files, 83 passing tests; exit0, final judge ok |
| conformance --profile deep --affected | ok | 0.4 | 0 of 125 operations affected; no runtime change |
| diff --profile deep --affected | ok | 509.5 | 4,221/4,221 methods in 15 units; 17,801,130 rows, 0 memoized; 0 mismatches, errors, timeouts, crashes, unrun rows or stopped batches |
| generator at scale (9999 programs, fresh seed) | skipped (LATER) | — | DEEP_GENERATOR=later, decision M6-runs item 1(c) |
| review fixtures, left-out paths and --deep | skipped (AFFECTED) | — | affected route |
| near-miss suite (50 programs, fresh seed) | ok | 27.5 | seed1792463938; all three compilers; 150 exact-code rejections, 5,376 accepted controls/support methods, 0 failures, 0 memoized variants |
| mutation analysis | skipped (AFFECTED) | — | affected route |
| real-world corpora | skipped (M7) | — | milestone route |
| proof regression (make proofs) | skipped (M8) | — | milestone route |

Gate details: 1,910 IR documents, 1,910 manifests and 9,870 Lean modules
all equal their goldens. Determinism: 1,910 documents/manifests and
10,763 package files identical in two runs for all 1,247 fixtures.
Quick differential: 14,189/14,189 methods, 2,805,442 rows, all memoized,
0 mismatches/errors. Evidence: 12,312/12,312 pass, 0 pending/fail.
Quick conformance passed, as did the generated-code build and all review
sets. This task's unchanged set: W100.3 s, C51.3, factor1.23,
judged41.7 CPU s; below its 60-CPU-second cap. No review fixture,
expectation, comparison or code changed during this continuation.

The requested 600-second load record has samples at 0, 600, 1200 seconds
and the end: 1-minute loads **5.84, 8.62, 16.99, 14.95**. All are
retained with UTC times and the full `/proc/loadavg` contents. No red row
requires triage analysis. `result.json` has the foreground exit/timing.
`deep.log.gz` decompresses byte for byte to the live log, and `load.txt`
is byte-identical to its live record; `sha256.json` pins both originals.

STATUS moves this task to Done this milestone with its own deep result;
no stack is pending. `docs/reviews/M6-T4b.md` stays `status: approved`,
range `main...M6-T4b`, with every earlier round retained. This continuation
changes records only. The operator's merge remains outside this session.
Implemented sections remain PLAN 3, 6–8 and 10.4; ir-spec 2.6.1, 3.2.4,
3.3, 4.1, 6.1 and 10f; ownership 3.1, section 4 (Paths, Join, Uses)
and section 8 item7; naming, Closed class trees (The test, Projection).

No producer or activation. Missing independent activation fixtures remain
the earlier task notes' requests, including a dead sibling move inside
a loop; the module regression already covers that case.

## Complete deep table

```text
tier deep: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.5        -        -
install the achates command                  ok                  0.2     none      0.5
achates fixtures lint                        ok                  0.4     none      1.1
achates fixtures build                       ok                  1.3     none      4.0
achates fixtures list                        ok                  0.5     none      1.6
no forbidden keyword in AchatesExec          ok                  0.0     none      0.0
mutation runner self-test                    ok                 19.5     none     48.5
deep verdict judge self-test                 ok                  0.3     none      1.0
make check-promise                           ok                  0.0     none      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1     none      0.0
gradle build                                 ok (memoized)       0.0        -        -
golden IR and Lean of the fixtures           ok                  2.6     none      5.0
JDK model closure (35 roots)                 ok                  0.6     none      0.7
make check-roles                             ok                  1.8     none      0.8
review fixtures: C1-codecache-f1             ok (memoized)       0.0        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok (memoized)       0.0        -        -
review fixtures: C1-S5-f1                    ok                 20.8     none     19.8     1.12     17.6        15/9ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 13.1     none     10.8     1.16      9.3        11/8ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                 26.4     none     16.2
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok                 11.6     none     15.3
review fixtures: M2-T1a                      ok                 32.8     none     24.6
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                 29.0     none     21.9
review fixtures: M2-T1e                      ok                 23.3     none     20.5
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok                 11.2     none     11.6     none     11.6         8/4ms
review fixtures: M3-D2spike                  ok                 32.3     none     22.0     1.16     18.9       70/44ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                  9.2     none      9.8     none      9.8        10/6ms
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok                 86.3     none     22.1     1.16     19.1     155/117ms
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2     none      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                 10.3     none     19.7
review fixtures: M3-T1c                      ok                 10.2     none     14.3     none     14.3        11/7ms
review fixtures: M3-T3a                      ok                 10.5     none     12.4
review fixtures: M3-T3b                      ok                 19.2     none     20.1     1.12     17.8       19/13ms
review fixtures: M3-T3c                      ok                 40.5     none     25.0
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok                 27.4     none     22.0     1.12     19.5       32/22ms
review fixtures: M4-F2                       ok                  4.7     none      5.0
review fixtures: M4-F4                       ok                 10.2     none      8.7
review fixtures: M4                          ok                  4.6     none      4.1
review fixtures: M4-T15a                     ok                  3.6     none      3.3
review fixtures: M4-T15b                     ok                  5.4     none      4.4
review fixtures: M4-T16b                     ok                  3.7     none      3.5
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  2.7     none      2.5
review fixtures: M4-T1c                      ok                  3.8     none      3.7
review fixtures: M4-T1d                      ok                 12.8     none     11.3
review fixtures: M4-T1e                      ok (memoized)       0.0        -        -
review fixtures: M4-T2a                      ok                 11.3     none     10.1
review fixtures: M4-T2b                      ok                 22.5     none     18.4
review fixtures: M4-T3a                      ok                 17.9     none     13.1     1.12     11.6       18/12ms
review fixtures: M4-T3b                      ok                  3.9     none      4.3     none      4.3         1/0ms
review fixtures: M4-T4a                      ok (memoized)       0.0        -        -
review fixtures: M4-T4b                      ok (memoized)       0.0        -        -
review fixtures: M4-T6                       ok                 10.6     none      9.5
review fixtures: M4-T8e                      ok                 16.8     none     14.1
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok                 13.7     none     11.9     1.04     11.4         9/4ms
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                 23.8     none     12.8
review fixtures: M5-t0warm                   ok                  4.2     none      2.2     none      2.2         2/1ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok (memoized)       0.0        -        -
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok (memoized)       0.0        -        -
review fixtures: M5-T1d-d3                   ok                  9.5     none      7.8     1.10      7.0         5/2ms
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  9.9     none      6.8
review fixtures: M5-T2a                      ok                 20.3     none     18.3
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok (memoized)       0.0        -        -
review fixtures: M5-T2d                      ok                  4.7     none      3.9
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok (memoized)       0.0        -        -
review fixtures: M5-T8-f1                    ok                  2.1     none      2.0     none      2.0         1/0ms
review fixtures: M6-F1                       ok (memoized)       0.0        -        -
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-p7                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1                    ok (memoized)       0.0        -        -
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T1a                      ok                 18.3     none     21.1
review fixtures: M6-T3a                      ok                  8.7     none      8.2     1.10      7.4         7/4ms
review fixtures: M6-T4a                      ok (memoized)       0.0        -        -
review fixtures: M6-T4b                      ok                100.3     none     51.3     1.23     41.7     173/127ms
review fixtures: M6-T5                       ok (memoized)       0.0        -        -
build of generated code                      ok                 69.9     none     72.5
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  3.3     none      5.2
determinism check (extract, lean twice, cmp) ok                105.4     none    168.5
near-miss quick (11 programs, all compilers) ok                  0.8     none      1.2
diff --profile quick, fixtures + generated   ok                 62.7     none     97.1
evidence --all                               ok                 35.4     none     74.6
coverage rule (achates coverage)             ok                  1.5     none      2.4
licenses of the public fixtures (achates licenses check) ok                  2.7     none      3.1
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok (memoized)       0.0        -        -
gradle deepTest (affected since main)        ok                732.6     none      3.3
conformance --profile deep --affected        ok                  0.4     none      0.9
diff --profile deep --affected               ok                509.5     none   1572.5
generator at scale (9999 programs, fresh seed) skipped (LATER)        -        -        -
review fixtures, left-out paths and --deep   skipped (AFFECTED)        -        -        -
near-miss suite (50 programs, fresh seed)    ok                 27.5     none     50.0
mutation analysis                            skipped (AFFECTED)        -        -        -
real-world corpora                           skipped (M7)          -        -        -
proof regression (make proofs)               skipped (M8)          -        -        -
gradle daemons                               accounting            -        -   2008.3
the gate's own shell                         accounting            -        -    109.2
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at     93.2  took   1.2  cpu   1.0  factor 1.25
  at    114.5  took   1.7  cpu   1.2  factor 1.44
  at    136.3  took   4.9  cpu   1.1  factor 1.32
  at    161.3  took   4.0  cpu   1.1  factor 1.31
  at    185.3  took   3.8  cpu   1.3  factor 1.55
  at    209.2  took   2.2  cpu   1.0  factor 1.23
  at    231.5  took   1.1  cpu   0.9  factor 1.16
  at    252.6  took   2.0  cpu   1.0  factor 1.18
  at    274.6  took   1.4  cpu   0.9  factor 1.12
  at    296.0  took   1.0  cpu   0.8  factor 1.04
  at    317.0  took   1.1  cpu   0.9  factor 1.10
  at    338.1  took   1.2  cpu   0.9  factor 1.10
  at    359.4  took   0.7  cpu   0.9  factor 1.06
total ok wall=1636.7 budget=0 limit=0.0 C=4805.8 f=1.04 judged=4590.0 Q=4/1 S=0.0
```

## Commit preparation

After the final STATUS edit, decision M4-S3 item11's required once-only
foreground root command passed, exit0, W3.299 s:

```sh
./gradlew -q -Pachates.t0=true test :frontend:cli:installDist
```

`root.log` is empty (quiet success); `root-result.json` retains its exit
and elapsed time. No MutationNativeTraceTest stop. No build-file change.
Foreground make t0 and the unchanged normal commit hook follow; no
hook bypass.

Explicit foreground make t0 passed, exit0, all rows ok:

```text
total ok wall=6.3 budget=60 limit=180.0 C=7.9 f=1.10 judged=7.1 Q=4/1 S=240.0
```

Driver W6.898 s. Gradle tests were memoized; no fixture, golden or smoke
result is affected by this records-only continuation. Full output and
driver result: `t0.log` and `t0-result.json` in the artifact directory.
The unchanged normal pre-commit hook runs its own make t0 and decides
the commit. The live docs/runs files remain available for triage's
publication; their complete byte-identical archives are committed here.
