# M6-T2g: round 2 F4 repair, lane S1

2026-10-21, builder-trusted, nproc 4, cpuset `12-15`, CPU quota
`400000 100000`. Starting HEAD `4e3b14550`, main `56ca80397`.
The round-2 rejection is `30f7c6d61`; F1 to F3 remain closed.
Round 3 is the last under PLAN 11.8. No gate or affected deep runs
on this lane; the gate on lane T must precede round 3.

## Rule and API reading

The authority is main's `docs/ir-spec.md` 2.6: CP1 to CP4,
"One reading", "Held and not claimed", P2k, CF3 and "Stops and their
order"; PLAN sections 3 and 6; `plan/M6-tasks.md`, M6-T2g.
This implements F4's stated repair without changing those rules.

[Java 21 Files.walkFileTree](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/nio/file/Files.html#walkFileTree(java.nio.file.Path,java.util.Set,int,java.nio.file.FileVisitor))
documents a depth-first traversal with unspecified sibling order.
`FOLLOW_LINKS` retains directory-cycle detection, reporting
`FileSystemLoopException` through `visitFileFailed`. If following a link
cannot read the target's attributes, traversal tries the link's own
attributes. Thus a dangling link reaches `visitFile` as a link rather
than a regular file and remains no class candidate. The maximum integer
depth visits every level, without adding a depth cap.

[Java 21 FileVisitor](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/nio/file/FileVisitor.html)
documents `visitFileFailed` for attribute-read and directory-open
failures, and `postVisitDirectory` for iteration failure. Returning
`CONTINUE` permits collecting sibling paths after either callback.
`visitFile` supplies the attributes already read by the traversal;
`isRegularFile` on them does not make a second attribute read that could
silently lose a candidate.

[OpenJDK 21 UnixPath](https://github.com/openjdk/jdk21u/blob/master/src/java.base/unix/classes/sun/nio/fs/UnixPath.java)
stores path bytes separately from the platform-decoded string returned
by `toString`. A string key is therefore not a path identity. The final
collection is a list, as the original candidate collection was, so
comparison-equivalent decoded paths cannot overwrite a visit.

## Repair

`PathIndex.directory` collects regular class candidates and every walk
failure in one list, sorted with `MethodIds.compareUtf8`. A candidate's
key is its relative path. A failure's key is its relative path followed
by `/`, so it precedes descendants even when reported after visiting
some of them. For the element itself, the empty relative path is kept
empty: it precedes every descendant, including names starting with `.`
or `$`. Both failure callbacks retain the original checked
exception. The sorted pass either throws that exception or reads the
candidate through the unchanged `inspect`. An earlier shared-reader,
CP or P2k stop returns before a later walk failure; a walk failure that
sorts first remains the original I/O failure. Every visit remains in
the list, including distinct paths whose decoded spellings compare
equal; the collection does not merge their entries.

`ClassPathRulesTest.directoryWalkFailuresStopInClassPathOrder` has nine
module cases: a loop, an unlistable directory and inaccessible child
attributes, each before and after a CP4 failure and at the `a/` prefix
beside `a.Wrong.class`. The before controls assert the exception type
and exact failing path. The other cases assert CP4's element and entry.
Permissions are restored in `finally`. The existing dangling-link and
followed-link cases remain unchanged. A further module case writes two
distinct raw filenames (`%80.class` and `%81.class` through file URIs)
that decode to the same spelling on the pinned filesystem. A module
descriptor alternates with a wrong-named class at those paths: both
assignments must report CP4, so neither file may disappear from the
collection. The scratch API probe `Names.java` confirms distinct paths
and equal decoded strings. The reviewer's F4 fixtures are already
filed. Attribute-read ordering and the decoded-filename pair are
module-only coverage; their missing standalone stop fixtures are
listed in STATUS, without changing a set.

The only snapshot edit is
`frontend/lift/src/test/resources/catch-census.txt`: remove
`PathIndex.java directory UncheckedIOException`, because the stream
walk and its catch no longer exist. No catch is added, and the census
still compares the complete ordered list with the same comparison.
No review set, fixture, mutation patch, build file or comparison is
edited in this continuation.

## Validation

The initial targeted `ClassPathRulesTest` and `CatchCensusTest` passed
(71 + 2 tests), as did the preliminary full module run (W585.671 s),
the intermediate exact lift run (W80.237 s) and CLI run (W585.454 s).
Self-review refined the element-root failure's key to the empty path
and changed the collection to a list that cannot collapse visits.
The final checks below cover that source, and the final exact lift
run additionally covers the decoded-filename regression added during
the final combined run. All commands ran in the foreground, in order;
no failure or native-trace stop occurred.

| Command | Result | Wall seconds |
|---|---|---:|
| `./gradlew -q :frontend:lift:test :frontend:cli:test :frontend:cli:installDist` | PASS on the final implementation; CLI 553 ordinary + 43 gate-tagged | 587.809 |
| `./gradlew -q :frontend:lift:test` | PASS including the added filename regression; 781 ordinary + 27 gate-tagged | 82.571 |
| `bin/achates fixtures build --out build/fixtures` | PASS; 2,043 built, 89 waiting parts, 0 errors; 1,863 compile results from store | 2.943 |
| `bin/achates fixtures golden` | PASS; 1,956 IR, 1,956 manifests and 10,108 Lean modules all equal, none missing | 13.680 |
| `git apply --check` for each mutation patch | PASS, all 103; every patch named in the log | 0.156 |
| `bash tests/fixtures/review/M6-T2g/run.sh .` alone | PASS; 20 ok lines, 0 failures, no skipped form | 11.392 |

Both modules have zero failures, errors or skips. Native-trace passes
60/60 (W75.053 s), and its two deliberate gate tests pass (W120.835 s).
No new M6-flake3 occurrence. The review set uses C27.700 s and its
start/end one-minute loads are 2.04/2.12: both F4 after forms give CP4;
both before controls retain `FileSystemLoopException` or
`AccessDeniedException`. All F2 forms and both F3 sizes still pass.

Scratch full logs and command/load/timing records are in
`build/m6-t2g-round3/`; the durable summaries, patch log and compressed
review output accompany this note in `m6-t2g-round3/`. Gradle uses a
daemon, so the recorder's child-process CPU field is not the module
tasks' full CPU. Root warm-up and T0 checks follow below.

After the final STATUS edit, the required foreground command
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` passed,
exit 0, W293.544 s, start/end one-minute load 1.08/4.12. The root
native-trace run also passes 60/60; no additional M6-flake3 occurrence.
Every installed `PathIndex*.class` equals the final compiled class
byte for byte (`installed-index.json`). No build file changed.

Explicit foreground `make t0` before the repair commit passes:
exit 0, `total ok`, W35.2/180 s, C63.2/f1.79 = 35.2/240 CPU s,
Q4/1. Every row is ok; the affected smoke differential passes
4,221/4,221 methods and 190,569 rows, with zero mismatches, timeouts
or crashes. No limit end or retry. The ordinary commit hook still
decides the commit; its result is recorded with the repair hash in
the round-3 request.

## Committed repair and round-3 handoff

Repair committed as `9b9b99ab1`, `Role: builder-trusted`, through the
ordinary hook: `make t0` PASS, `total ok`, W24.3/180 s,
C43.4/f2.12 = 20.4/240 CPU s, Q4/1. No failed row, limit end, retry,
hook bypass or new native-trace occurrence. The hook's smoke
differential passes 4,221/4,221 methods, 190,569 rows, zero mismatches,
timeouts or crashes. Its complete output and command record are
`commit-repair.log.gz` and `commands.json` in this note's data directory.

The follow-up edits records only: `docs/reviews/M6-T2g.md` starts
`status: requested`, range `main...M6-T2g`, and names F4's repair
commit for round 3, the last. All earlier rounds remain. STATUS's
exact active line is `M6-T2g · round 2's F4 repaired; the gate on lane T,
then round 3`. The prior Done gate is marked historical; it predates
the repair. The lane-T gate, then round 3, then the planned affected
deep/merge handoff remain. No tier gate or affected deep ran on S1.

## Golden inventory against main

All 15,976 tracked files under `tests/fixtures/expected/` equal main
`56ca80397`, with no added or removed path. `lean/ProofRegression/`
has no difference. No fixture golden changes in this repair.

For completeness, these are every earlier reviewer pin that differs
from main. They remain exactly the starting HEAD's bytes; the prior
rounds in `docs/reviews/M6-T2g.md` retain the original readings and
reviewer commits. Each path below is under `tests/fixtures/review/`.

| Path | Text basis for the earlier change |
|---|---|
| `M4-T2a/expected/S22-multi-release.ir.json` | Removed: 2.6 CP1 stops the versioned subclass; no document exists. |
| `M4-T2a/expected/S27-versioned-path-plain-jar.ir.json` | Removed: CP1 stops the versioned path regardless of manifest. |
| `M4-T2a/expected/S28-versioned-path-multi-release.ir.json` | Removed: CP1 also stops it with a multi-release manifest. |
| `M5-F3b-f3/expected/checks.txt` | CF3/L18 retains the reader's decided/internal failure at the index; CP4 and P2k name their run-level stops. |
| `M5-F3b-f3/expected/caught.txt` | The L18 plants follow the shared reader at PathIndex; L18d catches its former class-path wrapper, which loses CF3's form. |
| `M5-F3b/expected/changed-lines.sha256` | F1's same CF3 scope defect is planted at PathIndex; the reviewer retains the same sixteen moves and pins the rebased patch's hash. |
| `M5-F3b/expected/patches.tsv` | The same F1 rebase names PathIndex and World, without changing the catalog's defect or fixture moves. |
| `M5-T1-f2/expected/summary.txt` | 2.6 parses every class, including losing/module-package names; the three `names` cases stop on CF2 duplicate fields. Main's UD1 line stays. |
| `M5-T1-f2/expected/summary-deep.txt` | The same three CF2 stops and retained UD1 line in the deep inventory. |
| `M6-T2a/expected/forms.txt` | The 27 index forms take 2.6's CP1/CP2/CP3/CP4/P2k or shared-reader stops, in its order; each is listed in the ordered step-(4) review record. |
| `M6-T2a/expected/p2k.txt` | P2k stops the shadows at any position and the repacked jar; CP1 stops the versioned class and `achates mr`. Byte-identical copies still pass. |
| `M6-T2a/expected/probes.txt` | The shadow extraction stops under P2k, so its former ten method lines become the run's one diagnostic. |

The sole module snapshot differing from main is the catch census
described above and in the earlier class-path note. No comparison
changes. `build/m6-t2g-round3/golden-inventory.json` records the complete
path inventory and confirms no continuation diff under fixtures or
mutation.
