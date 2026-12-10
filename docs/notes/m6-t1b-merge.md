# M6-T1b: merge for renewed lane-T acceptance, 2026-10-20

The initial checks printed nproc 4 and cpuset `0,2,4,6`. No other timed
command runs beside this session's commands. The branch started at
`d0d36d58b`; main is `c57fc6be5`, including the R12 repair merged at
`6c5698e0`. `git merge-tree --write-tree --name-only HEAD main` reported one
conflicting path, within the builder-trusted allowlist:
`frontend/own/src/main/java/achates/own/TypeClasses.java`. `git merge main`
reported the same conflict. No other path needed a resolution.

## Conflict hunk 1: `TypeClasses.plain` and the name helper

The branch requires `valueClassName(c.name())` before either the final-class
or leaf-class rule. Main adds the final variant of a closed class tree as a
third plain-class case: `FINAL`, a known tree root, and `cleanNodeChain(c)`.
Main's `cleanNodeChain` helper and all its other tree-classification changes
merge automatically.

The resolution keeps the branch's name helper byte for byte and conjoins its
name guard with all three of main's plain-class alternatives. It preserves
main's variant predicate and both older alternatives. This follows
`docs/ownership.md` section 3's ASCII binary-name requirement before the type
fixed point, and section 3.1's variant rule: the final-class rules continue,
with the single exception that a variant's superclass is a node, with no node
instance fields on its chain. The exception changes the superclass test, not
the name requirement. No choice beyond these two texts is required.

No fixture, reviewer pin, comparison, budget, key or test helper is edited.

## Before the merge commit

The foreground item 11 root command completed with exit 0; its log and Bash
wall/user/sys timing are `build/m6-t1b-r12-continuation/merge-item11.{log,time}`.
The first attempted timing launcher found no `/usr/bin/time` and started no
Gradle command; the actual command ran once with Bash's built-in `time`.
The normal commit hook runs `make t0`. Whitespace diagnostics in main's
incoming captured logs and reviewer pins were left unchanged; the resolution
and this note pass their scoped `git diff --check`.

## Rule 5 reading, in its own commit

After the merge, `git diff main -- STATUS.md` has one hunk, adding only this
branch's builder record and reviewer-prerequisite record under Tasks in
progress. No line removed on main was restored. The header, task list,
waiting lines and other tasks' records are main's. Nothing needs removing.
The reading commit updates only this task's status and this record, before
any acceptance command. Item 11 runs once in the foreground before it.

The merge commit is `5815afc22`. Its hook passed `make t0`: W59.3/180 s,
C90.3/f1.01 = 89.3/240 CPU s, every row ok; 1,932 IR/manifests and 9,988
Lean modules equal. The rule 5 commit's foreground item 11 command completed
quietly in 155.559 s (the initial pre-merge command took 171.533 s); test
reports show no failure or error. Logs/timings are in
`build/m6-t1b-r12-continuation/`; the normal hook decides the reading commit.
