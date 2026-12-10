status: approved
diff range: main...M6-T2g

# M6-T2g: round 3 request (the last)

2026-10-21, builder-trusted, lane T: nproc 4, cpuset `0,2,4,6`,
Q4/1, memory 7 GiB. **Round 3 is requested, the last under PLAN 11.8.
F4's committed repair `9b9b99ab1` now has its green lane-T gate on
`d045f836df2f1083f6534e43d17abe49a4bbdd41`: one foreground
`make gate`, PASS, exit 0, `total ok`, all 142 check rows / 119 review
sets ok (22 memoized).** W636.9/1800 s, budget600; raw and judged
CPU1997.0/2400 s, f1.00, Q4/1. Wall exceeded 600 s, CPU remained
within its share; no cap failure, failed check, cancellation, limit
end or rerun. This gate follows repair `9b9b99ab1` and request
`d2397ff7d`; it satisfies round 3's prerequisite. The earlier green
gate on `479762a1d` remains historical, before F4's repair.

Main `56ca80397` was already an ancestor; merge-tree exits 0 with no
file named and `git merge main` is already up to date. Rule 5's complete
STATUS reading is the separate commit `d045f836d`: no main-deleted
line restored. Required foreground root Gradle command PASS, W2.616 s;
its normal commit hook T0 PASS, `total ok`, W7.8/180 s,
C/f9.3/240 CPU s, f1.00. Lift acceptance PASS, exit 0, W0.364 s
(up to date), before the gate. `review/M6-T2g` freshly passes in the
gate (W10.2 s, C9.7 s). Goldens all equal; conformance 125 operations
pass; differential 14,340/14,340 methods, 2,829,631 rows, zero
mismatches/timeouts/crashes; evidence 12,428/12,428 pass, 87 stops.
Native-trace guard tests 2/2 pass; no new known stop. Full table under
the Done line in STATUS and [the gate record](../notes/m6-t2g-round3-gate.md).
Next: round 3, then the planned affected deep after approval; no deep
runs in this gate-only continuation.

| Finding | Repair commit | Repair |
|---|---|---|
| F4 | `9b9b99ab1` | `PathIndex.directory` keeps every traversal failure and class candidate in one list, sorted by the existing UTF-8 comparator. A failure's path followed by `/` precedes descendants; the element-root failure has an empty key. The sorted pass throws the original I/O exception or reads the candidate through unchanged `inspect`. Earlier CP4 wins over later walk failure; a failure sorting first keeps its I/O form. Distinct paths with equal decoded spellings retain every visit. |

F1 to F3 remain closed as round 2 records. Implements PLAN sections 3
and 6, main's `docs/ir-spec.md` 2.6 (CP1 to CP4, "One reading", "Held
and not claimed", P2k, CF3 and "Stops and their order"), and
`plan/M6-tasks.md`, M6-T2g. No rule, promise vocabulary or comparison
changes. No review set, fixture, mutation patch or build file changes
in this repair. The catch-census snapshot removes only the deleted
`directory UncheckedIOException` catch; its complete-list comparison
is unchanged.

Earlier foreground validation on S1, retained:

- Lift/CLI module run PASS, W587.809 s; exact lift acceptance after
  the added filename case PASS, W82.571 s. Lift 781 ordinary + 27
  gate-tagged tests; CLI 553 + 43; zero failures/errors/skips.
- Fixture build PASS: 2,043 built, 89 waiting parts, 0 errors. Golden
  PASS: 1,956 IR documents, 1,956 manifests, 10,108 Lean modules equal.
  All 15,976 tracked fixture golden files equal main `56ca80397`.
  Every earlier reviewer-pin difference is named against the text in
  [the repair record](../notes/m6-t2g-round3.md).
- Every mutation patch passes `git apply --check`: 103/103.
- Unchanged `review/M6-T2g` alone PASS, W11.392 s, C27.700 s:
  20 ok lines, 0 failures, no skipped form. Both F4 after forms report
  CP4; both before controls retain the I/O exception. F2 and F3 hold.
- Required root Gradle command PASS after the final STATUS edit,
  W293.544 s. Native-trace passes 60/60 and the two deliberate gate
  tests pass; no additional M6-flake3 occurrence.
- Explicit `make t0` PASS: W35.2/180 s, C63.2/f1.79 = 35.2/240 CPU s.
  Repair commit `9b9b99ab1`'s normal hook PASS: `total ok`,
  W24.3/180 s, C43.4/f2.12 = 20.4/240 CPU s, Q4/1. No limit end,
  retry or bypass; affected smoke 4,221/4,221 and 190,569 rows, zero
  mismatches, timeouts or crashes.

STATUS's Done line is `M6-T2g · gate green on lane T; round 3 next`.
Module-only missing stop fixtures remain listed beneath it. The API
reading, repair argument, every named golden difference,
commands, timings and durable output records are in
[the repair record](../notes/m6-t2g-round3.md) and its data directory.
All earlier requests, reviews and stops remain below as history.

## Round 3 (reviewer, 2026-10-21, lane S2, on `091e5af74`): approved

Measured in the container: nproc 4, cpuset `16-19` (lane S2, as the instruction says), 1-minute load 2.0 to 8.9 (other lanes);
no gate, nothing timed. **Approved (round 3), no finding.** F4 is repaired as stated; F1 to F3 stay closed.

**Checked first.** The request is committed: `d2397ff7d`, then `091e5af74`, first line `status: requested`, diff range
`main...M6-T2g`, after the repair `9b9b99ab1`. The branch's last lane-T gate is recorded green after them: one `make gate` on
`d045f836d`, exit 0, `total ok`, 142 rows / 119 sets ok, review/M6-T2g among them (W10.2 s; `docs/notes/m6-t2g-round3-gate/`
`gate.json`, `summary.json`, `gate-table.txt`); `091e5af74` changes records only (STATUS, `docs/notes/`, this file). `main`
(`56ca80397`) is an ancestor of HEAD and the merge base, so `git diff main...HEAD` is the branch's whole change; since round 2
its trusted part moved only in `PathIndex.directory` (with `ClassPathRulesTest` and the catch census's removed `directory
UncheckedIOException` row). Read against main's `docs/ir-spec.md` 2.6 ("The class-path index (CP1 to CP4)", "One reading",
"Held and not claimed", P2k, "Stops and their order", CF3), PLAN §3 and §6 and `plan/M6-tasks.md` (M6-T2g).

**The property** (rounds 1 and 2). Every class file of every element of the parsed class path is read through the shared reader
when the index is made, in 2.6's order, and the first failure under that order is the run's diagnostic; a stopped run writes no
document; no class that the JVM defines from the class path is left out, and a module descriptor declares no class.

**F4 read against its statement.** `directory` now walks with `Files.walkFileTree` (`FOLLOW_LINKS`, no depth cap) and keeps, in
one list, each regular candidate at its path and each failure of the walk: `visitFileFailed` (a link that loops,
`FileSystemLoopException`; a directory that cannot be opened; a file whose attributes cannot be read) and `postVisitDirectory`
with a failure (iteration), at its path followed by `/`, the element's own failure at `""`. The list is sorted by
`MethodIds.compareUtf8` and walked in that order: a failure is thrown in its turn, a candidate is read and inspected as before,
the first stop ends it. That is the stated repair ("kept at its path ..., placed before every path beneath it (its path followed
by `/`) ... in one ascending UTF-8 order"; a failure that sorts first stays the I/O failure it was). review/M6-T2g on HEAD: every
check ok, the two F4 forms and both controls included. **Closed.** F1: `git apply --check
mutation/patches/lift-cf3-checks-used-classes-only.patch` exits 0 at HEAD, and review/M5-F3b and review/M3-T18 ran green in the
gate. F2 and F3: their checks ok. All three stay closed.

**Fixtures: `tests/fixtures/review/M6-T2g/`**, extended with three forms that hold and keep both parts of the repair caught
(`tools/review2g.py`'s F4 table, `run.sh`'s header, `README.md`'s F4 section and "Tried, held (round 3)"; no marker; about 31 CPU s
alone, no wall-clock limit, not timed). `unsearchable-after` / `unsearchable-before` (control): a subdirectory of mode 400 (`r`
without `x`), the third kind of failure that the repair names, after and before `a/`. `unlisted-sibling`: `zz.class` (CP4) beside
a subdirectory `zz` of mode 000; `zz` < `zz.class` < `zz/`, so `zz.class` precedes every path beneath `zz` and its CP4 line is the
diagnostic. On HEAD, `bash tests/fixtures/review/M6-T2g/run.sh .`: exit 0, 0 failures, 23 ok lines, no skip; W12.8 s, C31.2 s
(user 29.3 + sys 1.9). Their power, each in a scratch install (HEAD's with `PathIndex` recompiled into `lib/lift-0.1.0.jar`,
`build/rv2g/r3plant/`; not committed): a failure kept at its own path, without `/`: 1 FAIL (`unlisted-sibling`, exit 1,
`AccessDeniedException: <form>/e1/zz`); round 2's `PathIndex` (`30f7c6d61`, `Files.walk`): 4 FAIL (`loop-after`,
`unlisted-after`, `unsearchable-after`, `unlisted-sibling`).

**Tried, and it held** (probes `build/rv2g/r3/probe.py`, the JVM by `Witness2g` where it decides):
- Links that the walk's attribute fallback makes no file. A link to itself at `p/q/A.class`, and a cycle `A.class -> B.class ->
  A.class`, in a first element: the JVM's `File.exists` is false (`ELOOP`) and it defines `p.q.A` from the classes; the index
  reads no file there and counts that `p.q.A`, so the run is the base's. With no later `p.q.A` the JVM throws
  `ClassNotFoundException`, and `call` is accepted as on a class path without `A`. 2.6's "a link that loops stops" is the
  directory cycle (`review/M6-T2a`'s `symlink-loop`, N21, `FileSystemLoopException`), which stops; M6-T2h's round 3 read the
  same fallback for discovery.
- A FIFO at `p/q/A.class` in a first element, with a writer of `A`'s bytes: the JVM takes its length as 0 and throws
  `ClassFormatError: Truncated class file`; the index reads no file there (not regular), so a later `p.q.A` is counted (an
  over-count) and, with none, no class that the JVM can define is left out.
- Walk failures elsewhere, each after `a/` and so CP4 first: a link to a directory of mode 000 outside the element; `y/l -> ..`
  after `y/B.class`; a link out of the element whose target links back to the parent (the walk then reads the parent's other
  directories, mode-000 ones included, all beneath `zo/`). Beside a looping link `zl`, `zl!.class` (`!` < `/`) is CP4 first; so
  is `zz!/W.class` beside `zz` of mode 000. A dangling link: no file. Two elements: a first whose only content is a looping
  link stops with that failure before the second's CP4; reversed, CP4.
- Not constructible: a non-directory failure whose key `path/` would sort after a sibling `path!...`; it needs a file whose
  `lstat` fails while a longer-named sibling's succeeds (an unsearchable directory fails them all; a name past `PATH_MAX` fails
  the longer one).
- Note, no finding: a failure no longer ends the walk, so a link to an ancestor reads that ancestor's whole tree before the
  first stop. Round 2's walk also completed before sorting unless a failure came first, and the text bounds no time.

Before the verdict's commit (STATUS changes), the required foreground `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`
ran once: exit 0, 4 s wall (up to date); no MutationNativeTraceTest stop. Committed as `afa153094` (the hook's `make t0` total ok,
W12.1/180 s, C15.0/f1.67 = 8.9/240 CPU s). The task is trusted: its affected deep follows this approval on lane T.

## Earlier round 2 request

Round 1's findings are repaired in `e2d3bd73a`. **Round 2 is now
requested after the green lane-T gate on committed tree `479762a1d`.**
The gate followed the builder's committed merges and the reviewer's
post-C1-N1 step (3), `7abcdf990`. Main `56ca80397` merged without
conflicts in `b8cdd89e9`; rule 5's complete STATUS reading is its own
commit, `479762a1d`, with no main-deleted lines restored.

One foreground `make gate`, 2026-10-21: **PASS, exit 0, `total ok`**,
all **142 check rows / 119 review sets ok** (54 memoized), W446.3/600 s,
limit1,800 s, C/f1,274.4/2,400 CPU s, f1.00, Q4/1. No set over its cap,
no cancellation or wall-limit end, and no rerun. `review/M5-T1-f2`
passes (W21.9 s, C16.2 s); M3-T1a, M3-T3a, M5-F3b-f3 and this task's
set all pass. Lift acceptance passed immediately before the gate:
`./gradlew -q :frontend:lift:test`, exit 0, W0.354 s (up to date;
771 tests, zero failures/errors/skips).

STATUS moves the builder's task to Done as `M6-T2g · gate green on
lane T; round 2 next`, with the full table. The
[gate record](../notes/m6-t2g-round2-gate.md) holds the table, full log,
command results, load samples and the M6 run entry prepared for triage.
The prior rounds and stops below remain as history. Final required
root Gradle command PASS (W0.583 s), explicit T0 PASS (W6.3/180 s,
judged7.7/240 CPU s, f1.00); the normal hook still decides this record
commit. The planned affected deep follows approval, alone or in a stack
under M6-runs.

**Earlier lane-T gate continuation, 2026-10-21: blocked before merge.** Both
prerequisite commits are present and lane T is correct (nproc 4,
cpuset `0,2,4,6`). Against main `aa674a3e1` (Merge M6-T2h),
`git merge-tree --write-tree --name-only HEAD main` at `74ebcd24f`
exits 1 and names `frontend/cli/src/test/java/achates/cli/ScanCommandTest.java`.
That file belongs to the builder. The person's stop-on-conflict
instruction applies: no merge, conflict repair, acceptance or gate ran.
The task stays in progress; round 2 still waits for the merged tree's
lane-T gate. See [the stop record](../notes/m6-t2g-round2-lane-t.md).

Implements PLAN sections 3 and 6 and main's `docs/ir-spec.md` 2.6:
CP1–CP4, "One reading", "Held and not claimed", P2k, CF3 and
"Stops and their order"; `plan/M6-tasks.md`, M6-T2g.
No rule, promise vocabulary or comparison is relaxed.

| Finding | Repair commit | Repair |
|---|---|---|
| F1 (already closed in round 1) | `bf70b0816`; reviewer pins `5b2ca76b2`, recorded in `c34acc536` | The CF3 java-patch plants its catalog's defect at `PathIndex.inspect` with the existing `World` deferral. Retained unchanged; it still passes `git apply --check`. |
| F2 | `e2d3bd73a` | `PathIndex.add` gives a first-hit name only to a valid binary lookup path. Dotted or empty components cannot steal a real class's name; all inspected entries remain available for P2k. A descriptor at an exact lookup path still blocks later hits. |
| F3 | `e2d3bd73a` | `pinBytes` treats checked I/O failure during preliminary comparison as no pin match. Ordered inspection reports that element's I/O failure in its turn; an earlier CP/P2k stop wins. The install's own pin check remains outside this catch. |

Four new module tests cover F2's directory/jar/preceding-element forms,
empty non-magic files, empty path components, the exact-path descriptor
control, the hidden versioned CF3 failure and F3's two sizes with CP4,
P2k and first-element I/O controls. The catch-census snapshot adds only
the new closed comparison catch; its complete-list comparison is
unchanged. No review set, fixture, mutation patch or build file changed
in this repair continuation.

Foreground S2 validation on the repaired code:

- Lift and CLI module tests: PASS, W603.444 s; lift 677 ordinary + 27
  gate-tagged, CLI 535 ordinary + 43 gate-tagged, zero failures/errors/
  skips. Native-trace 60/60 passes; no new M6-flake3 occurrence.
- Fixtures build: PASS, 2,043 built, 89 waiting parts, zero errors.
  Golden: all 1,956 IR documents, 1,956 manifests and 10,108 Lean
  modules equal. All 15,976 tracked fixture golden files equal main
  `068797b70`; no golden needs a change.
- Every mutation patch: `git apply --check` PASS, all 103.
- Unchanged `review/M6-T2g` alone: PASS, W10.810 s, C25.320 s,
  zero failures; all F2 forms and both F3 sizes, neither skipped.
- Required root Gradle command before the repair commit: PASS,
  W317.883 s. Explicit `make t0`: PASS, W39.3/180 s,
  C65.4/f2.18 = 29.9/240 CPU s. The repair commit's normal hook:
  PASS, W22.9/180 s, C41.8/f1.97 = 21.1/240 CPU s.

API reading, each repair's argument, the named catch-census change,
golden inventory, timings and commit checks are in
[the repair record](../notes/m6-t2g-round2.md).
That repair session kept M6-T2g under Tasks in progress until lane T's
gate. The green gate recorded above now completes that handoff; round 2
and the planned affected deep/merge handoff remain.

## Round 2 (reviewer, 2026-10-21, lane S2, on `e5f176699`): rejected, F4

Measured in the container: nproc 4, cpuset `16-19` (lane S2, as the instruction says), 1-minute load 1.2 to 2.4; no gate, nothing
timed. **Rejected (round 2): F4.** F2 and F3 are repaired as stated; F1 stays closed.

**Checked first.** The request is committed: `e5f176699`, first line `status: requested`, diff range `main...M6-T2g`, after the
repair `e2d3bd73a` and its request `74ebcd24f`. The branch's last lane-T gate is recorded green after them: one `make gate` on
`479762a1d`, exit 0, `total ok`, 142 rows / 119 sets ok, review/M6-T2g among them (`docs/notes/m6-t2g-round2-gate/gate.json`,
`summary.json`, `gate-table.txt`); `e5f176699` changes records only (STATUS, `docs/notes/`, this file). `main` (`56ca80397`) is an
ancestor of HEAD and the merge base, so `git diff main...HEAD` is the branch's whole change; its trusted part is `frontend/lift`'s
`PathIndex` (new), `ClassPath`, `World` and `Lifter`. Read against main's `docs/ir-spec.md` 2.6 (the words; "The class-path index
(CP1 to CP4)"; "One reading"; "Held and not claimed"; P2k; "Stops and their order"; CF3), PLAN §3 and §6, `plan/M6-tasks.md`
(M6-T2g; KU3's "Why (a) is closed") and `docs/scan.md` 2.

**The property** (round 1's). Every class file of every element of the parsed class path is read through the shared reader when
the index is made, in 2.6's order, and the first failure under that order is the run's diagnostic; a stopped run writes no
document; no class that the JVM defines from the class path is left out, and a module descriptor declares no class.

**F1, F2 and F3 read against their statements.**
- **F1** (closed at round 1): `git apply --check mutation/patches/lift-cf3-checks-used-classes-only.patch` exits 0 at HEAD, and
  the gate ran review/M5-F3b and review/M3-T18 green on `479762a1d`. Stays closed.
- **F2** (`PathIndex.add`): an entry claims a name in `first` only when `classPath(relative)` holds, the predicate that CP4
  already uses (no empty segment, no `.`, `;` or `[` in one), and every entry stays in `entries` for P2k. That is the stated
  repair: the paths that predicate accepts are exactly the lookup paths of HotSpot's legal class names (`verify_unqualified_name`
  for `LegalClass`), and a path with `/` read as `.` names one class only on them. A descriptor at exactly `p/q/A.class` still
  blocks; CP4's exception for descriptors is kept. review/M6-T2g's five F2 forms are each the run of their base, with the JVM's
  answer equal (`p.q.A` keeps its record and `call` is refused; the multi-release CF3 stop stays): ok. **Closed.**
- **F3** (`PathIndex.create`): `pinBytes` returns no bytes on a checked I/O failure of the comparison, so that element is no pin
  and fails at its own turn (`archive`'s "cannot be read"). F3's two sizes give the first element's CP4 line: ok. **Closed.** Read
  beside it: the `supplied` flags' `IllegalArgumentException` is still raised before the elements are inspected, but no product
  code supplies flags (`ClassPath.of(List, boolean[])` has no caller outside the class), so no run reaches it.

**F4 (`frontend/lift`, `PathIndex.directory`). A failure of reading a directory flat overtakes the stop of a class path that
sorts before it.** `directory` walks the whole element (`Files.walk`, `FOLLOW_LINKS`) and sorts its regular files before it
inspects any, and a failure of the walk (`UncheckedIOException`, unwrapped) ends `ClassPath.of` at once. So in one directory
element `e1` holding `a/Wrong.class` (bytes of `p/q/Base`: CP4) and a link `zloop -> .` (the element itself, `review/M6-T2a`'s
`symlink-loop` form), `achates extract --classpath=e1:<classes>` ends with exit 1, `pipeline aborted`, `Caused by:
java.nio.file.FileSystemLoopException: <e1>/zloop`; without the link it is exit 2 and `achates extract: class path: CP4:
<e1>!/a/Wrong.class: class file says p/q/Base, not its path name`. The same with a subdirectory `z` of mode 000 in place of the
link (`AccessDeniedException: <e1>/z`). 2.6, "Stops and their order": "Inspect class paths in ascending UTF-8 order; reading a
candidate establishes ... A read failure stops there as CF3 does. The first failure under that order is the diagnostic"; "Held
and not claimed": "A directory is read flat, with links followed as the pinned JVM follows them; a dangling link is no file and a
link that loops stops". Every path beneath `zloop` or `z` sorts after `a/Wrong.class` (`a` 0x61 < `z` 0x7A), so the CP4 stop is
the first failure under that order; the text orders a jar's CP3 and CP2 before its entries and names no such step for a
directory. The jar's entries and a directory's unreadable files are already inspected in their turn (`archive`, and
`directory`'s per-file `readAllBytes`; the builder's `aReadFailureIsCf3sStopAndTheFirstFailureInOrderWins`); only the walk's own
failures are not. Both outcomes stop the run and write no document, so the defect is the diagnostic, as round 1's F3 was. The
JVM (`Witness2g`, with the link at `z/loop -> ..` and with `z` of mode 000) defines `p.q.A` from the classes on both forms (a
lookup never walks; one beneath `z` finds nothing there and goes on). **Repair:** read the directory flat with each failure of the walk kept at its path (a link that loops, a directory
that cannot be listed, a file whose attributes cannot be read), placed before every path beneath it (its path followed by `/`),
and inspect the element's class paths and those failures in one ascending UTF-8 order, so that the first of them ends the
inspection. A failure that sorts first stays the I/O failure it is now.

**Fixtures filed: `tests/fixtures/review/M6-T2g/`**, extended (`tools/review2g.py` section F4, `run.sh`'s header, `README.md`'s
F4 section and round 2's "Tried, held"; no marker; about 30 CPU s alone, no wall-clock limit, not timed). Four forms, `e1` then
the classes, entry `call`: `loop-after` (`zloop`) and `unlisted-after` (`z`, mode 000) want exit 2 and the CP4 line; the
controls `loop-before` (`0loop`) and `unlisted-before` (`0`) put the failure before `a/` and want it to be the diagnostic, so the
checks see the order, not whether a walk failure stops. The two `unlisted` forms say `skip F4` for a user who lists a mode-000
directory (root). On the branch, `bash tests/fixtures/review/M6-T2g/run.sh .`: exit 1, **2 FAIL** (`loop-after`,
`unlisted-after`), every round-1 check and both controls ok; W12.8 s, C28.0 s (user 26.3 + sys 1.7). With the repair planted in a
scratch install (`build/rv2g/r2plant/root`: HEAD's install with `PathIndex` recompiled, `Files.walkFileTree` with
`FOLLOW_LINKS`, `visitFileFailed`/`postVisitDirectory` recording `relative + "/"` in one sorted map beside the regular files, a
failure thrown in its turn; `jar uf` into `lib/lift-0.1.0.jar`; not committed): exit 0, 0 failures, F1 to F4. The set is red on
the branch until the repair, so the branch's next gate is red at its row.

**Tried, and it held.**
- The F2 shapes beyond the set, against the JVM (`Witness2g`) and the run: a first element whose jar has the directory entry
  `p/q/A.class/` (`ZipFile.getEntry` returns it for `p/q/A.class`: the JVM throws `ClassFormatError`), a directory named
  `p/q/A.class` (`ClassNotFoundException`), a link `p/q/A.class -> /dev/null` (`ClassFormatError`): the index counts the later
  `p.q.A` and refuses `call`, an over-count in the sound direction ("These rows are not a claim that every indexed class loads
  successfully"). An empty `kotlin/jvm/internal/Intrinsics.class` before the pinned jar: P2k does not count it (the text), it
  claims the name and the run stops at its read (exit 2, CF3's message). A first element whose `p/q` has `r` but not `x`: the
  JVM skips it and defines `p.q.A` from the classes; the index stops (`AccessDeniedException` on the attributes, the sound
  direction), so no file is silently left out by `Files::isRegularFile`.
- `find` and `classes` after the repair agree with `first` (`find` reads the claimed entry, `jar.getEntry` on an exact
  non-directory name); a stopped index answers only the refused first file; with a dotted unreadable magic file the stop names
  `p.q.A` (its path's name) and still stops the run: a message, not a soundness question, and CF3 has no other name to give.
- Read, not run: a jar's order (CP3 before the manifest, entries in UTF-8 order, a corrupt entry in its turn), CP2 through `JarFile`'s manifest
  (the JVM's `hasClassPathAttribute` sees no more than it), CP1 against `JarFile`'s versioned lookup (a versioned descriptor,
  non-magic file or directory entry makes the JVM fail, never define other bytes), file names that decode alike (`find`
  re-resolves the string, as the JVM does): no defect.
- `ClassPath.chain` (only `GoldenIr`'s generated chunks, `ofClasses` before the pinned jar): P2k by `checkMemory` when made, the
  stop raised by every lookup; unchanged since round 1.

Before this commit (STATUS changes), the required foreground `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` ran
once: exit 0, 4 s wall (up to date), 1-minute load 2.42; no MutationNativeTraceTest stop. Committed as `30f7c6d61` (the hook's
`make t0` total ok, W11.3/180 s, C14.0/f1.69 = 8.3/240 CPU s; no MutationNativeTraceTest stop). Next: builder-trusted repairs
F4, a lane-T gate, then round 3, the last (`status: rejected (three rounds)` if it does not agree).

## Reviewer, merge step (3) after C1-N1 (2026-10-21, lane S2): review/M5-F3b-f3's README.md on the merged branch, review/M5-T1-f2's scan check to the merged text

The person's word on the stop at `b6548f814` (may the builder merge main when merge-tree names no file): yes, routed by the
operator as "M6-T2g builder, merge step (2) after C1-N1 (no file to resolve)". Measured: nproc 4, cpuset `16-19`, 1-minute load
1.0 to 2.7. No verdict here; the first line stays `status: requested`, and round 2 still waits for a lane-T gate after `74ebcd24f`.

- **Step (2) committed first:** the builder's line is in `dd6a54dd2` (`Role: builder`), over the merge commit `cab250520`
  (`Role: builder`; parents `b6548f814` and main's `17ba31bc2`, Merge C1-N1); `git merge-base --is-ancestor 17ba31bc2 HEAD` exit 0;
  HEAD `929a8f8ee` (the builder's gate-stop record), no `MERGE_HEAD`, clean tree. `main` has moved since, to `0b85f44a9` (Merge M6-T2b:
  Lean JDK models, review/M3-D2spike, the new review/M6-T2b; none of this step's files), so `git merge-base --is-ancestor main HEAD`
  exits 1; `git merge-tree --write-tree --name-only HEAD main`: exit 0, tree `f0194b743`, no file named. Not brought here.
- **review/M5-F3b-f3's README.md:** main's file (blob `70b100130`) with this branch's three rows (93 plants, 110 lines, 90 caught)
  and the M6-T2g paragraph after main's C1-N1 paragraph, word for word as "Reviewer, merge step (1) after C1-N1" keeps them (blob
  `1bc95bc2e`). One more row is corrected, never loosened: `tools/lift/ReviewF3.java`'s "89 checks of the lifter" (main's count; this
  branch's file carried it too) is 91 on the merged set: `expected/checks.txt`'s L, V and F1 lines are 88 + 3, since `L18` has five
  lines from the step before round 1 (`L18.cp4`, `L18.p2k`), and 91 + 11 + 4 + 4 = 110. The row now reads "91 checks of the lifter
  (L1 to L21, V1 to V3, F1; 17 of them round 2's, 2 M6-T2g's)". Every other line of main's file is unchanged. The set's own files are
  as the merge wrote them (`tools/plants.txt` 93 blocks, `expected/checks.txt` 110, `expected/caught.txt` 90, G0 3 and 3).
- **review/M5-T1-f2, beyond the brief's two sets:** the builder's gate after the merge stopped there (`929a8f8ee`), and the lane-T gate
  next would stop there again. Alone on HEAD: FAILED (1), check 8, `scan over a class with a field declared twice`: exit 2, one
  failure `"subject":"","message":"unit stopped: cannot read the class-path index: p.Bad: the class file cannot be read: CF2: duplicate
  field x:I"`, the unit `"classes":0`, no method. The check expected `"subject":"p.Bad","message":"unit stopped: cannot parse an
  analysed class: p.Bad#*: ..."` (the lifter's precondition). By the text the merged line is the outcome: 2.6 CF3 ("The class-path
  index parses every analysed class before any lift ... for `achates scan` the unit stops"), "One reading" (each unit of `achates
  scan` takes its class list from this index), `docs/scan.md` 2 ("a class path that the index stops on stops the unit") and its
  failures table (`subject` "`""` for the unit"); the message still names `p.Bad` and CF2. So the expectation is stale since step (0)
  (`3c2da73f1` brought main's M6-T2h, whose units read the index, to this branch's index, which parses every class file when it is
  made); no finding. Check 8 now matches the new line exactly and adds the unit's `"classes":0` and the summary's `"failures":1`.
  Its power, on the captured JSON with one thing changed each: main's old line, one class counted, two failures, CF1 in place of CF2,
  each FAIL; the merged JSON passes. The probes (63 ok), both summary pins and extract's line did not move. The set's README has the
  run.sh row and a paragraph. `--deep` not run: its part of check 8 is the same scan line, and its plants read no CLI output.

The sets alone on the merged branch with these edits (`build/rv2g/sweep.sh`: plain `bash run.sh .` from the checkout, bash `time`
of the set's subshell; CPU = user + sys):

| set | rc | wall s | CPU s | load at start | note |
|---|---|---|---|---|---|
| M5-F3b-f3 | 0 | 20.1 | 40.1 | 1.96 | all ok (the README is no input) |
| M6-T2g | 0 | 9.8 | 23.4 | 1.98 | 0 failures, 16 ok lines, no skip |
| M5-T1-f2 (before the port) | 1 | 10.6 | 14.6 | 2.11 | check 8 as above |
| M5-T1-f2 | 0 | 11.0 | 15.0 | 1.24 | all ok (63 probe checks) |
| M3-T1a | 0 | 12.3 | 29.0 | 1.02 | cancelled in the builder's gate |
| M3-T3a | 0 | 13.2 | 19.8 | 1.24 | cancelled in the builder's gate |
| M5-F3b | 0 | 30.1 | 39.6 | 1.50 | probes6 420 lines, 0 differences (step (1)'s list) |
| M3-T18 | 0 | 0.3 | 0.3 | 2.69 | 103 patches parsed, 23 of 23 plants (step (1)'s list) |

The required foreground `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` ran once before this step's commit: exit 0,
4 s wall (up to date), load 1.56; no MutationNativeTraceTest stop. No gate, no affected deep. Next: the gate on lane T on this commit,
then round 2.

## Reviewer, merge step (1) after C1-N1 (2026-10-21, lane S2): review/M5-F3b-f3's README.md at main's bytes

The merge of `main` after C1-N1's merge (`17ba31bc2`) goes in steps by role: (1) the reviewer sets
`tests/fixtures/review/M5-F3b-f3/README.md` to main's bytes in a commit of its own, (2) the builder merges main,
(3) the reviewer brings the README to the merged branch. Measured: nproc 4, cpuset `16-19`, 1-minute load 12.6 to 13.2 (host).
No verdict here; the first line stays `status: requested`, and round 2 still waits for a lane-T gate after `74ebcd24f`.

- **Step (0) committed, no merge in progress:** HEAD `26de91981` (`Role: builder`, record) over the merge commit `3c2da73f1`
  (`Role: builder`; parents `3606f8bc4` and main's `bb7475deb`); no `MERGE_HEAD`, clean tree.
- **Before this step:** `git merge-tree --write-tree --name-only HEAD main` at `26de91981`, main `17ba31bc2`: exit 1, one file,
  `tests/fixtures/review/M5-F3b-f3/README.md` (the reviewer's). It does **not** name
  `frontend/cli/src/test/java/achates/cli/ScanCommandTest.java`: main's blob of it (`f1f58794d`) is the merge base's (`bb7475deb`),
  so step (0)'s resolution (`cf34fa70c`) is this side's alone, and step (2) has no file to resolve. No other file named.
  The conflict is two end-of-file appends after the same base paragraph ("The where-check's own plants are `Census.java`'s W1 to
  W11."), main's C1-N1 step-(e) paragraph against this branch's M6-T2g paragraph, plus this branch's three table rows.
- **The step:** `git show main:tests/fixtures/review/M5-F3b-f3/README.md > <the file>` (blob `70b100130`, main's), committed alone as
  `f9de4945c` through the hook (`make t0` total ok: W13.6/180 s, C16.3/f1.82 = 8.9/240 CPU s; no MutationNativeTraceTest stop).
- **After it:** `git merge-tree --write-tree --name-only f9de4945c main`: exit 0, the one line
  `bc470bf7d7367e631fcb909aeb3d214f3e108fd6`, no file named. Auto-merged without a conflict, to be read at step (3):
  `tests/fixtures/review/M5-F3b-f3/tools/plants.txt` (93 blocks, this branch's L18 plants with C1-N1's `L5a`/`V2b` re-anchors) and
  `tests/fixtures/review/M5-F3b/expected/changed-lines.sha256` (this branch's `lift-cf3-checks-used-classes-only` line, main's
  `lift-const-d4-all-fields-not-fixed` and `lift-jdk-narrow-arg-range-unchecked` lines and comment). main also brings the new set
  `tests/fixtures/review/C1-N1/` and `Lifter.java`/`catch-census.txt` changes that the two sets' plants and pins read.

**For step (3).** Until it, the branch's README carries main's table rows (92 plants, 108 lines, 89 caught), while the merged set
(as the merged tree `bc470bf7d` shows: 93 `==` blocks, `expected/checks.txt` 110 lines, `expected/caught.txt` 90) is this branch's.
Step (3) writes main's file with these three rows restored and the M6-T2g paragraph back, after main's C1-N1 paragraph (main's
text word for word), then runs review/M5-F3b-f3, review/M5-F3b and review/M3-T18 alone on the merged branch. This branch's version
of the file is blob `1bc95bc2e` (`git show f9de4945c^:tests/fixtures/review/M5-F3b-f3/README.md`); its section, verbatim:

```markdown
| `tools/plants.txt` | 93 broken versions (3 of them read in the G0 JVM); round 1's `repair-F1` is gone, F1 is repaired on the product, and `F1a` plants it again |
| `expected/checks.txt`, `expected/g0.txt` | the checks' lines on the product (110; 3 with `-Dreview.g0=on`); `F1.java-package`'s line is the text's, which the product gives since round 1's repair |
| `expected/caught.txt`, `expected/g0-caught.txt` | which checks catch each plant (90; 3) |
```

```markdown
**M6-T2g's reviewer step before round 1 (reviewer, 2026-10-20; `docs/reviews/M6-T2g.md`, "Step before round 1").** The branch
replaces the index of `ClassPath.of` by `PathIndex` (2.6's CP1 to CP4 and P2k as `main`'s text has them since M6-T2a): every class
file of every element goes through the shared reader when the index is made, and the first stop is raised by every lookup in L18's
carriers (`World.IndexStop` beside `World.IndexFailure`), which `World.index`, `World.find` and the other readers unwrap to the
`LiftFailure` itself (CF3's form). So L18's site moved from `ClassPath.moduleDescriptor` to `PathIndex.inspect` and `World.index`, and
its three lines moved with it: the decided refusal of the reader (`L18.cf2`) is now the class's own `LiftFailure`
(`module-info: the class file cannot be read: CF2: duplicate field x:I`, cause `Malformed`), not the class path's `cannot be read`
failure with an `IOException` in its chain; the reader's internal failure (`L18.asm`) and a crash of the header read (`L18.crash`)
keep the crash form with the class's message and the reader's cause. Two lines were added for the index's own stops, both decided:
`L18.cp4` (a directory's `p/Wrong.class` that says `q/Other`: `class path: CP4: <tmp>/l18-cp4!/p/Wrong.class: ...`) and `L18.p2k`
(a `kotlin/jvm/internal/Intrinsics.class` in a directory after the pinned jar: `class path: P2k: ...`). The three L18 plants are
re-planted in `PathIndex.inspect` with the same meanings (a header crash decided, a decided refusal internal, an internal refusal
decided), and `L18d` plants main's old form in `World.index` (the decided stop as the class path's `cannot be read` failure): its
lines move on `L18.cf2`, `L18.cp4` and `L18.p2k`. `run.sh --update` rewrote the four pins; the diff is these lines alone.
```

No set, gate or affected deep ran in this step. The required foreground root Gradle command
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` ran once before the commit that carries this record and its STATUS
line: exit 0, no output, about 5 minutes wall (started 16:19:00 UTC, done before 16:24:07; the session's timer lost the exact
figure, `bc` being absent from the container), 1-minute load 11.81 at its start, 5.17 at its end; no MutationNativeTraceTest stop.

## Round 2, second wait (reviewer, 2026-10-21, HEAD `3606f8bc4`, the builder's merge of `bb7475deb` uncommitted): no verdict

Measured in the container: nproc 4, cpuset `16-19` (lane S2, as the instruction says), 1-minute load 5.45. The brief's first
check fails again, so this round stops there. The first line stays `status: requested`. No repair was read against its
finding, no diff attack was made and no fixture was filed; `tests/fixtures/review/M6-T2g/` is round 1's set, unchanged.

- **The request is committed:** `74ebcd24f`, first line `status: requested`, diff range `main...M6-T2g`, an ancestor of HEAD.
- **No lane-T gate is recorded after it.** Two lane-T sessions came after the request and neither ran the gate: `3e6645977`
  (merge-tree conflict on `ScanCommandTest.java`) and the gate prerequisite check of 14:34 UTC, whose record
  (`docs/notes/m6-t2g-uncommitted-merge-stop.md`, its STATUS sub-bullet) is staged, not committed.
- **The worktree holds the builder's merge, not committed.** `MERGE_HEAD` is main `bb7475deb` (Merge M6-flake5); `git status`
  says "All conflicts fixed but you are still merging"; 157 staged paths, no unstaged change, no unmerged entry. The
  builder's STOP (STATUS, under the builder line) is a merged-tree CLI test: both parameters of main's
  `ScanIndexTest.versionedJarEntriesFollowTheIndexManifestRule` expect `achates extract` exit 0, and the merged tree gives
  exit 2, `class path: CP1: <jar>!/META-INF/versions/21/p/Sub.class: versioned class file`. The gate session's item-11
  command on that tree: exit 1, these two failures only.
- **A reading of the text for whoever completes the merge (no finding against M6-T2g, no fixture).** main's
  `docs/ir-spec.md` 2.6, CP1: "No class file beneath `META-INF/versions/` in a jar or directory, except a module descriptor.
  The rule is independent of the manifest, JVM version and `jdk.util.jar.*` properties." The test's jar holds a class
  (`objectClass(..., "p/Base", false)`, not `ACC_MODULE`) at `META-INF/versions/21/p/Sub.class` under both
  `Multi-Release: false` and `true`, so by CP1 and "Stops and their order" both runs stop as a tool failure naming that
  element and entry, with no document. The merged tree's exit 2 is the text's outcome for both parameters; the test's exit 0
  is main's index before CP1 (2.6 orders M6-T2g's index before M6-T2h's list, and M6-T2h merged first). The test is the
  builder's (`frontend/cli/**`); this round changes nothing there.
- **No commit from this session.** Git refuses a partial commit while a merge is in progress (`git commit --only ... --
  docs/reviews/M6-T2g.md`: `fatal: cannot do a partial commit during a merge.`, exit 128, before any hook). A whole commit
  would complete the builder's merge (its CLI resolution, `Scanner.java`, `mutation/**`, `plan/**`: outside the reviewer's
  paths) on a red item-11 command; aborting or setting the merge aside would discard or rewrite the builder's resolution.
  This record and its STATUS sub-bullet are therefore staged with the preserved merge, as the gate session's record is;
  HEAD stays `3606f8bc4`, `MERGE_HEAD` `bb7475deb`. The item-11 Gradle command was not run: no commit of this session can
  carry STATUS.md while the merge is open. No hook was run or bypassed.

**When resumed:** the builder's merge committed (its two `ScanIndexTest` parameters matched to the text), a lane-T gate on that
merged, repaired tree recorded green after `74ebcd24f`; then round 2 proper as the first wait below says (F2 and F3 repairs read
against "Round 1", `review/M6-T2g` on the branch, attacks on `PathIndex.add`/`pinBytes` and on what the merge brings to the scan).

## Round 2 (reviewer, 2026-10-21, on `3e6645977`): waits for a green lane-T gate; no verdict

Measured in the container: nproc 4, cpuset `16-19` (the instruction named lane T, cores 0,2,4,6). The brief's first check
fails, so this round stops there. The first line stays `status: requested`. No repair was read against its finding, no diff
attack was made and no fixture was filed; `tests/fixtures/review/M6-T2g/` is round 1's set, unchanged.

- **The request is committed:** `74ebcd24f`, first line `status: requested`, diff range `main...M6-T2g`, after the repair
  commit `e2d3bd73a` (F2, F3).
- **No lane-T gate is recorded after it.** The branch's last gate is the green one on `73f976359` (`0ed2391e7`), which
  precedes the repair; the request itself says that gate does not count for the repaired tree. The lane-T continuation after
  the request (`3e6645977`, `docs/notes/m6-t2g-round2-lane-t.md`) stopped before the merge of `main`: no merge, acceptance or
  gate ran.
- **The stop still holds:** `git merge-tree --write-tree --name-only HEAD main` (HEAD `3e6645977`, main `aa674a3e1`, Merge
  M6-T2h) exits 1 and names `frontend/cli/src/test/java/achates/cli/ScanCommandTest.java`, the builder's file.

**When resumed:** first check that a lane-T gate on the merged, repaired tree is recorded green after `74ebcd24f`. Then read
F2's repair (`PathIndex.add`: a name claimed only at its JVM lookup path; a descriptor at an exact lookup path still blocks) and
F3's (`pinBytes`: a comparison's I/O failure is no pin match, the element's failure comes in its turn) against their
statements in "Round 1", run `review/M6-T2g` on the branch (6 FAIL at round 1; 0 with the planted repairs), and attack the new
`add`/`pinBytes` code against 2.6 (CP1 to CP4, "One reading", "Held and not claimed", P2k, "Stops and their order", CF3) and
what the merge with `main` brings to the scan test. The task is trusted: its affected deep follows an approval on lane T.

## Round 1 and earlier handoffs (retained)

Round 1 disposition: `status: rejected (round 1)`.

# M6-T2g: round 1 requested

Round 1 is requested on `main...M6-T2g` after the committed ordered
steps (1)–(4) and the passing lane-T gate. Reviewer step (4),
`5b2ca76b2` / `c34acc536`, records all six sets passing and closes F1.
The earlier request and every ordered handoff are retained below.

Implements PLAN §3 and §6, and `docs/ir-spec.md` 2.6: CP1–CP4,
"One reading", "Held and not claimed", P2k, CF3's failure form, and
"Stops and their order"; `plan/M6-tasks.md`, M6-T2g. The trusted
implementation is the lift diff already described below. This
continuation changes records only after Git's automatic merge of main.

**Gate commit:** `73f9763590d8a72603ccb5dd3a4f866d95ac8b69`.
Main `a025322ed` merged cleanly in `78ae6c83a`, with the automatic
merge tree `59faccc91de7361ee804f191f0f13d52236b88a6` and no hand
resolutions. Rule 5's full STATUS reading is committed alone as
`73f976359`; no main-deleted line was restored. The required root
Gradle commands and both normal T0 hooks passed before the gate.

**Acceptance:** foreground `./gradlew -q :frontend:lift:test` PASS,
exit 0, W21.398 s. **Gate:** one foreground `make gate`, PASS,
exit 0, `total ok`; all 136 check rows / 113 review sets ok, including
the six sets of step (4), with 20 memoized rows. Lane T: nproc 4,
cpuset `0,2,4,6`, Q4/1, memory 7 GiB, nothing else timed beside it.
W602.2/1800 s; C1905.6/f1.00 = 1905.6/2400 CPU s. The wall time is
just over 600 s; judged CPU is within its share. No cap failure,
wall-limit end, native-trace stop or rerun. All 1,956 IR documents,
1,956 manifests and 10,108 Lean modules equal their goldens; 125 quick
conformance operations pass; all 14,340 differential methods pass,
2,829,631 rows, zero mismatches/timeouts/crashes.

The complete table is under this task's Done line in STATUS and in
[the gate record](../notes/m6-t2g-lane-t.md); the compressed full log,
preflight, load samples and command records are in
`docs/notes/m6-t2g-lane-t/`. Load was 0.72 at the start, 4.52 at the
600-second sample and 4.24 at the end (1-minute reading).

Next: round 1, then the affected deep on lane T at 12 GB (alone or in
an approved deep stack), then the operator's `ops/finish`. The task is
in Done for this gate handoff. No affected deep or approval is claimed
by this gate-only continuation.

## Round 1

Reviewer, 2026-10-21, nproc 4, cpuset `16-19` as measured in the container (the instruction named lane T, cores 0,2,4,6); no gate. **Rejected (round 1): F2 and F3.**

**Checked first.** The request is committed in `0ed2391e7` (first line `status: requested`, diff range `main...M6-T2g`), and the
branch's last lane-T gate is recorded green in that same commit: `make gate` exit 0, `total ok`, on `73f976359`
(`docs/notes/m6-t2g-lane-t/gate-result.json`, `gate-table.txt`; W602.2, judged C1905.6/2400 CPU s). `0ed2391e7` changes records
only. `main` (`a025322ed`) is the merge base, so `git diff main...HEAD` is the branch's whole change; the trusted part is
`frontend/lift`'s `PathIndex` (new), `ClassPath`, `World` and `Lifter`. Read against `docs/ir-spec.md` 2.6 (the words, "The
class-path index (CP1 to CP4)", "One reading", "Held and not claimed", P2k, "Stops and their order", CF3), PLAN §3 and §6, and
`plan/M6-tasks.md`, M6-T2g.

**The property.** Every class file of every element of the parsed class path is read through the shared reader when the index is
made, in 2.6's order, and the first failure under that order is the run's tool failure; no document is written and no class is
left out: a class that the JVM defines from the class path is an analysed class and is counted (the leaf rule reads a missing
record as a fact). A module descriptor declares no class.

**F1 (the step before round 1), its repair read.** The java-patch `lift-cf3-checks-used-classes-only` is re-based on
`PathIndex.inspect` (the shared reader replaced by a raw `ClassReader` header read) with the old `World` hunks (raw parses while
indexing, the shared reader on later reads): the catalog's bug, planted where the index now reads. `git apply --check` exits 0 at
HEAD; step (4) measured `changed 70` and re-pinned `review/M5-F3b`, which the gate ran green. Closed.

**F2 (`frontend/lift`, `PathIndex.add`). A module descriptor at a path that no binary name has takes a class's name, and the
class the JVM defines there is left out.** `add` keys every entry by `binaryName(relative)`, the path with `/` read as `.`. CP4
excepts module descriptors, so one at `p/q.A.class`, `p.q/A.class` or `p.q.A.class` is kept and claims `p.q.A` when it comes
first (in one element `.` sorts before `/`, so `p/q.A.class` precedes `p/q/A.class`); a descriptor's name is no analysed class, so
`classes()` leaves `p.q.A` out. The JVM looks `p.q.A` up at `p/q/A.class` only and defines it. `main`'s index counted it (its
`ClassPath.of(...).classes()` on the form: `[p.q.A, p.q.Base, p.q.Use]`; the branch's: `[p.q.Base, p.q.Use]`): a regression. With
`p.q.A extends p.q.Base` overriding `f`, `p.q.Use#call(Lp/q/Base;)I` (`b.f()`) is lifted with `dispatch: cha` to `p.q.Base#f()I`
and ACCEPTED, the model 1, while the JVM returns 2 on `new p.q.A()`; `get` (`b.x`) is ACCEPTED with `p.q.Base` a false leaf (no
record of `p.q.A`). Without the descriptor both are refused (`UNRESOLVED_DISPATCH`, `UNSUPPORTED_TYPE`) and the document holds
`p.q.A`'s record by rule 4. The same in a jar (`p.q/A.class`) and as a first element of its own (`p.q.A.class`). In a
multi-release jar whose versioned `p/q/A.class` is empty, a descriptor at `META-INF/versions/9/p/q.A.class` (CP1 lets a
descriptor stay) takes the name `META-INF.versions.9.p.q.A` from that file, so the run's CF3 stop on it disappears and a document
is written; the JVM throws `ClassFormatError` with and without the descriptor. An empty file (no magic) at `p/q.A.class` takes
`p.q.A` too and stops the run under CF3 while the JVM defines `p.q.A` from `p/q/A.class` (a stop that neither the text nor
`main`'s index makes: the sound direction, the same cause). 2.6: an analysed class is "a class whose class file is on the class
path of the run"; "One reading": leaving such a class out "can make `p.Base` a false leaf; the JVM defines that subclass and the
accepted model can then be wrong"; a module descriptor "declares no class". **Repair:** an entry claims a class name only at the
path the JVM looks that name up at (its path equal to `n.replace('.', '/') + ".class"`); an entry at a path that no binary name
has (a `.` inside a segment, an empty segment) claims none. A descriptor at exactly `p/q/A.class` keeps blocking `p.q.A`, as the
JVM's first hit does. A stop of such a descriptor would be a rule the text does not have (CP4 excepts descriptors).

**F3 (`frontend/lift`, `PathIndex.create`). The pin's byte comparison reads later elements before earlier ones are inspected.**
`create` first reads every element whose size equals the pinned jar's, to compare bytes, and only then inspects the elements in
order. Class path `[e1, f, u]`: `e1` a directory whose `y/Wrong.class` says `p/q/Base` (CP4), `f` a file of mode 000 of exactly the
pinned jar's size (1,853,314 bytes), `u` the classes: the run ends with `f`'s `AccessDeniedException` (exit 1, a stack trace, from
`PathIndex.create`'s `Files.readAllBytes`), not `e1`'s CP4 stop. With `f` one byte longer the diagnostic is the CP4 stop (exit 2).
"Inspect elements in parsed order ... The first failure under that order is the diagnostic"; "a file that is not a readable
directory or zip stops" ("Held and not claimed"). **Repair:** an I/O failure of the comparison does not end the run there; the
element is then not the pin's bytes, and its own inspection fails in its turn.

**Fixtures filed: `tests/fixtures/review/M6-T2g/`** (`run.sh [<repo root>]`, `tools/review2g.py`, `java/p/q/{Base,A,Use}.java`,
`java/Witness2g.java`, `README.md`; no marker; about 25 CPU s, no wall-clock limit). Each F2 form is a base class path plus the
planted file, and the check wants the JVM's answer and the run's outcome (exit, the stop line, the class records, the manifest)
equal to the base's; anchors: on the directory and jar bases the document holds `p.q.A` with super `p.q.Base` and `call` is not
accepted. F3 wants `e1`'s CP4 line for both sizes. On the branch: `run.sh .` exits 1 with six FAIL lines (F2 `dotfile-dir`,
`dotdir-jar`, `own-element`, `empty-dotfile`, `mr-empty`; F3 `same-size`); every JVM line and anchor is ok, and so is F3's
`other-size`. With both repairs planted (a scratch copy of the install, `build/rv2g/r1plant/`, `PathIndex.add` keyed by the lookup
path and the comparison's `IOException` taken as "not the pin"; not committed): 0 failures. The set is red on the branch until
the repair, so the branch's next gate is red at its row. Required foreground root Gradle command before the commit (STATUS changed):
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, exit 0, 5 s wall (up to date), 1-minute load 5.41.
Committed as `f408184bb` (the hook's `make t0` total ok, W13.6/180 s, C14.8/f1.00; no MutationNativeTraceTest stop).

**Tried, and it held.** A module descriptor at exactly `p/q/A.class` before the classes: the JVM throws `NoClassDefFoundError`
(no later element tried) and the index leaves `p.q.A` out, so the accepted model is right for every receiver the JVM can make. A
multi-release jar whose versioned `p/q/A.class` is empty: the run stops under CF3 (the JVM throws `ClassFormatError`). An
unreadable element of another size than the pin's after a CP4 element: CP4 first. The `vmd` shape (a versioned descriptor under
a trusted name, `review/M6-T2a`'s note N1) passes as the approved text places it. The read of a stopped index (`find` answers only
the refused first class file, `platform` false, `classes` raises), the chain's P2k over in-memory classes, `World.find`'s
unwrapping on the lifter's two entrances and `World.index`'s, CP3 before CP2 in a jar, the order of the candidate checks (reader,
CP1, CP4, P2k), `.CLASS` stopped under CP4, and `Files.walk`'s link handling read against the text: no defect. File names decode
as UTF-8 here; under another `sun.jnu.encoding` the index and the JVM decode the same way, so a mismatch can only stop.

## Earlier request and ordered handoffs (retained)

# M6-T2g: reviewer step before round 1

The request for the planned reviewer step. The operator chose the
recommended CLI handoff: builder commit `420a7d264` is on this branch
and the trusted implementation is committed with this request. The
normal round 1 follows this step and the lane-T gate. This continuation
runs no gate, as the operator instructed for lane S1; the task remains
in progress until the reviewer step and lane-T validation are complete.
The CLI handoff is `docs/notes/m6-t2g-cli-handoff.md`.

Implements: PLAN §3 and §6 (whole class path, fail-closed reading), and
the final M6-T2a text's `docs/ir-spec.md` 2.6: "The class-path index
(CP1 to CP4)", "One reading", "Held and not claimed", "P2k", "Stops and
their order" (read at `18629b0a`, the final M6-T2a limited-merge approval); task
`plan/M6-tasks.md`, M6-T2g. No IR schema, manifest vocabulary, reason
code or same-behavior rule changes.

Trusted changes (all in `frontend/lift`):

- `PathIndex` (new): the index of `ClassPath.of`. Elements in parsed
  order; CP3 before CP2; class files in UTF-8 path order through
  `ClassFiles.reader`, then CP1, CP4, P2k, losing hits and the pinned jar
  included. The first stop ends the inspection and every lookup raises
  it, in CF3's form: the reader's `LiftFailure` of the class, or the
  decided `LiftFailure("class path", "<rule>: <element>!/<entry>: ...")`.
  The refused class file itself stays readable by `find`, so its
  reader's own read refuses it under the reader's name (an entry's id).
  I/O that fails stays an `IOException` of the construction. The pinned
  jar is checked once per JVM and its copies share its entries.
- `World`: L18's decided carrier `IndexStop` beside `IndexFailure`;
  `World.find`; `index`, `classFile`, `platformElement` unwrap both.
  `Lifter.methods`/`prepare` read through `World.find`.
- `ClassPath`: `chain` checks P2k against the pinned jar's packages and
  carries a stop the same way; `ofClasses` without the pin is as before.
- Module tests: `ClassPathRulesTest` (every r2 section-1 row and the 21
  round-3 forms, with JVM witnesses), `ClassIndexTest`'s multi-release
  test to CP1, `InternalFailuresTest`'s L18 test, `ReviewFindingsTest`'s
  shadow-with-pin case, `catch-census.txt`. Details, rule reading and
  runs: `docs/notes/m6-t2g-class-path.md`.

The sets this step brings to the text (the text's inventory,
`docs/notes/kotlin-unsigned.md` 3 on M6-T2a):

- `review/M4-T2a`: S22/S27/S28 stop at CP1, I6's message, `Index2a`'s
  multi-release reading; held META-INF/module-info/backslash controls stay.
- `review/M6-T2a`: the `index` and `achates mr` lines, including P2k's
  after-pin shadows.
- `review/M5-F3b-f3`: L18.cf2/asm/crash keep `LiftFailure` and their
  `internal` flag; message and cause become the class's.

The operator explicitly leaves these two sets to the reviewer step:
M5-F3b-f3's L18 messages above, and M5-T1-f2's three `names` lines below.
Derive those expectations from 2.6 and CF3 as part of that step; the
builder has changed neither set.

Read by the builder, beyond that inventory (not run on lane S):

- `review/M5-T1-f2`: three `names` lines (`java.lang.Math`,
  `java.sql.Date`, `javax.swing.JButton`) go from "runs" to "stops ...
  CF2" (2.6 reads every class file of the class path).
- `review/M6-G3` (merged after the text): expected to hold; four of its
  planted readers were emulated by hand against main + this diff and
  match `expected/plants.txt`.

Continuation validation (lane S1, 2026-10-20, both changes present):
`./gradlew -q :frontend:lift:test` PASS (670 tests + 27 gate-tagged);
required foreground root command
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` PASS
(525 CLI tests, including ScanCommandTest 16/16 and native-trace
60/60; no M6-flake3 occurrence). Explicit foreground `make t0` PASS,
total ok (W30.5 s, judged 24.6/240 CPU s); the normal hook also enforces it. No gate or review set run by
this continuation; lane-T validation and the reviewer step remain.

No reviewer set, fixture, golden, verdict or promise file was edited.
This file claims no review approval or merge readiness.

## Step before round 1

Reviewer, 2026-10-20, lane S1 (cores 12-15, nproc 4; E-cores, where a set reads about twice the CPU s of lanes L2 or T). Branch head
`e3deb8831` (builder-trusted's "M6: lift: index class paths with CP1-CP4 and P2k", on the branch after the builder's `420a7d264`, as
the request says). This step runs no gate.

**The property** (from the text the change follows, `git show 18629b0a:docs/ir-spec.md` 2.6, on `main` since `73f28f544`; this
branch's own `docs/ir-spec.md` does not hold it yet). Every class file of every element of the parsed class path is read through the
shared reader when the index is made, in 2.6's order (elements in order; CP3 before CP2 in a jar; class files in ascending UTF-8
order; magic, header, module descriptor; CP1, CP4, P2k), and the first stop is the whole run's tool failure in CF3's form: the class's
own `LiftFailure` for a read failure, the decided `LiftFailure` of the class path naming the rule, the element and the entry for CP1 to
CP4 and P2k; no document is written and no class is left out. What the text holds stays as today (held forms, S26, the module-descriptor
rules, in-memory class paths without the pin).

**Every set alone on this branch**, `bash run.sh .` from the checkout root, one after another in the gate's order (the names reversed,
the four timed sets last; `build/rv2g/sweep.sh`, logs `build/rv2g/s1/`), before any edit of the review tree: 110 sets, 106 exit 0, 4
exit 1. The table (wall s, CPU s of the set's own processes, the 1-minute load when it started; another lane's work raised the load to
10-19 during the middle third, which the timed sets did not meet):

| set | rc | wall | CPU | load |
|---|---|---|---|---|
| `M6-T5` | 0 | 3.108 | 4.6 | 4.00 |
| `M6-T4b` | 0 | 37.535 | 72.1 | 4.08 |
| `M6-T4a` | 0 | 17.719 | 25.4 | 4.23 |
| `M6-T3a` | 0 | 6.984 | 13.4 | 3.38 |
| `M6-T2d` | 0 | 21.285 | 28.8 | 3.19 |
| `M6-T1a` | 0 | 16.844 | 40.0 | 2.76 |
| `M6-S1-f3` | 0 | 4.482 | 8.7 | 2.84 |
| `M6-r12-f1` | 0 | 0.711 | 0.8 | 2.78 |
| `M6-P1-f1` | 0 | 24.962 | 32.1 | 2.78 |
| `M6-P1-f1-p7` | 0 | 23.167 | 27.8 | 2.59 |
| `M6-P1-f1-mw` | 0 | 0.690 | 1.0 | 2.27 |
| `M6-G5` | 0 | 6.465 | 9.1 | 2.32 |
| `M6-flake-f1` | 0 | 1.459 | 2.2 | 2.22 |
| `M6-flake3-f1` | 0 | 32.372 | 4.6 | 2.22 |
| `M6-flake2-f1` | 0 | 14.337 | 24.1 | 1.53 |
| `M6-F4` | 0 | 19.345 | 29.5 | 1.52 |
| `M6-F2` | 0 | 18.086 | 27.7 | 1.64 |
| `M6-F1` | 0 | 10.950 | 21.7 | 1.66 |
| `M5-T8-f1` | 0 | 2.086 | 3.3 | 1.79 |
| `M5-T7b` | 0 | 0.055 | 0.1 | 1.96 |
| `M5-T2-f1` | 0 | 23.630 | 31.0 | 1.96 |
| `M5-T2d` | 0 | 4.494 | 5.9 | 2.94 |
| `M5-T2c` | 0 | 29.662 | 44.1 | 2.94 |
| `M5-T2b` | 0 | 9.700 | 10.2 | 2.82 |
| `M5-T2a` | 0 | 28.502 | 46.0 | 2.78 |
| `M5-T1-f2` | 1 | 11.331 | 15.4 | 3.72 |
| `M5-T1-f1` | 0 | 34.629 | 44.5 | 5.68 |
| `M5-T1d` | 0 | 12.832 | 19.8 | 10.18 |
| `M5-T1d-d3` | 0 | 9.440 | 13.8 | 12.08 |
| `M5-T1c` | 0 | 17.494 | 23.1 | 12.07 |
| `M5-T1b` | 0 | 3.904 | 8.0 | 12.56 |
| `M5-T1a` | 0 | 11.855 | 14.9 | 12.84 |
| `M5-T10b-port` | 0 | 14.720 | 21.4 | 13.18 |
| `M5-T10a` | 0 | 24.951 | 15.8 | 12.86 |
| `M5-t0warm` | 0 | 10.797 | 4.1 | 12.15 |
| `M5-F4` | 0 | 7.594 | 11.8 | 11.72 |
| `M5-F3b` | 1 | 30.576 | 38.9 | 10.76 |
| `M5-F3b-f3` | 1 | 7.760 | 17.5 | 7.29 |
| `M5-F3b-f2` | 0 | 11.847 | 30.5 | 8.47 |
| `M5-F3b-f1` | 0 | 3.434 | 4.8 | 7.60 |
| `M5-F3a` | 0 | 13.940 | 20.0 | 7.60 |
| `M5-diffmemo` | 0 | 13.546 | 20.1 | 6.42 |
| `M5-deeprow-f1` | 0 | 12.049 | 15.4 | 6.50 |
| `M4-T8e` | 0 | 23.629 | 25.7 | 6.93 |
| `M4-T6` | 0 | 10.028 | 14.2 | 6.40 |
| `M4-T4b` | 0 | 25.566 | 33.0 | 6.19 |
| `M4-T4a` | 0 | 19.205 | 30.9 | 5.51 |
| `M4-T3b` | 0 | 5.516 | 8.3 | 5.60 |
| `M4-T3a` | 0 | 16.317 | 19.8 | 5.39 |
| `M4-T2b` | 0 | 26.217 | 32.0 | 5.17 |
| `M4-T2a` | 1 | 12.824 | 15.1 | 6.30 |
| `M4-T1e` | 0 | 7.308 | 10.3 | 6.17 |
| `M4-T1d` | 0 | 10.646 | 17.5 | 5.84 |
| `M4-T1c` | 0 | 4.130 | 6.1 | 5.69 |
| `M4-T1a` | 0 | 2.300 | 3.9 | 5.48 |
| `M4-T16d` | 0 | 15.071 | 22.2 | 5.48 |
| `M4-T16c` | 0 | 10.936 | 12.6 | 5.87 |
| `M4-T16b` | 0 | 4.150 | 5.9 | 6.61 |
| `M4-T15b` | 0 | 4.434 | 6.8 | 6.24 |
| `M4-T15a` | 0 | 3.396 | 4.7 | 6.38 |
| `M4` | 0 | 4.406 | 9.5 | 6.19 |
| `M4-F4` | 0 | 8.265 | 11.8 | 6.17 |
| `M4-F2` | 0 | 3.293 | 5.8 | 6.08 |
| `M3-T6` | 0 | 23.058 | 35.2 | 6.31 |
| `M3-T4a` | 0 | 31.763 | 39.4 | 7.00 |
| `M3-T3c` | 0 | 17.231 | 25.8 | 5.58 |
| `M3-T3b` | 0 | 18.817 | 34.4 | 5.16 |
| `M3-T3a` | 0 | 12.746 | 19.5 | 4.78 |
| `M3-T1c` | 0 | 9.857 | 23.4 | 4.65 |
| `M3-T1a` | 0 | 12.307 | 28.9 | 4.46 |
| `M3-T18` | 0 | 0.271 | 0.3 | 4.47 |
| `M3-T16b` | 0 | 38.607 | 76.7 | 4.47 |
| `M3-T13a` | 0 | 47.750 | 47.8 | 4.35 |
| `M3-T12` | 0 | 74.639 | 34.1 | 8.59 |
| `M3-T11` | 0 | 14.605 | 16.7 | 9.82 |
| `M3-S1` | 0 | 9.329 | 17.0 | 8.78 |
| `M3-R2` | 0 | 18.332 | 20.0 | 7.97 |
| `M3-D2spike` | 0 | 23.409 | 34.6 | 6.41 |
| `M2-T6a` | 0 | 11.925 | 20.3 | 5.92 |
| `M2-T3b` | 0 | 20.816 | 37.7 | 7.77 |
| `M2-T3a` | 0 | 11.439 | 14.2 | 12.74 |
| `M2-T2b` | 0 | 22.967 | 41.1 | 13.81 |
| `M2-T2a` | 0 | 9.736 | 20.8 | 17.46 |
| `M2-T1e` | 0 | 12.234 | 27.6 | 17.79 |
| `M2-T1d` | 0 | 14.219 | 30.8 | 19.66 |
| `M2-T1c` | 0 | 5.431 | 12.2 | 19.66 |
| `M2-T1a` | 0 | 19.040 | 32.6 | 18.73 |
| `M2-S1` | 0 | 6.092 | 16.9 | 16.44 |
| `M1-T6` | 0 | 20.035 | 32.8 | 16.33 |
| `M1-T3` | 0 | 8.536 | 10.9 | 14.48 |
| `M1-T2` | 0 | 6.824 | 18.4 | 14.17 |
| `M1-T1d` | 0 | 15.054 | 39.1 | 13.76 |
| `M1-T1a` | 0 | 11.203 | 20.6 | 14.07 |
| `M1-S2` | 0 | 5.165 | 13.3 | 13.89 |
| `M1-S1` | 0 | 14.609 | 18.0 | 14.06 |
| `M0-T6` | 0 | 20.770 | 19.6 | 14.51 |
| `M0-T5` | 0 | 11.647 | 13.0 | 17.26 |
| `M0-T4` | 0 | 5.695 | 7.3 | 17.41 |
| `M0-T3b` | 0 | 2.900 | 2.8 | 16.73 |
| `C1-S5-f1` | 0 | 20.683 | 31.5 | 16.19 |
| `C1-S4` | 0 | 8.562 | 12.3 | 14.70 |
| `C1-S2-f2` | 0 | 5.968 | 6.5 | 14.40 |
| `C1-codecache-f1` | 0 | 27.837 | 38.6 | 14.19 |
| `M5-T10b` | 0 | 59.691 | 39.2 | 14.08 |
| `M5-cpubudget` | 0 | 46.954 | 31.5 | 12.42 |
| `M3-T2` | 0 | 7.303 | 7.7 | 11.47 |
| `M1-T4b` | 0 | 25.154 | 29.5 | 10.95 |

The four reds and what became of each:

- **`review/M5-T1-f2`, brought to the text.** Its three `names` lines (`java.lang.Math`, `java.sql.Date`, `javax.swing.JButton`: a
  class-path file with a field twice, named like a class of a module of the boot layer) moved from "the lifter runs (9 entrances)" to
  "the lifter stops: <name>: the class file cannot be read: CF2: duplicate field x:I (9 entrances)", in `expected/summary.txt` and
  `expected/summary-deep.txt`, and nothing else of the 63 checks moved. The text reads every class file of every element through the
  shared reader ("Stops and their order"; CP4 "at every position"), so the index's old skip of such a name is gone; the set already
  called a stop there "the sound direction" (its N5), and the judge never required the run for those three (the program's loader
  never reads them). The tool's comment and the README say so; `run.sh .` exits 0 (63 checks, 12.8 CPU s). `run.sh --deep .` (252 CPU
  s): the deep summary equal line for line after the same three lines, 63 ok, and two of the twelve plants of `tools/plants.py` "not
  seen": `cf3-jdk-by-whole-image` and `cf3-skip-jdk-prefix` planted a skip by name in `World.jdkClass` and `World.index`, whose stop the
  index now makes before `World` runs, so the plants changed nothing. Both are re-planted in `PathIndex.inspect` with the same meaning
  (a candidate skipped when its path is a class of any module of the image; one skipped by the prefix `jdk/`): all twelve plants seen
  (`tools/plants.py` alone on the compiled tools, 142 CPU s; the two new ones fail section 5b on `jdk.incubator.vector.IntVector`, the
  file the program's loader reads).
- **`review/M5-F3b-f3`, brought to the text.** L18's site moved from `ClassPath.moduleDescriptor` to `PathIndex.inspect` and `World.index`,
  and its three lines with it: `L18.cf2` is now the reader's own decided `LiftFailure` (`module-info: the class file cannot be read: CF2:
  duplicate field x:I`, cause `Malformed`), not the class path's `cannot be read` failure with an `IOException` in its chain; `L18.asm` and
  `L18.crash` keep the crash form with the class's message and the reader's cause; exactly as the request and `docs/notes/m6-t2g-class-path.md`
  predict. Added, both decided: `L18.cp4` (`class path: CP4: <tmp>/l18-cp4!/p/Wrong.class: class file says q/Other, not its path name`) and
  `L18.p2k` (a `kotlin/jvm/internal/Intrinsics.class` in a directory after the pinned jar). The three L18 plants were re-planted in
  `PathIndex.inspect` with the same meanings (`Judge` had refused them: "its old text is not in ClassPath.java"), and `L18d` plants
  main's old form in `World.index` (the decided stop as the class path's `cannot be read` failure): caught as `moved` on `L18.cf2`,
  `L18.cp4` and `L18.p2k`. `run.sh --update` rewrote `expected/checks.txt` (110 lines) and `expected/caught.txt` (90): the diff is the
  three moved lines, the two new ones and the four plants' lines, nothing else; a second plain run exits 0 (39 CPU s).
- **`review/M4-T2a`, brought to the text.** The text names it: CP1 "stops the versioned subclass of S22 and the versioned-path classes of
  S27/S28 in `review/M4-T2a` ... It also stops a directory's such file (I6)"; `docs/notes/kotlin-unsigned.md` 3: "I4: CP4 stops as today;
  S26 holds". S22, S27 and S28 (class sets with a document each: `FAIL class set S22-multi-release: the lifter fails: LiftFailure: class
  path: CP1: ...`) are stop checks now, their three `expected/*.ir.json` pins removed (no document exists); I4 and I6 went from notes
  (N6) to stop checks (CP4, CP1). `tools/Index2a.java`, the set's second reading of 2.6, gained `stop` (CP3 before CP2 for a jar; the
  class files in ascending UTF-8 order; magic, header, module descriptor; CP1, CP4, P2k with the packages read from the pinned jar's root
  class entries) and `stopped`; each stop check wants the product's rule, element and entry and the second reading's agreement, and a
  class set where the second reading stops while the product writes a document is a `FAIL`. S23, S26, S29 to S37, K1, I1 to I3 and I5
  hold as pinned. `want` is 86 ok lines (81 before); `run.sh .` exits 0 (86 checks, 14.6 CPU s).
- **`review/M5-F3b`, a finding (F1 below), not a set made to match.** `tools/probes6.py` reports 16 lines "expected, not seen" for the
  java-patch `lift-cf3-checks-used-classes-only` (cases `cf-unused`, `cf-name`, `cf-dup`, `cf-dupused`, `cf-sig48`, `cf-code48`,
  `cf-nest54`, `cf-rec60`: the mutant's `error -> none` and `verdict absent -> ACCEPT` moves). Every other line of the set holds (66
  variants planted, 404 lines). Run again after the edits above (the set reads `review/M5-T1-f2/tools/Raw.java`): the same 16 lines.

**The sets that `main` holds and this branch does not** (`M6-G3`, `M6-T2a`, `M6-T1b`, merged into `main` after this branch forked at
`4cf7bbba`; `main` is 67 commits ahead), each alone on the builder's scratch copy `build/m6-t2g-s2/main-check` (`git archive main` of
2026-10-20 plus this branch's four lift files, byte-equal to the branch's; its own install, not stale; the three set directories equal
`main`'s at `73f28f544`; the copy's `own`, `emit` and `ir` sources predate `M6-T1b`'s merge): `M6-G3` exit 0 (47 CPU s: its six planted
readers, the stop fixtures, UD1 and the lint hold, as the request expected), `M6-T1b` exit 0 (23 CPU s), **`M6-T2a` exit 1**, as its pins
record the index before this change: the ten `achates shadow ...` lines of `expected/probes.txt` (the unit's `kotlin.jvm.internal.Intrinsics`
before the pinned jar, lifted) become one line, `achates shadow: exit 2 achates extract: class path: P2k: <out>/shadow!/kotlin/jvm/internal/
Intrinsics.class: class file in a package of the pinned Kotlin standard library` (the text's part (a) of "Why P2k closes the class-path
case", now true of the product); and `tools/P2k2a.java` ends with an uncaught `World$IndexStop` at its first `index` line (`ClassPath.classes()`
now raises the stop as checked I/O, L18's carrier), so its `index ...` lines of `expected/p2k.txt`, and whatever of `expected/forms.txt`,
`text.txt` and `meta.txt` follows, were not read. That set is brought at the merge of `main` into this branch (the builder's step, then
the reviewer's: `P2k2a.index` catches the stop and prints it; the pins move to the text's stops), not here: it is not on this branch.

**F1 (for round 1; the builder's path `mutation/patches/`).** The java-patch `lift-cf3-checks-used-classes-only` (catalog: "CF3's scope is
cut: the checks run on the classes that an entry uses, not on every analysed class of the class path at indexing time") is planted in
`World.index` and `World.classFile`, which no longer parse the class files of the index: `PathIndex.inspect` has read every one through
the shared reader at `ClassPath.of`, before `World.index` runs, so the mutant changes nothing (`review/M5-F3b`: its 16 pinned moves
are "expected, not seen"; `review/M3-T18`'s gate part exits 0, its `check-patches.tsv` line for the patch is `not applicable` and is a
deep pin). The bug the catalog names is still plantable, in `PathIndex.inspect` (a header read with a raw `ClassReader` instead of
`ClassFiles.reader`, the shared reader left for the classes a lift asks for): the patch has to be re-based there by a builder, as the
java-patch ports of M6-T1e were, and `review/M5-F3b`'s `expected/{plant.tsv,patches.tsv,changed-lines.sha256}` (and `M3-T18`'s
`check-patches.tsv` if the deep line moves) re-pinned by the reviewer after it, with the dumps read. Until then `review/M5-F3b` is red on
this branch, and so is the branch's first gate at that row.

**Observations for round 1** (no fixture here; the round's attacks start from them): O1 `PathIndex.candidate` takes `.CLASS` in any
case and `classPath` then stops it under CP4 (the text's `class-ext-case`); O2 `platform()` of a stopped index answers false and
`find` answers only the refused class file, so no reader can make a document without `World.index` raising; O3 `ClassPath.of(List,
boolean[])` now throws `IllegalArgumentException` when a supplied flag disagrees with the byte pin: no set or product caller supplies
flags (grep), the in-memory `ofClasses(Map, Set)` keeps its platform set (`M5-T1-f2`'s `cf3 platform dup` lines hold); O4 the pinned jar is
read and checked once per JVM (`PathIndex.pin`), so a byte-identical copy shares its entries and a re-packed copy is an ordinary element
(P2k stops it at its first class in a `kotlin/` package); O5 a chain (`ClassPath.chain`) checks P2k over its in-memory member when
either member holds the pin, and records a read failure of a class in memory as the chain's stop.

**What did not move** (103 sets as pinned, among them every set that drives the index or the lifter's entrances: `M1-T2`, `M2-T1c`,
`M2-T1d`, `M2-T1e`, `M2-T2a`, `M2-T2b`, `M3-T1c`, `M4-T1c`, `M5-T1d`, `M5-T2-f1`, and `M5-T1-f1`'s Form2f1 on the class-path
`module-info.class`); the four timed sets ran last and alone within their limits; `review/M3-T18`'s gate part (0.3 CPU s) holds.

**Ordered step (4): the three sets on the merged branch** (reviewer, 2026-10-20, lane S1, cores 12-15; no gate). Step (3)'s commits
`af773d2d5` (the merge of `main`'s `da7f45ae4`), `c7001a57c` and `6d424cb95` confirmed at HEAD before work; `main` has since moved by
`4d6edf63f` and `65ea3a18b` (`agents/models.toml` only), which this step does not bring. The branch's own `docs/ir-spec.md` now holds
2.6 as read above; the install was built by step (3) on the merged tree (`bin/achates --version` not stale).

- **`review/M5-F3b`, re-pinned on the re-based patch (F1 closed).** The patch of step (1) (`bf70b0816`) read against its entry: in
  `PathIndex.inspect` the shared reader (`ClassFiles.reader(what, bytes)` with its decided-failure handler, ten lines) is replaced by a raw
  `new ClassReader(bytes)` header read, and the `World` hunks are the old plant's (an `indexing` flag; a raw ASM parse while the index
  runs; the shared reader on a cached class outside indexing, `ClassFiles.parse` on a new one): the checks run when a lift asks for a
  class, not when the class path is indexed, which is the entry's bug. What the mutant breaks is what the old plant broke: the set run
  before any pin edit was green on its 435-line table (`tools/probes6.py`: the same sixteen moves for the eight `cf-*` cases, `cf-dupused`'s
  `-> none` / `absent -> LIFT UNKNOWN_EXTERNAL` included, every other row as the control); only the hash and the counts move. The product's
  own check on the merged tree, `bin/achates mutate --check-planting --tier quick --targets lift --only lift-cf3-checks-used-classes-only`:
  `survived: applies, compiles, changed 70` (28.3 s), M6-G3's number on `main` (the builder's `changed 0` of step (1) was read before the
  merge brought `main`'s stop fixtures; `review/M3-T18`'s `check-patches.tsv` already has no `not applicable` line for it). Re-pinned
  `expected/changed-lines.sha256` (`c1fd6fe7` to `aa899d48`, the old hash recomputed from `ed9f429fe`'s patch equal to the pin) and
  `expected/patches.tsv` (the one `World.java 9 1` row is now `PathIndex.java 1 10` and `World.java 9 1`, with a header line saying why).
  `review/M3-T18`'s gate part was red on the branch before this (`files and counts ... are not the pinned`, 2 failures) and is green after.
- **`review/M5-T1-f2`, the two round-2 plants back on the index.** `main`'s `tools/plants.py` (M6-G3's UD1 plant) held them in their form
  before the index (`World.jdkClass`, `World.index`); they are the `PathIndex.inspect` plants of `ed9f429fe` again, on the anchor
  `boolean magic = magic(bytes);` (unique after the merge), beside `ud1-off`; the README's row and the M6-T2g paragraph return with a
  sentence on this step. `run.sh --deep .` alone: 63 ok, the deep summary equal to `expected/summary-deep.txt` line for line (`main`'s
  line 22 under UD1 and this branch's three `names` stops, as the merge wrote them), all thirteen plants seen (`cf3-jdk-by-whole-image`
  1 and `cf3-skip-jdk-prefix` 2 FAIL lines on section 5b's `jdk.incubator.vector.IntVector`; `ud1-off` by the summary's line 22), the CLI
  part ok; 234 s wall, 269 CPU s. The gate part alone: exit 0.
- **`review/M6-T2a`, brought to the branch.** `tools/Rows2a.java` prints a stopped `extract` with the scratch and the root as `<out>`
  and `<root>`; `tools/P2k2a.java`'s `index` catches the index's checked stop (`World.IndexStop` from `ClassPath.of` or `classes()`; an
  internal failure is not caught) and pins it, and normalizes its `achates mr` line likewise. `run.sh --update .`, the diff read against
  2.6: `expected/probes.txt`'s ten `achates shadow` lines are one `P2k` stop (`<out>/shadow!/kotlin/jvm/internal/Intrinsics.class`);
  `expected/p2k.txt`: `shadow:kt:jar` and `jar:shadow:kt` (P2k "at any position"), `knpe` and `companion` stop under P2k, `unit-mr.jar` under
  CP1 (before P2k, the same file), `kt:rezip:jar` under P2k at `kotlin/ArrayIntrinsicsKt.class`, its first class in UTF-8 order, `refl` and
  `kt:copy:jar` as before (a byte-identical copy passes), the three `achates mr` lines one CP1 stop; `expected/forms.txt`: the `index` field
  of 27 forms moved to the text's stops (CP1 for every versioned class file, `mr-module-info-class` included, a class without `ACC_MODULE`
  that the file name alone never makes a descriptor, while `mr-module-descriptor` still passes; CP2 for `cp` and the five manifest forms, the
  two-names entry written `META-INF/MANIFEST.MF, meta-inf/manifest.mf`; CP3 for `dup`; CP4 for `wrong-name`, `wrong-name2`, `ext-case`,
  `backslash`, `leading-slash` and `dot-segment`; P2k for `after`, `md-under-name`, `md-dir` and `acc-module-52`; the cut class file as the
  reader's own `LiftFailure`, "a structure is cut short or its lengths are inconsistent"; `junk.jar` as "the class path element cannot be
  read"). `expected/text.txt` and `expected/meta.txt` did not move: both versioned module descriptors of `vmd` pass (note N1; P2k by the
  path's package). The metadata facts are skipped as in the gate (no `kotlin-metadata-jvm` jar in the install). The README has a section
  for this step. Alone: exit 0.

The runs alone on the merged branch after the edits, `bash run.sh .` from the checkout root (`build/rv2g/sweep.sh`; wall s, the set's
own CPU s, the 1-minute load at its start; the other lanes' work held the load at 5 to 10):

| set | rc | wall | CPU | load |
|---|---|---|---|---|
| `M6-T2a` | 0 | 32.577 | 47.0 | 10.30 |
| `M5-T1-f2` | 0 | 11.316 | 15.2 | 6.72 |
| `M5-F3b` | 0 | 31.005 | 40.6 | 6.07 |
| `M3-T18` | 0 | 0.293 | 0.3 | 5.23 |
| `M5-F3b-f3` | 0 | 34.063 | 44.9 | 5.23 |
| `M4-T2a` | 0 | 18.015 | 17.7 | 8.49 |

All six ok; no red to name. Nothing new for round 1 from this step: F1 is closed by the port, and every line that moved in the three
sets is a stop the text names, in the text's order. Committed as `5b2ca76b2` (the hook's `make t0` total ok, W12.3/180 s, C14.7/f1.00).
The branch's first gate is the builder's, on lane T.

## Builder handoff, ordered step (1)

2026-10-20, lane S1. Confirmed the reviewer handoff `ed9f429fe` is
committed before this step. F1's mutation patch is rebased onto
`PathIndex.inspect`, retaining the `World.index`/`classFile` changes that
defer shared-reader checks until a class is used. The catalog entry's
meaning is unchanged; no trusted source or fixture was edited.

All 103 patches pass `git apply --check`. The selected
`mutate --check-planting --tier quick` exits 0: applies, compiles,
changed 0 (21.4 s; the catalog says no active fixture covers this case).
A separate Java probe confirms the intended defect on directory and
in-memory class paths: an unused duplicate-field class escapes only in
the mutant; entry and callee uses still stop with CF2 in both builds.
Commands, outputs and the remaining steps are recorded in
`docs/notes/m6-t2g-cf3-mutation.md`.

Required foreground root Gradle command on the final patch bytes: PASS,
274.671 s wall, CLI 525/525 tests, native-trace 60/60; no new flake.
Explicit T0 retry: PASS, W14.2 s, C/f 17.4/240 CPU s. The first T0
reached its limit while progressing after the hunk-location refresh
changed a declared CLI-test input; the full root command was completed
again before that retry. Its table and load are retained in the note.

The request remains `status: requested`, diff range `main...M6-T2g`,
implementing the PLAN and document sections named above. This builder
step does not approve the change or re-pin reviewer files. The reviewer
step (2), trusted merge step (3), reviewer step (4) and lane-T gate are
still required before the task can move to Done.

## Reviewer, ordered step (2)

2026-10-20, lane S1 (cores 12–15). Confirmed the builder's step (1),
`bf70b0816` (`Role: builder`, F1's patch re-based onto
`PathIndex.inspect`), is committed at HEAD before this step.

`main` is at `da7f45ae4` (Merge M6-T1d), holding M6-T2a, M6-T1e, M6-G3
and M6-T1d. `git merge-tree --write-tree --name-only bf70b0816 main`
exited 1 and named exactly two files, both the reviewer's:
`tests/fixtures/review/M5-T1-f2/README.md` and
`tests/fixtures/review/M5-T1-f2/tools/plants.py`. `main`'s side is
M6-G3's `e2d4fa62d` (the thirteenth plant, the reader without UD1, and
the run-length note on line 22 of the pins); this branch's side is
`ed9f429fe` (the "M6-T2g's reviewer step before round 1" paragraph and
`plants.py`'s two round-2 plants in their `PathIndex.inspect` form).

Required foreground root Gradle command before the first commit:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, exit 0,
4 s wall (everything up to date after step (1)'s run in this worktree;
the two review files are no declared input of the CLI tests; load 1.66).

`git checkout main -- tests/fixtures/review/M5-T1-f2/README.md
tests/fixtures/review/M5-T1-f2/tools/plants.py`, committed alone as
`68a914c07` through the hook (`make t0` total ok: W12.8/180 s,
C15.4/f1.71 = 9.0/240 CPU s; no MutationNativeTraceTest stop). The
step-before-round-1 versions stay in history at `ed9f429fe` for step
(4). Then:

```
$ git merge-tree --write-tree --name-only 68a914c07 main
4561d8f5ef2828f53250753eaca7435f8183f7b1
$ echo $?
0
```

No file named. `expected/summary.txt` and `expected/summary-deep.txt`
auto-merge (main's line 22 under UD1; this branch's three `names`
lines). No set and no gate were run in this step.

For step (4), after builder-trusted's merge of `main` (step (3)):
main's `plants.py` holds the two round-2 plants in `World.jdkClass` and
`World.index`, the form before the index, and main's README lacks the
M6-T2g paragraph; step (4) re-plants both on `PathIndex.inspect` from
`ed9f429fe` beside M6-G3's UD1 plant, restores the paragraph, and brings
review/M5-F3b (F1's re-based patch, `lift-cf3-checks-used-classes-only`
on `PathIndex.inspect`, with M3-T18's deep line if it moves) and main's
review/M6-T2a set to the merged branch. The gate part of review/M5-T1-f2
(no plants) is not changed by this step.

## Builder-trusted, ordered step (3)

2026-10-20, lane S1. Confirmed reviewer step (2), `68a914c07` and
`a84e6e509`, committed before work; its two files equaled main.
Merged main `da7f45ae4` in `af773d2d5`, no conflicts or hand edits.
The commit tree exactly equals Git's automatic merge (`c1a9c1ae`).
Rule 5's STATUS reading is recorded alone in `c7001a57c`: no removed
main line was restored. Both ordinary commit hooks passed T0.

Foreground checks pass: the required root Gradle command before each
commit that follows a STATUS edit; lift 673 + 27 gate-tagged tests;
CLI 535 + 43 gate-tagged; 2,043 fixture builds; golden equality for
1,956 IR documents, 1,956 manifests and 10,108 Lean modules; all 103
mutation patches apply. All 15,976 fixture golden files equal main.
The seven existing reviewer-pin differences and the catch-census
module snapshot are each named with their text basis in
`docs/notes/m6-t2g-class-path.md`, "Ordered merge step (3)". No new
native-trace flake occurred; both deliberate guard tests passed.

The requested range stays `main...M6-T2g`. It implements PLAN sections
3 and 6 and `docs/ir-spec.md` 2.6: CP1-CP4, P2k, One reading, CF3's
failure form and Stops and their order. No new rule or comparison is
introduced by this merge. No gate, affected deep or reviewer set ran
in step (3), as instructed. The task remains in progress, ready for
reviewer step (4), whose three sets and exact repairs are listed in
the preceding step-(2) record. The lane-T gate and Done transition
follow that handoff.
