# M6-T4b-f1: builder merge step (a), 2026-10-20

Lane S2, affinity 16–19, nproc 4. Starting HEAD:
`7652d4648ecdfce7bafe5539e009e037156db153`. Main:
`325f3d9a22975e99be4a2dfc7334d87d1770e5f0`.

The explicit continuation splits the merge by role (plan/M6-tasks.md R10(a)).
Both prerequisite stops, `696069b42` (builder-trusted) and `7652d4648`
(reviewer), are committed ancestors of HEAD. This is step (a) only. Step (b)
belongs to the reviewer; step (c) merges main and applies section 10/O17;
step (d) ports these eight patches to that merged code; step (e) is the
reviewer's README port and limited round. The overall task remains in progress.

Ran `git checkout main --` with exactly these paths:

```text
mutation/patches/own-off-alias-return-fresh-moved.patch
mutation/patches/own-off-alias-return-params-borrowed.patch
mutation/patches/own-off-alias-store-fresh-allocations.patch
mutation/patches/own-off-alias-store-params-borrowed.patch
mutation/patches/own-statics-store-into-owned-tree-allowed.patch
mutation/patches/own-summary-drop-callee-writes.patch
mutation/patches/own-summary-drop-receiver-writes.patch
mutation/patches/own-summary-writes-move-readonly.patch
```

The patches are main's exact bytes, including its patch context whitespace.
`git diff --cached --check` reports space-only context lines and final blank
context lines in the two return patches; those bytes are required by this
step and are retained. No patch is refreshed against the current checker in
this step. The earlier context refresh `ed4b62e13` and its preservation audit
in `m6-t4b-f1-step2b.md` remain in history for step (d).

The required foreground root command
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` passed,
exit 0, W276.588 s (Bash `time`; user/sys measure the wrapper, not all daemon
work). All 60 `MutationNativeTraceTest` tests passed, with zero failures,
errors or skips; no M6-flake3 stop. [Root output](m6-t4b-f1-merge-a/root.log).

`make t0` passed, exit 0, total ok W14.5/180 s, C17.5, f1.00,
judged17.5/240 CPU s, Q4/1. [Output and table](m6-t4b-f1-merge-a/t0.log).
The patch commit is `10ce03bc1` (Role: builder). Its normal hook passed t0,
total ok W11.0 s, C13.6, f1.67, judged8.1/240 CPU s. No hook bypass.

After that ordinary commit, ran
`git merge-tree --write-tree --name-only HEAD main`: exit 1, trial tree
`f81488796781f003ebe2ab9ae3d32bc49dcb4634`.
[Complete output](m6-t4b-f1-merge-a/preflight.txt). The four remaining conflicts:

```text
docs/ownership.md
frontend/own/src/main/java/achates/own/MethodAnalysis.java
frontend/own/src/main/java/achates/own/State.java
tests/fixtures/review/M4-T2b/README.md
```

None of the eight mutation patches appears among the conflicts. The patch
blobs in HEAD equal main's blobs, and `ed4b62e13` remains an ancestor.
No merge is in progress. Reviewer step (b) is next: set the README to main's
bytes in its own ordinary commit, then builder-trusted step (c).

The gate and review request belong to the later completion of the merged
implementation, as the task's staged handoff requires. No gate or review set
ran in this step, and the existing approved review remains unchanged.
Before the record commit, `make t0` passed, exit 0, total ok W10.9 s,
C13.7, f1.00, judged13.7/240 CPU s.
[Output and table](m6-t4b-f1-merge-a/record-t0.log).
The record commit also runs the normal hook before leaving.
