# M6-T2d: F5/F6 repairs for round 3

Builder, 2026-10-20, lane S1: nproc 4, cpuset 12–15, quota four cores.
Starting head `bf48e0062`, round 2 rejected. Read the complete review,
its `fix-F5` and `fix-F6` source transformations in `tools/plants.py`
(invoked by the reviewer's `tools/plants.sh`), and the previous notes
`m6-unsigned-closure.md`, `m6-t2d-round2.md`, `m6-t2d-lane-t.md`.
This implementation is written independently from those candidate forms.

The controlling sections are `plan/M6-tasks.md`, KU3 and M6-T2d;
`M6-T2a:docs/ir-spec.md` 2.6 and 7.2; E3; and the review's reading of
JVMS 5.4.3.1, 5.3.5, 5.5 and 5.4.1. No trusted text, fixture,
comparison, review set or promise word is changed.

## Reader and linking

F5: `JdkImage.header` only falls back to a jar class when its name is
outside `java/` and no module of `ModuleLayer.boot()` owns its package.
A missing image class in such a package stops the render, even if the
jar has that name. An image module outside the boot layer does not
reserve its package. This uses the render JVM's actual boot layer;
the normal CLI invocation has the default module graph used in the
reviewer's application-loader witnesses.

F6: `KotlinJar` retains each root entry's original class bytes from the
same immutable snapshot it hashes and parses. `JarLinker` derives and
links those bytes in a separate unnamed module, with the platform
loader as parent. It cannot silently read the CLI's installed Kotlin
classes instead of the captured jar. Packages owned by boot-layer
modules delegate exclusively to that parent; other names try the
parent, then the captured root entry. `defineClass` also refuses
`java.*` names. The loader never consults versioned entries, manifests'
`Class-Path` or another application class path.

`ClosureListing` requests linking for every G method's owner before
using its scan (including cached scans), and for every static edge's
symbolic owner before resolution. The closure queue visits each target's
declaring owner as well. Successful checks are cached per jar loader.
Failure becomes an `IOException` and the CLI's existing
`JDK_CLOSURE_UNRESOLVED` reason, never an admitted row.

The JVM operation is `Class.forName(name, false, loader).getDeclaredMethods()`.
As in the reviewer's pinned-HotSpot witness, requesting declared methods
forces verification as well as derivation. It may load descriptor classes,
so failure there also stops conservatively. It executes no initializer,
method body or constant bootstrap. The module checks cover both the
captured bytes after the source jar is deleted and the absence of a
side effect in `<clinit>`, plus version, final-superclass and verification
errors, including a class whose name the CLI already loads from its jar.

## Lane checks

Before installing the repair, the unchanged standalone set reproduced
round 2 exactly: **185 ok, 27 FAIL**, exit 1, W21.146 s,
user25.167 + system3.923 s. Log: `build/m6-t2d-round3/baseline-review6.log`.
After the repair, in order, each command in the foreground:

1. `./gradlew -q :frontend:jdkclosure:test :frontend:cli:test --tests '*JdkClosure*' :frontend:cli:installDist`
   passed, exit 0, W196.691 s. The closure tests report 32 fast tests and
   two gate-tagged image tests; the CLI's three closure tests and the
   convention-selected gate tests pass. No known trace stop. The CLI
   gate tests spent time in their expected timeout checks
   (`MutationKeepOutcomesTest`, sampled thread dump); the command ended
   normally. Log: `build/m6-t2d-round3/modules.log`.
2. Two fresh `ACHATES_NO_REBUILD=1 bin/achates jdk-closure` renders equal
   each other and `docs/jdk-model-closure.txt`, byte for byte.
   `jdk-closure --check` passes: 49 roots (42 JDK, seven Kotlin). The
   listing has no edit. Outputs: `build/m6-t2d-round3/render{1,2}.txt`.
3. `ACHATES_NO_REBUILD=1 bash tests/fixtures/review/M6-T2d/run.sh` alone:
   **200 ok, 0 FAIL**, exit 0, W20.618 s, user24.380 + system3.703 s.
   All 27 original failures clear. The set's unchanged
   `if (!b.startsWith("STOP"))` in `Probe6d.plants()` omits twelve reach
   comparisons after the now-correct stops: three formerly failing F5
   comparisons and nine formerly passing F6 comparisons. The other 24
   formerly failing checks pass. Every other baseline passing check
   remains passing (176 retained, compared by the reviewer's first-90-
   character convention). This accounts for 212 becoming 200 without
   changing a check or skipping a plant. Log:
   `build/m6-t2d-round3/review6.log`.
4. `ACHATES_NO_REBUILD=1 bash tests/fixtures/review/M5-T2d/run.sh` alone:
   **568 ok, 0 FAIL**, exit 0, W4.578 s, user5.635 + system0.374 s.
   Log: `build/m6-t2d-round3/review5.log`.

These are S1 checks; no gate or affected deep runs on this lane.
The architect's N12/KU3/7.2 wording notes remain with the architect.
The first required foreground root command,
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, failed,
exit 1, W291.669 s: 518 CLI tests, one failure,
`MutateCommandTest.selfTestUsesTheSameRunnerAsTheGate`'s item 7
(declared reflective call sites). This was caused by the repair's new
`JarLinker.link` call to `Class.getDeclaredMethods`, which belongs in
the production declaration `mutation/reflective-sites.tsv`. Added that
one exact call-site row; the census reader and byte-exact comparison
are unchanged. This is an integration change required by F6, not the
known native trace stop or an outside-task failure. Initial log:
`build/m6-t2d-round3/root.log`. The root command and T0 results after
that declaration update follow before committing.

The independent census command (`mutation/References.java`, `reflective`
over every installed jar, compiled with `ClassFiles.java`) matches
`mutation/reflective-sites.tsv` byte for byte after that single addition.
Scratch output: `build/m6-t2d-round3/reflective-sites.tsv`.
The required root command ran again in the foreground and **passed,
exit 0, W270.017 s**, with no known trace stop. It ran after the final
STATUS edit. Log: `build/m6-t2d-round3/root-final.log`.
No closure source changed after the module tests and standalone sets.

Explicit `make t0` before the repair commit **passed**, W13.8 s,
C16.9 CPU s, f1.70, judged9.9/240 CPU s, Q4/1; every row ok,
no limit end. Log: `build/m6-t2d-round3/t0.log`. The commit also runs
the ordinary, unmodified hook's T0.

F5 and F6 are committed together as **`4b4bbba13`**. Its hook's T0
**passed**, W10.6 s, C13.3 CPU s, f1.68, judged7.9/240 CPU s,
Q4/1, every row ok, no limit end
(`build/m6-t2d-round3/repair-commit.log`). The next commit requests round
3, with both earlier rounds retained. It changes only the review request
and this note; no later STATUS or build-file edit follows the successful
foreground root command. No extra root warm-up is therefore required by
this lane's rule; its ordinary hook T0 still decides the request commit.
