# Run logs

`docs/runs/<milestone>.md` (for example `M0.md`, `C1.md`) records the tier runs of one milestone: PLAN §10.1 for the
tiers, §11.2 for the triage role that writes them. Triage writes these files; a builder who runs `make gate` for a
task puts the output in the task's `STATUS.md` line, not here.

## What one entry holds

Add one entry per gate or deep run, newest last. Each entry has:

- **Header:** date (UTC), the tier (`t0`, `gate`, `deep`), the commit hash (`git rev-parse --short HEAD`) and the
  branch or worktree.
- **Command:** exactly what was run, for example `make gate` or `make deep AFFECTED=1`.
- **The table:** the table `scripts/gate.sh` prints, unchanged: every step with its result, seconds and budget, and
  the total. A step printed as `skipped (M<n>)` stays in the table, so that the log shows what was still missing.
  For a second run in a row (`make gate` twice), log both totals: the second must be at most 30 s (PLAN §10.3).
- **Budget verdict:** within budget or over, for `t0` (60 s) and `gate` (600 s). Over budget is a failure to fix by
  trimming or parallelizing; never write down a raised budget.
- **Counts, once the steps exist:** mismatches found by `diff`, monitor violations, mutation kill rates, coverage
  shortfalls, number of cache hits and misses (PLAN §10.3).
- **Failures:** the shrunk case path and its classification (PLAN §9.6), and where it was handed (`STATUS.md`
  "Failures under triage").

## Rules

- Copy output; do not summarize numbers by hand.
- Do not edit an earlier entry. A rerun is a new entry.
- A deep run also updates `verified/` when it passes (triage's prompt says how).
