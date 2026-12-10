# M6-T2d-f1 — the listing's trusted roots read from the texts, and the caller's objects

Builder, 2026-10-23, lane L2. Task: `plan/M6-tasks.md`, "M6-T2d-f1"; decision "M6-T2a-wording", item 2 and N9.
Code: `frontend/jdkclosure` only (`LibraryRoots`, `ModelRoots`, `KotlinReach`, `KotlinJar`, `JdkImage`, `ClosureListing`);
tests: `LibraryRootsTest`; `docs/testing.md` section 7's row. `frontend/lift` is called, never changed.

## 1. The lifter's KS4 function (read from `frontend/lift`, M6-T4c)

- `achates.lift.LibraryExceptions.modeled(ClassPath, String binaryName) throws LiftFailure` is the one KS4 predicate
  (`World.libraryException`). M6-T4c exposed it "for the listing's future caller" (`docs/notes/m6-t4c-closed-trees.md`, KS4).
  So the fallback of decision "M6-T2a-wording", item 2 (every throwable class of the jar, 16 constructors) is **not taken**.
- It needs a `ClassPath` in which the jar's classes are *platform* classes (`Origin.LIBRARY`): the function returns false for
  a class read as `Origin.ANALYSED`, and for a class path with no library element ("no library element means no modeled library
  exception", `LibraryExceptionsTest`).
- `ClassPath.of(List<Path>)` flags a class platform only when the element's **bytes equal the pinned jar** (`KotlinPin`). A
  planted copy of the jar is therefore analysed, not library, and the function would model nothing. So the listing builds the
  path with `ClassPath.ofClasses(Map<binary name, bytes>, Set<platform names>)` from the bytes `KotlinJar` hashed and parsed,
  every class of the jar a platform class. That *is* "a run whose class path is the pinned jar alone" for the pin, and the same
  code reads a planted copy as the sentence reads it. `LibraryRootsTest.theListingReadsTheJarAloneAsTheLiftersIndexReadsThePinnedJar`
  asks the function on `ClassPath.of(List.of(pinnedJar))` (the lifter's own index) for every class of the jar and checks that the
  five modeled classes, and so the roots' owners, are the same as the listing's view gives.
- `Meter` (the lifter's work counter) has a no-limit default outside a method's analysis, so the call is safe outside a lift run.
- Cost: each `modeled` call builds a `World` and re-reads the chain's JDK classes from `jrt:/`; 994 calls take about 0.9 s at C1.
  Every class of the jar is asked: no pre-filter, which would be a second reading of "a throwable class".
- A `LiftFailure` from the function stops the render (`IOException`, `JDK_CLOSURE_UNRESOLVED`): a class the function could not
  judge is never a class left out of the reach.

## 2. The roots

`ModelRoots.reach(JdkImage)` = the seven K rows (`kotlin()`, exact) + L29's four signatures (`l29()`, exact) + KS4's constructors
(`LibraryRoots.constructors`): for each jar class (not shadowed by the image) that `modeled` says is modeled, the constructors
that the class declares with `()V` or `(Ljava/lang/String;)V`. At the pin: five classes, nine constructors, twenty roots; the
reach lines are byte for byte the committed listing's (104 methods, 24 classes, 0 and 0). The old no-argument `reach()` is gone
(it was the list of the five classes).

## 3. N9, the caller's objects (`KotlinReach.callerObjects`, run for every root `render` is given)

- A root's reference argument is *open* when its declared type is an array type, or a class that is not `ACC_FINAL` (`Object`,
  an interface, a non-final class). A final class (`String`) and a primitive are not.
- An instance root that is not a constructor has its receiver read as an argument typed by its owner (open unless the owner is
  final). A constructor root's receiver is exempt, the one named exemption.
- The render stops when an instruction that reads or writes an open slot is anything but `aload <slot>` whose next instruction
  (labels, line numbers and frames skipped) is `ifnull` or `ifnonnull`: any `xstore`, `iinc`, `ret`, other load, a wide load or
  store that covers the slot (`lload`/`lstore` at `slot - 1`), and an `aload` followed by anything else. A root with an open
  argument and no code (abstract, native) stops: how it uses the object cannot be read.
- The message starts `caller's object (N9): <root> `, then `uses its …` or `writes the slot of its …`, with the argument (or
  `receiver (<owner>)`) and the 1-based instruction ordinal.
- At the pin: the first argument of each of L29's four signatures is open and is used as `aload_0; ifnonnull`; every other
  reference argument is a `String`. Nothing moves.

## 4. Acceptance (lane L2, the pinned JDK 21 and kotlin-stdlib 2.4.20)

- `./gradlew -q -Pachates.t0=true :frontend:jdkclosure:test`: `LibraryRootsTest` 17 tests (the pinned jar's twenty roots; the
  reach lines against `docs/jdk-model-closure.txt`; a copy with no edit; a sixth class; a chain through a jar superclass; `()V`
  added to `ReadAfterEOFException`; a constructor made untrivial, and a constructor of another descriptor made untrivial; eight
  L29 misuses in two jars; the stop in the full render; a `String` passed on; every shape of a root's argument); the earlier
  `KotlinListingTest` and `ClosureListingTest` unchanged but one line of `tablesHaveExactlyTheNamedDescriptors`.
- Two fresh `ACHATES_NO_REBUILD=1 bin/achates jdk-closure` renders are equal (`cmp`), equal to `docs/jdk-model-closure.txt`
  (34162 bytes, no edit), and `jdk-closure --check` exits 0 ("49 roots (42 JDK, 7 Kotlin)"). Scratch: `build/m6-t2d-f1/`.

## 5. For the reviewer step: the existing sets

- `review/M5-T2d` is unchanged by this branch: 568 ok, 0 FAIL (its images hold no Kotlin jar, so the lifter's classes are not loaded).
- `review/M6-T2d` does **not compile** against this branch: `tools/Probe6d.java:206` calls `ModelRoots.reach()`, which now takes
  the image (`ModelRoots.reach(JdkImage)`), and `run.sh` and `tools/plants.sh` put only `jdkclosure asm asm-tree asm-util` on the
  class path, while a render over a jar now loads `achates.lift` (with `ir`, `kotlin`, `kotlin-metadata-jvm`, `asm-analysis`: the
  install's `lib/` has them). Those sets are the reviewer's, not the builder's. In a scratch copy
  (`build/m6-t2d-f1/scratch-M6-T2d`, not committed) with exactly those two edits (line 206 reading the reach through the pinned jar;
  the class path `jdkclosure lift ir kotlin kotlin-metadata-jvm asm asm-analysis asm-tree asm-util`) the set gives
  **212 ok, 0 FAIL**, all its planted copies and the pinned JVM's witnesses as before. A gate on this branch stays red at that
  step until the reviewer's step edits the set.
- `docs/ir-spec.md` 7.2 says "Until it merges, the listing writes out the nine constructors … M6-T2d-f1 builds the sentence's
  reading and this stop". After this merge the sentence is past tense; the text is the trusted builder's (not edited here).

## 6. Round 2: F1 repaired (builder, 2026-10-23, lane L2)

Round 1 (`docs/reviews/M6-T2d-f1.md`) rejected on F1: a jar class whose name an image module outside the boot layer also holds
(`sun/tools/jps/Jps`, `jdk.jcmd`) was read from the image, so its constructors were no roots and a root's call into it resolved in
the image, with `reflective-loaders=0` on a jar whose constructor's initializer runs `Class.forName`. The rejection was committed
(`13396d9d2`, `status: rejected (round 1)`) before this repair.

- **The rule, by its form.** `JdkImage.header`: a name that a module of `jrt:/` holds, while the jar's root entries hold it too and
  `JarLinker.allowsJarClass(name)` (not under `java/`, in no package of the boot layer), ends the render with an `IOException`
  (`jar class that the image's module <m> (outside the boot layer) also holds: <name>`). No list of modules or names; the predicate is
  the one G's jar fallback and the linker already read (N10). The condition is the one the reviewer stated and filed as `fix-F1`; the
  message and the placement (before the jar fallback, after the image read) are the same, and I read `fix-F1` before writing it.
- **Every reader stops, not only the roots.** `header` is the one reader of a name: `LibraryRoots.constructors` asks `isJarClass` of
  every jar class, `KotlinReach`'s constructor does the same for the subtype index, an edge's owner, field and superclass walks go
  through `header`/`node`, and G's `linkJarClass` through `isJarClass`. The exception is not cached (`headers.put` comes after).
- **Not changed.** `LibraryRoots`' skip of a jar class that the image wins (`!image.isJarClass`) stays: it is now reached only for a
  name under `java/` or in a package of the boot layer, which the JVM reads from the image too. `docs/ir-spec.md` KU3 already says
  "a name in a package of a module of the boot layer from that module alone, a `java/` name never from the jar, any other name
  from the jar's root entries": the stop is that sentence's third clause met by an image module that the boot layer leaves out, and
  needs no word. The listing keeps its bytes (no class of the pinned jar is such a name).
- **Module tests** (`LibraryRootsTest`, 17 to 25). The names are derived from the running image (`ModuleFinder.ofSystem()` against
  `ModuleLayer.boot()`; the first class of each module, outside `java/`), never listed. Four fail on the unrepaired code and pass
  now: the roots stop on a modeled planted class (`aJarClassThatAnImageModuleOutsideTheBootLayerAlsoHoldsStopsTheRoots`); the stop is
  about the name, not about the sentence modeling the class (`theStopIsAboutTheNameNotAboutWhetherTheSentenceModelsTheClass`); the
  listing's whole render stops (`aShadowedNameStopsTheListingsWholeRender`); every module outside the boot layer stops by the form
  (`everyModuleOutsideTheBootLayerStopsByTheFormNotByAName`). Four pin the neighbours and pass either way: a boot-layer package and a
  `java/` name that the jar also holds are the image's, no stop, `NINE` roots and the pin's reach lines
  (`aNameInAPackageOfTheBootLayerOrUnderJavaIsStillTheImagesAndNoStop`); a name only the image holds is read
  (`aNameThatOnlyTheImageHoldsInAModuleOutsideTheBootLayerIsRead`); a name only the jar holds, in a package outside the boot layer,
  is the jar's and its constructors are roots (`aNameThatOnlyTheJarHoldsInAPackageOutsideTheBootLayerIsTheJarsAndItsConstructorsAreRoots`);
  a `java/` name only the jar holds stops as before (`aNameUnderJavaThatOnlyTheJarHoldsStopsAsBefore`).
- **Acceptance** (all foreground, lane L2, cores 9,11): `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` exit 0
  (W4m36s warm); two fresh `ACHATES_NO_REBUILD=1 bin/achates jdk-closure` renders `cmp` equal and equal to
  `docs/jdk-model-closure.txt` (34162 bytes, no edit); `jdk-closure --check` exit 0 (49 roots, 42 JDK, 7 Kotlin).
- **The reviewer's sets, alone, unedited:** `review/M6-T2d-f1` **61 ok, 0 FAIL** (W9.7 s, user 15.5 s, 1-minute load 5.9; round 1 had 58 ok,
  3 FAIL); `review/M6-T2d` **216 ok, 0 FAIL** (W23.1 s, user 27.3 s); `review/M5-T2d` 568 ok (W3.4 s). Their `plants.sh` were not run:
  round 2's reading of the repair and of the plants is the reviewer's.
- Scratch outputs: `build/m6-t2d-f1/` (not committed).

## 7. Round 3: F2 repaired, O4 and O5 with it (builder, 2026-10-23, lane L2)

Round 2 (`docs/reviews/M6-T2d-f1.md`) rejected on F2: the boot layer that F1's stop read was `JarLinker.BOOT_PACKAGES`, the renderer's own
`ModuleLayer.boot()`, so a `jdk-closure` JVM started with a module option (`--add-modules=jdk.jcmd`, `ALL-SYSTEM`, in `JAVA_OPTS` or
`ACHATES_OPTS`, which the install's start script passes) rendered the shadowing jar class silently again. The rejection was committed
(`8ddbdb878`, `status: rejected (round 2)`) before this repair. The reviewer's question ("F2's repair must close O5 too, or O5 becomes a
task of its own") is answered by the person's standing answer (`docs/notes/person-standing-answers.md`, commit `8f20f80f`): the choice with
a recommended option is answered with it, and the recommendation is `fix-F2`, which closes O5. By class, in this repair: **one reading of
the program's default boot layer, computed from the image alone, used by every reader of the boot layer in the listing, none left on
`ModuleLayer.boot()`.**

- **The one reading: `ProgramBootLayer`** (new, package-private). The program is a class-path run with the tool's permitted JVM arguments,
  which hold no module option (`ConstantExtraction.permitted`), so its boot layer is JEP 261's default. Computed as `DefaultRoots` does:
  the system modules (`ModuleFinder.ofSystem()`, the image) that export a package without qualification and whose `ModuleResolution`
  attribute does not have bit `0x1` (DO_NOT_RESOLVE_BY_DEFAULT), then `Configuration.empty().resolveAndBind` on them. The attribute is
  read from `jrt:/modules/<m>/module-info.class` with ASM (a prototype `Attribute`). Per module it keeps the packages, who reads it
  (the resolution's `reads()`) and the exports and opens (unqualified or to named modules). No list of modules or packages. A resolution
  failure is an `IOException` (a stop).
  - It answers the four questions the listing asks, with `Module`'s own meaning: `hasPackage` (was `BOOT_PACKAGES`), `hasModule`
    (`findModule`), `canRead`, and `isExported(m, pkg)` / `isExported(m, pkg, source)` (an export or an open, to everyone, to itself, or to
    the named module).
- **The readers moved onto it.**
  1. F1's stop and F5's jar fallback in `JdkImage.header`, through `JarLinker.allowsJarClass`/`bootPackage` (now `throws IOException`).
  2. `ClosureListing.classAccessible` (N10's module access; O4): `hasModule`, `canRead`, `isExported`.
  3. `JarLinker.loadClass`: a name in a package of the default layer goes to the platform loader (the module's), any other name is the jar's
     or is absent. It no longer asks the parent first for a name outside the default layer: a renderer that holds a module outside the
     default layer (`--add-modules`) holds a class of that name that the program's application loader would not read, and the verifier's
     assignability checks while linking a jar class would read it instead of the jar's. In the default renderer the parent finds nothing
     for such a name, so nothing changes there.
  `grep ModuleLayer frontend/jdkclosure/src/main` finds only comments and `ProgramBootLayer`'s javadoc.
- **What the renderer's options still do.** A renderer whose own layer lacks a module of the default layer (`--limit-modules=java.se`
  lacks 42 of the default layer's 62) cannot load that module's classes for the linker, so a jar class that extends or verifies against
  such a class stops (`pinned JVM cannot derive or link jar class`). That is a stop, never an admission, and the pinned jar does not
  need any (the limited render of `JdkClosureCommandTest` still gives 43 admitted rows and the pin's bytes).
- **Facts learned by inspecting the JDK 21.0.12 image** (so the module tests derive, not list):
  - The default layer on this image is 62 modules, without `jdk.jcmd` (exports nothing) and `jdk.incubator.vector` (do not resolve by
    default), and equal, module by module, package by package, read by read and export by export, to a default JVM's `ModuleLayer.boot()`.
  - `--limit-modules=java.se` gives 20 modules, `java.se` itself not among them (it exports nothing, so it is no root);
    `java.smartcardio` is out; `--add-modules=jdk.jcmd` gives 63; `ALL-SYSTEM` 69, with a warning for the incubator module.
  - `ModuleFinder.ofSystem()` does not depend on those options: the computed layer is the same text under each.
- **Module tests** (`ProgramBootLayerTest`, 9, new; `BootLayerProbe`, the child JVM's main). Child JVMs under no option, `--add-modules=jdk.jcmd`,
  `--add-modules=ALL-SYSTEM`, `--limit-modules=java.se` (the three of the task) print the JVM's real layer, the computed layer, and the
  outcomes of six scenarios. All names come from the running image by the rules' forms:
  1. `theComputedLayerIsWhatADefaultJvmsModuleLayerBootIsOnThisImage`: the computed text equals a default JVM's `ModuleLayer.boot()` text
     (modules, packages, who exports what to whom, who reads whom).
  2. `theComputedLayerIsTheSameWhateverModuleOptionsTheRenderersJvmWasStartedWith`.
  3. `theOptionsDoChangeTheRenderersOwnLayerSoTheScenariosAreNotVacuous` (each option really changes `ModuleLayer.boot()`, and the modules
     the scenarios rely on are in or out of it as the scenario says).
  4. F1's shadow (a class of `jdk.jcmd`): the same stop under every layer.
  5. The reverse of F1 (a jar copy of a class of a default-layer module that `java.se` leaves out, `javax/smartcardio/ATR` here): no stop under
     any layer, the pin's twenty roots. The old reading would have stopped it under `--limit-modules=java.se`.
  6. O5 (a fresh jar class in a package of a default-layer module that `java.se` leaves out, called by row 46): `jar fallback forbidden`
     under every layer. 7. O4 (row 46 calls a public static method of a module outside the default layer that exports a package): `class
     inaccessible` under every layer. 8. The reverse of O4 (a module of the default layer that `java.se` leaves out): no `class inaccessible`
     under any layer. 9. The linker: a jar `Y extends Z` named like a class of `jdk.jcmd`, and `X.m(Y)Z`: links under every layer.
  - *Mutants* (each applied alone, tests run, restored): the renderer's own layer behind `ProgramBootLayer` (M1): 7 of 9 fail (all but the
    default-JVM equality and the options' sanity); the linker asking the parent first again (M2): exactly the linker test fails, under
    `--add-modules=jdk.jcmd`; `classAccessible` on `ModuleLayer.boot()` again (M3): exactly the two callee tests fail.
  - `LibraryRootsTest` (25, unchanged in count): `systemClasses` now asks `ProgramBootLayer` instead of the test JVM's own layer; helpers made
    package-private for the new class. `JdkClosureCommandTest.limitedBootLayerStillReadsTheImageWithoutReexecution`: **unchanged and green**
    (exit 0, `format achates-jdk-closure/3`, 43 admitted rows, `invokedynamic=0 reflective-loaders=0`); the text gives no other expectation.
- **Acceptance** (all foreground, lane L2, cores 9,11, load 3.8 to 5.3): `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` exit 0
  (W4m16s); two fresh `ACHATES_NO_REBUILD=1 bin/achates jdk-closure` renders `cmp` equal and equal to `docs/jdk-model-closure.txt` (34162 bytes,
  no edit; each W1.2 s); `jdk-closure --check` exit 0 (49 roots); with `JAVA_OPTS` = `--add-modules=jdk.jcmd`, `--add-modules=ALL-SYSTEM`,
  `--limit-modules=java.se` the render is `cmp` equal to the listing too.
- **The reviewer's sets, alone, unedited:** `review/M6-T2d-f1` **66 checks, 66 ok, 0 FAIL** (W14.1 s, user 21.4 s; round 2: 64 ok, 2 FAIL),
  `review/M6-T2d` **216 ok** (W24.3 s, user 28.6 s), `review/M5-T2d` **568 ok** (W3.9 s). Their `plants.sh` and `fix-F2` are the reviewer's.
  `tools/byhand/o45.sh` (the reviewer's by-hand tool): O4 stops (`class inaccessible`) under the default layer and under
  `--add-modules=jdk.incubator.vector`; O5 stops (`jar fallback forbidden`) under the default layer and under `--limit-modules=java.se`;
  the pinned JVM throws `NoClassDefFoundError` for both.
- **For the trusted builder (a wording, not a need):** KU3 says "a package of a module of the boot layer". It now reads, in the code, as the
  boot layer of the program's run, JEP 261's default for a class-path application with the tool's permitted arguments, computed from the
  image. A clause saying so would remove the reading from the reviewer's hands; `docs/ir-spec.md` is not mine.
- Scratch outputs: `build/m6-t2d-f1/` (not committed).

## 8. Round 4: F3 repaired, the renderer's own arguments (builder, 2026-10-23, lane L2)

Round 3 (`docs/reviews/M6-T2d-f1.md`) rejected on F3: `JarLinker.link` defines the jar's classes in the renderer's own JVM, so the
superclass access and final checks read that JVM's exports and classes, and a renderer started with `--add-exports`, `--add-opens` or
`--patch-module` admitted row 46 for a call that the pinned JVM's class-path run cannot link. The rejection was committed (`762c79324`,
`status: rejected (round 3)`) before this repair. The person allowed a fourth round limited to F3 (the person to the operator, 2026-10-23
about 09:02 -0700: "4th round"), with the repair the operator recommended with that question: by class, in the lifter's own form, never a
list of options to refuse.

- **The rule.** `RendererArguments` (new, `frontend/jdkclosure`): `ClosureListing.render` and `JarLinker.link` (the one place a jar class
  is defined) stop unless every input argument of this JVM, as the JVM received it from every source, is on an allow-list of
  `ConstantExtraction.permitted`'s form, or is `--add-modules` or `--limit-modules` (the two options that `ProgramBootLayer` makes
  inert). Any other argument stops the render with `jdk-closure renders only in a JVM whose input arguments are all on its allow-list;
  this JVM was started with <argument>, which is not …`. The CLI prints it as `JDK_CLOSURE_UNRESOLVED` and exits 2. The function
  refuses by the absence of an entry; it knows no option it refuses (the table in `RendererArgumentsTest.anyOtherArgumentIsRefusedAndNamed`
  has sixty-two forms, only to show that).
- **The list** is the lifter's, written again (its `permitted` is package-private in a trusted module): the exact flags, the sized flags
  (`-Xmx`, `-Xms`, `-Xss`, `-XX:ActiveProcessorCount`), the gate's class-loading log (`-Xlog:class+load=info:file=/…:uptime,level,tags:filecount=0`,
  which the loaded review worlds add to `JAVA_OPTS`) and the properties by name, plus one property, `achates.closure.listing`, that this
  module's own build passes to its tests. `RendererArgumentsTest.nothingIsOnTheListThatTheLifterRefusesApartFromTheClosureListingProperty`
  reads the lifter's method by reflection and pins that nothing is on the list that the lifter refuses, so the two cannot drift in the
  unsafe direction (and that they agree on the near misses of every pattern).
- **The module options, in each spelling the JVM accepts.** The arguments come from `ManagementFactory.getRuntimeMXBean().getInputArguments()`,
  the lifter's own reader (`JvmVerifier.measurementProblem`); a JVM without `java.management` cannot be read and the render stops.
  Inspected on JDK 21.0.12.1 (scratch `build/m6-t2d-f1/args`):
  - the launcher normalizes `--add-modules X`, `--limit-modules X`, `--add-opens X`, `-p X` to `--add-modules=X` … `--module-path=X`,
    so the JVM reports only the `=` form; `-cp`/`--class-path` is not an input argument;
  - `JAVA_TOOL_OPTIONS`, `_JAVA_OPTIONS`, `JDK_JAVA_OPTIONS` (expanded by the launcher), an `@argfile` and a `-XX:VMOptionsFile` file all
    arrive in the list, one entry per option; `JAVA_TOOL_OPTIONS="--add-modules jdk.jcmd"` as one string makes the JVM refuse to start
    ("Unrecognized option: --add-modules"), so the pair never reaches a render by that source;
  - `-Djdk.module.addmods.0=jdk.jcmd` is reported as given (the JVM warns that it ignores it): not on the list, so it stops;
  - `-XX:Flags=<file>` is reported with the file's lines in their file form (`+UseSerialGC`): not on the list, so it stops.
  The function accepts `--add-modules=V` and `--limit-modules=V` with a value that is not an option and holds no space, and also the pair
  `--add-modules` `V`, for a list that was not normalized; a bare `--add-modules`, an empty value, a value that starts with `-` or holds a
  space, or a misspelling (`--add-module=`, `-add-modules=`) stops. The value is the JVM's to check: whatever it is, it changes only
  this JVM's own layer, which nothing in the listing reads.
- **Why the module options stay inert.** Every reader of "the boot layer" reads `ProgramBootLayer` (round 3); the linker sends a name
  outside the program's layer to the jar alone; `ModuleFinder.ofSystem()` is the same under both options. A module added to the
  renderer is never read; a module left out of it makes a link fail, a stop. `--patch-module` is the one module option that changes
  `ModuleFinder.ofSystem()` (O6, round 3); it is no longer admitted, so `ProgramBootLayer`'s javadoc now says the value is the same under
  the options a render admits.
- **How the Gradle test JVM's own arguments pass** (the tests that render in it: `ClosureListingTest`, `KotlinListingTest`,
  `LibraryRootsTest`, `JdkErrorRowTest`; each says so, pointing at `RendererArgumentsTest.theGradleTestJvmsOwnArgumentsPassTheListAsTheyAre`).
  The test worker's input arguments, printed from a throwaway test (not kept):
  `-Dachates.closure.listing=<docs/jdk-model-closure.txt>` (this module's `build.gradle.kts`), `-Dorg.gradle.internal.worker.tmpdir=<dir>`,
  `-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData` (`JavaModulePlugin`), `-Xmx512m -Dfile.encoding=UTF-8 -Duser.country=US
  -Duser.language=en -Duser.variant -ea` (Gradle). All eleven are on the list as they are, with no module option; the test asserts exactly
  that and a count of at least eight, so it is not vacuous. The gate-tier and the CLI test JVMs have the same conventions; the gate's own
  `JAVA_OPTS` (`short_jvm`: `-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData`) and the loaded worlds' `-Xlog:class+load…` are on it.
- **`JdkClosureCommandTest`'s limited-layer render kept, its expectation unchanged** (the text gives no other): the child is started
  with `-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC --limit-modules=java.se`, all on the list or inert: exit 0,
  `format achates-jdk-closure/3`, 43 admitted, `invokedynamic=0 reflective-loaders=0`. One test added there,
  `aRendererOptionOffTheAllowListStopsTheRenderNamingIt`: the same child with `--add-exports=java.base/sun.security.util=ALL-UNNAMED`
  exits 2 with the reason naming it and prints no listing.
- **Module tests** (`RendererArgumentsTest`, 13, new; `RenderProbe`, the child JVM's main with four modes: `synthetic` (a one-class image, no
  jar, no hashing: the render's own gate), `row46` (a real link of the jar's class), `full` (the CLI's 49 roots), `link` (the jar linker
  alone)). In the function: this Gradle JVM passes as it is; the lifter's form; any other argument, sixty-two forms, refused and named
  with the list neither knowing nor naming them; the first refused is the one named; the two module options in every spelling. In child
  JVMs: **round 3's three renderer options** (`--add-exports=java.base/sun.security.util=ALL-UNNAMED`, `--add-opens=` the same,
  `--patch-module=jdk.unsupported=<dir>`) each stop a `row46` render naming the argument; the linker alone stops under `--add-exports`
  and links under `--add-modules=jdk.jcmd`; every source (an argfile, `JAVA_TOOL_OPTIONS` among on-list arguments and module options,
  `JDK_JAVA_OPTIONS`, `_JAVA_OPTIONS`) stops on the first argument off the list and, with only the list and the module options, renders;
  **the full 49-root render under no option, `--add-modules=jdk.jcmd`, `--add-modules=ALL-SYSTEM`, `--limit-modules=java.se`, and under
  `-Xss8m -Xmx768m -XX:-UsePerfData -ea -Dfile.encoding=UTF-8`, is byte for byte the default render, which equals the committed listing's
  lines but for the three environment facts (`jdk`, `vendor`, `image-sha256`)**; the launcher's two-token spellings render too.
  A JVM without `java.management` (`--limit-modules=java.base`) stops: it cannot say what it was started with.
  *Mutants* (each alone, tests run, restored): `render` without the check, 3 of 13 fail; `link` without it, 1 fails (the linker alone: the
  three renderer options still stop in `render`); the module options not admitted, 6 fail; a refusal list in place of the allow-list (accept
  everything but `--add-exports`, `--add-opens`, `--patch-module`), 3 fail (the forms table, the first-named, and the render of `-Djdk.module.addmods.0` and `-Xbootclasspath/a`).
- **Acceptance** (foreground, lane L2, cores 9,11, 1-minute load 0.9 to 6.6, no gate, nothing timed): `./gradlew -q -Pachates.t0=true test
  :frontend:cli:installDist` exit 0 (W3m49s) before the first commit; two fresh `ACHATES_NO_REBUILD=1 bin/achates jdk-closure` renders
  `cmp` equal and equal to `docs/jdk-model-closure.txt` (34162 bytes, no edit); `jdk-closure --check` exit 0 (49 roots); the same render
  with `JAVA_OPTS` = each of `-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData`, `--add-modules=jdk.jcmd`, `--add-modules=ALL-SYSTEM`,
  `--add-modules jdk.jcmd`, `--limit-modules=java.se`, `--limit-modules java.se -Xss8m -Xmx768m` and the gate's class-loading log is
  `cmp` equal to the listing too; round 3's three options through the start script's `JAVA_OPTS` each exit 2 with no stdout and the reason
  naming them, as do `ACHATES_OPTS`, `JAVA_TOOL_OPTIONS` and `JDK_JAVA_OPTIONS`.
- **The reviewer's sets, alone, unedited:**
  - `review/M6-T2d-f1`: **82 checks, 82 ok, 0 FAIL** (W17.2 s, user 27.9 s; round 3: 79 ok, 3 FAIL). Section 7's F3 lines now read
    `exit 2, … this JVM was started with --patch-module=…`.
  - `review/M5-T2d`: **568 ok** (W3.1 s).
  - `review/M6-T2d`: **69 ok, 31 FAIL (W14.4 s)**, every FAIL one reason: its `run.sh` (line 53) and `tools/plants.sh` (line 23) start the probe
    JVM with `-Dprobe6d.listing=<path>`, a property off the list, so each render stops naming it (`STOP java.io.IOException:
    jdk-closure renders only … started with -Dprobe6d.listing=…`). That is the rule working as the person's text says ("any other argument
    stops the render"); the file is the reviewer's and is not edited here. **For the reviewer's round 4:** pass the path another way (the tool
    reads `System.getProperty("probe6d.listing", "docs/jdk-model-closure.txt")`: the default is the root-relative path, which a run from the
    root already finds). Shown in a scratch copy with that one argument deleted from `run.sh` (`build/m6-t2d-f1/scratch-r4`, not committed):
    **216 ok, 0 FAIL** (W19.7 s, user 22.6 s). I did not run either `plants.sh`.
- **For the trusted builder or the architect, no need of this task:** KU3 could name the rule in a sentence ("the render happens only in a
  JVM whose input arguments are each on the lifter's allow-list or are `--add-modules`/`--limit-modules`"); `docs/ir-spec.md` is not mine.
  O7 (KS4's function reads the renderer's own system loader under `--limit-modules=java.se`) is unchanged: extra roots or stops only.
- Scratch outputs: `build/m6-t2d-f1/` (not committed).

## 9. Round 5: F4 repaired, the link no longer runs in the renderer's JVM (builder, 2026-10-23, lane L2)

Round 4 (`docs/reviews/M6-T2d-f1.md`) rejected on F4: `RendererArguments.require()` reads `RuntimeMXBean.getInputArguments()`, and a JVM's
configuration has sources that list does not show: a main jar's manifest under `java -jar` (`Add-Exports`, `Add-Opens`,
`Launcher-Agent-Class`), and the launch's own words, which an argfile (`-jar` inside it) or `_JAVA_OPTIONS=-Dsun.java.command=…` hide. The
rejection was committed (`e210add68`, `status: rejected (round 4)`) before this repair. A fifth round, limited to F4, is allowed by the
person (the person to the operator, 2026-10-23 about 11:15 -0700: "5th round"), with the repair the operator recommended with that
question, by class rather than by reading the launch (neither of the review's two forms).

- **The repair.** The link of G's jar classes runs in a child JVM that jdk-closure starts itself, in the program's run's form, so what a
  link reads (exports to an unnamed module, the boot layer's classes, the superclass access and final checks) is the program's by
  construction, whatever the renderer's launch was. `LinkProcess` (parent side, new) starts it; `LinkChild` (new) is its main class and
  defines and links the classes with the unchanged `JarLinker` (the program layer's delegation, `ProgramBootLayer`, verification
  included); `KotlinJar` holds a `LinkProcess` where it held a `JarLinker`.
  - the pinned JVM's own `java`: `System.getProperty("java.home")/bin/java` (the renderer's runtime, whose version `jdk-closure` has checked
    against the pin);
  - a main class on a class path, never `-jar`, never an argfile: `-cp <where LinkChild and ASM were read from> achates.jdkclosure.LinkChild`.
    The class path is the code sources of `LinkChild` and `ClassReader` (what `ProgramBootLayer` needs), not `java.class.path`, which a
    `-jar` launch shows as the main jar and whose manifest `Class-Path` is not in it;
  - only arguments on the allow-list: `-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData`, no module option. The child checks
    its own arguments with `RendererArguments.require()` in `JarLinker.link`, as it did in the renderer (a test pins that the list in
    `LinkProcess.JVM_ARGUMENTS` has nothing off it);
  - the environment variables that a JVM or its launcher reads for options removed from its environment: `JAVA_TOOL_OPTIONS`,
    `JDK_JAVA_OPTIONS`, `_JAVA_OPTIONS`; the rest of the environment is the renderer's;
  - a fresh empty working directory (`Files.createTempDirectory`, removed with the child), so a `.hotspotrc` or a core file cannot come from
    the checkout; standard error goes to a temporary file, read for the reason when the child fails.
- **The protocol** (`LinkChild`'s javadoc has it): the parent writes the jar's entries once (binary: count, then name, length, bytes) and then
  one UTF name per link; the child replies one line per request that starts with U+0001 and the request's sequence number, `ok` or
  `fail <IOException message> <cause class> <cause message>`, fields escaped. Lines without the mark are skipped (HotSpot's unified
  logging goes to the standard output, warnings to the standard error). A failed link is the `IOException` that `JarLinker.link` gave
  in the child ("pinned JVM cannot derive or link jar class: X"), its cause rebuilt as an instance of the same JDK class for the errors a
  derive-and-link gives (`UnsupportedClassVersionError`, `VerifyError`, `IllegalAccessError`, …) and any other as a `LinkageError`
  carrying its name. A switch, not reflection: `mutation/reflective-sites.tsv` declares the tool's reflective call sites, and
  `MutateCommandTest.selfTestUsesTheSameRunnerAsTheGate` ("item 7 reflective call sites are the declared sites") failed on the first
  version, which rebuilt the cause with `Class.forName` and `getConstructor`; found by item 11 before any commit.
- **The stops that are new**: a child that does not start (`did not start: …`), ends before it reports (`reported no outcome … (exit N)`
  with its standard error), reports a line that is neither `ok` nor `fail`, or ends abnormally when its input closes (`ended abnormally
  (exit N)`, or is destroyed after ten seconds), stops the render. A failed link leaves the child serving.
- **Lifetime.** One child serves all the links of one `KotlinJar`, started at the first link; `ClosureListing.render` ends it (its input
  closes, the child ends with status 0) when the render is done or has stopped, and a closed one is started again by the next link. A
  child whose parent never closes it ends with its parent: its standard input closes. Tests that link without a render call
  `JdkImage.endLinks()`.
- **What stays.** `RendererArguments` is as round 4 left it (its javadoc still says the link runs in "this JVM": it does not any more; the
  file is not touched, by the instruction). `ClosureListing.render` and `LinkProcess.link` still call `require()`: the rule that the render
  happens only in a JVM with the allowed arguments is the person's round-4 answer, and F3's tests and `JdkClosureCommandTest`'s limited-layer
  render keep their expectations. `ProgramBootLayer`, F1's stop, N10's access check and the roots still read the image in the renderer; only
  the link moved. In the child the delegation of `JarLinker.loadClass` still asks `ProgramBootLayer` (computed there from the image alone),
  which a test of F2 pins equal to a default JVM's `ModuleLayer.boot()`; so the `linker-parent-first` plant of the review set is an equivalent
  mutant now (a default JVM holds no module outside the program's layer), which is for the reviewer.
- **What I found by inspection.** `ProcessHandle.Info.arguments()` and `/proc/<pid>/{cmdline,environ,cwd}` give a child's command line,
  environment and working directory on Linux, which `LinkProcessTest` uses; `ProcessBuilder` copies the renderer's environment, so
  removing the three variables is one `keySet().removeAll`; the launcher expands an `@argfile` that holds `-jar <jar>` before the program
  arguments, so `java @args both <jar>` runs the main jar with those program arguments.
- **Module tests** (`LinkProcessTest`, 16, new; `RenderProbe` gained the modes `both` and `inspect`; `ExportAgent` and `FakeLinkChild` are test
  classes):
  - *the launches of section 8*, each started with arguments of the allow-list only so the renderer passes `RendererArguments`: a main class on
    a class path and a plain main jar (both stop at the link, in the child and in a `JarLinker` in the renderer's own JVM, with the
    `IllegalAccessError`); a main jar with `Add-Exports: java.base/sun.security.util`, with `Add-Opens:` the same, with `Launcher-Agent-Class`
    (`ExportAgent`: exports `sun.security.util` to the unnamed module of a non-JDK loader when it defines a class); the Add-Exports jar with
    `-jar` in an argfile; and with `_JAVA_OPTIONS=-Dsun.java.command=achates.jdkclosure.RenderProbe`. In each, **the render stops at the link
    of `kotlin/review/ExportSub` with the child's `IllegalAccessError`, as the class-path run does, while a `JarLinker` in the renderer's own
    JVM links the same class** (`in-process: ok`), which is what the old place of the link would have decided: the control that the launch
    really gave the renderer what the child lacks. The jar is the pinned jar with row 46 calling the jar class `kotlin/review/ExportSub`,
    abstract, extending `sun/security/util/Cache`, which `java.base` does not export to an unnamed module (the reviewer's plant (a), written
    again with ASM);
  - *the child's own command line and environment*: `LinkProcess.command` is the pinned `java`, the three arguments, `-cp`, the class path, the
    main class, no `-jar`, no `@`, no `--`; the real child's `/proc` command line equals it, its working directory is an empty directory of its
    own and is removed with it; a renderer started through `-jar` in an argfile with `JAVA_TOOL_OPTIONS`, `JDK_JAVA_OPTIONS` and `_JAVA_OPTIONS`
    all set (`-Xss8m`, on the list) has a child whose environment holds none of the three and still holds `PATH`;
  - *one child per render*: the same child serves successive links and a failed one (a `ClassNotFoundException` with the child's cause
    rebuilt) and goes on serving; `endLinks` ends it; a render that finishes, and one that stops at a failed link, leave no `LinkChild`
    descendant of the test JVM; a closed image starts another child;
  - *the child that does not do what it should* (`FakeLinkChild`): does not start, exits at once (small and large entries, so both the
    unread request and the failed write), ends without a reply, replies neither `ok` nor `fail`, prints lines that are no replies and
    one with the wrong sequence number, fails with an unknown cause class / `VerifyError` / escaped message, exits 3 when closed, does not
    end when closed. `LinkChild`'s escape and unescape are inverses.
  - `KotlinListingTest.linkingUsesCapturedJarBytesWithoutInitializingClasses` now halts the child JVM from the planted `<clinit>` (the old
    property check is vacuous when the link is in another JVM) and asserts the child is still alive and ends with status 0.
  - *Mutants*, each alone, tests run, restored: the link in the renderer's own JVM, 13 of the 25 tests of `LinkProcessTest` and
    `KotlinListingTest` fail (including the three manifest launches and both hidden ones); no environment removal, 1; no working directory, 2; a
    module option among the child's arguments, 11 (the child refuses its own arguments); the exit status of a closed child not read, 1;
    any marked line taken for the reply, 1.
- **Acceptance** (foreground, lane L2, cores 9,11, 1-minute load 6 to 10, nothing timed as a tier): `./gradlew -q -Pachates.t0=true test
  :frontend:cli:installDist` exit 0 (W3m53s) before the first commit (its first run stopped in `MutateCommandTest` on the reflection above,
  which is not M6-flake3's stop; fixed, run again); three fresh `ACHATES_NO_REBUILD=1 bin/achates jdk-closure` renders `cmp` equal to each
  other and to `docs/jdk-model-closure.txt` (34162 bytes, no edit); `jdk-closure --check` exit 0 (49 roots). The same render under `JAVA_OPTS` =
  `--add-modules=jdk.jcmd`, `--add-modules=ALL-SYSTEM`, `--add-modules jdk.jcmd`, `--limit-modules=java.se` and `--limit-modules java.se -Xss8m
  -Xmx768m` is `cmp` equal too; `--add-exports=…` and `--add-opens=…` through `JAVA_OPTS` still exit 2 naming the argument.
- **The render's time with the child** (`bin/achates jdk-closure`, five renders each, one after the other, load 6.8 and 7.3 on the two cores,
  `ACHATES_NO_REBUILD=1`): with the link in the renderer's own JVM (the old place: the same tree with `LinkProcess.link` linking in
  process, built and run, then restored) W1.10 to 1.39 s, user 1.96 to 2.39 s, sys about 0.09 s; **with the child W1.11 to 1.38 s, user 1.91 to
  2.47 s, sys about 0.11 s**: no difference above the noise of this host (the three acceptance renders earlier, at load 9, were W1.26 to 1.71 s);
  `--check` W1.46 s. Round 3's renders were W1.2 s each. By hand during a render the child is one `java` of the pinned runtime with `-cp`
  the two jars and an empty working directory (`/tmp/achates-link-…`, no entries) and none of the three option variables. The module tests of
  `frontend/jdkclosure` (the child JVMs are part of each): `LinkProcessTest` W20.2 s, `RendererArgumentsTest` W19.1 s, `ProgramBootLayerTest`
  W23.4 s, `LibraryRootsTest` W29.0 s, `KotlinListingTest` W6.8 s, `ClosureListingTest` W0.1 s; no per-class figure was taken before the repair.
- **The reviewer's sets, alone, unedited**: `review/M6-T2d-f1` **88 ok, 0 FAIL** (W23.0 s, user 36.3 s; round 4: 83 ok, 5 FAIL): section 8's six
  lines now read `exit 2, … pinned JVM cannot derive or link jar class: kotlin/review/ExportSub`, and its control (a manifest of `Main-Class` and
  `Class-Path` only) still stops at the link. `review/M6-T2d` **216 ok** (W21.9 s), `review/M5-T2d` **568 ok** (W3.1 s). Neither `plants.sh`
  was run here: their plants that edit `JarLinker.java`/`ClosureListing.java` by text (`revert-F2`, `revert-O4`, `linker-parent-first`,
  `revert-F3`, `fix-F4`) are the reviewer's to apply to the new text; `JarLinker.link` keeps its `RendererArguments.require();` line.
- **For the reviewer, to attack in the limit**: a source of the child's configuration that the child's form does not close (`JAVA_HOME`-relative
  `lib/` files read by every JVM, `/proc`-visible environment variables the launcher reads that are not the three, the temporary directory's
  contents); the protocol (a jar class cannot print, but a name may hold a tab or a newline: the replies carry the sequence number, not the name);
  the child's class path (the two code sources) being a place the checkout can write into.
- Scratch outputs: `build/m6-t2d-f1/` (not committed).
