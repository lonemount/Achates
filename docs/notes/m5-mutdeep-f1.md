# M5-mutdeep-f1: affected deep's mutation row

2026-10-10, builder, branch `M5-mutdeep-f1`, base `4522a122`.

Decision "M5-mutdeep", item 3, and `plan/M5-tasks.md`'s follow-up
M5-mutdeep-f1 place mutation analysis in the whole deep route (C1 and C2).
PLAN sections 9.5 and 10.4 distinguish measuring the suites against planted
bugs from checking the changed component.

Reading `scripts/gate.sh` showed that `tier_deep` first checks whether
`achates affected --since <revision> --list files` succeeds. Only
`AFFECTED=1` with a successful lookup chooses the affected route; a failed
lookup falls back to the whole route. Both routes run the whole gate first.
The affected route now uses `skip "mutation analysis" AFFECTED`; the whole
route retains its existing `bin/achates mutate --targets all --tier deep
--report build/mutation-deep.md` command.

The self-test calls the real `tier_deep` function in a scratch directory,
with subshell-local stand-ins for `tier_gate`, `review_deep`, `step`, and
`skip`, plus a scratch `bin/achates` that accepts only the two expected
affected-selection queries. Steps print their arguments without executing
them. The check compares the complete mutation row in each route, so a
missing row, duplicate row, wrong skip reason, or changed whole-route command
fails it. No actual tier, suite, or mutant runs in this route probe.

Acceptance and gate results are recorded in `docs/runs/M5.md`.
