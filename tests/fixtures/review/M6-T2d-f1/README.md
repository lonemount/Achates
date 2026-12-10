# Reviewer fixtures for M6-T2d-f1: the listing's trusted roots read from the texts, and the caller's objects

Filed by the reviewer on 2026-10-23, the reviewer step (round 1), on branch `M6-T2d-f1` (`87e097fe9`: the builder's `07025a4be`,
`08ddde9b1` and builder-trusted's `87e097fe9`), against `git diff main...M6-T2d-f1` (`frontend/jdkclosure`, `docs/ir-spec.md` 7.2's
two transitional sentences, `docs/testing.md`'s row). The verdict is `docs/reviews/M6-T2d-f1.md`. The listing's other parts stay
`review/M6-T2d`'s (brought to this branch in the same commit) and `review/M5-T2d`'s. Round 2 (2026-10-23, on `1e7261eee`, the
builder's repair of F1) adds section 6 (F2) and the plants `revert-F1` and `fix-F2`. Round 3 (2026-10-23, on `a84636ae7`, the
builder's repair of F2 with O4 and O5) adds section 6's O4/O5 checks and its `ProgramBootLayer` check, section 7 (F3), the plants
`revert-F2`, `revert-O4`, `linker-parent-first` and the candidate `fix-F3`; `fix-F2` retires (the branch's code in the builder's form).
Round 4 (2026-10-23, on `0012400da`, the builder's repair of F3: `RendererArguments`, an allow-list of the renderer's input arguments)
adds section 8 (F4), `tools/Agent2df1.java`, the plants `revert-F3` and `module-option-any` and the candidate `fix-F4`; `fix-F3`
retires (the branch repaired F3 in another form, where its text no longer applies). `tools/byhand/o8.sh` is round 4's observation O8.
Round 5 (2026-10-23, on `4f2b98f7a`, the builder's repair of F4: the link in a child JVM of the program's run's form, `LinkProcess` and
`LinkChild`) adds section 9 and `tools/Form2df1.java`, the plants `revert-F4`, `child-java-from-path`, `child-env-kept`,
`child-cwd-kept`, `child-args-export` and `no-escape`; `revert-F3` now takes out the renderer's two calls; `fix-F4` retires (the branch
repaired F4 in another form, where it has nothing left to repair) and `linker-parent-first` is an equivalent mutant (`EQUIVALENT`).

**Property** (`plan/M6-tasks.md`, "M6-T2d-f1"; decision "M6-T2a-wording", items 2 and 4's N9; `docs/ir-spec.md` 2.6.1's KS4, L29,
L35 and 7.2). The reach that the listing renders is that of every trusted call of the standard library: the seven K rows and L29's
four signatures as exact lists, and the constructors of L35's two descriptors (`()V`, `(Ljava/lang/String;)V`) declared by each class
of the jar that KS4's sentence makes a modeled exception class, read at each pin through the lifter's own function on a class path of
the pinned jar alone and never from a list; so that a trusted constructor, its code and its class's initializer are in the reach and
its counts whenever the lifter trusts it and the pinned JVM runs it. And the render stops when a root uses an argument whose declared
type is not a final class other than by an `aload` of its slot directly followed by `ifnull` or `ifnonnull`, or writes that slot (a
constructor root's receiver excepted), so that no object the caller chooses reaches a call inside a trusted call. Where a name comes
from is KU3's rule for the pinned JVM's application loader in the program's run: a class-path application with the tool's permitted
JVM arguments, so its boot layer is the default one (JEP 261), whatever JVM options the renderer itself was started with; and each
class of the jar that G reads must be one that this program's JVM derives and links (KU3), whatever the renderer's options and
however it was launched (round 4: a main jar's manifest is part of the launch, and no input argument shows it). Round 5: the JVM that
links is a child of the program's run's form, so what it reads is the pinned java's (java.home's, which the CLI checks before any
command) under no configuration but the one the renderer gave it; its outcomes reach the render as they are.

**Run.** `tests/fixtures/review/M6-T2d-f1/run.sh [<repo root>]`; the gate runs it (about 38 CPU s alone, W23.0 s: javac, one probe JVM,
eight child JVMs of Witness2df1, eighteen of the CLI's `jdk-closure` with `-cp` and six with `-jar`, two of Form2df1, and the link
children these start). It needs `java` and `javac` (the pinned JDK 21) and the CLI's install (`bin/achates --version` builds it): the tools
compile against its `jdkclosure`, `lift`, `ir`, `kotlin`, `kotlin-metadata-jvm` and ASM jars, and its one `kotlin-stdlib` jar is the
jar the CLI renders and, on the probe's class path, the jar the lifter's `KotlinPin` reads as the pinned library. No file carries the
fixture marker: the judged artefacts are the branch's roots and renders on the jars the probe writes (`build`-free: a `mktemp`
directory). `reads`: `cli`, `docs/ir-spec.md` (KS4's five classes, L29's signatures), `docs/jdk-model-closure.txt` (the reach lines). Sections 6
to 8 also read the repo's `versions.toml` (the CLI's `--versions`): `reads` names it, and `cli`'s install key hashes it as well.

| File | What it is |
|---|---|
| `run.sh` | Builds the class path from the install, compiles `tools/`, runs `Probe2df1`; exit 0 when no check fails and at least 97 pass. |
| `tools/Probe2df1.java` | The checks below, in package `achates.jdkclosure` (the branch's `LibraryRoots`, `ModelRoots`, `KotlinReach`, `ClosureListing` and `JdkImage.withKotlin(jar, same)` are package-private). Plants are written with ASM from the pinned jar's entries; each planted class is first defined and verified on the pinned JVM (`verified`), so a plant that the JVM refuses proves nothing. `Sentence` is the reviewer's own reading of 2.6.1's sentence: a class of the library is a name the pinned JVM's application loader reads from the jar (KU3: not `java/`, not a package of the boot layer); the chain through such classes to one of the twelve predefined classes; each chain class's constructors of the two descriptors with L35's trivial code; clean (no `fillInStackTrace()Ljava/lang/Throwable;`; each constructor links to the superclass constructor it calls). |
| `tools/Witness2df1.java` | The pinned JVM's own behaviour in a child JVM whose class path starts with a planted jar: `make` resolves names by the application loader, makes one of each, prints where each class and its superclass came from; `n9` calls `Intrinsics.checkNotNull(Object)V` with an object of the program's class whose `toString` prints a line; `row46` calls `kotlin.UnsignedKt.uintCompare(1, 2)` and prints what it returned or threw (round 3). |
| `tools/Agent2df1.java` | Section 8's agent (round 4), not run by itself: a main jar's `Launcher-Agent-Class`. When a class loader other than the JDK's defines a class, it exports `java.base`'s `sun.security.util` to that loader's unnamed module (`Instrumentation.redefineModule`), what `--add-exports=…=ALL-UNNAMED` gives such a loader. The probe copies its class file into the main jar. |
| `tools/Form2df1.java` | Section 9's tool (round 5), in package `achates.jdkclosure`, run by the probe in JVMs of its choosing: `form` links one plain class through the branch's `LinkProcess` and prints the running child's executable, command line, option variables and working directory as `/proc` shows them, then its status once closed; `home` prints the JVM's `java.home` and input arguments. |
| `tools/plants.py`, `tools/plants.sh` | By hand, not in the gate: the set's power on mutants of the branch's `frontend/jdkclosure` and the candidate repairs (round 1 `fix-F1` and round 2 `fix-F2`, now the branch's code; round 3 `fix-F3`, retired in round 4; round 4 `fix-F4`), below. A probe that ends without its summary line counts as a FAIL line of its own (round 2). |
| `tools/byhand/o45.sh`, `PlantO4.java`, `PlantO5.java`, `CallO4.java` | By hand, not in the gate (`run.sh` compiles `tools/*.java` only): round 2's observations O4 and O5 (`docs/reviews/M6-T2d-f1.md`), two planted copies of the jar whose row 46 calls into a module outside the default boot layer (O4) or into the jar's own fresh class in a boot-layer package (O5), rendered by the CLI under the default renderer and under the boot layer that changes the outcome; an optional class dir (a candidate repair) goes first. Since round 3 section 6 checks the same two forms in the set; `o45.sh` stays as the by-hand form. |
| `tools/byhand/o8.sh`, `O8.java` | By hand, not in the gate: round 4's observation O8 (`docs/reviews/M6-T2d-f1.md`), outside this task's paths. The trusted lifter's own link check (`JvmVerifier.link`, package `achates.lift`) on a class extending `sun/security/util/Cache`, once on a class path and once launched from a main jar whose manifest has `Add-Exports: java.base/sun.security.util`: on the class path `NOT_LINKED` (`IllegalAccessError`) with no measurement problem; from the main jar, R1's launch-frame measurement problem and a `TOOL` link, since M12-T2b's launch frame check reads the manifest's export as state (`docs/reviews/M12-T2b.md`, the O8 gap closed). |

**Checks** (61 on `87e097fe9`: 58 ok, 3 FAIL, all F1. 66 on `1e7261eee`: 64 ok, 2 FAIL, both F2; F1's three lines are ok. 82 on
`a84636ae7`: 79 ok, 3 FAIL, all F3; F2's two lines are ok. 88 on `0012400da`: 83 ok, 5 FAIL, all F4; F3's three lines are ok. 97 on
`4f2b98f7a`: 97 ok; F4's five lines are ok).
1. *The pinned jar.* The texts name KS4's five classes and L29's four signatures; the listing's KS4 constructors are the nine that the
   five declare; the lifter's function on the lifter's own index of the pinned jar (`ClassPath.of`, a platform element by its bytes),
   asked about all 994 classes, models those five; the reviewer's reading gives the same; `ModelRoots.reach(image)` is the twenty; the
   fresh reach lines equal `docs/jdk-model-closure.txt`'s 224; N9 at the pin by the reviewer's reading: the only open arguments are
   L29's first arguments, each used as `aload_0; ifnonnull`, and every other reference argument is a `String`.
2. *Planted KS4 classes* (one jar): a sixth class, an `ldc` constructor, an abstract class and its subclass, a private constructor, a
   `$` name, a third descriptor beside a trivial `()V`, a subclass of a pinned modeled class, a package-private class and a class
   with an initializer are rooted (eleven constructors); a subclass of `AssertionError`, a `fillInStackTrace` override and its
   subclass, a subclass of a package-private class of another package, a constructor with a handler, a non-ASCII name, a
   `META-INF/` class and a jar copy of `javax/swing/JButton` are not. The function on the jar's bytes alone models exactly the rooted
   owners; the reach counts the initializer's `Class.forName`. Names the application loader never reads from the jar (`javax/swing/`
   absent from the image, `java/lang/`, the unnamed package): the render stops. *Observation O1* is pinned here: the reviewer's
   reading also models a class with two instance fields named `a`, which the function refuses (`World.canWrite`); KS4's sentence
   does not say "that can be written". Nothing trusted is left out (the lifter does not model it either).
3. *F1: a name that an image module outside the boot layer also holds.* `jdk.jcmd` is in the image and not in the boot layer of a
   class-path application (this probe's, the CLI's, the program's). The jar gets `sun/tools/jps/Jps` (a modeled exception: extends
   `RuntimeException`, trivial `()V`, a `<clinit>` that prints and calls `Class.forName`) and `kotlin/review/ShadowChainException`
   extending it. The function on the jar alone and the reviewer's reading model both; the pinned JVM (Witness `make`) defines
   `sun.tools.jps.Jps` from the jar, runs its `<clinit>` and `<init>()V`, and gives `ShadowChainException` that superclass. Control
   (a jar of its own): a fresh name in `sun/tools/jps` is rooted. **FAIL (a)**: `LibraryRoots` skips `sun/tools/jps/Jps`
   (`!image.isJarClass`: `JdkImage.header` reads the image's `jdk.jcmd` class first), so its constructor is no root and the render
   does not stop. **FAIL (b)**: the root `ShadowChainException.<init>()V` is in the reach, but the reach walks the image's
   `Jps.<init>()V` (`reach image sun/tools/jps/Jps#<init>()V`) and never the jar's code or `<clinit>`. **FAIL**: the CLI's whole render
   on that jar passes with `reflective-loaders=0`, while a trusted constructor's initializer runs `Class.forName` on the JVM.
   Since `1e7261eee` all three are ok: `JdkImage.header` stops (`jar class that the image's module jdk.jcmd (outside the boot layer)
   also holds: sun/tools/jps/Jps`).
4. *N9 on forms the builder did not plant* (one jar, synthetic roots through `KotlinReach.render`): stops for `goto` to the test, a `nop`
   before it, `monitorenter`, a string concatenation (`invokedynamic`), `checkcast`, `instanceof`, `dup`, `swap`, a write after the
   test, `areturn`, `putstatic`, `athrow`, a `[I` used, an enum with constant bodies (not final), a sealed class, an interface, a
   non-final owner's receiver, a constructor's used `Object` argument, a v49 `jsr` whose return address is stored in the argument's
   slot; no stop for the plain test, a label between the `aload` and the test with another path jumping there, two tests, a test in
   a handler's range, a `[I` tested, a final enum, a record, a final owner's receiver, a constructor's receiver used and its argument
   tested, a v49 subroutine that tests the argument. *Observation O2*: a `synchronized` instance root of a non-final class that
   loads nothing does not stop (the monitor runs no code; no root of the exact lists is an instance method other than a
   constructor).
5. *N9 on L29's own `checkNotNull(Object)V`*: with `aload_0; invokedynamic makeConcatWithConstants; pop` before its code, the reach
   and the CLI's whole render stop with `caller's object (N9): … uses its argument 0 …`, and the pinned JVM (Witness `n9`) runs the
   program's `toString` inside that call; written as two null tests it renders the pin's reach lines.

6. *F2 (round 2): the boot layer that F1's stop reads is the renderer's own.* The stop asks `JarLinker.allowsJarClass`, whose boot
   packages are `ModuleLayer.boot()`'s, the layer of the JVM that renders. The program's is a class-path application's default layer:
   the probe computes it from the image's modules alone (JEP 261: the system modules that export a package to everyone and lack
   `ModuleResolution`'s do-not-resolve flag, resolved and bound) and checks that it is this probe's own (62 modules, without
   `jdk.jcmd` or `jdk.incubator.vector`). Then the CLI's own `jdk-closure` (`achates.cli.Main` from the install, section 3's shadow
   jar in the `kotlin-stdlib` jar's place, `--versions` the repo's) runs in child JVMs with four boot layers: the default and
   `--limit-modules=java.se` (controls: the render stops on `sun/tools/jps/Jps`); **FAIL** `--add-modules=jdk.jcmd` and **FAIL**
   `--add-modules=ALL-SYSTEM`: exit 0, `reach counts … reflective-loaders=0`, no root `sun/tools/jps/Jps#<init>()V`. The install's
   start script passes `JAVA_OPTS` and `ACHATES_OPTS` to that JVM, and the gate exports `JAVA_OPTS`; nothing in `jdk-closure` checks
   them (`verifyPin` reads the version and vendor only), while the lifter's link check refuses such a JVM
   (`ConstantExtraction.permitted`). At the pin all four renders equal `docs/jdk-model-closure.txt`. Since `a84636ae7` both lines are
   ok (`ProgramBootLayer`).
   *Round 3 additions.* The branch's `ProgramBootLayer` answers as this probe's default `ModuleLayer.boot()` for every module (62),
   package (770), export to everyone and to each module, and read. Round 2's O4 and O5 (by hand then; in F2's repair by the person's
   answer): row 46 first calls `jdk/incubator/vector/VectorShape.preferredShape()` (O4) or the jar's fresh `sun/misc/ReviewFresh.m()V`
   (O5); the pinned JVM throws `NoClassDefFoundError` for both, and the CLI stops with the default layer's stop (`class inaccessible`;
   `jar fallback forbidden`) under the default renderer and under `--add-modules=jdk.incubator.vector` (O4) or
   `--limit-modules=java.se` (O5). Six checks, all ok on `a84636ae7`.
7. *F3 (round 3): the link that G's jar classes get reads the renderer's own boot layer, its exports and its classes.* KU3: "Each
   class of the jar that G reads for a row … must be one that the pinned JVM derives and links … A failed resolution, access,
   derivation or link stops the render." `JarLinker.link` defines the jar class in the renderer's JVM, under the platform loader, so
   the superclass access check and the final check read that JVM's boot layer. Two plants: row 46 first calls the jar's fresh
   `kotlin/review/ExportSub.m()V` (a bare return), `ExportSub` public abstract and extending (a) `sun/security/util/Cache` (public, not
   final; `java.base` exports `sun.security.util` to named modules only) or (b) `sun/misc/Unsafe` (public final, `jdk.unsupported`).
   Controls: the pinned JVM's class-path run of row 46 throws `IllegalAccessError: superclass access check failed` (a) and
   `IncompatibleClassChangeError: … cannot inherit from final class sun.misc.Unsafe` (b); the default renderer stops (`pinned JVM
   cannot derive or link jar class: kotlin/review/ExportSub`) for both. **FAIL** `--add-exports=java.base/sun.security.util=ALL-UNNAMED`
   and **FAIL** `--add-opens=…` (a): exit 0, `verdict 46 admitted`. **FAIL** `--patch-module=jdk.unsupported=<dir>` (b), the dir
   holding the image's `Unsafe` without `ACC_FINAL`: exit 0, `verdict 46 admitted`. Control (c) pins the repair's change beyond
   round 2's `fix-F2` (the linker no longer asks its parent first for a name outside the program's layer): `ExportSub` implements
   `jdk/incubator/vector/VectorOperators$Associative` (public, not sealed, in a module the default layer leaves out); the pinned JVM
   throws `NoClassDefFoundError`, and the CLI under `--add-modules=jdk.incubator.vector` stops (ok). Since `0012400da` the three lines
   are ok: the render stops naming the option (`jdk-closure renders only in a JVM whose input arguments are all on its allow-list`).
8. *F4 (round 4): the launch that the input arguments do not show, a main jar's manifest.* F3's repair reads
   `RuntimeMXBean.getInputArguments()` (the command line, argfiles, `JAVA_TOOL_OPTIONS`, `JDK_JAVA_OPTIONS`, `_JAVA_OPTIONS`, a
   `VMOptionsFile`'s lines). The launcher keeps `-jar` for itself: `java -jar <main jar>` reads the main jar's manifest, whose
   `Add-Exports` and `Add-Opens` export or open a package of a boot-layer module to every unnamed module, and whose
   `Launcher-Agent-Class` starts an agent before the main class. None of them is an input argument. The CLI's own `jdk-closure` renders
   section 7's plant (a) (`ExportSub` extends `sun/security/util/Cache`; the pinned JVM's class-path run throws `IllegalAccessError`,
   section 7's control (a)) in child JVMs started as `java -XX:ActiveProcessorCount=1 -XX:+UseSerialGC -XX:-UsePerfData -jar <main jar>
   jdk-closure --versions <repo>/versions.toml`, every option on the list; the main jar holds a manifest (`Main-Class: achates.cli.Main`,
   `Class-Path`: the CLI's class path as `cliRender`'s, file URIs) and, for the agent, `Agent2df1.class`. Control: a manifest with
   `Main-Class` and `Class-Path` only stops at the link (ok). **FAIL** `Add-Exports: java.base/sun.security.util`, **FAIL**
   `Add-Opens: java.base/sun.security.util`, **FAIL** `Launcher-Agent-Class: Agent2df1`: exit 0, `verdict 46 admitted`. Two more launches
   of the `Add-Exports` jar pin that the launch's own words are no reading of the launch: **FAIL** with `-jar <main jar>` in an argfile
   (`java @<file>`; the process's command line then shows `@<file>`, not `-jar`), and **FAIL** with
   `_JAVA_OPTIONS=-Dsun.java.command=achates.cli.Main` (the JVM leaves `-Dsun.java.command`, `-Dsun.java.launcher` and
   `-Djava.class.path` out of its input arguments, so the property then names a main class): exit 0, `verdict 46 admitted`.
   Since `4f2b98f7a` the five lines are ok: the render stops at the link of `kotlin/review/ExportSub` in the link child.
9. *The link child (round 5, F4's repair).* The branch links G's jar classes in a child JVM (`LinkProcess`, `LinkChild`): the
   renderer's `java.home/bin/java`, three listed options, `-cp` the code sources of `LinkChild` and ASM, the main class, the three
   option variables removed, a fresh empty working directory; one reply line per request on its standard output. (a) The person's rule
   of round 4 stays though no link reads the renderer's JVM now: the CLI under `--add-exports=java.base/java.lang=ALL-UNNAMED` (an
   argument off the list that changes nothing a render reads) exits 2 naming it. (b) The child's java is `java.home`'s, not a `java`
   first on PATH. Control: a script that relaunches the child as `java -jar <main jar>` (manifest: `Main-Class` `LinkChild`, `Class-Path`,
   `Add-Exports: java.base/sun.security.util`), used as a `LinkProcess` launch, links `ExportSub` (extends `sun/security/util/Cache`),
   which a `JarLinker` in this probe's JVM cannot; the CLI on section 7's plant (a) with that script first on PATH stops at the link.
   (c) The launch can set `java.home` with no input argument: `java -XXaltjvm=<dir>/lib/server`, `<dir>` JDK-shaped (a copy of
   `libjvm.so`, every other entry a link to the pinned home, `bin/java` the script) gives `java.home` = `<dir>` and only the listed
   input arguments (control, `Form2df1 home`); the CLI launched so stops before it renders (`JDK_IMAGE_MISMATCH … process-image-inconsistent`:
   `achates.verify.JdkImage.checkedTool`, M6-P1-f1, which the child's "pinned java" rests on). (d) The child's own form, from a JVM whose
   environment sets `JAVA_TOOL_OPTIONS`, `JDK_JAVA_OPTIONS` and `_JAVA_OPTIONS` to listed arguments and whose working directory holds
   `.hotspotrc` and `.hotspot_compiler` (`Form2df1 form`): the command line is `java.home/bin/java` (by `/proc/<pid>/exe` too), listed
   options, `-cp <path>`, `achates.jdkclosure.LinkChild`, no `-jar`, `@` or `--` option; the environment holds none of the three and
   keeps `PATH`; the working directory is empty, not the renderer's, and gone once the child ends with status 0. (e) Eighteen requests
   to one child and to one `JarLinker` in this probe's JVM, over names that hold a forged reply line (`\n` `MARK` `0\tok\n`, the first
   request), tabs, line ends, backslashes, NUL, U+2028/U+0085, a non-BMP letter and a lone surrogate, with a link that fails by each of
   `IllegalAccessError`, `IncompatibleClassChangeError`, `ClassNotFoundException`, `NoClassDefFoundError` (a missing superclass, a wrong
   name), `ClassCircularityError`, `UnsupportedClassVersionError`, `ClassFormatError`, `VerifyError` and `SecurityException`: every
   outcome, message (identity hashes and UTF-8's replacement of a lone surrogate set aside) and cause class is the same, and the child
   ends with status 0. Nine checks, all ok on `4f2b98f7a`.

**Power** (`tools/plants.sh`, by hand; `none` = the branch: in round 1 its 3 FAIL lines were F1, in round 2 its 2 were F2, in round 3
its 3 are F3). Each plant must add a FAIL line:
`roots-five` (the list of five classes again), `roots-no-string`, `roots-all` (every jar class's constructors), `no-n9`,
`n9-next-any`, `n9-skip-to-test`, `n9-final-any`, `n9-receiver-exempt`, `n9-ctor-exempt`, `n9-arrays-closed` (round 1: 5, 8, 8, 21,
19, 6, 20, 1, 1, 1 new lines). KotlinReach's write branch made dead is no plant: a store or `iinc` of the slot is also a use other
than the test, and stops by that clause. Round 2's plants: `revert-F1` (the branch's stop in `JdkImage.header` taken out) and
`roots-image-names` (round 1's `naive-F1`, a plant now that the skip is reached only for `java/` and boot-layer names).
Round 1: `naive-F1` (rooting a jar class whose name the image holds, without the skip) clears none of F1's lines (the reach then walks the
image's class) and adds two (the `javax/swing` and `java/lang` names are then rooted, where the branch stops). `fix-F1` (`JdkImage.header` stops on a jar class that an image module outside the boot layer also holds and that the
application loader reads from the jar: not `java/`, no boot-layer package) clears all three and adds none (61 ok); `review/M6-T2d`
gives the same 216 lines with it. Round 2: the branch holds `fix-F1`'s condition (`plants.py` keeps it under `RETIRED`).
`fix-F2` (`JarLinker`'s boot packages computed as section 6 computes the default layer, never `ModuleLayer.boot()`) clears F2's two
lines and adds none (66 ok); with it the CLI renders the pin equal to `docs/jdk-model-closure.txt` under all four boot layers.
Round 3 (`plants.sh`, 5m21, exit 0; every earlier plant with its earlier count): `revert-F2` (JarLinker's boot packages back on the
renderer's `ModuleLayer.boot()`) 4 new lines, `revert-O4` (N10's access for the jar back on it) 1, `linker-parent-first` (the
linker asks its parent first again) 1. `plants.py` keeps `fix-F2` under `RETIRED`. `fix-F3` (`JarLinker.link` stops, once per JVM,
when a module that both layers hold exports a package to an unnamed module that the program's layer does not export, or when the JVM
was started with `--patch-module` or `--upgrade-module-path`) clears F3's three lines and adds none (82 ok); with it the CLI renders
the pin equal to `docs/jdk-model-closure.txt` under the default layer, `--limit-modules=java.se`, `--add-modules=jdk.jcmd`,
`--add-modules=ALL-SYSTEM` and `--add-opens=java.base/java.lang=ALL-UNNAMED`, and stops under `--add-opens=java.base/sun.nio.ch=ALL-UNNAMED`.
Round 4 (`plants.sh` in two halves of nine, 4m10 and 4m11, both exit 0; every earlier plant with its earlier count): `revert-F3`
(the branch's two `RendererArguments.require()` calls taken out) 3 new lines, `module-option-any` (the module options' pattern
widened to any `--<name>=<value>`) 3. Taking out the call in `JarLinker.link` alone is no plant: the CLI reaches a link only through
`ClosureListing.render`, which calls first. `fix-F3` is retired (the branch's `RendererArguments` replaced its form; its text no longer
applies). `fix-F4` (`JarLinker.link`, after the class is linked, stops when a module that the program's layer holds exports a package to
the linker's unnamed module that the program's layer does not export: what the link read, read after it, so an agent that acts during
the link is seen) clears F4's five lines and adds none (88 ok); with it the CLI renders the pin equal to `docs/jdk-model-closure.txt`
under the default layer, `--add-modules=jdk.jcmd`, `--limit-modules=java.se` and `--add-modules=ALL-SYSTEM`.
Round 5 (`plants.sh` in two halves of eleven, 4m40 and 4m54, both exit 0; round 4's plants with their counts but where the link's place
changed them: `revert-F2` 3 (was 4: the child's own layer is the default one), `revert-F3` 1 and `module-option-any` 1, both now section
9 (a), since a renderer argument no longer reaches a link): `revert-F4` (KotlinJar holds a `JarLinker` again: the link in the renderer's
JVM, round 4's code) 5 new lines, F4's; `child-java-from-path` (the child is the `java` first on PATH) 2; `child-env-kept` 1;
`child-cwd-kept` 1; `child-args-export` (the child gets `--add-exports=java.base/sun.security.util=ALL-UNNAMED` and `JarLinker` no
`require()`) 10; `no-escape` (`LinkChild.escape` returns its field) 1. `linker-parent-first` adds none (0 new lines, alone, 48 s): an
equivalent mutant now, kept under `EQUIVALENT`. `fix-F4` is retired: the branch repaired F4 in another form.
