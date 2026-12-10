# M6-P1-f1: fourth-round census repair, lane-T gate

Builder, 2026-10-15; implementation head **d4fa9bbd**, continuing the
lane-S acceptance in `m6-p1-f1-launchers.md`, “Fourth round”.
The person authorized **“4th round, fix + state its limits”** after the
third rejection at `2613f98b` (PLAN §11.8).

One plain foreground `make gate` alone on lane T, cpuset `0,2,4,6`,
cpu.max `400000 100000`, unchanged `ACHATES_CACHE=/cache/achates`:
**PASS, make exit 0**, all **111 check rows / 88 review sets ok**
(66 fresh, 45 memoized). W181.4/1800 s, raw and judged CPU572.2/2400 s,
Q4/1, f1.00: within the share under PLAN §10.3 item 8.
The repaired `review/M6-P1-f1-p7` set passes freshly: W26.7 s,
C/f15.0 CPU s. `review/M5-T2c` retains its memoized passing result.
No red row, cap failure, cancellation, wall-limit end or CodeCache
failure; no warm-up or rerun. Only tool-session output waits during the
gate: no wrapper, observer, concurrent command or host-load wait.

The complete final table, accounting rows and probe readings are saved in
`m6-p1-f1-data/census-round4/lane-t-gate-table.txt` and `../runs/M6.md`.
Verbose fixture/differential output was clipped by the tool transport;
the final table is complete. This is a table record, not a complete raw log.
The gate's quick differential reports **14157/14157 methods**, 2797659
rows, zero mismatches/errors/timeouts/crashes, all 14157 memoized.
Evidence reports **12239/12239 pass**, all 1884 stored documents equal.

Saved fourth-round acceptance is retained, without rerunning it:
unchanged whole reviewer set **45/45 PASS**, C- and L1/L2 allowed,
all compiled C0–C17 caught; fresh module acceptance **950/950 PASS**,
all 50 gate-tagged tests included, zero failures/errors/skips.
Commands and complete outputs are in the launchers note's “Fourth round”
and `m6-p1-f1-data/census-round4/{reviewer.log,acceptance.log,acceptance-summary.txt}`.
Those probes use scratch stores; gate, ordinary T0 and the normal hook
keep this container's own ACHATES_CACHE unchanged.

The repair at d4fa9bbd is test-only: SelectorProvider socket factories,
socket-field accessors, diagnostic text call sites, ChildOutput's nested
reader helper and LeanRunClient.request's three-parameter overload.
The test parses every main Java source in
`frontend/{jvmrun,conformance,diff,verify}` with JavacTask.parse,
without type attribution. The finite API inventory, named class/method
exceptions, lambda/drain forms and overload rules are stated in the
test header and the launchers note's “Current output census” table.

Its stated limits stand: no arbitrary alias/type/data-flow resolution or
proof of allowed methods' semantics; reflection, method handles/lambdas
built from strings, native code, runtime-generated code and later APIs
are outside this finite inventory. The census alone does not close FR3's
class. Framed replies/private socket by construction and P1–P10 against
the real runner remain the other guards. Runtime unchanged since
`b41dd0fd`; no earlier plant verdict is revised.

STATUS.md moves the task to Done. `docs/reviews/M6-P1-f1.md` requests
**limited parts-7/7b review round 4, the person's fourth round**, naming
d4fa9bbd, the gate and these limits. Branch range `main...M6-P1-f1`;
limited range `5595469b..M6-P1-f1`; fourth-round repair
`2613f98b..d4fa9bbd`. Implements the round-16 part-7 and round-17
part-7b task sections on M6-P1 with round-18/19 amendments, FR3 and
LeanRunClient merge note (d), PLAN §9.4/§10.3/§11.8.
All three earlier limited-review verdicts and parts-1–6 approval
(`489874c4`) remain. Reviewer verdict and operator merge gate are
still required; merge after C1 closes, before M6-P1.

This continuation changes records only; the branch changes none of the
task's named trusted/review-trigger paths. No affected deep is required.

Ordinary foreground `make t0` **PASS first run, exit 0**, every row ok:
W4.6/180 s, C/f5.4/240 CPU s, Q4/1/f1.00. Complete output:
`m6-p1-f1-data/census-round4/lane-t-t0.log`. The normal commit hook
enforces T0 again with this container's own unchanged ACHATES_CACHE.
