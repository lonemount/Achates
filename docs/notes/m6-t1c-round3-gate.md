# M6-T1c: lane-T gate before round 3

Builder-trusted, 2026-10-22. Started clean on
`005329c44b6af41fad2e94f9cf57b00f76b4d603`. This scoped continuation
runs the gate once, records its owner on any red, and repairs nothing.
Read STATUS, the M6 plan and task acceptance, branch history, prior
lifter/F2/F5 and post-activation notes, the review request, and PLAN
sections 3, 4, 6, 7 and 8. No new API or specification interpretation.

## Preconditions

The reviewer's line "review/M6-F5 brought to group N's activation;
the gate on lane T next" is present in committed STATUS at the starting
HEAD (`005329c44`). Its set updates and triage's UnsupNelDetail goldens
are committed. The review's first line is `status: requested`, as set
after round 2's approval at `f2b9a2041`; it stays unchanged.

`git merge-base --is-ancestor main HEAD` passes. Main is
`248b7a66548966927037f9df6a06c6bd71679475` before and after the gate,
unchanged. No merge in this session.

Lane T: nproc 4, cpuset `0,2,4,6`, cpu.max `400000 100000`, memory.max
7516192768 (7 GiB). No other test process was visible before the gate.
Commands run sequentially as waiting foreground subprocesses; no other
timed command runs beside the gate. No budget, cap, input count,
comparison, fixture, implementation, hook or probe setting changed.

## Once-only gate

`make gate`: **PASS, exit 0, total ok**, on `005329c44`, from
10:55:33.768 to 11:06:54.336 UTC, command wall 680.542 s.

| Result | Check rows | Review sets | Memoized / fresh rows | Tier wall / limit s | C / f / judged / share CPU s |
|---|---:|---:|---:|---:|---|
| `total ok`, exit 0 | 153, all ok | 130, all ok | 23 / 130 | 679.9 / 1800 | 2116.9 / 1.00 / 2116.9 / 2400 |

The wall time exceeds the 600 s budget; judged CPU is within its
share (CLAUDE.md; PLAN 10.3 item 8). Every row finished, no set is over
cap, and there is no cancellation or wall-limit end. No rerun.
The row count includes all 153 check rows, including long labels that
have only one space before `ok`; the two accounting rows are excluded.

| Relevant review row | Result | Wall s | CPU s | Factor | Judged CPU s |
|---|---|---:|---:|---:|---:|
| M6-F5 | ok | 34.8 | 22.7 | 1.14 | 19.7 |
| M4-T2a | ok | 21.9 | 20.9 | — | — |
| M3-T4a | ok | 26.5 | 24.3 | 1.05 | 23.0 |
| M6-T1c | ok | 14.5 | 12.9 | 1.14 | 11.3 |

Differential: 14,517 methods in 1,426 units, 2,859,663 rows, all pass,
zero mismatches/timeouts/crashes; all 14,517 methods memoized. Evidence:
12,792/12,792 pass, 2,023 saved results equal, zero stale/missing.
Near-miss: 33 exact-code rejections, 1,143 accepted controls/support
methods, zero failures. No MutationNativeTraceTest stop in the gate.

Probe factors span 1.00–1.17 (25 readings). One-minute host load is
0.52 at start and 2.77 at end; intermediate observations were 9.13
and 8.07. A separate process/progress inspection also read 13.64.
The gate kept making progress. Full table, including each row's
throttling, probe readings and the total:
[`gate-table.txt`](m6-t1c-round3-gate-data/gate-table.txt).
Command/lane/load metadata: `preflight.json`, `gate.json` and
`observations.tsv` in that data directory; log: `gate.log.gz`.

## Handoff

The gate step is Done in STATUS, with the requested continuation line
under the committed reviewer handoff. **Round 3 next**, request
`main...M6-T1c`, first line `status: requested`. The tested commit and
result are added to the request; round 2 and every earlier record remain.
The earlier affected-deep red and its owner follow-ups remain on record;
this gate is no new affected-deep result. No repair or push.

This role cannot edit `docs/runs/**`. The appendable T1 entry for
triage, including the full table, is
[`m6-t1c-round3-gate-run-entry.md`](m6-t1c-round3-gate-run-entry.md).
Required item-11 and pre-commit checks are recorded below.

## Commit preparation

After the STATUS edits, the required foreground command
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` ran once:
**PASS, exit 0**, W2.451 s, quiet. No MutationNativeTraceTest stop.
Exact command, time/load and output: `root.json` / `root.log` in the
data directory. No new executed-test count is claimed.

Standalone foreground `make t0`: **PASS, exit 0, total ok**,
command W7.183 s; tier W6.6/180 s, C8.3/f1.00 = judged8.3/S240 CPU s,
Q4/1. All check rows ok, Gradle memoized, smoke reports nothing
affected; no native-trace stop. Exact output and time/load metadata:
`t0.log` / `t0.json`. `git diff --check` passes. The normal pre-commit
hook runs T0 and decides the commit; no bypass.
