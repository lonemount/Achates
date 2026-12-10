# M6-T2g: class-path checks

## Source and scope

The rule text is `git show 18629b0a:docs/ir-spec.md`, section 2.6
(the final text, limited merge round approved at `18629b0a`). The design
and test census are `plan/M6-tasks.md`, M6-T2g, and the r2 note's
section 1 and round 3's `expected/forms.txt` on that branch. This task
implements the index; the scan's independent unit-class list is the
separate untrusted task T2h.

## APIs inspected

- [JVMS 21, 4.1](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.1):
  `ACC_MODULE` denotes a module descriptor from major version 53;
  in an older class file that bit is reserved. Classification must read
  the version and flag, not a filename. A descriptor declares no class.
- [JVMS 21, 4.2.1 and 4.2.2](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.2.1):
  internal names use `/` between nonempty components. A component
  cannot contain `.`, `;`, `[` or `/`; a backslash is a literal name
  character. Do not replace backslashes in zip entry names.
- [JarFile, Java 21](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/util/jar/JarFile.html):
  the ordinary constructor uses the base view of a multi-release jar;
  class loaders may use a version-aware view. Enumerate the central
  directory and reject versioned classes rather than relying on the
  ordinary constructor's lookup. Use `getManifest()` and main
  `Attributes.Name.CLASS_PATH`, including empty values; do not implement
  another manifest parser. Disable signature verification when indexing:
  the approved text expressly leaves signed-entry verification and
  package sealing to standing condition 1. `entries()` lists a duplicate
  central-directory name twice (the CP3 plants rely on it and pass).
- [Files.walk, Java 21](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/nio/file/Files.html#walk(java.nio.file.Path,java.nio.file.FileVisitOption...)):
  `FOLLOW_LINKS` detects directory cycles and reports
  `FileSystemLoopException` through `UncheckedIOException` while walking.
  Unwrap that I/O failure without turning it into a method refusal.
  A dangling symlink is not a regular class file.
- ASM's `ClassReader.getClassName()` returns `null` when `this_class` is
  zero (probe `build/m6-t2g-null-header/Probe.java` on the installed ASM).
  JVMS 4.1 requires a valid constant-pool class index there; the index
  stops on it as a read failure rather than let a null name escape.
- `achates.cli` (read, not changed): `PipelineFailures.root` treats any
  `IOException` in a failure's cause chain as a machine failure (the
  command ends, `pipeline aborted`); `ExtractCommand` exits 2 on a decided
  `LiftFailure`; `GoldenIr`'s stop judgment (main, M6-G3,
  `docs/fixture-format.md` 14) wants a decided `LiftFailure` of the
  extraction whose `methodId` is the stop class or an entry of it. This is
  why a stop of the index must reach every reader as a `LiftFailure` and
  never as class-path I/O (below).

## The form of a stop (the rule reading)

2.6, "Stops and their order": "A read failure stops there as CF3 does";
CP/P2k stops are "tool failures of the whole run"; the task's words are
"CF3's form". A tool failure in this code is a `LiftFailure` (L12); CF3's
own form is the decided `LiftFailure` of the class, thrown by the lift
(`World.index`), never an I/O failure. So:

- `PathIndex` inspects at construction, in 2.6's order, and the first
  stop ends the inspection ("the first failure under that order is the
  diagnostic"). It is recorded, not thrown: a shared-reader refusal is the
  reader's own `LiftFailure` of the class (decided or internal, as
  `ClassFiles.reader` made it); a CP1-CP4/P2k stop is the decided
  `LiftFailure("class path", "<rule>: <element>!/<entry>: <detail>")`;
  `this_class` zero is the class's decided failure; a `RuntimeException`
  of the header read is internal; a `VirtualMachineError` is internal with
  the error as its cause (J4's form on the analysis thread).
- Every lookup of a stopped index raises it in L18's carriers
  (`World.carry`): decided as `World.IndexStop` (an `IOException`, as
  main's L18 turned a decided descriptor failure into the class path's
  checked I/O), internal as `World.IndexFailure`. The lifter's readers
  (`World.index`, `classFile`, `platformElement`, `Lifter.methods`,
  `Lifter.prepare`) unwrap both to the `LiftFailure`, so no document is
  made and the failure has CF3's form.
- A stopped index answers `find` for one name: the class file that the
  shared reader refused, when it is the first of its name. The reader's
  own read refuses the same bytes the same way (the reader is
  deterministic) under the reader's name for it: an entry's class is
  named by the entry's id, as main's `Lifter.prepare` names it. Every
  other lookup raises; `platform` answers false (no class is returned).
  No reader can make a document without `World.index`, which raises.
- I/O that fails (a missing element, a file that is no zip, a link loop,
  an unreadable file) stays an `IOException` of `ClassPath.of`, as on
  main ("Held: ... stops, where the JVM skips it").
- A chain checks P2k when made; a stop or a read failure of a class in
  memory makes the chain stopped in the same way (without the served
  file). A chain without the pinned jar asks nothing of P2k, and an
  in-memory class keeps CF3 at `World.index`, as before.

The previous session (2026-10-20, 11:31 to 11:58) threw the CP stops and
the decided read failures as `IOException`s of `ClassPath.of`. Against
`main` (M6-G3 merged) that design turns each of the 87 stop fixtures into
a machine failure of the fixtures command (`PipelineFailures.root`), makes
`achates extract` end with `pipeline aborted` on a CP stop, and breaks
`review/M5-T1-f2`'s CF3 lines and `review/M6-G3`'s plants. It is
replaced; its CP checks, order, tests and pin reading are kept.

## The pinned jar, read once

The pin is the element whose bytes are the install's jar. Its check and
its 47 packages are a function of its bytes, so `PathIndex` checks the
install's jar once per JVM (`pin(...)`: the full inspection, platform, no
P2k) and gives an element with the same bytes the same entries. Measured
(`build/m6-t2g-s2/probe/Probe.java`, C1 only): 140.8 ms for the first
`ClassPath.of([dir, pin])` of a JVM, 1.2 to 2.2 ms after; without the
cache each such call re-read 994 classes twice (93 to 175 ms). 480 Kotlin
fixtures and the generated programs each make one.

## Implementation and validation

`ClassPath.of` makes a `PathIndex`; lookup, origin and the list of
analysed classes come from its one inventory. CP3 is checked over all
zip names before `JarFile.getManifest` (CP2); class files are read in
unsigned UTF-8 order of their paths through `ClassFiles.reader`, then
CP1, CP4 and P2k, losing hits and the pinned jar included. Non-magic
`.class` files keep main's CF3 failure when read as analysed names.

Module tests (`ClassPathRulesTest`): `measuredForms` names every r2
section-1 form and the 21 round-3 forms, each judged by the text (held:
read as today and as an isolated `URLClassLoader` reads it; refused: the
stop names the element and the entry). Plus: every package read from the
pin; before/after shadows of the three r1 names; losing hits, case-only
mismatches and literal backslashes; identical, repacked, re-signed and
one-byte-longer copies of the pin; chains; empty `Class-Path`; duplicate
resources/manifests; the order of stops (read failure before a CP stop
and the reverse, a missing element after a stop); CF3's form through
every lifter entrance and the entry-id naming; signed/sealed,
`Lookup.defineClass` and `-Xbootclasspath/a` witnesses. `ClassIndexTest`'s
multi-release test is brought to CP1; main's `ClassFilesTest` holds
unchanged (the previous session's edit of it is reverted);
`InternalFailuresTest`'s L18 test reads the new carriers.

Lane S1 (cores 12-15), 2026-10-20 session 2:
- `./gradlew :frontend:lift:test`: 670 tests and 27 gate-tagged, 0 failed.
- Every other module's `test` and `gateTest` (`test -x :frontend:cli:test
  -x :frontend:cli:gateTest`): pass. `:frontend:cli:gateTest`: 43, pass.
- The required root command
  `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`
  (5 min 2 s): 525 CLI tests, 2 failed, both `ScanCommandTest`
  (`docs/notes/m6-t2g-cli-handoff.md`). No native-trace flake.
- Scratch copy of `main` (`git archive main` + this lift diff,
  `build/m6-t2g-s2/main-check`): lift 673 + 27 pass (main's new
  `ClassFilesTest` cases included); `StopFixtureTest` and
  `FixturesCommandTest` pass; all 87 stop fixtures built and judged
  (`fixtures golden`: 0 failures; `evidence`: "87 stop(s)", 0 fail);
  four of `review/M6-G3`'s planted readers (`cf1-internal`, `cf1-oom`,
  `cf2-as-cf1`, `wrong-class`) emulated by hand on its nine fixtures give
  exactly the lines of its `expected/plants.txt`. `MutationHitsTest`'s
  conformance case fails in that cold copy only (it passes in this
  worktree's `gateTest`).
- Scratch copy of `M6-T2h` + this lift diff: T2h's `ScanCommandTest`
  passes (16); its `ScanIndexTest.versionedJarEntriesFollowTheIndexManifestRule`
  fails both cases: it pins today's multi-release reading, which CP1
  refuses (`achates extract` exits 2: `class path: CP1: ...`).

At the end of session 2 this work was uncommitted: the hook's t0 runs
the same root command (handoff note). No gate, deep, review set, fixture,
golden or promise change in that session.

## Continuation after the builder's CLI commit

2026-10-20, lane S1: nproc 4, cpuset `12-15`, CPU quota 4 cores.
Before proceeding, confirmed prerequisite builder commit `420a7d264`
on `M6-T2g` (`Role: builder`, the two CP4 ScanCommandTest repairs).
The operator chose the recommended builder-first route; its human
entry is closed by that commit and this trusted lift commit.

Foreground checks, re-run with both changes present:

- `./gradlew -q :frontend:lift:test`: PASS, exit 0; report totals
  670 tests and 27 gate-tagged, 0 failures/errors/skips.
- `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`:
  PASS, exit 0, about 4 min 54 s observed wall (20:47:13 UTC start);
  525 CLI tests, 0 failures/errors/skips. ScanCommandTest 16/16;
  MutationNativeTraceTest 60/60 (79.791 s), no M6-flake3 occurrence.
- `git diff --check`: clean.
- Explicit foreground `make t0`: PASS, exit 0, total ok. Wall 30.5 s,
  budget 60 s, limit 180 s; CPU 44.8 s, factor 1.82, judged 24.6 s
  against share 240 CPU s, Q4/1. All 1,932 IR documents/manifests
  and 9,988 Lean modules equal their goldens; smoke differential
  4,221/4,221 methods, 190,569 rows, 0 mismatches/timeouts/crashes.
  The unmodified commit hook also enforces `make t0`.

No product or test code was changed in this continuation: it commits
the implementation and tests left by session 2, with updated records.
No gate, affected deep or reviewer set was run, per the operator's
instruction. M6-T2g stays in progress, ready for its reviewer step
before round 1; the two named review sets are left to that step.

## For the reviewer step before round 1

The text's inventory (`docs/notes/kotlin-unsigned.md` 3 on M6-T2a) names
`review/M4-T2a` (S22/S27/S28 stop under CP1, I6's message, Index2a's
multi-release reading), `review/M6-T2a` (the index and `achates mr`
lines, after-pin shadows) and `review/M5-F3b-f3`'s L18 pins. Read by this
session, not run (lane S runs module tests only):

- `review/M5-F3b-f3`, L18.cf2/asm/crash: still `LiftFailure`, same
  `internal` flag; the message becomes the class's
  (`module-info: the class file cannot be read: ...`) and the cause the
  reader's, not `class path: the class path cannot be read: ...` with an
  `IOException` cause.
- `review/M5-T1-f2` (not in the text's inventory): its `names` lines for
  `java.lang.Math`, `java.sql.Date` and `javax.swing.JButton` (a class
  file of the class path named like a class of the image) go from "the
  lifter runs" to "stops: <name>: the class file cannot be read: CF2:
  duplicate field x:I", in `summary.txt` and `summary-deep.txt`. Main's
  `World.index` skipped such names; 2.6 reads every class file of every
  element ("Held: ... is read as any class file"), the set's own comment
  calls a stop there "the sound direction". Its CF3 counts and CLI lines
  should hold.
- `review/M6-G3` (merged after the text): its plants are expected to
  hold (four emulated, above); run it with the others.
- Any set that puts a broken class file at a losing position or under
  the pinned jar's packages now stops; the reviewer's full run decides.

## Ordered merge step (3), builder-trusted

2026-10-20, lane S1: nproc 4, cpuset `12-15`, CPU quota
`400000 100000`. The starting worktree was clean at `a84e6e509`;
main was `da7f45ae4` (Merge M6-T1d). Before any merge, confirmed that
reviewer step (2) was committed: `68a914c07` sets its two files to
main's bytes and `a84e6e509` records that handoff. Both files still
equaled main. Step (1)'s mutation repair `bf70b0816` was also present.

`git merge-tree --write-tree --name-only HEAD main` exited 0, printing
only tree `c1a9c1ae23bc0879be6b35d7d03cf4b94f1b25ea`; no conflict
file was named. `git merge --no-commit main` reproduced that clean
merge. The no-commit option permits the required foreground root
Gradle command before the first post-merge commit. No conflict or
resolution hunk occurred, and no source, fixture or golden was edited
by hand. The two M5-T1-f2 summary files auto-merged main's UD1 line 22
with this branch's three `names` stops. Their tools and README remain
main's step-(2) bytes for reviewer step (4).

The foreground root command passed before the merge commit:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`,
318.876 s wall, lift 673/673 and CLI 535/535 tests, all passing.
Native-trace 60/60 passed (74.769 s); no additional flake occurrence.
An initial attempt to use `/usr/bin/time` failed before launching
Gradle because that utility is absent; actual commands use the
Python subprocess recorder under `build/m6-t2g-step3/`.

Merge commit `af773d2d5` has exactly the automatic tree above. Its
ordinary T0 hook passed: W63.1/180 s, C/f165.7/240 CPU s, f1.00;
wall over 60 s, CPU within its share. All 14,340 smoke methods passed,
686,033 rows, zero mismatches/timeouts/crashes, all memoized.

Rule 5's complete `git diff main -- STATUS.md` adds only this task's
own history and its closed CLI handoff entry. No main-deleted line
was restored, so none needed removal. That reading and the step-(3)
claim are committed alone in `c7001a57c`; no other file changed in
that commit. Before it, the mandated foreground root command passed
again (275.128 s, no native-trace flake). Its ordinary T0 hook passed:
W11.1/180 s, C/f13.8/240 CPU s, f1.00.

### Goldens and existing reviewer pins

All 15,976 tracked files under `tests/fixtures/expected` equal main's
blobs, with no added or removed path. No file under
`lean/ProofRegression` differs from main. No fixture golden update is
needed or made. The seven reviewer pin paths that differ from main
were already changed in the committed reviewer step before round 1
(`ed9f429fe`); this merge makes no further pin change:

| Path under `tests/fixtures/review/` | Change already justified by the branch's text |
|---|---|
| `M4-T2a/expected/S22-multi-release.ir.json` | Removed: 2.6 CP1 stops its versioned subclass, so no document exists. |
| `M4-T2a/expected/S27-versioned-path-plain-jar.ir.json` | Removed: CP1 stops the versioned-path class independently of its manifest. |
| `M4-T2a/expected/S28-versioned-path-multi-release.ir.json` | Removed: the same CP1 stop applies to a multi-release manifest. |
| `M5-F3b-f3/expected/checks.txt` | L18's three shared-reader diagnostics retain CF3's decided/internal distinction at the index; CP4 and P2k add their run-level stops. |
| `M5-F3b-f3/expected/caught.txt` | L18a-c follow the same reader at PathIndex; L18d catches the former class-path wrapper, which loses CF3's form. |
| `M5-T1-f2/expected/summary.txt` | The three module-name classes stop on CF2 duplicate fields: 2.6 reads every class file, including a losing or module-package name. Main's UD1 line remains. |
| `M5-T1-f2/expected/summary-deep.txt` | The same three `names` stops and retained UD1 line, for the deep inventory. |

The diagnostic order and scope are `docs/ir-spec.md` 2.6, CP1-CP4,
P2k, "One reading" and "Stops and their order". The prior reviewer
record explains each moved pin in detail; this step neither repins a
set nor changes a comparison.

One module-test snapshot also differs from main:
`frontend/lift/src/test/resources/catch-census.txt`, already committed
with the index in `e3deb8831`. Its former ClassPath descriptor/walk
sites move to PathIndex; it adds the chain's decided/internal carriers
and the World sites that unwrap them. The recorded forms preserve
CF3/L18's decided-versus-crash distinction and J4's VM-error form,
as described above in "The form of a stop (the rule reading)". The CatchCensusTest
comparison is unchanged: it still compares the complete ordered catch
signature list. Every other module resource equals main. No snapshot
is regenerated in this merge step.

### Validation after the separate STATUS commit

All commands ran in the foreground, sequentially, with the fixed lane
resources and unchanged test counts/limits:

| Command | Result | Wall seconds |
|---|---|---:|
| `./gradlew -q :frontend:lift:test :frontend:cli:test` | PASS; lift 673 ordinary + 27 gate-tagged; CLI 535 ordinary + 43 gate-tagged; zero failures/errors/skips | 310.695 |
| `bin/achates fixtures build --out build/fixtures` | PASS; 2,043 built, 0 deferred, 89 waiting parts, 0 errors; 1,863 compile results from the store | 3.045 |
| `bin/achates fixtures golden` | PASS; 1,956 IR documents, 1,956 manifests and 10,108 Lean modules all equal, none missing | 3.132 |
| `git apply --check` for each `mutation/patches/*.patch` | PASS; all 103 patches, including the step-(1) CF3 patch | — |

The CLI gate-tagged suite includes two deliberate 60-second native
stall-guard tests. Both passed (120.929 s together); the ordinary
native-trace cases also passed, 60/60. These expected waits are not an
additional M6-flake3 occurrence. Thread snapshots captured during the
suite show its progress from the missing-ready guard to RunCommand's
per-call timeout test. There was no native-trace stop to waive or retry.

Logs, command wall/load records, patch results and XML count summaries
are under `build/m6-t2g-step3/`. `git diff --check` passes. The only
handwritten continuation changes after the automatic merge are STATUS,
this note and the existing review request; no source, module test,
fixture, snapshot, promise, plan, governance, budget or comparison is
edited in this step.

Step (3) is complete. Reviewer step (4) is next, as step (2) records:
restore M5-T1-f2's two PathIndex plants and its paragraph beside main's
UD1 plant, repin M5-F3b for the rebased CF3 patch (and M3-T18's deep
line if it moves), then bring main's M6-T2a set to the index's stops.
The existing request remains `status: requested`, `main...M6-T2g`,
implementing PLAN sections 3 and 6 and `docs/ir-spec.md` 2.6.
No review set, `make gate` or affected deep was run in this step.
M6-T2g stays in Tasks in progress; the lane-T gate and the later Done
transition remain after the ordered reviewer handoff.

After the final STATUS edit, the required foreground root Gradle
command passed again, 0.981 s wall (up to date). The final record
commit still uses the ordinary, unmodified T0 hook.
Explicit foreground `make t0` before it also passed: W11.3/180 s,
C13.9/f1.86 = 7.4/240 CPU s, total ok.
