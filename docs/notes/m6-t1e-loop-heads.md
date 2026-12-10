# M6-T1e: round-1 F1, accumulated loop heads

2026-10-20, builder-trusted, lane S2 (cores 16–19). Parent: `b99ed832b`.
Review: `docs/reviews/M6-T1e.md`, round 1, F1, repair (b).

## Spec inspected

Read `docs/ownership.md` sections 1, 4, 5 and 5.1, the review's F1 and
`tests/fixtures/review/M6-T1e/tools/probes/Spin.java`. Read the Java SE 21
JVMS §6.5 [ifnull](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.ifnull),
[ifnonnull](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.ifnonnull)
and [arraylength](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.arraylength).
The branches test the reference value; arraylength on null throws NPE.
For an unflagged parameter, `nonnull(a)` excludes the executions entering
Spin's null-only loop body. KN4's null refinement and the IR's preceding
`check.nonnull` therefore correctly make the dereference continuation
unreachable. That transfer is sound but not monotone in Ref ≤ M.

## Repair and convergence

`MethodAnalysis.loop` now computes
`next = head.join(in).join(end.join(continueState))`.
It keeps the previous head even when a newly refined pass loses a back edge.
The head sequence ascends: binding path sets and flags grow; copy partitions
split; held slots and constructor DA decrease; constructor L grows. All
components range over finite sets of locals, paths and fields. Hence each
strict change consumes finite lattice height, and equality is reached unless
the unchanged method-wide judgement or nesting limit refuses the document.
Nested loops and SCC rounds still share their original budgets.

At equality, entry and the body/back-edge states are contained in the head,
so it is an invariant for the final judgement. Only that final pass supplies
reports, read/write shapes, resolution and outward sends. The existing
save/restore of breaks and continues is unchanged. Section 5.1 keeps its
independent accumulating union of summary shapes across SCC rounds.

Ownership sections 1, 4, 5 and 5.1 state these rules. No statement transfer,
null-boundary rule, reason comparison, assumption word or model rule changes.
The review's O14 and O5 performance observations are left alone.

## Regression

`LoopTest.aNullArmThatLosesItsBackEdgeKeepsTheEarlierHead` expresses Spin's
shape as validated module IR, testing a direct or copied dereference and a
fall-through or explicit continue back edge (four variants). Each must settle
within 100 statement judgements, have no reasons, reads or writes, and be
accepted by the public checker. Before the repair it failed with
`LimitException: p.A#spin([I)I needs more than 100 statement judgements`.
After the repair all variants pass; the full own module test suite passes
445 tests, zero failures/errors/skips (8.257 s wall).

## Acceptance

Commands run in the foreground; complete outputs remain under `build/`.
| Check | Result | Wall s | Log under `build/` |
|---|---|---:|---|
| `./gradlew -q :frontend:own:test` | 445 tests, no failures/errors/skips | 8.257 | `m6-t1e-f1-own.log` |
| required `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` | exit 0; native trace 59/59, no known stop | 284.883 | `m6-t1e-f1-warmup.log` |
| `bin/achates fixtures build --out build/fixtures` | 1,921 built, 0 errors; 8 waiting parts | 2.014 | `m6-t1e-f1-fixtures-build.log` |
| `bin/achates fixtures golden` | 1,921 IR, 1,921 manifests, 9,925 Lean modules equal; none missing or failing | 13.480 | `m6-t1e-f1-golden.log` |
| `tests/fixtures/review/M6-T1e/run.sh` alone | 12 ok, 0 failed; all 10 Spin manifest lines and the other 38 method lines equal the unchanged expectations | 8.239 | `m6-t1e-f1-review-set.log` |
| root `git apply --check` for every catalog Java patch | 103/103 apply; inventory equals all `mutation/patches/*.patch` | 0.151 | `m6-t1e-f1-patches.log` |

The build invocation requires `--out`; the initial shorthand printed usage
and was corrected before the build above. No golden was written. F1 takes
repair (b), so item 6 (goldens/results), item 7 (patches) and item 8 (set/pin
edits) move **nothing**. The reviewer's new `review/M6-T1e` set now passes
without an edit. Its `--deep`, `ir-swap-arms` planting and the sweep of other
sets belong to the reviewer’s round 2. No gate before item 11.

The ordinary T0 hook decides each commit. Its table and the subsequent
round-2 request are recorded in the follow-up below.


### First explicit T0 (before the repair commit)

Progressing wall-limit case on S2, no test failure. The CLI worker sampled
at about 142 s was in
`MutationKeyCodeTest.everyHashedByteAndEveryKeyNestMemberIsCompared`, not the
native-trace stop. At termination host load was 4.86 (low on this host).
Let the same root Gradle work finish in the foreground, then retry T0.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.4        -        -
gradle test (excluding deep, gate)           OVER LIMIT        174.3    174.3      0.0
lake build AchatesExec                       ok                  0.1    176.1      0.0
Q: cpuset 16-19; cpu.max=400000 100000
probe: quiet CPU 0.8; at 0.0 s, took 0.9 s, CPU 1.4 s, factor 1.69
total FAILED, wall-clock limit wall=180.4 limit=180 C=293.6 f=1.69 judged=173.3 Q=4/1 S=240.0 tier=t0 host-load=4.86
```


### Completion and explicit T0 retry

The foreground root Gradle completion passed (exit 0, W280.402 s), native
trace 59/59 with no failures/errors or known stop. Only this session’s records were added; no source, fixture, comparison or
limit was changed for the retry. `make t0` then passed, exit 0, W34.4 s, C62.3/f1.00,
judged62.3/240 CPU s, Q4/1. Every step ok; the smoke differential reports no
mismatch or timeout. Logs: `build/m6-t1e-f1-warmup-completion.log` and
`build/m6-t1e-f1-t0-retry.log`. The repair commit's ordinary hook follows;
the round-2 handoff below records it and cites the repair commit.


### Repair commit and round-2 handoff

Repair commit: `e42c2a411`, ordinary hook T0 **PASS**, exit 0, W22.5 s,
C41.7/f1.81, judged23.0/240 CPU s, Q4/1. Every step ok; Gradle memoized.
The preceding explicit T0 smoke line is 4,221 methods / 190,569 rows,
4,221 pass, zero mismatches, failures or errors (all memoized).
Hook log: `build/m6-t1e-f1-repair-commit.log`.

The round-2 request cites that repair and retains every byte of the prior
review after its status line. Under this task's STATUS line, items 6
(goldens/results), 7 (patches) and 8 (sets/pins) each say **nothing**.
This record commit ran the root Gradle command again after editing STATUS,
as instructed: PASS, exit 0, W0.804 s (all up to date), log
`build/m6-t1e-f1-round2-warmup.log`. The ordinary hook decides its commit.
No gate before item 11.


The record commit's explicit `make t0` passed: exit 0, W10.7 s,
C13.3/f1.81, judged7.3/240 CPU s, Q4/1, all steps ok (Gradle memoized).
Log: `build/m6-t1e-f1-round2-t0.log`. The ordinary hook follows.
