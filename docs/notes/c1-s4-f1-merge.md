# C1-S4-f1 — main merge, 2026-10-20

Lane L2, CPU affinity `9,11`. This session carries out the merge hand-off
only; the reviewer's step 0, round 2 precedes further implementation. No gate
runs on this lane.

## Merge preview and result

Before changing the worktree, `git merge-tree --write-tree HEAD main` exited
0, printed only tree `d654838fb9ef1f29b1aea1ec6f02d376731dbb9c`, and
reported no conflicts. Branch head was `ba45c465a`; main was `4375df17f`,
369 incoming commits. `git merge --no-commit --no-ff main` then merged cleanly.
There were no conflicts in any path, including paths outside the builder's
allowlist, and no conflict resolution or manual product edit.

Files automatically merged on both sides:

- `STATUS.md`: union retained the branch's own records and also restored old
  main records. Rule 5's reading and removal of restored records follows in
  its own commit after the merge.
- `docs/decisions.md`: union retained both sides' decision entries.
- `docs/fixture-format.md`: Git combined main's changes with this branch's
  check-(5) sentence without conflict.
- `docs/runs/M5.md`: union retained both sides' run records.

Other incoming paths are main's automatic merge result, with no hand edits.
The kept branch's four commits and implementation remain intact. The current
M6 plan routes the continuation through its gap rows and commands; the older
C1 records in `docs/notes/c1-s4-f1.md` remain historical evidence.

## Verification

Before the merge commit, the required foreground item-11 command
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` exited 0.
It emitted no output under `-q`; no MutationNativeTraceTest stop occurred.
The container has two cores (`cpu.max` is `200000 100000`). The merge commit
runs the ordinary hook's T0. Module tests and Rule 5's separate STATUS commit
follow; their results are recorded below in that commit.

## Rule 5's reading and separate commit

The clean merge is `68a4bea16`, with parents `ba45c465a` and `4375df17f`.
Its ordinary hook's T0 passed: W44.9 s, C67.9 CPU s, f1.24, judged54.6,
Q2/1, share120. All nine steps passed; the smoke differential read all
14,189 methods from the memo, with zero mismatches or failures.

Read `git diff main -- STATUS.md` after the merge. The union driver restored
24 lines of old main records that this branch had not changed in meaning:

- six lines of C1-S5's third-pass header;
- ten lines of the old thirty-first-note progress record;
- eight lines of the answered and closed C1-S5 kind-(c) question.

These are removed in the separate Rule 5 commit. The branch's own 13 lines
(architect checkpoint, two progress records, and answered blocker) are retained
verbatim under `Earlier branch validation`, so main's header stays current.
The new Tasks-in-progress line is exactly:

```
C1-S4-f1 · main merged; the reviewer's step 0, round 2 next
```

After the merge, `./gradlew :frontend:evidence:test :frontend:cli:installDist`
passed in 1 s (98 tasks, 1 executed and 97 up to date). Evidence has 49 tests,
zero failures/errors/skips, including all five `JdkCallTest` cases; its
gate-tagged selection is empty. No product or fixture was edited. Against
main, the branch changes no trusted component, expected fixture, proof
regression or Aeneas path, so no implementation-review request is made.

The required item-11 Gradle command was repeated in the foreground after the
STATUS edit and exited 0, again with no output under `-q` and no known-flake
occurrence. The ordinary T0 hook must pass the separate commit as well. The
evidence module command is also checked on the committed Rule 5 tree.
No gate, full evidence acceptance, Done promotion or round-2 verdict is
claimed by this merge-only lane session.
