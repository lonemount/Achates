# M6-T2g: the CLI boundary found by the required root check

2026-10-20, lane S1. Updated by the second session (after the index's
stops were given CF3's form; `docs/notes/m6-t2g-class-path.md`).

## What fails

The required foreground command

```
./gradlew -q -Pachates.t0=true test :frontend:cli:installDist
```

ran 525 CLI tests in 5 min 2 s and failed two, both in
`frontend/cli/src/test/java/achates/cli/ScanCommandTest.java` (every
other module and every CLI gate test passes). The hook's `make t0` runs
the same Gradle command, so no commit of the trusted change can pass the
hook until these two change. `frontend/cli/**` is not builder-trusted's
path (`agents/paths.toml`); nothing there was edited.

1. `aFileThatIsNotAClassOrIsNotWhereItsNameSaysIsAFailureAndTheRestIsScanned`
   plants `q/Moved.class` declaring `p/B` in the unit's directory and
   expects two discovery failures and an ACCEPTED `p.B#two()I`. CP4 stops
   the unit (2.6: every class file of every element; for a scan, the
   unit); today's scan now reports three failures, the third
   `unit stopped: cannot parse an analysed class: class path: CP4:
   <dir>!/q/Moved.class: class file says p/B, not its path name`, and no
   row.
2. `theFilteredClassPathKeepsAnUnselectedSubclassInAnotherRootInM4`
   plants `p/Moved.class` declaring `p/Base` (and junk) beside the two
   roots of its subclass control; the lift of the filtered class path now
   stops on CP4 instead of making the document.

The first session's third failure
(`anUnreadableClassStopsTheWholeUnitEvenWhenNoEntryNamesIt`) is gone:
an unreadable class no longer escapes `ClassPath.of` as an unchecked
carrier; the scan stops the unit as before.

Neither failure can be cured in the trusted code without relaxing CP4 for
the scan, which the text forbids ("One reading"; the stop is the unit's).

## The repair, prepared

`M6-T2h` (untrusted, its round 2 requested) already brings these tests to
the index: its `ScanCommandTest.java` replaces exactly these two tests and
the pinned-library one. In a scratch copy (`git archive main` + this
branch's lift diff), T2h's whole `ScanCommandTest.java` passes against
main's `Scanner` (16 tests). The patch, as `git diff main...M6-T2h` gives
it for that one file, is `docs/notes/m6-t2g-scan-tests.patch`
(`git apply --check` passes on this worktree). Two routes:

- (a) A builder continuation on branch `M6-T2g` (same worktree, the
  trusted change left in place) applies that patch and commits that one
  file as builder; builder-trusted commits the lift change. With both
  changes in the worktree, each role's hook runs t0 on the whole
  worktree, where the root command then passes, and each commit holds
  only its role's paths. (The tree between the two commits is red in
  `ScanCommandTest`, whichever goes first.) The hunks are T2h's own, so
  T2h's later merge is clean in that file.
- (b) `M6-T2h` merges first; this branch merges `main`.

Either way, `M6-T2h`'s `ScanIndexTest.versionedJarEntriesFollowTheIndexManifestRule`
(both cases) fails once both changes are on one tree: it pins today's
multi-release reading, which CP1 refuses (`achates extract` exits 2,
`class path: CP1: <jar>!/META-INF/versions/21/p/Sub.class: versioned
class file`). It is T2h's test, to be brought to CP1 by the builder at
whichever merge comes second.

No hook was bypassed, no file was moved or hidden for a check, and no
lane-T gate or deep run was started.

## Operator's answer and builder commit

The operator chose route (a) in the continuation instruction of
2026-10-20. Confirmed on this branch before continuing: `420a7d264`
(`M6: cli: align scan tests with CP4 unit stops`, `Role: builder`). It
commits the two CP4 scan-test repairs and the builder's STATUS line,
with the trusted changes still present in the worktree. Only the two
failing cases were changed; the unrelated pinned-library case was left
as it was. The patch above remains the historical proposal from T2h,
not a claim that all of its hunks were applied. The builder recorded
the required root command passing, including all 16 ScanCommandTest
cases. The trusted implementation is committed separately by
builder-trusted in this continuation, with its checks in
`docs/notes/m6-t2g-class-path.md`.

M6-T2h's versioned-jar test remains for its builder at the later merge.
The reviewer handles M5-T1-f2's three `names` lines and M5-F3b-f3's L18
messages in the step before round 1; no review fixture was changed here.

The archived patch is stored with zero context to avoid trailing spaces
on empty context lines; applying it requires `git apply --unidiff-zero`.
Its proposed changes are unchanged. It is not needed after the two
CLI cases were repaired in `420a7d264`.
