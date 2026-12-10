# M6-P1-f1: final lane T gate stopped at a reviewer cap

2026-10-14, builder, unchanged implementation head `e52ef57b`, diff
`main...M6-P1-f1`. Effective cpuset `0,2,4,6`, cgroup quota `400000 100000`
(four cores), unchanged `ACHATES_CACHE=/cache/achates`. One foreground
`make gate`, no other timed work beside it, no host-load wait, cache
cleaning/seeding, flag change or tier rerun. Start/end UTC:
12:28:57/12:39:26; one-minute host load 0.10/6.80.

**FAILED, make exit 2.** The sole red check row is
`review fixtures: M5-T2c`: W156.7 s, own-process CPU127.7 s, factor1.00,
judged127.7 s against its **60.0 CPU-second cap**, throttled310/148ms
(periods/ms). Its script completes successfully, **272 checks all ok**;
the gate refuses the completed set's cost. Owner: **reviewer**,
`tests/fixtures/review/M5-T2c/run.sh` and its helpers; these fixture paths
are outside the builder's allowlist. The next action is a reviewer cost
investigation/repair under the unchanged cap, then an operator-authorized
continuation. No assertion, comparison, pin, budget or cap was changed.

Tier W628.3/1800 s, C/f2380.1/2400.0 CPU s, Q4/1, f1.00. The final
table prints `(wall over the budget)`; under PLAN 10.3 item 8 the tier's
judged CPU is below its share. This gate nevertheless **does not count**:
one set is over its cap and `near-miss quick (11 programs, all compilers)`
was cancelled. No step ended at the wall limit. Of 105 check rows,
103 are ok (10 memoized), one is OVER CAP and one is cancelled; 82 are
review-set rows, 81 ok and one OVER CAP.

No `CodeCache is full` warning or `CodeCache:`/`total_blobs=` fill report
appears. The `VirtualMachineError` mentions in M5-T2-f1 are its expected
erroneous-class probes, not a failing CodeCache-full step. Decision
`C1-codecache`'s interim warm-up exception is therefore inapplicable;
no warm-up was run. The branch's earlier classified fill remains recorded
separately in `../runs/m6-p1-f1-codecache.md`.

Completed results:

- Gradle build and repaired `--check-gradle-reads` pass; Lean build passes
  (66 jobs); 1,884 fixture variants, zero errors, 1,810 compile memo hits,
  zero fresh fixture compiles.
- Full goldens equal: 1,884 IR, 1,884 manifests and 9,732 Lean files.
- Quick conformance: 125 operations, zero failures, timeouts, crashes,
  unrun rows or stopped batches.
- Determinism: all 1,227 fixtures; 1,884 IR, 1,884 manifests and 10,685
  package files identical in two runs.
- Quick differential: 14,157/14,157 methods in 1,323 units,
  2,797,659 rows, zero memoized results, mismatches, errors, timeouts,
  crashes, unrun model rows or stopped batches.
- Evidence: 12,239/12,239 pass, zero pending/fail, 9,936 differential
  results read. Coverage 765/765; public licenses 104/104.

The saved 830-test five-module acceptance and all round-11 plants remain
applicable to the unchanged head (`m6-p1-f1-launchers.md`, *Module
acceptance on lane S*). They were not repeated. The stopped gate supplies
the completed comparison results above, not a completed acceptance or an
exact image-check/start-count and incremental CPU accounting. Nothing
was changed in implementation, trusted code, fixtures, goldens, promise
or governance in this continuation.

Full output, table, start/end CPU/load/UTC and exit:
`m6-p1-f1-data/final-lane-t-*`; full table also in `../runs/M6.md`.
Task stays under **Tasks in progress**, no Done line or review request.
The eventual review scope remains `main...M6-P1-f1`; branch `M6-P1`'s
task section and amendments at rounds 8–11; decisions `M6-P1, round 7`
through `M6-P1, round 11`; round-8 reviewer O3/O5; round-9 second opinion
S11/S12; round-10 reviewer O5; round-11 reviewer O3 on the user-writable
hsperfdata file. Normal T0 and the commit hook remain required.

Checkpoint foreground `make t0` **PASS, exit 0**, W12.7/180 s,
C/f13.6/240 CPU s, Q4/1/f1.00, every row ok. Gradle tests reuse the
passing T0 memo; no fixture or differential result is affected by these
documentation-only changes. Full table/output:
`m6-p1-f1-data/final-lane-t-checkpoint-t0.log`. This passing checkpoint
does not replace the failed gate. The ordinary commit hook enforces T0
again on the staged record, without any bypass.
