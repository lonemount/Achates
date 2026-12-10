# M4-F4: checking the patches after activation

2026-10-08, builder, branch `M4-F4`. Main `38b39645` (Merge M4-T2a)
was merged first at `38a748ca`, with normal hooks. This resolves the
lifter dependency recorded in `m4-f4-patches.md`; that note's validation
section describes the earlier pre-activation run.

The new `OwnChecker.check` open-class flow pass follows the summary
component loop. It made the trailing context of
`own-summary-scc-single-round.patch` stale. The refresh uses that pass's
first two comments as context and updates the blob identifiers. Its
only planted source change remains `while (changed)` to `while (false)`:
one round per component, with the new open-class pass left intact.
The other twelve M4-F4 patches required no refresh. Product sources,
catalog fields, fixture verdicts, limits and comparisons are unchanged
by this continuation.

The original patch map and API observations remain in
`docs/notes/m4-f4-patches.md`. Validation output and timings for this
continuation go in `docs/runs/M4.md`, "M4-F4 activated-pipeline continuation".
Patch intent still requires the separate reviewer step of M4-F4.
M4-T9a owns the catalog's suite runs and mutation score; the builder's
patch check establishes application, compilation and a nonzero fixture
change count.
