# M6-P1-f1: census F1 repair, lane-T gate

Builder, 2026-10-14; implementation head **97673954**. This continues
the lane-S hand-off in `m6-p1-f1-census-f1.md` without another product
change. The reviewer set remains unchanged.

The only gate command was plain `make gate`, issued in the foreground
on lane T: cpuset `0,2,4,6`, cpu.max `400000 100000`, unchanged
`ACHATES_CACHE=/cache/achates`. No wrapper, observer, watcher or other
timed work ran beside it; only tool waits read its output. No host-load
wait, scratch-cache substitution, warm-up or gate rerun.

**PASS, make exit 0**: all **111 check rows / 88 review sets ok**
(66 fresh, 45 memoized). Tier W177.6/1800 s, raw and judged CPU
567.2/2400 s, Q4/1, f1.00. No red row, set over cap, cancellation,
wall-limit end or CodeCache failure. `review/M6-P1-f1-p7` passes freshly
in the gate: W23.0 s, C/f12.5 CPU s, f1.00; `review/M5-T2c` is memoized.
The verdict is within the budget under PLAN §10.3 item 8, without
invoking an exception.

The complete final table and probe readings were captured from the tool
output after exit: `m6-p1-f1-data/census-f1/lane-t-gate-table.txt` and
`lane-t-gate.exit`. The table is also appended to `../runs/M6.md`.
Earlier verbose output was truncated by the tool transport; no complete
raw gate log is claimed.

Saved acceptance is retained: the reviewer's unchanged whole set
**32/32**, including C- and all seven compiled census plants, and fresh
module acceptance **948/948**, including the 50 gate-tagged cases, no
failures/errors/skips. The exact acceptance commands and outputs are in
`m6-p1-f1-census-f1.md` and its census-f1 data. There is no need to repeat
that completed acceptance in this gate-only continuation.

`STATUS.md` moves the claimed task to Done. `docs/reviews/M6-P1-f1.md`
requests limited parts-7/7b review round 2, naming repair 97673954 and
the gate result, on `5595469b..M6-P1-f1` (branch `main...M6-P1-f1`).
The round-16 part-7 and round-17 part-7b sections on
`M6-P1:plan/M6-tasks.md`, with their round-18/19 amendments, remain
the scope. Parts 1–6 approval and the historical round-1 rejection are
preserved. Reviewer verdict and operator merge gate remain required;
no merge or push.

This continuation changes records only. No trusted path, fixture,
governance, promise, key, cap, budget, share, limit or cache setting changes.
The branch has no change in the trusted/review-trigger paths named in
the task, so no affected deep is required. Ordinary T0 and the normal
commit hook use the container's own unchanged ACHATES_CACHE.

Ordinary foreground `make t0` **PASS first run, exit 0**, every row ok:
W4.5/180 s, C/f5.4/240 CPU s, Q4/1/f1.00. Complete output:
`m6-p1-f1-data/census-f1/lane-t-t0.log`. The normal commit hook enforces
T0 again.
