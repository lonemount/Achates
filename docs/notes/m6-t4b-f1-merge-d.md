# M6-T4b-f1: builder merge step (d), 2026-10-20

Lane S2, affinity 16–19, nproc 4. Starting HEAD `414e5785b`.
Step (c) is committed first: merge `f76607823` of main snapshot `325f3d9a2`,
rule-5 record `4c6826846`, section-10/O17 repair `61636b4e5`, and limited-round
request `414e5785b` are all ancestors. The worktree was clean.
The earlier builder forms are `ed4b62e13` (2b) and `10ce03bc1` (main's bytes).
Main has since advanced beyond the merged snapshot; no new merge is attempted.

## Port and preservation

The [Java refresher](m6-t4b-f1-merge-d/Refresh.java) is step 2b's reader with
its source base changed from `afb69cb3` to `325f3d9a2`. It finds each complete
hunk preimage uniquely in that base, maps its protected edit run through Git's
line diff to HEAD, checks the complete run is unchanged, and refreshes only
surrounding context and starting offsets. No removed line or added line changed,
nor any hunk count, metadata or file header. The independent
[verifier](m6-t4b-f1-merge-d/Verify.java) compares every byte against starting
HEAD, allowing only context and offset changes:
[all ten pass](m6-t4b-f1-merge-d/verification.txt).

The eight requested patches retain these catalog defects (`mutation/catalog.toml`):

| Patch suffix after `own-` | Hunks | Context lines changed | Mutation `-`/`+` lines kept | Defect retained |
| --- | ---: | ---: | ---: | --- |
| off-alias-return-fresh-moved | 7 | 0 | 17 | Track moves through groups/refinement and permit returning a moved fresh reference; parameter-owned references still reject. |
| off-alias-return-params-borrowed | 7 | 0 | 17 | Permit returning an original parameter reference, retaining rejection of moved fresh references. |
| off-alias-store-fresh-allocations | 4 | 2 | 4 | Permit fresh subtrees and already-moved references at array stores, retaining rejection of original parameter references. |
| off-alias-store-params-borrowed | 4 | 2 | 4 | Permit original parameter references at array stores, retaining rejection of moved fresh references. |
| statics-store-into-owned-tree-allowed | 2 | 0 | 4 | Treat a frozen reference as a fresh move into another tree. |
| summary-drop-callee-writes | 1 | 1 | 3 | Invalidate a call's effects without adding its writes to the caller summary. |
| summary-drop-receiver-writes | 1 | 1 | 5 | Omit only the callee receiver's writes from the caller summary. |
| summary-writes-move-readonly | 2 | 1 | 9 | Skip write recording for reference moves/copies into slots, retaining scalar writes. |

The return patches need only offsets: the original move transfer survives in
`rewriteMove`, including held-slot rewriting; KN4's Binding/State hunks remain
intact. The store patches' insertion still records a slot at the actual transfer,
now named `rewriteMove`; only its surrounding declaration/comment changed.
The two summary-drop patches keep `formedAt` in context and change the same
write transfer inside it. The move-readonly patch keeps the merged `movedValue`
assignment in context. No protected-line or changed-defect finding.

The requested all-patch check additionally found two context-only failures
outside the eight named conflicts: `own-statics-pass-writer-allowed` (the same
`formedAt` context) and `own-summary-writes-store-readonly` (the same
`movedValue` context). Both are builder-owned. Refreshed their context and offsets
to make the all-patch acceptance pass, preserving all 5 and 12 mutation lines
respectively, all protected runs and all hunk counts. Their defects remain
allowing writes through frozen call arguments and treating scalar stores as
reads. [Preservation output](m6-t4b-f1-merge-d/additional-preservation.tsv).
No product source, fixture, golden, catalog or review verdict changed.

## Validation and handoff

```sh
for p in mutation/patches/*.patch; do git apply --check "$p" || exit; done
```

PASS, exit 0, no output: all 103 patches apply individually.

The required foreground root command
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` passed,
exit 0, W279.030 s (Bash `time`; wrapper user/sys are not container CPU).
The native-trace class passed all 60 tests, zero failures/errors/skips;
no M6-flake3 occurrence. [Output](m6-t4b-f1-merge-d/root.log),
[timing](m6-t4b-f1-merge-d/root.time).

```sh
bin/achates mutate --check-planting --tier quick --targets own \
  --only own-off-alias-return-fresh-moved,own-off-alias-return-params-borrowed,own-off-alias-store-fresh-allocations,own-off-alias-store-params-borrowed,own-statics-store-into-owned-tree-allowed,own-summary-drop-callee-writes,own-summary-drop-receiver-writes,own-summary-writes-move-readonly
```

PASS, exit 0, W200.167 s, user557.108 s, sys54.875 s (Bash `time`),
foreground, default one job. Snapshot
`ff2ca9bd0f9af9b4aa681a893ea1fefd47f8937c877b1ed2b60137b4133e9832`.
[Full output](m6-t4b-f1-merge-d/planting.log),
[timing](m6-t4b-f1-merge-d/planting.time).

| Entry suffix after `own-` | Changed fixture parts | Plant time (s) |
| --- | ---: | ---: |
| off-alias-store-params-borrowed | 17 | 20.1 |
| off-alias-store-fresh-allocations | 14 | 19.8 |
| summary-drop-callee-writes | 152 | 19.7 |
| summary-drop-receiver-writes | 46 | 19.9 |
| statics-store-into-owned-tree-allowed | 3 | 20.6 |
| off-alias-return-params-borrowed | 47 | 20.5 |
| off-alias-return-fresh-moved | 14 | 21.0 |
| summary-writes-move-readonly | 91 | 20.5 |

All eight apply and compile; all counts equal step 2b's record. The static-store
mutant has the same three documents ended by the emitter as before, including
`OwnStaticRowStored#installTwice([[II)V` (allocation absent from the resolution).
The preflight marks it `ok`; its complete diagnostic remains in the log. This
is the apply/compile/dump preflight, not a mutation-suite verdict or the limited
review's manifest/resolution comparison. Run record: `docs/runs/M6.md`,
“M6-T4b-f1 — builder merge step (d)”.

`git diff --check` passes. Foreground `make t0`: PASS, exit 0,
`total ok wall=12.5 budget=60 limit=180.0 C=16.1 f=1.73 judged=9.3 Q=4/1 S=240.0`.
[Full output/table](m6-t4b-f1-merge-d/t0.log). The commit runs the normal
pre-commit hook's T0 too; no hook is bypassed.

Reviewer step (e) follows this commit: bring the README onto the merged branch
and run the limited round. The task stays under Tasks in progress; this builder
step does not replace the reviewer's work or triage's gate/Done handoff.
