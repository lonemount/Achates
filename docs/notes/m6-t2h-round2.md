# M6-T2h: round-1 repair investigation

2026-10-20, initially builder-trusted on `1c31ef8b8`. The review rejected
round 1 with F1 (nested module descriptors change unit boundaries) and F2
(discovery follows a symlink loop and crashes before indexing units).
The planned task belongs to builder; authorization to use that role was
requested before editing its CLI or documentation paths.

## Specification and API reading

[JVMS 21 section 4.1](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.1)
defines `ACC_MODULE` as a module descriptor flag from class-file version
53.0, with `this_class` equal to `module-info`. A descriptor defines no
class, so its location supplies no class root. Before version 53 the same
bit does not identify a descriptor. Discovery must preserve ordinary
classes with names ending in `module-info`, including the review's
JVM-loadable version-52 plant.

The current `ClassPath.classes()` tests candidate names ending in
`module-info` using their header's major version and `ACC_MODULE` bit.
Root discovery must inspect those bytes before inferring a root, with no
filename-only exclusion. The shared index still chooses the unit's classes.

[Java 21 `Files.walkFileTree`](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/nio/file/Files.html#walkFileTree(java.nio.file.Path,java.util.Set,int,java.nio.file.FileVisitor))
with `FOLLOW_LINKS` reports a detected ancestor cycle to `visitFileFailed`
as `FileSystemLoopException`. Returning `CONTINUE` from that callback lets
discovery find the other roots. The unit's unchanged index subsequently
encounters the loop and records a stopped unit; discovery must neither
produce a smaller class inventory nor abort the whole scan for this case.
Other traversal errors keep their existing propagation. Class-file paths
remain sorted before reading, preserving deterministic discovery output.

O1 of the review suggests stating that jar entries beneath `META-INF/`
are read as the index reads them, without pinning the scan documentation
to the current index's multi-release implementation.

## Validation

The root command `./gradlew -q -Pachates.t0=true test
:frontend:cli:installDist` passed before editing source (wall 2.396 s).
Logs are in `docs/notes/m6-t2h-round2/`.

The unchanged review set against the installed scanner reproduces all ten
reported failures: D1, D2, D3, L2 and L3 in both modes. Its other thirty
checks pass (`review-before.log`, exit 1).

`docs/notes/m6-t2h-round2.patch` contains a concrete Scanner repair. Tested
through the set's existing `--against <Scanner.java>` option, all forty
checks pass (`review-candidate.log`, exit 0; wall 1.799 s, user 2.822 s,
system 0.183 s). `git apply --check` passes. The temporary candidate source
was removed after testing; only the patch and its validation record remain.
No source file or fixture has been edited.

The patch retains links to normal package directories, sorts discovered
files, skips only the loop callback, and delegates the affected unit's
failure to its unchanged index. Its descriptor test retains version-52
ordinary classes and excludes version-53 descriptor candidates as the
index does. The review's P1 through P8, L1 and other controls all pass.

Applying the patch, O1's scan-doc wording, module acceptance and the one
gate remain pending authorization to use builder. The review's first line
remains `status: rejected (round 1)` until that work passes. The task has
not been marked done or resubmitted.

The final root Gradle command passed (wall 0.484 s). `make t0` passed,
all rows ok, wall 6.1/180 s, C/f 7.4/240 CPU s, factor 1.00, Q4/1
(`t0.log`). No gate was started with the installed scanner still known
to fail the review set. This is a role blocker, not a budget failure.

## Applied repair (builder, lane S1, 2026-10-20)

The person resumed this task as builder, resolving the role blocker above.
I read the prepared patch against round 1 and applied it unchanged: both
hunks implement precisely F1 and F2. Descriptor discovery matches the
index's name/version/flag test before root inference. The visitor continues
only after `FileSystemLoopException`; other traversal errors still propagate.
The index remains responsible for stopping the affected unit, with no
partial inventory or verdict. `docs/scan.md` now says entries beneath
`META-INF/` are read as the index reads them (O1). N1 and O2 stay notes.

Four new module cases reproduce the two failures in entry and all-method
modes: a descriptor under `META-INF/versions/9` or `m` must not split a plain
classpath whose other element contains the subclass; a link loop in either
a build root or a plain element must write an exit-2 report. A healthy build
root must retain exactly its rows and outside constraints; a stopped plain
unit must have neither. Existing version-52 descriptor-bit and unusual-name
controls remain in the unchanged review set.

Module acceptance, in the foreground, exit 0:

```
./gradlew -q -Pachates.t0=true :frontend:cli:test \
  --tests achates.cli.ScanIndexTest --tests achates.cli.ScanCommandTest \
  :frontend:scan:test :frontend:cli:installDist
```

27 CLI cases (11 index, 16 command), zero failures/errors/skips; scan-report
module up to date (14 cases). JUnit case time: 0.772 s and 5.300 s.
Then `tests/fixtures/review/M6-T2h/run.sh` alone against the installed repair:
all forty unchanged checks pass, exit 0 (W4.186 s, user5.397 s, sys0.432 s).
Transcript: `m6-t2h-round2/review-applied.log`. No fixture or review set edited.
No gate on S1; the required state is ready for the gate on lane T, with
round 2 next. The earlier gate remains historical and predates the repair.

Before the repair commit, the root Gradle command runs once in the
foreground; `m6-t2h-round2/root-repair.log` records it. The normal pre-commit
hook decides the commit through `make t0`.

The root command passed, exit 0, W280.932 s, with no mutation-trace stop.

Repair committed as `629ef0743`; its hook's `make t0` passed all rows,
W15.0/180 s, C17.6/f1.68 = judged10.4/240 CPU s, Q4/1. Transcript:
`m6-t2h-round2/t0-repair.log`. No mutation-trace stop. Round 2 is now
requested with that repair commit for each finding, preserving round 1.
After the final STATUS edit, the required root Gradle command runs again
in the foreground (`m6-t2h-round2/root-request.log`); the request commit
then goes through the normal hook's t0. No gate on this lane.

The request's root command passed, exit 0, W0.750 s, no mutation-trace stop.
