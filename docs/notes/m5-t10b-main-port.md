# M5-T10b: approved reducer port to main

Builder, 2026-10-11. Approved branch tip: `6dabb24e` (round 3).
Merged main candidate: `36309747`, 223 commits ahead of the old merge.
This session runs at nice 19 with the existing two-core quota and CPU
affinity 2–3, beside M5-T6a. No gate, deep or catalog mutants run.

## Conflict resolutions

`docs/testing.md` keeps both the loaded-review row and main's deep-verdict
self-test row. `AchatesCommand` keeps the lazy registration from this branch.
Main added `mutate`, so `CommandIndex` registers `MutateCommand` alongside
the existing command metadata. The existing eager-contract comparison and
fresh-JVM loading regression now cover it, using help only.

Main's M5-F3b R1 and M5-F3b-f1 document derivation remain unchanged. There
is no diff against main in any trusted component, expected fixture,
ProofRegression or Aeneas bridge, so the approved review report is retained.

The three reviewer conflicts take main's exact bytes, without builder
authorship: M2-T6a/reads, M4-F2/reads and M5-T10a/reads. STATUS records every
line dropped from `6dabb24e`, including comments and original line numbers.
All twenty M2-T6a fixture declarations in the dropped duplicate block are
already in main's refreshed list. M4-F2 reverts to main's coarse `cli` and
loses `status milestone`. M5-T10a keeps main's GateSupervisor declaration
and loses this branch's review-loaded helper declaration. The reviewer
ports these next, before the operator's gate after M5-T6b's line.

## Repository role-check behavior

Inspection of `scripts/check-role-paths.sh`, `staged_paths`, shows that a
merge's edited paths are the diff between the staged tree and
`git merge-tree --write-tree HEAD MERGE_HEAD`. Its unresolved conflict
blobs contain markers, so either clean parent version differs. Thus taking
main's exact bytes is treated as a builder edit of reviewer-owned paths.
The staged role check rejects exactly those three files.

`scripts/hooks/pre-commit` invokes that check for `agent-builder`, before
T0. The role cannot edit governance scripts. No author/role change, hook
bypass, unstaging of the resolutions or temporary file hiding is attempted.
STATUS records the required human/operator action. The merge cannot be
committed by the builder until that governance block is resolved.

The STATUS union also restores one obsolete finding from the common base:
M5-F2b's `OwnStaticNonFinalRead` evidence gap. Rule 5 requires its removal
in a separate cleanup commit after the merge commit. That remains pending
while the merge commit is blocked; other added STATUS findings and gate
records belong to this branch.

## Validation

The exact rule-5 Gradle line passes in 290.525 wall seconds. CLI fast tests
are 277/277 with no failures, errors or skips. CommandLoadingTest passes
all three methods; DocumentDerivationTest and all sixteen IrRewritesTest
methods pass. The command-contract check compares against the eager model
including main's new command; the loading probe checks that unselected
commands do not load MutateCommand.

`bash scripts/gate.sh --prove-reads M5-T10a` exits 0 in 47.674 seconds.
Its missing review-loaded helper emits diagnostics when tools source the
copied scripts, although the pure-path set's checks still pass. This is
recorded for the reviewer's port, not described as an R6 comparison.

Foreground T0 exits 0: wall 130.5, judged CPU 117.6 / 120 seconds, Q=2,
factor 1.00, limit 180. All 1,869 IR documents and manifests and all 9,657
Lean modules match. All 14,122 smoke methods pass: 676,380 rows, zero
mismatches or errors, all methods memoized. No budget, share, cap, limit,
probe or input count changes. Full table: docs/runs/M5.md, main port.

The actual merge commit attempt was then rejected by pre-commit on exactly
the same three reviewer reads paths, before its T0. No commit was created.
The resolved merge and these records remain staged: HEAD `6dabb24e`,
MERGE_HEAD `36309747`. The operator action and separate STATUS cleanup
remain pending; no hook bypass was attempted.
