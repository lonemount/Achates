# M6-T2g: gate waits for the builder's committed merge

2026-10-21, builder-trusted, lane T. Before any timed command,
`nproc` returned 4 and `cpuset.cpus.effective` returned `0,2,4,6`.
`cpu.max` is `400000 100000` (Q4/1). No other timed command is
launched beside this session's checks.

The repair `e2d3bd73a` and request `74ebcd24f` are committed
ancestors of HEAD `3606f8bc4fe848ed1eeee166e7d462b4d17b728b`.
The request's first line remains `status: requested`, and its range
is `main...M6-T2g`. The builder's required merge is not committed:
`MERGE_HEAD` and main both name
`bb7475deb0619aab4bac9117e6922d6f937210b7`, and `git status` says
"All conflicts fixed but you are still merging". At entry, all
156 changed paths were staged; there were no unstaged changes or
unmerged index entries.

The inherited STATUS line headed "M6-T2g builder, main merged
(ScanCommandTest resolved); the gate on lane T" explicitly stops
before its merge commit: both parameters of
`ScanIndexTest.versionedJarEntriesFollowTheIndexManifestRule`
expect extraction exit 0, while CP1 stops their versioned class
file with exit 2. The builder's record reports 553 CLI tests,
two failures, with ScanCommandTest 18/18 and native-trace 60/60
passing. The test is unchanged from main. This session does not
choose or implement a repair in `frontend/cli/**`.

The person's instruction says to check for the committed builder
merge before doing anything else and, when it is absent, record
that the gate waits, commit and stop. This is that prerequisite
stop. The inherited merge and resolution are preserved. No new
merge, acceptance command, gate, affected deep or Done transition
is attempted. Rule 5's separate post-merge STATUS reading remains
after the builder's completed merge. The previous green gate
predates F2/F3 and does not validate the repaired tree.

## Required foreground root command

After the STATUS edit, the once-only command
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`
failed, exit 1, W164.806 s. CLI: 553 tests, two failures. Both
failures are the inherited `ScanIndexTest` parameters named above:
`false` and `true` each expected exit 0 but got exit 2, with
`class path: CP1: <jar>!/META-INF/versions/21/p/Sub.class: versioned class file`.
ScanIndexTest is 13/15, ScanCommandTest is 18/18, and native-trace
is 60/60, with no errors or skips in these suites. This is not
the known native-trace stop. Owner: builder, `frontend/cli/**`.
No failing test or product rule is edited, and no test is rerun.

Host load (1/5/15 minute) was `1.61 2.32 4.96` before the command
and `4.32 3.25 4.89` after it. Full output and timing:
`build/m6-t2g-uncommitted-merge-stop/root.log` and
`build/m6-t2g-uncommitted-merge-stop/root-result.json`.

A record-only commit is attempted next. The inherited staged merge
and the builder's resolution must not become a completed merge in
this gate session: the person's prerequisite explicitly requires
that handoff to be committed before the gate session proceeds.

## Commit blocked by the inherited merge

The ordinary record-only command
`git commit --only -m 'M6: lift: record gate waiting for committed builder merge' -m 'Role: builder-trusted' -- STATUS.md docs/notes/m6-t2g-uncommitted-merge-stop.md`
was refused immediately, exit 128:

```text
fatal: cannot do a partial commit during a merge.
```

No hook ran and no commit was written. The pre-commit hook is
unchanged and is not bypassed; neither `make t0` nor another copy
of the failed root command is run. A whole-merge commit would
complete the missing builder handoff, including its CLI resolution,
instead of recording a prerequisite stop. This session preserves
that merge and stages only its two record edits alongside the
inherited files. HEAD remains `3606f8bc4`, with `MERGE_HEAD` still
`bb7475deb`. The final STATUS addition records both the root red
and Git's refusal; there is no further commit attempt.

Next: the builder's completed test handoff and merge commit, then
the gate session's prerequisites, clean merge preflight if main
moves again, separate rule-5 STATUS reading, and the lane-T gate
before round 2. This session claims no gate or review verdict.
