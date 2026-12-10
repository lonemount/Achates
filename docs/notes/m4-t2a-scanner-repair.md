# M4-T2a: scanner inventory repair

Builder, 2026-10-07. Main `a63290b6` was merged without conflicts in
`20da4245` before this repair. The task remains at step 1; this session
repairs only its untrusted scanner consumer.

## Class-path contract inspected

`ClassPath.of` enumerates raw roots, including all paths ending in
`.class`. `Scanner.classesOfDirectory` instead reports and excludes
non-class and misplaced files, skips `module-info.class`, and retains
unreadable files with class-file magic. `docs/scan.md` section 2 requires
these discovery exclusions to survive subsequent analysis.

`ClassPath.classes()` is the M4 index's inventory. `find()` and
`platform()` retain first-hit search semantics; the pinned Kotlin
library is a platform element, including when identified by identical
file contents rather than its path. The scanner adapter enumerates all
non-platform classes in the unit's discovered inventory and restricts
application lookups to that same inventory. Platform lookups still use
the original path. Thus excluded files cannot reappear during closure
or whole-unit indexing, and Kotlin callees remain available.

`scanUnit` builds this adapter once before its unit-wide parsing check
and reuses it for every class retry. The inventory is independent of
selected methods. An unsupported or truncated genuine class file stays
in the inventory and stops the whole unit; no subclass is removed for
an entry filter or retry. No trusted component or fixture was changed.

## Regression checks

The existing junk/misplacement command test is unchanged. Two new module
tests exercise the adapter through the real M4 lifter and checker:

- A subclass in a second root is outside the selected method's closure,
  but appears in the class records and prevents accepting its superclass
  as a leaf. Junk, misplaced bytes and skipped module metadata in the
  first root do not interrupt M4 indexing.
- Kotlin platform callees remain searchable outside the application
  inventory, while the pinned library contributes no analysed records.

`./gradlew :frontend:cli:test --tests achates.cli.ScanCommandTest
--console=plain` passes: 16 tests, no failures/errors/skips, 5 s.

## Preserved step-1 candidate

The scratch copy is `build/m4-t2a-scanner-scratch`, within this worktree,
with independent copied sources and build outputs. The complete saved
`docs/notes/m4-t2a-step1-candidate.patch` applied cleanly there. It was
never applied to the branch's product, spec, tests or goldens.

With only `scanUnit` reverted to the old raw class path in that copy,
the original junk/misplacement test fails exactly as reported: two
discovery failures plus a third failure on valid `p.B`, because M4
rediscovers `q.Junk`. The cold negative build took 61 s; its completed
one-test XML has one assertion failure, not a timeout.

After copying the repaired scanner back into the scratch copy, the
entire `ScanCommandTest` passes: 16 tests, no failures/errors/skips,
5 s. This includes the unchanged genuine-unreadable-header stop test.
The candidate's trusted default switch and saved goldens remain
uncommitted. A builder-trusted session must still repeat step 1,
regenerate and inspect current goldens, and run its acceptance and T0.

The gate and T0 tables are recorded in `docs/runs/M4.md` under
"M4-T2a scanner inventory repair".

The single foreground gate failed in 603.4/600 s, also with M2-T1a and
M2-T2b OVER CAP (95.1 and 84.1 judged CPU s at factor 1.00). This is
not a budget-only pass. Those sets passed their assertions; Gradle,
generated packages and the quick differential (8,169 methods,
1,777,166 rows, zero mismatches/errors) passed. The run record lists
every cancelled/unstarted check. No gate rerun or limits change.
The task stays in progress and the merge gate must be green.
