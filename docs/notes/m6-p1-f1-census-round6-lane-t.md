# M6-P1-f1: sixth-round census repair, lane-T gate

Builder, 2026-10-15; implementation head **87917ce5**
(`87917ce51263086285ae4188c9d3fb2ddcd93402`), continuing the saved
lane-S acceptance in `m6-p1-f1-launchers.md`, “Sixth round”.
The person authorized **“6th round: one-line fix, then guard by
construction later”** after round 5's rejection at `e1f08d60`
(PLAN §11.8).

One plain foreground `make gate` alone on lane T, cpuset `0,2,4,6`,
cpu.max `400000 100000`, unchanged `ACHATES_CACHE=/cache/achates`:
**PASS, make exit 0**, all **111 check rows / 88 review sets ok**
(66 fresh, 45 memoized). W182.0/1800 s, raw and judged CPU582.5/2400 s,
Q4/1, f1.00: within the share under PLAN §10.3 item 8.
The repaired `review/M6-P1-f1-p7` set passes freshly: W30.2 s,
C/f17.0 CPU s. `review/M5-T2c` retains its memoized passing result
under the task's at-most-48 judged CPU-s condition.
No red row, cap failure, cancellation, wall-limit end or CodeCache
failure; no warm-up or rerun. Only tool-session output waits during
the gate: no wrapper, observer, concurrent command or host-load wait.

The complete final table, accounting rows and probe readings are saved in
`m6-p1-f1-data/census-round6/lane-t-gate-table.txt` and `../runs/M6.md`.
Verbose output was clipped by tool transport; the final table is complete.
This is a table record, not a complete raw log.

Saved sixth-round acceptance is retained without rerunning it:
unchanged whole reviewer set **53/53 PASS**, C- and L1/L2 allowed,
all compiled C0–C25 caught; fresh module acceptance **953/953 PASS**,
all 50 gate-tagged tests included, zero failures/errors/skips.
Commands and complete outputs are in the launchers note's “Sixth round”
and `m6-p1-f1-data/census-round6/{reviewer.log,acceptance.log,acceptance-summary.txt}`.
Those probes use scratch stores; gate, ordinary T0 and the normal hook
keep this container's own ACHATES_CACHE unchanged.

The test-only repair requires EvidenceChannel to be a class with no
explicit superclass. Its regression covers implicit record members and
state moved into a same-file superclass. Runtime unchanged since
`b41dd0fd`; the existing finite syntax inventory and stated limits remain.
The census is a tripwire, not a proof of complete acquisition-path
coverage. The person's after-merge follow-up gives answers a type creatable
only by the framed reader; it remains recorded in STATUS.md's Findings
and the launchers note. No implementation of that follow-up here.

STATUS.md moves the task to Done. `docs/reviews/M6-P1-f1.md` requests
**limited parts-7/7b review round 6, the person's sixth round**, naming
87917ce5 and this gate. Branch range `main...M6-P1-f1`;
limited range `5595469b..M6-P1-f1`; repair `e1f08d60..87917ce5`.
Implements the round-16 part-7 and round-17 part-7b task sections on
M6-P1 with round-18/19 amendments, FR3 and LeanRunClient merge note (d),
PLAN §9.4/§10.3/§11.8. All five earlier limited-review verdicts and
parts-1–6 approval (`489874c4`) remain. Reviewer verdict and operator
merge gate remain required; merge after C1 closes, before M6-P1.

This continuation changes records only. No task-named trusted/review-trigger
path differs from main; no affected deep is required.

Ordinary foreground `make t0` **PASS first run, exit 0**, every row ok:
W4.6/180 s, C/f5.6/240 CPU s, Q4/1/f1.00. Complete output/table:
`m6-p1-f1-data/census-round6/lane-t-t0.log`. Container ACHATES_CACHE
remains unchanged; the ordinary commit hook is enabled.
