# M6-P1-f1: fifth-round census repair, lane-T gate

Builder, 2026-10-15; implementation head **5ca143c2**
(`5ca143c20fcac3029675b2767a9f3fa281aa33dc`), continuing the saved
lane-S acceptance in `m6-p1-f1-launchers.md`, “Fifth round”.
The person authorized **“5th round, fix C18-C22”** after round 4's
rejection at `bee20230` (PLAN §11.8).

One plain foreground `make gate` alone on lane T, cpuset `0,2,4,6`,
cpu.max `400000 100000`, unchanged `ACHATES_CACHE=/cache/achates`:
**PASS, make exit 0**, all **111 check rows / 88 review sets ok**
(66 fresh, 45 memoized). W181.4/1800 s, raw and judged CPU577.3/2400 s,
Q4/1, f1.00: within the share under PLAN §10.3 item 8.
The repaired `review/M6-P1-f1-p7` set passes freshly: W28.6 s,
C/f16.2 CPU s. `review/M5-T2c` retains its memoized passing result.
No red row, cap failure, cancellation, wall-limit end or CodeCache
failure; no warm-up or rerun. Only tool-session output waits during
the gate: no wrapper, observer, concurrent command or host-load wait.

The complete final table, accounting rows and probe readings are saved in
`m6-p1-f1-data/census-round5/lane-t-gate-table.txt` and `../runs/M6.md`.
Verbose fixture/differential output was clipped by tool transport;
the final table is complete. This is a table record, not a complete raw log.
Quick differential: **14157/14157 methods**, 2797659 rows, zero
mismatches/errors/timeouts/crashes, all 14157 memoized. Evidence:
**12239/12239 pass**, all 1884 stored documents equal.

Saved fifth-round acceptance is retained, without rerunning it:
unchanged whole reviewer set **50/50 PASS**, C- and L1/L2 allowed,
all compiled C0–C22 caught; full fresh module acceptance **952/952 PASS**,
all 50 gate-tagged tests included, zero failures/errors/skips.
Commands and complete outputs are in the launchers note's “Fifth round”
and `m6-p1-f1-data/census-round5/{reviewer-first.log,acceptance.log,acceptance-summary.txt}`.
Those probes use scratch stores; gate, ordinary T0 and the normal hook
keep this container's own ACHATES_CACHE unchanged.

The test-only repair selects the full top-level declaring type,
module/source path and exact parsed parameter types for each exception,
independently for every constructor/overload (C18/C19). It refuses
pipeline calls/references (C20), guards access to all declared private
EvidenceChannel fields (C21), and reserves literal descriptor-path
components `fd` independently of the opening API (C22).
The test header and launchers note's “Current output census: fifth-round
scope and limits” state the complete finite syntax inventory and named
helper exceptions.

The limits are explicit: no general type/data-flow/path resolution,
cross-file aliases/shadow resolution or proof of allowed methods'
semantics. Hidden names/dynamic linkage, reflection/MethodHandle lookups,
native/runtime-generated code, descriptor paths computed without a literal
`fd` component, external commands and unlisted existing/future APIs are
outside this census. Ordinary lambdas and named references are parsed.
The census alone does not close FR3's class: framed replies/private socket
construction and P1–P10 against the real runner remain the other guards.
Runtime unchanged since `b41dd0fd`; no earlier plant verdict is revised.

STATUS.md moves the task to Done. `docs/reviews/M6-P1-f1.md` requests
**limited parts-7/7b review round 5, the person's fifth round**, naming
5ca143c2, the gate and these limits. Branch range `main...M6-P1-f1`;
limited range `5595469b..M6-P1-f1`; repair `bee20230..5ca143c2`.
Implements the round-16 part-7 and round-17 part-7b task sections on
M6-P1 with round-18/19 amendments, FR3 and LeanRunClient merge note (d),
PLAN §9.4/§10.3/§11.8. All four earlier limited-review verdicts and
parts-1–6 approval (`489874c4`) remain. Reviewer verdict and operator
merge gate remain required; merge after C1 closes, before M6-P1.

This continuation changes records only. No task-named trusted/review-trigger
path differs from main; no affected deep is required.

Ordinary foreground `make t0` **PASS first run, exit 0**, every row ok:
W4.7/180 s, C/f5.5/240 CPU s, Q4/1/f1.00. Complete output:
`m6-p1-f1-data/census-round5/lane-t-t0.log`. The normal commit hook
enforces T0 again with this container's own unchanged ACHATES_CACHE.
