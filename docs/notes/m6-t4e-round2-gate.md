# M6-T4e — lane-T gate before round 2

Builder-trusted, 2026-10-23. Gate head
`baf5cb098ff781e9275466917e5b0596d74c5463`; main
`25251b89cc8f6aa9e07219e3a834ac963604d010`.

## Preconditions and scope

The committed reviewer's handoff at `baf5cb098` says “check 7 reads F2's
repair; the gate on lane T next”; its reader changes are committed at
`5244bf6eb`. Initial tree clean. Main remains an ancestor, merged at
`2423938bf`; it has not moved since that merge, so no new merge or rule-5
commit is needed. Lane verified before work: nproc 4, cpuset `0,2,4,6`,
`cpu.max` 400000 100000, memory.max 7516192768. No other timed work beside
the sequential commands of this session. The task's claim is the only
uncommitted change at the gate preflight; the gate's code is exactly its
recorded head. No product, fixture, golden, governance or promise edit.

## Once-only foreground gate

`make gate`, 15:38:59Z–15:49:21Z: **PASS, exit 0, `total ok`**.
All **162 check rows / 139 review sets ok**, 104 fresh review sets and 35
memoized; 36 memoized rows overall (the Gradle build is the other one).
No failed/cancelled row, cap failure, wall-limit end or rerun. Tier
W622.2/1800 s (budget 600), wrapper W622.840 s, raw C1843.0 CPU s,
f1.02, judged1794.6/2400 CPU s, Q4/1. Wall exceeds the budget but CPU is
within its share. The script's unchanged verdict is:

```text
total ok wall=622.2 budget=600 limit=1800.0 C=1843.0 f=1.02 judged=1794.6 Q=4/1 S=2400.0 (wall over the budget)
```

The previously red review/M3-T4a now passes: W43.9/C27.1 s, f1.12,
judged24.0. Review/M6-T4e: 6 ok, 0 failed. The other updated readers
review/M1-S1, review/M4-T2a and review/M6-T1c pass. The table and log are
copied without editing; the negative messages inside the mutation/deep
judge self-tests are their expected planted cases, whose step rows pass.

Quick differential: 18,935/18,935 methods in 1,433 units, 3,827,779 rows,
zero mismatches, JVM/model timeouts, crashes, errors or unmodeled methods;
all 18,935 memoized. Goldens: 2,038 IR / 2,038 manifests / 10,485 Lean
modules equal. Evidence: 12,815/12,815 pass, 87 recorded stops, no pending
or failed judgment; 2,030 stored results equal, none stale or missing.
Conformance: 139 operations, 0 failed. All other gate rows pass.

Host one-minute load at start/600 s/end: 0.33 / 4.83 / 3.26. The samples
are the time and unmodified `/proc/loadavg`, taken at start, every 600 s
and end. No MutationNativeTraceTest stop is reported by the gate.

Artifacts in [m6-t4e-round2-gate/](m6-t4e-round2-gate/):
[full output](m6-t4e-round2-gate/gate.log.gz),
[exact table](m6-t4e-round2-gate/gate-table.txt),
[result](m6-t4e-round2-gate/result.json),
[counts](m6-t4e-round2-gate/summary.json),
[preflight](m6-t4e-round2-gate/preflight.json),
[processes](m6-t4e-round2-gate/processes.txt),
[load samples](m6-t4e-round2-gate/load.txt).

## Round-2 handoff

`STATUS.md` records “M6-T4e · gate green on lane T; round 2 next” with the
complete gate table under Tasks in progress. `docs/reviews/M6-T4e.md`
starts `status: requested`, gives `main...M6-T4e` and the incremental
`1942372ed..baf5cb098`, and describes F1's text, F2 / F1 (c)'s emitter
repair and the reviewer's sets. Round 1 and every intervening step stay.
Group B's waiting line stays; no Done line or activation is claimed by
this continuation. The prior acceptance (137 emit tests including five
literal-text cases, exit 0) is retained, not rerun.

`docs/runs/README.md` reserves the milestone run file to triage; the full
T1 output/timings are here and under the task's STATUS line. The adjacent
`run-entry.patch` is an unapplied, zero-context entry for triage to append
to `docs/runs/M6.md` (`git apply --unidiff-zero`).

Required item-11 foreground command
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`: **PASS,
exit 0, W2.473 s**, no MutationNativeTraceTest stop.
[Output](m6-t4e-round2-gate/root.log.gz) and
[result](m6-t4e-round2-gate/root.json) are archived. The standalone T0 result follows; the ordinary pre-commit
hook is not bypassed.

Standalone foreground `make t0`: **PASS, exit 0**, tier W6.9/180 s,
C8.6 CPU s, f1.00, judged8.6/240 CPU s, Q4/1; wrapper W7.513 s.
Every step passes; no MutationNativeTraceTest stop.
[Output](m6-t4e-round2-gate/t0.log.gz) and
[result](m6-t4e-round2-gate/t0.json) are archived. The final ordinary
pre-commit hook runs T0 independently and decides the commit.
