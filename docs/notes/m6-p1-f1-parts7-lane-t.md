# M6-P1-f1: parts 7 and 7b lane-T gate

2026-10-14, builder; implementation head `b41dd0fd`.

One plain foreground make gate from b41dd0fd on lane T (cpuset 0,2,4,6; cpu.max=400000 100000), with unchanged ACHATES_CACHE=/cache/achates and no wrapper, observer or other timed work beside it. PASS, exit 0: all 110 check rows / 87 review sets ok (93 fresh, 17 memoized); review/M5-T2c 27.0 judged CPU s <=48 (W41.5, f1.00). Tier W570.9/1800 s, C/f2007.1/2400 CPU s, Q4/1/f1.00. No set over cap, cancellation, wall-limit end or CodeCache failure; no gate rerun.

The only gate command was `make gate`, issued directly in the foreground.
Only tool waits read its output while it ran; no shell wrapper, observer,
watcher or parallel command was used. The gate's own scheduler ran its
steps as usual. The table and probe readings were captured from its final
output after it exited; `m6-p1-f1-data/part7b/lane-t/gate-table.txt` contains
them verbatim, and `gate.exit` is 0. Earlier verbose output was truncated
by the tool transport; no complete raw gate log is claimed. The complete
final table is also in `../runs/M6.md`.

Saved round-18 acceptance is retained without repeating it: 948 tests,
zero failures/errors/skips, gate-tagged cases included. Commands and
baseline/green outputs for P1–P10, the key regression and census are in
`m6-p1-f1-launchers.md`, Part 7 and Part 7b, and its part7/part7b data.
The gate's differential reports 14157/14157 methods in 1323 units,
2797659 rows, zero mismatches/errors/timeouts/crashes/unrun model rows or
stopped batches, 0 memoized. Evidence reports 12239/12239 methods passing
and all 1884 stored evidence documents equal. Coverage is 765/765 and
public licenses 104/104.

`STATUS.md` moves the ready line to Done with the combined result.
`docs/reviews/M6-P1-f1.md` requests review only of `5595469b..M6-P1-f1`,
implementing the round-16 part-7 and round-17 part-7b sections of
`git show M6-P1:plan/M6-tasks.md`, with the round-18 amendments. The
parts-1–6 approval is preserved below the request. Reviewer and operator
merge gates remain; no merge or push is performed in this session.

This continuation changes records only: no product repair, trusted path,
fixture, promise, governance, memo key, set, cap, budget, share, limit or
cache-setting change. No host-load wait or hook bypass.

Ordinary foreground `make t0` **PASS first run, exit 0**, all rows ok:
W4.5/180 s, C/f5.4/240 CPU s, Q4/1/f1.00. Full output:
`m6-p1-f1-data/part7b/lane-t/t0.log`. It used this container's unchanged
ACHATES_CACHE. The normal commit hook enforces T0 again.
