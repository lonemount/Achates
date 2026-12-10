# M6-T4b-f1, builder step 2b (2026-10-20)

Base: `586d3d59c`, after trusted step 1 (`c6c3002b1`) and the reviewer's
ordering stop. Lane S1, cores 12–15. This is only step 2b from
`plan/M6-tasks.md`, “M6-T4b-f1 · designed”, and the design note's section 7.
The reviewer step on the review sets is next; triage owns the later full own
patch check and gate. No gate ran here.

## Refresh and preservation

Refreshed exactly step 1's eight context-only failures. The
[old/new patch diff](m6-t4b-f1-step2b/refresh.diff) records each change.
Only context and the old/new starting line numbers in `@@` headers differ.
The `-` and `+` lines are byte for byte identical and in the same order;
hunk counts, header suffixes, file headers, and index metadata are unchanged.
No product source, fixture, catalog entry or review set changed.

The deterministic [Java refresh](m6-t4b-f1-step2b/Refresh.java) locates each
original hunk's full preimage uniquely in the merged base `afb69cb3`, maps
its unchanged edit run into the current source using Git's line diff, and
checks that the complete run's preimage is unchanged. It takes the same
number of context lines on each side from the current source, then compares
the old and new ordered `-`/`+` lines before writing. An unmapped or changed
protected run stops it. It ran against the original patches at `586d3d59c`.
[Preservation output](m6-t4b-f1-step2b/preservation.tsv).

The separate [verifier](m6-t4b-f1-step2b/Verify.java) compares the patch files
directly with `git show 586d3d59c:<patch>`: equal line counts, every differing
line either space-prefixed context or a hunk header differing only in its
starting numbers. [All eight pass](m6-t4b-f1-step2b/verification.txt).

Each row below is one `.patch` under `mutation/patches/`. “Lines kept” counts
both removed and added lines, including unchanged hunks in the patch.

| Patch | Hunks | Context lines refreshed | `-`/`+` lines kept | Context change |
| --- | ---: | ---: | ---: | --- |
| own-off-alias-return-fresh-moved | 5 | 1 | 13 | The move's closing context now includes its TJ2 return. |
| own-off-alias-return-params-borrowed | 5 | 1 | 13 | The same TJ2 return. |
| own-off-alias-store-fresh-allocations | 3 | 2 | 8 | `movedValue` beside the store and `rewrittenState` at the move. |
| own-off-alias-store-params-borrowed | 3 | 2 | 8 | The same store and move context. |
| own-statics-store-into-owned-tree-allowed | 2 | 3 | 4 | The three leading context lines shift past the new `movedValue` assignment; the edit stays at `freshRoot`. |
| own-summary-drop-callee-writes | 1 | 1 | 4 | The surrounding call-write guard now checks `formedAt`. |
| own-summary-drop-receiver-writes | 1 | 1 | 2 | The same call-write guard. |
| own-summary-writes-move-readonly | 3 | 1 | 8 | The surrounding move now assigns `rewrittenState`. |

Every patch's changed hunk headers only update starting line numbers; their
old/new counts stay fixed. The three Binding hunks in each return patch
remain byte for byte unchanged. None required a changed removed line or a
change inside its protected run; no patch was routed back to step 1.

## Validation

The full patch check ran after the refresh:

```sh
for p in mutation/patches/*.patch; do git apply --check "$p" || exit; done
```

Exit 0, no output: all 103 patches apply individually to the branch.

The required root command ran in the foreground:

```sh
./gradlew -q -Pachates.t0=true test :frontend:cli:installDist
```

Root command: PASS, exit 0, quiet, approximately 278 s wall (16:21:46 to
16:26:24 UTC). The native-trace class completed all 60 tests with zero
failures/errors/skips; no known-stop occurrence.

The eight-entry planting command, also in the foreground:

```sh
bin/achates mutate --check-planting --tier quick --targets own \
  --only own-off-alias-return-fresh-moved,own-off-alias-return-params-borrowed,own-off-alias-store-fresh-allocations,own-off-alias-store-params-borrowed,own-statics-store-into-owned-tree-allowed,own-summary-drop-callee-writes,own-summary-drop-receiver-writes,own-summary-writes-move-readonly
```

Planting: PASS, exit 0, W181.933 s, user500.766 s, sys52.263 s (Bash `time`).
[Full output](m6-t4b-f1-step2b/planting.log),
[timing](m6-t4b-f1-step2b/planting.time). All eight apply and compile.

| Patch | Changed fixture parts | Plant time (s) |
| --- | ---: | ---: |
| own-off-alias-store-params-borrowed | 17 | 19.0 |
| own-off-alias-store-fresh-allocations | 14 | 18.5 |
| own-summary-drop-callee-writes | 152 | 18.2 |
| own-summary-drop-receiver-writes | 46 | 18.4 |
| own-statics-store-into-owned-tree-allowed | 3 | 18.3 |
| own-off-alias-return-params-borrowed | 47 | 18.1 |
| own-off-alias-return-fresh-moved | 14 | 18.6 |
| own-summary-writes-move-readonly | 91 | 18.4 |

The static-store mutant additionally reports three documents ended by the emitter,
including `OwnStaticRowStored#installTwice([[II)V` (allocation absent from the
resolution). The runner marks this planting check `ok`; the complete diagnostic
is kept for triage's later comparison against main. The planting command's
`survived` status is its apply/compile/dump result, not a mutation-suite verdict.
The full own patch outcome comparison remains triage's step 3.

After the final `STATUS.md` edit, the same foreground root Gradle command passed
again, exit 0, W0.969 s, quiet and up to date (Bash `time`).

`make t0` before committing: PASS, exit 0, W11.6/180 s, C15.1,
f1.69, judged8.9/240 CPU s, Q4/1. [Output and table](m6-t4b-f1-step2b/t0.txt).
The normal commit hook also runs t0; it is never bypassed.

Handoff: `M6-T4b-f1 · builder's 2b done; the reviewer step on the review sets next`.
