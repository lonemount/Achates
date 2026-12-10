# M6-P1-f1: round-2 census repair, lane-T gate

Builder, 2026-10-14; implementation head **eae6ff7e**, continuing the
lane-S hand-off in `m6-p1-f1-census-class.md`.

One plain foreground `make gate` alone on lane T, cpuset `0,2,4,6`,
cpu.max `400000 100000`, unchanged `ACHATES_CACHE=/cache/achates`:
**PASS, make exit 0**. W180.7/1800 s, raw and judged CPU571.3/2400 s,
Q4/1, f1.00. The tier is within its share under PLAN §10.3 item 8.
The repaired `review/M6-P1-f1-p7` set passes freshly: W25.0 s,
C/f14.3 CPU s, f1.00. `review/M5-T2c` is memoized, retaining its
passing result. No red check row, cap failure, cancellation, wall-limit
end or CodeCache failure; no rerun or warm-up. Only tool-session waits
read output during the gate; no wrapper, observer, concurrent command or
host-load wait was used.

The tool transport truncated verbose output, including the beginning of
the final table. The surviving **68 check rows**, all ok, plus complete
accounting rows, probe readings and final verdict are recorded in
`m6-p1-f1-data/census-class/lane-t-gate-table.txt` and `../runs/M6.md`.
This is explicitly a table tail, not a complete table or raw log. No
omitted row timings or fresh/memo counts are inferred. The exit result
and final total are intact; the gate is not repeated to recover output.

Saved acceptance on this repair is retained: unchanged whole reviewer
set **40/40 PASS**, C- and L1 allowed, all compiled C0–C13 caught; module
acceptance **950/950 PASS**, all 50 gate-tagged cases included, no
failures/errors/skips. Exact commands and complete acceptance outputs
are in `m6-p1-f1-census-class.md` and its census-class data. Those probes
used scratch stores; ordinary T0 and the normal hook retain this
container's own ACHATES_CACHE.

The task moves to Done in STATUS.md. `docs/reviews/M6-P1-f1.md` requests
**limited parts-7/7b round 3**, naming repair eae6ff7e and the gate result,
with branch range `main...M6-P1-f1` and limited range
`5595469b..M6-P1-f1`. Round 3 is the last before the person under
PLAN §11.8. Both earlier limited-review verdicts and parts-1–6 approval
are retained. Reviewer verdict and operator merge gate remain required;
merge after C1 closes and before M6-P1.

This continuation changes records only. No branch change in the trusted
or review-trigger paths named by the task; no affected deep required.

Ordinary foreground `make t0` **PASS first run, exit 0**, all rows ok:
W4.6/180 s, C/f5.4/240 CPU s, Q4/1/f1.00. Output:
`m6-p1-f1-data/census-class/lane-t-t0.log`. The normal commit hook
enforces T0 again with the container's own unchanged ACHATES_CACHE.
