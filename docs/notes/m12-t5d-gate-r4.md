# M12-T5d — round 4 gate (2026-11-11)

Opened clean at `ff9f201d7`, lane T, cores 0,2,4,6, 16 GB.
`HEAD...main` was `207 4`; `git merge main` merged `2ad08ab92`
without conflicts as `077b2616d`. Those four incoming commits change only
`STATUS.md` and `docs/notes/m12-s3-test-review.md`. Main stayed unchanged.

## Owned failure and repair

The first foreground gate failed only `gradle build`: `:frontend:emit:gateTest`,
17 tests, three failures, all in `TvEmitterTest`. Their Lean builds returned 0;
the existing warning-free assertions failed at lines 346, 361 and 504:

- `theDataAndProofProductsElaborateIndependentlyOfMain`;
- `scalarConstantsCloseBothHeapPreservationAndResultAgreement`;
- `markerCallersHaveCheckedTheoremsWithoutHelperTheorems`.

The library replay emitted exactly the two deprecation warnings at
`ClassFacts.lean:489` and `:493`. Owner: builder-trusted. Replaced `if_pos`
with `ite_eq_left` and `if_neg` with `ite_eq_right` in `choose_true` and
`choose_false`. No test/assertion, theorem statement, executable definition,
coverage, fixture, golden, comparison, promise, option or limit changed.

**Pinned Lean API inspection:** Lean v4.34.1,
`/cache/elan/toolchains/leanprover--lean4---v4.34.1/src/lean/Init/Core.lean`,
lines 1179–1194. `if_pos hc` is defined as `ite_eq_left hc`; `if_neg hnc`
is defined as `ite_eq_right hnc`. Both aliases are deprecated since
2026-07-21. The substitutions call those exact bodies directly, with the
same arguments and propositions. Reproduce the inspection with
`sed -n '1177,1195p' <toolchain>/src/lean/Init/Core.lean`.
The three failing assertions remain unchanged. The focused class passes
all four gate tests after the repair (69.333776 s wall).

## Commands and results

Each long command ran in the foreground, alone, with no limit or worker
change. The Python wrappers record elapsed wall and waited-child CPU;
the gate's own table accounts for the entire container, including daemons.

| Command (all under `taskset -c 0,2,4,6`) | Result | Wrapper wall s |
|---|---|---:|
| `make proofs` | Pass once; nine models match; 54 IR entries / 54 Tv theorems; all audits pass, no stale products | 21.386362 |
| first `make gate` | Owned warning failure above; 25 ok, one failed, three cancelled check rows | 369.791995 |
| `./gradlew :frontend:emit:gateTest --tests achates.emit.TvEmitterTest` | Four tests, zero failures | 69.333776 |
| second `make gate` | All 202 check rows pass (69 memoized); aggregate CPU budget alone exceeded | 1520.165008 |

The second gate's official total is wall 1518.9 s, CPU/judged 4669.4 s,
factor 1.00, Q=4/1, S=2400.0 s, budget 600 s, wall limit 1800 s.
No failed, cancelled, over-cap or wall-limit-stopped check. This counts
under CLAUDE.md and the task brief; no third gate. Gradle: 44 Test tasks,
42 EXECUTED / two NO-SOURCE. `MutationDomainTest`: 5/5 pass;
`MutationNativeTraceTest`: 60/60 pass. No M6-flake3 occurrence.

The repaired-source library/conformance build passes (606.0 s);
the gate's fresh `proofs` row passes (81.1 s, nine models / 54 theorems and
all audits); M12-T4 and M12-T5d each report zero failures. Generated code:
1,738 packages, zero memoized, 1,738 built without warnings, every executable
lists its registry, planted failures caught (649.4 s). Differential and
all-fixture evidence pass (29.4 / 23.0 s). Both complete tables and all their probe readings
are appended under the existing round-3 response in
`docs/reviews/M12-T5d.md`.

The initial load-only wait started no gate. Short activity bursts kept the
trailing load high; after measuring current CPU activity, both gates started
following three consecutive five-second samples at least 95% idle on the
host and every allotted CPU. First start: host idle 96.31–99.28%, allotted
CPUs at least 99.2%; second: host idle 99.12–99.21%, allotted CPUs at least
95.77%. Trailing start loads 4.12 / 3.04 are retained, as are all samples.
No probe quiet-CPU constant was changed. The abandoned wait is not a gate
attempt or a wall-limit stop.

The 2,192-package / 12,622-accepted / 12,571-audited-theorem whole acceptance
remains the preceding response's run on `e6f48eb4a`. The only subsequent
proof-source edit is the exact alias-body substitution above; this gate and
the focused regression check it. The whole run was not repeated. No cost
comparison ran, per the latest brief. No golden changed in this session;
the review still inventories 1,747 Tv and five Ir goldens for PLAN 11.6.

Raw logs stay under `build/m12-t5d-gate-r4/`; commands, times, raw byte
counts, SHA-256 hashes, source hash and CPU samples are in
[m12-t5d-gate-r4.json](m12-t5d-gate-r4.json). No raw log is committed.

## Commit validation

Foreground `taskset -c 0,2,4,6 make t0` passes, exit 0, 41.824755 s wall.
Official row: `total ok wall=41.3 budget=60 limit=180.0 C=45.9 f=1.00 judged=45.9 Q=4/1 S=240.0`.
No cold Gradle stop or cure, MutationNativeTraceTest stop or outside failure.
The normal pre-commit hook remains enabled; no bypass. Commit subject:
`M12: tv: request round 4 after qualifying gate`.
