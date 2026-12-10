status: approved

# M6-T2d-f1 — review request (the reviewer step)

**Diff range:** `main...M6-T2d-f1` (builder, 2026-10-23, lane L2). `main` has the merges of M6-T2d (`4cf7bbbab`) and M6-T4c
(`bb2d3a90b`), checked first. Paths: `frontend/jdkclosure` (untrusted), `docs/testing.md` section 7's row for the closure step,
`docs/notes/m6-t2d-f1.md`, `STATUS.md`. No trusted path, no fixture, no golden, no `docs/promise/**`. `docs/jdk-model-closure.txt`
keeps its bytes (34162).

**What it implements**
- `plan/M6-tasks.md`, "M6-T2d-f1": the roots by the texts' own forms, the caller's objects, the module tests.
- `docs/decisions.md`, "M6-T2a-wording", item 2 (KS4's constructors read from the sentence; the fallback is **not taken**, because
  `frontend/lift` has the function) and item 4's N9 (the rule).
- `docs/ir-spec.md`: 2.6.1 "Kotlin library exceptions (KS4)" (the sentence the function applies), L35 (the two descriptors),
  L29 (the four signatures) and 7.2 (the reach's roots, N12, and the stop for the caller's object).
- KU1 (the seven K rows), as exact lists in `ModelRoots.kotlin()` and `ModelRoots.l29()`.

**The change, in six lines**
1. `LibraryRoots.constructors(image)`: for each class of the jar (not shadowed by the image) it calls the lifter's
   `LibraryExceptions.modeled(ClassPath, binaryName)` on a class path of the jar alone (`ClassPath.ofClasses(bytes, every name)`,
   the bytes that `KotlinJar` hashed and parsed); the roots are the constructors of `()V` and `(Ljava/lang/String;)V` that a modeled
   class declares. Nine at the pin, from five classes; the list of the five is gone.
2. `ModelRoots.reach(JdkImage)` = `kotlin()` + `l29()` + `LibraryRoots.constructors(image)`: twenty at the pin.
   The no-argument `reach()` is removed.
3. `KotlinReach.callerObjects(root)` (N9), before each root joins the reach: an argument typed by an array or a class that is not
   final may be used only by `aload <slot>` directly followed by `ifnull`/`ifnonnull`, and its slot may not be written
   (`xstore`, `iinc`, a wide store covering it); a constructor root's receiver is exempt; another instance root's receiver is an
   argument typed by its owner; a root with no code and an open argument stops. The stop is an `IOException`
   (`caller's object (N9): <root> …`, so `JDK_CLOSURE_UNRESOLVED`).
4. `KotlinJar.bytes` keeps the root entries' bytes (the same ones hashed and parsed); `JdkImage.withKotlin(jar, same)` is a
   package-private factory for module tests (one hash of `lib/modules`).
5. `frontend/jdkclosure/build.gradle.kts`: `implementation(project(":frontend:lift"))`, and the committed listing as a declared test
   input (`achates.closure.listing`, `PathProperties`, as `lift` passes the spec).
6. `LibraryRootsTest` (17 tests) and one line of `ClosureListingTest`; `docs/testing.md` section 7's row.

**Acceptance on this lane** (`docs/notes/m6-t2d-f1.md`, section 4): the module tests; two fresh `jdk-closure` renders equal
and equal to `docs/jdk-model-closure.txt`; `jdk-closure --check` exits 0. No gate on this lane; one gate on lane T after this step.

**For the reviewer step**
- *The roots against 2.6.1's sentence and the lifter's function*: `LibraryRootsTest.theListingReadsTheJarAloneAsTheLiftersIndexReadsThePinnedJar`
  asks the function on `ClassPath.of(List.of(pinnedJar))` (the lifter's own index, the jar a platform element by its bytes) for
  every class of the jar and compares with the listing's view. A planted copy cannot be a platform element in the lifter's own
  index (not the pin's bytes), so the listing reads planted copies through the in-memory path; that choice is the thing to attack.
- *N9 on plants and on forms not planted here*: the builder's plants are eight misuses of L29's signatures in two jars, a `String`
  passed on, and synthetic shapes (interface, non-final class, arrays, wide slots, receivers, abstract methods). Forms to try:
  a root whose slot is read through `ALOAD` after a `GOTO` that skips the null test; an `ifnull` whose label sits between the
  `aload` and the test; a root that is `synchronized` on its argument (`monitorenter` needs a load); a bridge or lambda root;
  a root whose argument is an enum or a record (final or not).
- *The sets*: `review/M5-T2d` is unchanged (568 ok). **`review/M6-T2d` does not compile** against this branch
  (`tools/Probe6d.java:206` calls the removed `ModelRoots.reach()`; `run.sh` and `tools/plants.sh` have no `lift`, `ir`, `kotlin`,
  `kotlin-metadata-jvm`, `asm-analysis` on the class path). With those two edits in a scratch copy it gives 212 ok, 0 FAIL
  (`docs/notes/m6-t2d-f1.md`, section 5). They are the reviewer's to make; the lane-T gate cannot be green before.
- *Text*: `docs/ir-spec.md` 7.2's "Until it merges, the listing writes out the nine constructors" is past tense after this
  merge; it is the trusted builder's text, not edited here.

## Round 1 (the reviewer step): rejected

Reviewer, 2026-10-23, lane L2 (cores 9,11), on `87e097fe9` (the builder's `07025a4be`, `08ddde9b1`; builder-trusted's `87e097fe9`;
`main` = merge base `bb2d3a90b`). Checked first: this request is committed with `status: requested`, and builder-trusted's line
"M6-T2d-f1 builder-trusted, 7.2's transitional sentences brought to the branch; the reviewer step next" is in `STATUS.md` (`87e097fe9`).
Read: `plan/M6-tasks.md` "M6-T2d-f1"; decision "M6-T2a-wording" (items 2, 4's N9, 6); `docs/ir-spec.md` 2.6 (words, "Held and not
claimed"), 2.6.1's KS4, L29, L35 (trivial constructors, clean chain), 7.2 (KU3, the listing paragraph); `frontend/lift`'s
`LibraryExceptions`, `World.libraryException`, `ClassPath.ofClasses`; then `git diff main...M6-T2d-f1` (product paths: `frontend/jdkclosure`,
`docs/ir-spec.md` 7.2's two sentences, `docs/testing.md`'s row). No trusted path, no golden, no `docs/promise/**`, no new `assumes` word.

**Property.** The reach the listing renders is that of every call the tool trusts in the standard library: the seven K rows and L29's
four signatures as exact lists, and the constructors of L35's two descriptors declared by each class of the jar that the lifter's KS4
function models on a class path of the jar alone (never a list), so that a trusted constructor, its code and its class's initializer are
in the reach and its counts whenever the lifter trusts it and the pinned JVM runs it; and the render stops when a root uses an argument
whose declared type is not a final class other than by an `aload` of its slot directly followed by `ifnull`/`ifnonnull`, or writes that
slot (a constructor root's receiver excepted).

### F1: a jar class whose name an image module outside the boot layer also holds is read from the image

`JdkImage.header` reads a name from any module of `jrt:/` first, and `isJarClass` is false for such a name. A class-path application's
boot layer (the CLI's, this probe's, the program's) leaves seven image modules out: `jdk.jcmd`, `jdk.hotspot.agent`,
`jdk.incubator.vector`, `jdk.internal.vm.ci` and three without packages. For a name in one of their packages, KU3's rule ("any other
name from the jar's root entries"), the lifter's function (`World.known` asks the system loader's `jrt` resources, which hold only the
boot layer's modules, then the class path) and the pinned JVM's application loader all read the **jar's** class. The listing reads the
image's. The fixture is `review/M6-T2d-f1`, section 3: the pinned jar plus `sun/tools/jps/Jps` (jdk.jcmd has a class of that name),
a modeled exception (`RuntimeException`, trivial `()V`, a `<clinit>` that prints and calls `Class.forName`), and
`kotlin/review/ShadowChainException` extending it. Both are modeled by `LibraryExceptions.modeled` on the jar's bytes alone and by the
reviewer's reading of the sentence. The pinned JVM (`tools/Witness2df1.java`, a child JVM with the jar first on its class path)
defines `sun.tools.jps.Jps` from the jar, runs its `<clinit>` and `<init>()V`, and gives `ShadowChainException` that class as its
superclass.
- **(a)** `LibraryRoots.constructors` skips the class (`if (!image.isJarClass(internal)) continue; // the image wins even for a
  duplicate jar name`). So `sun/tools/jps/Jps#<init>()V` is no root and the render does not stop. That is the omission decision
  "M6-T2a-wording" item 2 names ("trusted code that the list leaves out of the reach, together with its initializer and its census"),
  and the plan's "for each class of the pinned jar that the lifter's KS4 function models …, the roots are the constructors …".
- **(b)** The root `ShadowChainException.<init>()V` is in the reach, but its `invokespecial` resolves in the image:
  `reach image sun/tools/jps/Jps#<init>()V`. The jar's `Jps.<init>()V` and its `<clinit>` are never walked.
- The CLI's whole render on that jar (`ClosureListing.render`, the 49 rows) passes with `reflective-loaders=0`, while a trusted
  constructor's initializer runs `Class.forName` on the JVM.
- M6-T2d's round-2 note N10 accepted the image-first reading for G, because G then stops on module access, the sound direction. The
  roots and the reach do not stop. This branch is what makes the reach's roots follow the lifter's reading. Form (b)'s walk is the
  reach's reader, which M6-T2d left in place. Before this branch only a planted body of a fixed root could reach such a name; I missed
  that form in M6-T2d's rounds.

*Repair* (the builder's choice of words). Stop, as N10 already reads it: a name that the image holds in a module outside the boot layer
while the jar holds it too, and that the application loader reads from the jar (not `java/`, no boot-layer package:
`JarLinker.allowsJarClass`), ends the render. The reviewer's candidate is `fix-F1` in `review/M6-T2d-f1/tools/plants.py`, four lines
in `JdkImage.header` before the jar fallback. It clears F1's three lines and adds none: 61 ok, the pinned reach lines and so the
listing unchanged, since no class of the pinned jar is such a name. `review/M6-T2d` gives the same 216 lines with it. Dropping
`LibraryRoots`' skip alone (`naive-F1`) is no repair: the reach then walks the image's `Jps`, and the `javax/swing` and `java/lang`
names below are rooted where the branch now stops.

### What held (no finding)

- *The roots at the pin* (section 1). The listing's KS4 constructors are the nine that the text's five classes declare. The function
  on the lifter's own index of the pinned jar (`ClassPath.of`, a platform element by its bytes), asked about all 994 classes, models the
  same five. So does the reviewer's own reading of the sentence (`Sentence`: KU3's source rule, the chain to a predefined class through
  the library, L35's trivial code for the two descriptors, a clean chain and links). `ModelRoots.reach(image)` is the twenty, and the
  fresh reach lines equal `docs/jdk-model-closure.txt`'s 224. By the reviewer's reading the only open arguments are L29's first ones,
  each `aload_0; ifnonnull`, and every other reference argument is a `String`.
- *Planted KS4 classes* (section 2, one jar, every planted class verified on the pinned JVM first). These are rooted, eleven
  constructors in all, and the reach counts the initializer's `Class.forName`:
  - a sixth class;
  - an `ldc` constructor;
  - an abstract class and its subclass;
  - a private constructor;
  - a `$` name;
  - a third descriptor beside a trivial `()V`;
  - a subclass of `KotlinNullPointerException`;
  - a package-private class;
  - a class with an initializer.

  These are not rooted:
  - a subclass of `AssertionError`;
  - a `fillInStackTrace` override and its subclass;
  - a subclass of a package-private class of another package;
  - a handler in a constructor;
  - a non-ASCII name;
  - a `META-INF/` class;
  - a jar copy of `javax/swing/JButton`.

  The function on the jar's bytes alone models exactly the rooted owners. Names the JVM never reads from the jar stop the render:
  `javax/swing/` absent from the image, `java/lang/`, and the unnamed package (which the listing cannot read). Each is the sound
  direction (NoClassDefFoundError, SecurityException; standing condition 1). A fresh name in a non-boot module's package
  (`sun/tools/jps/ReviewFreshException`) is rooted, as it should be.
- *N9* (sections 4 and 5; forms the builder did not plant, on synthetic roots and on L29's own `checkNotNull(Object)V`).
  - These stop:
    - `goto` to the test;
    - a `nop` before it;
    - `monitorenter` (synchronized on the argument);
    - a string concatenation (`invokedynamic`);
    - `checkcast` (a bridge's first instruction);
    - `instanceof`;
    - `dup`;
    - `swap`;
    - a write after the test;
    - `areturn`;
    - `putstatic`;
    - `athrow`;
    - a `[I` used;
    - an enum with constant bodies (no `ACC_FINAL`);
    - a sealed class;
    - an interface;
    - a non-final owner's receiver;
    - a constructor's used `Object` argument;
    - a v49 `jsr` that stores its return address in the argument's slot.
  - These do not stop:
    - the plain test;
    - a label between the `aload` and the test, with another path jumping there carrying the `String`;
    - two tests;
    - a test inside a handler's range;
    - a `[I` tested;
    - a final enum;
    - a record;
    - a final owner's receiver;
    - a constructor's receiver used and its argument tested;
    - a v49 subroutine that tests the argument.
  - On L29's `checkNotNull(Object)V` with a concatenation of its argument, the reach and the CLI's whole render stop
    (`caller's object (N9): …`), and the pinned JVM runs the program's `toString` inside the call. Written as two null tests, the same
    method renders the pin's reach lines.
- *Other angles.* The gate's memo key for the closure row holds the checkout's tree hash, so a change of `frontend/lift` reruns
  it. None of the pin's 104 reach methods reads a static field of a reference type, so no program object reaches a trusted call that
  way at the pin; N9's words speak of arguments only.

**Observations** (no finding, nothing filed against the branch):
- *O1 (text, 2.6.1).* The function also requires the class to be one the IR can write (`World.canWrite`: 2.2's names, no two
  instance fields of one name). KS4's sentence does not say so. Section 2 pins a class with two instance fields named `a`: the sentence
  models it, the function and so the roots do not. Nothing trusted is left out (the lifter does not model it either). A word for 2.6.1
  at its next wording commit ("… a throwable class … that can be written …"), the trusted builder's or the architect's.
- *O2 (N9).* A `synchronized` instance root of a non-final class that loads nothing does not stop. The monitor runs no code. No root
  of the exact lists is an instance method other than a constructor (K rows and L29 are static).
- *O3 (new stops).* `LibraryRoots` asks the lifter's reader (CF1 to CF6) about every class of the jar whose name meets the name rule.
  A jar class it refuses now stops the whole render (`KS4's function stopped on …`), where before only the classes G and the reach read
  could stop it. That is 2.6's one reader and the sound direction. It masked two plants of `review/M6-T2d` (below).

### The sets

- **Filed: `tests/fixtures/review/M6-T2d-f1/`** (new). `run.sh` and `reads` (`cli`, `path docs/ir-spec.md`,
  `path docs/jdk-model-closure.txt`); `tools/Probe2df1.java` (sections 1 to 5 above); `tools/Witness2df1.java`; `tools/plants.py` and
  `tools/plants.sh` (by hand); `README.md`. No file carries the fixture marker, and there is no wall-clock limit, so the set needs no
  `TIMED_REVIEW_SETS` entry. On `87e097fe9`, alone: **61 checks, 58 ok, 3 FAIL (F1)**, W12.0 s, 19.6 CPU s (1-minute load 3.8).
  - *Power* (`plants.sh`, 13m18 at load 17 to 21): `roots-five` 5 new FAIL lines, `roots-no-string` 8, `roots-all` 8, `no-n9` 21,
    `n9-next-any` 19, `n9-skip-to-test` 6, `n9-final-any` 20, `n9-receiver-exempt` 1, `n9-ctor-exempt` 1, `n9-arrays-closed` 1.
  - The write branch made dead is equivalent (a store is also a use other than the test) and is no plant.
  - `fix-F1` clears 3 and adds 0; `naive-F1` clears 0 and adds 2.
- **Brought to this branch: `review/M6-T2d`.**
  - `tools/Probe6d.java` asks `ModelRoots.reach(JdkImage.withKotlin(pinned))`; `run.sh` and `tools/plants.sh` add `lift`, `ir`,
    `kotlin`, `kotlin-metadata-jvm` and `asm-analysis`; `plants.py`'s `revert-F1` is ported to `l29()` and `reach(JdkImage)` (the
    same eleven roots of round 1). Alone, before the additions below: 212 ok, 0 FAIL (W28.8 s).
  - `plants.sh` (10m07): 23 of 25 plants caught. `revert-F2` and `no-wrong-name-stop` showed none, because the branch's lifter reader
    stops `nest52` (CF4: `NestMembers` at 52.0) and `wrong-name` (the class file names another class) first (O3).
  - Two plants, `nest52-unparsed` and `wrong-name-unparsed`, give those forms names that the function's name rule leaves unread (a
    `-`). With them each of the two mutants shows 2 FAIL lines (`plants.sh none no-wrong-name-stop revert-F2`, exit 0), and nothing is
    loosened. Alone: **216 ok, 0 FAIL**, W23.3 s, 29.3 CPU s.
- **Unchanged, alone on this branch:** `review/M5-T2d` **568 ok** (W3.3 s); `review/M6-T2c` **75 ok, 0 failed** (W14.8 s).
- **Not run:** the other `git grep` hits, which do not read the listing's API.
  - `C1-S5-f1` holds a frozen copy of the CLI's build file.
  - `M6-flake7` holds a list of jar names; the install's `lib/` is unchanged.
  - `M2-T1d` and `M5-T8-f1` match in a comment and in expected text.
  - `M5-mutdeep-f2` matches in pinned expected lines and a by-hand tool.
  - `M5-T10b` runs `jdk-closure --help` in a timed set, and nothing timed runs on this lane.

**Next.** The builder repairs F1, in `frontend/jdkclosure`, with a module test. Round 2 reads the repair and reruns the three sets and
both `plants.sh`; `fix-F1`'s FAIL lines must clear. After an approval, the lane-T gate and the merge follow. No gate ran here.

## Round 2 (the builder's repair of F1): requested

**Diff range:** `main...M6-T2d-f1` as before; the repair since round 1 is `13396d9d2..M6-T2d-f1` (builder, 2026-10-23, lane L2). Round 1's
rejection is committed (`13396d9d2`, `status: rejected (round 1)`), checked first. **Implements:** F1's repair as the reviewer stated it,
`docs/decisions.md` "M6-T2a-wording" N10 (the stop, as N10 reads it) and `docs/ir-spec.md` KU3's three clauses (a boot-layer package from
its module alone, `java/` never from the jar, any other name from the jar's root entries). Record: `docs/notes/m6-t2d-f1.md`, section 6.

**What changed (`frontend/jdkclosure` only; no trusted path, no fixture, no golden, no text; the listing keeps its 34162 bytes)**
1. `JdkImage.header`: when a module of `jrt:/` holds the name, the jar's root entries hold it too, and `JarLinker.allowsJarClass(name)`
   (not `java/`, no package of the boot layer), it throws (`jar class that the image's module <m> (outside the boot layer) also holds:
   <name>`). The rule's form, no list of modules or names. The condition is `fix-F1`'s; I read it before writing mine. Every reader goes
   through `header`: `LibraryRoots.constructors`, `KotlinReach`'s constructor (all jar classes), its edges, G's links. Not cached.
2. `LibraryRootsTest` 17 to 25: four tests stop on the shadowing name (roots; a class the sentence does not model; the whole render;
   every module outside the boot layer by the form) and four pin the neighbours (a boot-layer package and a `java/` name: the image's,
   no stop, the pin's reach lines; a name only the image holds; a name only the jar holds, in a package outside the boot layer: rooted;
   a `java/` name only the jar holds: stops as before). The names are derived from the running image, never listed. The first four fail
   on round 1's code (checked by reverting `JdkImage` alone: 4 of 57 tests failed) and pass now.
3. `LibraryRoots`' skip of a name the image wins stays; it is reached now only for `java/` and boot-layer names.

**Run on this lane** (foreground, cores 9,11, no gate): `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` exit 0 before
the first commit; two fresh `jdk-closure` renders `cmp` equal and equal to `docs/jdk-model-closure.txt`; `jdk-closure --check` exit 0;
`review/M6-T2d-f1` **61 ok, 0 FAIL** (W9.7 s), `review/M6-T2d` **216 ok, 0 FAIL** (W23.1 s), `review/M5-T2d` 568 ok, alone and unedited.
Their `plants.sh` and `fix-F1`'s FAIL lines are the reviewer's to rerun.

**Observations from round 1, not mine:** O1 (2.6.1 lacks "that can be written") is the trusted builder's or the architect's wording; O2 is
inert (no root of the exact lists is an instance method other than a constructor); O3 is the one-reader stop, kept.

**Next.** Round 2 reads the repair, reruns the three sets and both `plants.sh`. After an approval, the lane-T gate and the merge follow.

## Round 2 (the reviewer, on F1's repair): rejected

Reviewer, 2026-10-23, lane L2 (cores 9,11), on `1e7261eee` (the builder's repair `13396d9d2..1e7261eee`; `main` = merge base
`bb2d3a90b`). Checked first: this file's first line read `status: requested (round 2)`, committed in `1e7261eee`. Limited to F1's repair
and what followed round 1. Read:
- the repair (`JdkImage.header`, `LibraryRootsTest` 17 to 25, `docs/notes/m6-t2d-f1.md` section 6) against F1's statement and its repair
  paragraph;
- `docs/ir-spec.md` 7.2 (KU3's three clauses, the listing paragraph), 2.6.1's KS4, L29, L35 and N9;
- decision "M6-T2a-wording", items 3 and N10;
- `JarLinker` (`bootPackage`, `allowsJarClass`), `KotlinJar`, `JdkClosureCommand`, the install's start script, `scripts/gate.sh`'s
  `short_jvm` and `ConstantExtraction.permitted`.

The product paths since round 1 are `frontend/jdkclosure` only. There is no trusted path, no golden, no `docs/promise/**` and no new
`assumes` word, and the listing keeps its bytes.

**Property** (round 1's, with KU3's boot layer named). The roots and the reach follow KU3's rule for where the pinned JVM's application
loader reads a name: "a name in a package of a module of the boot layer from that module alone, a `java/` name never from the jar, any
other name from the jar's root entries". A name the jar holds that the listing cannot read so stops the render. "The boot layer" is the
one of the program's run: a class-path application with the tool's permitted JVM arguments, whose boot layer is the default one
(JEP 261), whatever options the renderer itself was started with.

### F1's repair: holds against its statement

- *Section 3.* `review/M6-T2d-f1`'s three FAIL lines are now ok. The roots (a), the chain's reach (b) and the CLI's whole render stop:
  `jar class that the image's module jdk.jcmd (outside the boot layer) also holds: sun/tools/jps/Jps`.
- *The plant.* `revert-F1` (the condition made `false`) brings those three lines back, together with section 6's two controls (5 lines).
- *The rule's form.* Section 2's boot-layer and `java/` names keep their outcomes: a jar copy of `javax/swing/JButton` is not rooted,
  and the fresh `javax/swing` and `java/lang` names still stop. A fresh name in `sun/tools/jps` is still rooted. The pin's listing is
  unchanged.
- *One reader* (by reading). Every reader goes through `header` (`node`, `method`, `isJarClass`, `linkJarClass`). For the jrt image,
  `classes` is filled only there. The stop throws before the two cache lines, so a second ask stops again.
- *Entries `KotlinJar` does not index* (by reading, not run). A root entry under such a name that is a module descriptor (at 53 or
  above) or has no magic leaves the image's class in place. The pinned JVM never defines either from the jar, and the lifter's index
  holds no class there (2.6's module-descriptor sentence, CP4).
- *A smaller renderer layer.* With `--limit-modules=java.se` the render stops on the shadow too (section 6's control).

### F2: the boot layer that F1's stop reads is the renderer's own

`JdkImage.header`'s stop asks `JarLinker.allowsJarClass`. That function's `BOOT_PACKAGES` are `ModuleLayer.boot()`'s packages: the boot
layer of the JVM that renders, not the program's. The renderer's JVM options change it:
- `--add-modules` in `JAVA_OPTS` or `ACHATES_OPTS` (the install's start script passes both);
- the gate's `short_jvm` exports `JAVA_OPTS` with whatever it already held.

`jdk-closure` checks the JDK's version and vendor (`verifyPin`), not its module options. The lifter, by reading, refuses any such JVM:
`ConstantExtraction.permitted` admits no module option, so `JvmVerifier`'s measurement problem makes every link `TOOL`. So the lifter
trusts only under the default layer. In a renderer whose layer holds `jdk.jcmd`, `sun/tools/jps/Jps` counts as a name of a boot-layer
package by the branch's reading. `header` then reads the image's class and does not stop, and F1 is back whole.

- **Fixture:** `review/M6-T2d-f1`, section 6. The CLI's own `jdk-closure` runs in child JVMs: `achates.cli.Main` from the install,
  section 3's shadow jar in the `kotlin-stdlib` jar's place, and the repo's `versions.toml` as `--versions`.
  - Default layer: exit 2, `JDK_CLOSURE_UNRESOLVED: jar class that the image's module jdk.jcmd (outside the boot layer) also holds:
    sun/tools/jps/Jps` (ok).
  - `--limit-modules=java.se`: the same stop (ok).
  - **FAIL** `--add-modules=jdk.jcmd`: exit 0, `reach counts roots=20 methods=104 classes=24 … reflective-loaders=0`, and no root
    `sun/tools/jps/Jps#<init>()V`.
  - **FAIL** `--add-modules=ALL-SYSTEM`: the same.
- *What the JVM does.* The pinned JVM's default class-path run defines the jar's `sun.tools.jps.Jps` and runs its `<clinit>`
  (`Class.forName`) and its `<init>()V` (section 3's witness).
- *The probe's reference.* The section also checks that the default layer, computed from the image's modules alone, is the probe's own:
  62 modules, without `jdk.jcmd` or `jdk.incubator.vector`.
- *At the pin.* All four renderers give `docs/jdk-model-closure.txt`'s bytes, since no class of the pinned jar is such a name. Like F1,
  F2 matters for a changed pin, here rendered by a JVM started with a module option.

*Repair* (the builder's choice of words). Read the program's boot layer, not the renderer's.
- The reviewer's candidate is `fix-F2` in `tools/plants.py`: `JarLinker.BOOT_PACKAGES` becomes JEP 261's default layer, computed from
  the image's modules alone. Take the system modules that export a package to everyone, less those whose `ModuleResolution` attribute
  says do-not-resolve, then resolve and bind them. On this image that gives 62 modules, a default `ModuleLayer.boot()` exactly.
- `fix-F2` clears F2's two lines and adds none (66 ok). With it the CLI renders the pin equal to `docs/jdk-model-closure.txt` under the
  default layer, `--limit-modules=java.se`, `--add-modules=jdk.jcmd` and `--add-modules=ALL-SYSTEM`. It also closes O5 below.
- Refusing to render when the renderer's own layer is not the default would also clear F2. It would change
  `JdkClosureCommandTest.limitedBootLayerStillReadsTheImageWithoutReexecution`, which renders under `--limit-modules=java.se`.

### Observations (outside this round's limit; nothing filed against the branch)

Both are by hand, with `tools/byhand/o45.sh [<fix class dir>]`. Each plants the pinned jar so that row 46
(`kotlin/UnsignedKt.uintCompare(II)I`) first makes one call.

- *O4 (N10's module access, `main`'s code).* `ClosureListing.classAccessible` asks `ModuleLayer.boot()` too.
  - The plant: row 46 first calls `jdk/incubator/vector/VectorShape.preferredShape()`.
  - The default renderer stops (`class inaccessible`).
  - With `--add-modules=jdk.incubator.vector` the render goes on (exit 0). Row 46 is `blocked` there, because that callee's body
    leaves G.
  - The pinned JVM throws `NoClassDefFoundError`.
  - With that callee no wrong admission is shown, and `fix-F2` does not change this.
- *O5 (F5's jar fallback, `main`'s code since M6-T2d's round 3).* The same `BOOT_PACKAGES` decides the fallback.
  - The plant: row 46 first calls the jar's own fresh `sun/misc/ReviewFresh.m()V` (a bare `return`). `sun.misc` belongs to
    `jdk.unsupported`, which is in the default layer.
  - The default renderer stops (`jar fallback forbidden`).
  - Under `--limit-modules=java.se`, the layer `JdkClosureCommandTest` renders under, the render gives `verdict 46 admitted`.
  - The pinned JVM's default class-path run throws `NoClassDefFoundError: sun/misc/ReviewFresh`.
  - That is a wrong admission under a renderer option. `fix-F2` closes it: the render stops under both layers.
  - It is F2's defect in `main`'s rule, outside this round's limit, so I do not file it against the branch. **For the person:** whether
    F2's repair must close O5 too, or O5 becomes a task of its own.

### The sets

- **Filed: `review/M6-T2d-f1`, round 2.**
  - Section 6, five checks (`want` 60 to 65). `reads` adds `path versions.toml`.
  - Plants `revert-F1`, `roots-image-names` (round 1's `naive-F1`, a plant now) and `fix-F2`. `fix-F1` is retired, being the branch's
    code.
  - `plants.sh` counts a probe that ends without its summary line as a FAIL line.
  - `tools/byhand/` for O4 and O5.
  - Before section 6, alone: 61 ok, 0 FAIL (W8.2 s). F1's lines clear.
  - With section 6, on `1e7261eee`, alone: **66 checks, 64 ok, 2 FAIL (F2)**, W14.5 s, 23.9 CPU s (1-minute load 4.7).
  - `scripts/gate.sh --prove-reads M6-T2d-f1` gives the same lines in a copy holding only what the set declares. It exits 1, as the set
    fails.
  - *Power* (`plants.sh`, 2m42, exit 0):
    - round 1's plants, with round 1's numbers: `roots-five` 5, `roots-no-string` 8, `roots-all` 8, `no-n9` 21, `n9-next-any` 19,
      `n9-skip-to-test` 6, `n9-final-any` 20, `n9-receiver-exempt` 1, `n9-ctor-exempt` 1, `n9-arrays-closed` 1;
    - the new plants: `roots-image-names` 2, `revert-F1` 5;
    - `fix-F2` clears 2 and adds 0 (66 ok).
- **`review/M6-T2d`.**
  - Alone: **216 ok**, W19.7 s.
  - `plants.sh` (9m15, exit 1, load 4 to 14): 24 of 25 caught; `jar-first` showed none. With the branch's stop, that plant's
    jar-first read fires the stop on every jar class, so `Probe6d` ends in an uncaught `IOException` after 5 ok lines. `run.sh` fails
    on that (exit 1), but `plants.sh` judged FAIL lines only.
  - `plants.sh` now counts the missing summary line, as above: `plants.sh none jar-first` gives 1 line, exit 0. No check changes.
- **Unchanged, alone:** `review/M5-T2d` **568 ok** (W3.1 s); `review/M6-T2c` **75 ok, 0 failed** (W12.7 s).
- **Not run:** as in round 1.

**Next.** The builder repairs F2 in `frontend/jdkclosure`, with a module test, and O5 too if the person so decides. Round 3, the last
of three, reads the repair and reruns the four sets alone, both `plants.sh` and `o45.sh`. After an approval, the lane-T gate and the
merge follow. No gate ran here; nothing timed ran.

## Round 3 (the builder's repair of F2, O4 and O5 with it): requested

**Diff range:** `main...M6-T2d-f1` as before; the repair since round 2 is `8ddbdb878..M6-T2d-f1` (builder, 2026-10-23, lane L2, cores 9,11).
Round 2's rejection is committed (`8ddbdb878`, `status: rejected (round 2)`), checked first. **Implements:** F2's repair as the reviewer stated
it (the program's boot layer, not the renderer's: JEP 261's default layer, computed from the image's modules alone), `docs/decisions.md`
"M6-T2a-wording" N10 and `docs/ir-spec.md` KU3's three clauses, with "the boot layer" read as the boot layer of the program's run.
Record: `docs/notes/m6-t2d-f1.md`, section 7.

**The reviewer's question, kept** (round 2, "Observations", O5): "It is F2's defect in `main`'s rule, outside this round's limit, so I do
not file it against the branch. **For the person:** whether F2's repair must close O5 too, or O5 becomes a task of its own."

**The answer, recorded.** The operator answers it by the person's standing answer (`docs/notes/person-standing-answers.md`, commit
`8f20f80f`: a "Needs a human" choice that has a recommended option is answered with that option; the reviewer's recommendation is
`fix-F2`, which closes O5): **by class, in this repair: one reading of the program's default boot layer, computed from the image alone,
used by every reader of the boot layer in the listing (F1's stop, F5's jar fallback that O5 names, and `ClosureListing.classAccessible`
that O4 names), none left on `ModuleLayer.boot()`.** O5 is therefore not a task of its own, and O4 (no wrong admission shown with that callee,
but the same reading) is closed by the same reading.

**What changed (`frontend/jdkclosure` only; no trusted path, no fixture, no golden, no promise text; the listing keeps its 34162 bytes)**
1. `ProgramBootLayer` (new): the default boot layer of a class-path run on this image, computed as the JDK does for the default roots
   (system modules that export a package without qualification and are not "do not resolve by default" by their `ModuleResolution`
   attribute, resolved with service binding) from `ModuleFinder.ofSystem()` and `jrt:/` alone. It answers `hasPackage`, `hasModule`,
   `canRead` and `isExported` (to all, to a named module) with `Module`'s meaning. No list of modules or packages.
2. Every reader of "the boot layer" moved onto it: F1's stop and F5's jar fallback (`JdkImage.header` through
   `JarLinker.allowsJarClass`), N10's module access (`ClosureListing.classAccessible`), and the linker's delegation (`JarLinker.loadClass`).
   No `ModuleLayer.boot()` is read in `src/main` (the two remaining hits are comments).
3. **One change beyond `fix-F2`:** `JarLinker.loadClass` no longer asks its parent first for a name outside the default layer. A renderer
   that holds a module outside the default layer would otherwise verify a jar class against that module's class, where the program's
   application loader reads the jar's. In the default renderer the parent finds nothing for such a name, so nothing changes there.
4. Known and kept: a renderer whose own layer lacks a module of the default layer (`--limit-modules=java.se`) cannot load that module's
   classes for the linker, so a jar class depending on one stops (`pinned JVM cannot derive or link jar class`). That is a stop, not an
   admission; the pinned jar needs none.

**Module tests** (`ProgramBootLayerTest`, 9, new; `LibraryRootsTest` 25, its helper now reads the same layer). Child JVMs under no option,
`--add-modules=jdk.jcmd`, `--add-modules=ALL-SYSTEM` and `--limit-modules=java.se` (the task's three), names derived from the running image:
the computed layer equals a default JVM's `ModuleLayer.boot()` (modules, packages, exports, reads) and is the same under each option; each
option really changes the renderer's own layer; F1's shadow, the reverse of F1 (a jar copy of a default-layer class under a limited layer),
O5's fresh name in a default-layer package, O4's callee outside the default layer, the reverse of O4 (a callee inside it under a limited
layer) and the linker's `Y`/`X` each give the default layer's outcome under all four. Applied alone, a mutant that puts the renderer's
own layer behind `ProgramBootLayer` fails 7 of 9, one that makes the linker ask its parent first fails the linker test, and one that puts
`classAccessible` back on `ModuleLayer.boot()` fails the two callee tests. `JdkClosureCommandTest.limitedBootLayerStillReadsTheImage…`
is kept, **its expectation unchanged** (the text gives no other): exit 0, `format achates-jdk-closure/3`, 43 admitted, `invokedynamic=0
reflective-loaders=0`.

**Run on this lane** (foreground, cores 9,11, no gate; load 3.8 to 5.3): `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`
exit 0 (W4m16s) before the first commit; two fresh `jdk-closure` renders `cmp` equal and equal to `docs/jdk-model-closure.txt`;
`jdk-closure --check` exit 0 (49 roots); the same render under `JAVA_OPTS` = `--add-modules=jdk.jcmd`, `--add-modules=ALL-SYSTEM` and
`--limit-modules=java.se` is `cmp` equal too. The reviewer's sets, alone and unedited: `review/M6-T2d-f1` **66 ok, 0 FAIL** (W14.1 s, user
21.4 s; round 2: 64 ok, 2 FAIL), `review/M6-T2d` **216 ok** (W24.3 s), `review/M5-T2d` **568 ok** (W3.9 s). `tools/byhand/o45.sh`: O4 and
O5 both stop (`class inaccessible`; `jar fallback forbidden`) under the default layer and under the layer that changed them. Their
`plants.sh` and `fix-F2` are the reviewer's to rerun; nothing in `tests/fixtures/review` was edited.

**For the trusted builder or the architect, no need:** KU3's "the boot layer" could say "of the program's run" (see notes, section 7).

**Next.** Round 3, the last of three, reads the repair and reruns the four sets alone, both `plants.sh` and `o45.sh`. After an approval, the
lane-T gate and the merge follow. No gate ran here; nothing timed ran.

## Round 3 (the reviewer, on F2's repair with O4 and O5): rejected (the third round)

Reviewer, 2026-10-23, lane L2 (cores 9,11), on `a84636ae7` (the builder's repair `8ddbdb878..a84636ae7`; `main` = merge base
`bb2d3a90b`). Checked first: this file's first line read `status: requested (round 3)`, committed in `a84636ae7`. Limited to F2's
repair, with O4 and O5 as the operator's recorded answer takes them into it, and what followed round 2. Read:
- the repair (`ProgramBootLayer`; `JarLinker`, `JdkImage.header`, `ClosureListing.classAccessible`; `ProgramBootLayerTest`,
  `BootLayerProbe`, `LibraryRootsTest`'s helper; `docs/notes/m6-t2d-f1.md` section 7; `docs/testing.md`'s added sentence) against
  F2's statement and repair paragraph, the recorded answer, and the renderer options and layers that the repair could miss;
- `docs/ir-spec.md` 7.2 (KU3, including its link sentence; the listing paragraph), 2.6.1's KS4, L29, L35 and N9;
- what the lifter trusts of its own JVM: `ConstantExtraction.permitted`, `JvmVerifier.measurementProblem`, and `World.jdkClass` (the
  system loader's `jrt` resources).

The product paths since round 2 are `frontend/jdkclosure` only. There is no trusted path, no golden, no `docs/promise/**` and no new
`assumes` word, and the listing keeps its bytes.

**Property** (round 2's, with KU3's link sentence). The roots and the reach follow KU3's rule for where the pinned JVM's application
loader reads a name. Each class of the jar that G reads for a row is one that the pinned JVM derives and links: "A failed resolution,
access, derivation or link stops the render." "The pinned JVM" and "the boot layer" are those of the program's run: a class-path
application with the tool's permitted JVM arguments, so the default layer (JEP 261), whatever options the renderer was started with.

### F2's repair, O4 and O5: hold against their statements

- *Section 6.* F2's two lines are ok: the CLI stops on the shadow jar under `--add-modules=jdk.jcmd` and `--add-modules=ALL-SYSTEM`.
  `revert-F2` (JarLinker's boot packages back on the renderer's `ModuleLayer.boot()`) brings 4 lines back: F2's two, O5's, and
  section 7's control (c).
- *The layer itself.* A new check asks the branch's `ProgramBootLayer` against the probe's own default `ModuleLayer.boot()`, question
  by question. It agrees on every module (62), package (770), export to everyone, export to each module, and read.
- *O4 and O5, now in the set* (section 6, six checks, ok). Row 46 first calls `jdk/incubator/vector/VectorShape.preferredShape()`
  (O4) or the jar's fresh `sun/misc/ReviewFresh.m()V` (O5). The pinned JVM throws `NoClassDefFoundError` for both. The CLI stops with
  the default layer's stop (`class inaccessible`; `jar fallback forbidden`) under the default renderer and under the option that
  changed it in round 2:
  - `--add-modules=jdk.incubator.vector` for O4, which was `blocked` then;
  - `--limit-modules=java.se` for O5, which was `admitted` then.

  `revert-O4` brings back 1 line. `tools/byhand/o45.sh` gives the same four stops.
- *The change beyond `fix-F2`* (the linker no longer asks its parent first for a name outside the program's layer). Section 7's
  control (c): the jar's class implements `jdk/incubator/vector/VectorOperators$Associative`. The pinned JVM throws
  `NoClassDefFoundError`, and the CLI under `--add-modules=jdk.incubator.vector` stops (ok). `linker-parent-first` brings back 1 line.
- *F1 again.* Section 3's three lines are ok, and `revert-F1` brings back 7.
- *At the pin.* The branch renders `docs/jdk-model-closure.txt`'s bytes under all of these: the default layer,
  `--limit-modules=java.se`, `--add-modules=jdk.jcmd`, `--add-modules=ALL-SYSTEM`,
  `--add-opens=java.base/sun.security.util=ALL-UNNAMED` and `--patch-module=jdk.unsupported=<Unsafe, not final>`.

### F3: the link that G's jar classes get reads the renderer's own boot layer, its exports and its classes

KU3: "Each class of the jar that G reads for a row … must be one that the pinned JVM derives and links, verification included (JVMS
5.3.5, 5.4.1). A failed resolution, access, derivation or link stops the render." `JarLinker.link` (M6-T2d's F6 repair) defines the jar
class in the renderer's JVM, with the platform loader as its parent.
- Since this repair the linker asks the program's layer **which** names go to that parent. But what the parent answers is the
  renderer's own boot layer: the packages its modules export to an unnamed module (the superclass and superinterface access checks),
  and the classes its modules hold (the final check, and the verifier's hierarchy).
- Renderer options change both. The start script passes `JAVA_OPTS` and `ACHATES_OPTS`; `JDK_JAVA_OPTIONS`, `JAVA_TOOL_OPTIONS` and
  argfiles reach the JVM too. `jdk-closure` reads none of them.
- The lifter trusts no such JVM: `ConstantExtraction.permitted` admits none of these options, so every link is `TOOL`. The program's
  run has none of them either.
- So the repair's "every reader of the boot layer reads the program's default layer, … none left on `ModuleLayer.boot()`" misses the
  link. The request lists "the linker's delegation" among the readers moved.

- **Fixture:** `review/M6-T2d-f1`, section 7. Two plants: row 46 (`kotlin/UnsignedKt.uintCompare(II)I`) first calls the jar's fresh
  `kotlin/review/ExportSub.m()V`, a bare return. `ExportSub` is public abstract and extends one of:
  - (a) `sun/security/util/Cache`: public, not final, and `java.base` exports `sun.security.util` to named modules only;
  - (b) `sun/misc/Unsafe`: public final, in `jdk.unsupported`, a default-layer module.
- Controls (ok). The pinned JVM's default class-path run of row 46 throws:
  - (a) `IllegalAccessError: superclass access check failed: class kotlin.review.ExportSub … cannot access class
    sun.security.util.Cache (in module java.base)`;
  - (b) `IncompatibleClassChangeError: class kotlin.review.ExportSub cannot inherit from final class sun.misc.Unsafe`.

  The default renderer stops for both: `JDK_CLOSURE_UNRESOLVED: pinned JVM cannot derive or link jar class: kotlin/review/ExportSub`.
- **FAIL** (a) under `--add-exports=java.base/sun.security.util=ALL-UNNAMED`: exit 0, `verdict 46 admitted`.
- **FAIL** (a) under `--add-opens=java.base/sun.security.util=ALL-UNNAMED`: the same. Options of this shape, such as
  `--add-opens=java.base/sun.nio.ch=ALL-UNNAMED`, are common in the `JAVA_OPTS` of JVM tools.
- **FAIL** (b) under `--patch-module=jdk.unsupported=<dir>`, the dir holding the image's `Unsafe` without `ACC_FINAL`: exit 0,
  `verdict 46 admitted`.
- So a row is admitted whose call the pinned JVM's class-path run cannot link: a wrong admission under a renderer option, in the class
  of F2. At the pin all renders are the listing's bytes (above). Like F1 and F2, F3 matters for a changed pin rendered by a JVM started
  with such an option.

*Repair* (the builder's choice of words). The link's outcome must be the program's JVM's: a renderer whose boot layer differs from the
program's in what a link reads stops the render. That means the exports to an unnamed module, and the classes of its modules.
- The reviewer's candidate is `fix-F3` in `tools/plants.py`. Once per JVM, `JarLinker.link` stops in two cases:
  - a module that both layers hold exports a package to an unnamed module (`Module.isExported(pkg, getUnnamedModule())`) while
    `ProgramBootLayer` does not export it;
  - the JVM's input arguments hold `--patch-module` or `--upgrade-module-path`.
- `fix-F3` clears F3's three lines and adds none (82 ok).
- With it the pin renders equal under the default layer, `--limit-modules=java.se`, `--add-modules=jdk.jcmd`,
  `--add-modules=ALL-SYSTEM` and `--add-opens=java.base/java.lang=ALL-UNNAMED`. It stops under
  `--add-opens=java.base/sun.nio.ch=ALL-UNNAMED`.
- Its second half names two options. The lifter's own form, an allow-list of the renderer's arguments as in
  `ConstantExtraction.permitted`, plus the two module options that `ProgramBootLayer` makes inert, would close the same lines without
  a list of what to refuse. So would refusing any renderer whose own layer is not the default, but that changes
  `JdkClosureCommandTest`'s limited-layer expectation.

### Observations (no finding; by hand, nothing filed against the branch)

- *O6 (`ProgramBootLayer` under `--patch-module`).* `ModuleFinder.ofSystem()` follows `--patch-module`. A patch that adds a package
  to a module adds it to the computed layer: with `jdk.unsupported` patched to hold `sun.review`, `ofSystem` lists it. So the javadoc's
  "the same value whatever module options this JVM was started with" is not exact. A patch only adds packages, which only adds stops
  (`jar fallback forbidden` for a jar class in that package, which the program reads from the jar): the sound direction. `fix-F3`
  refuses such a renderer anyway.
- *O7 (KS4's function under a renderer option).* `LibraryRoots` calls the lifter's `LibraryExceptions.modeled`, whose `World.jdkClass`
  asks the renderer's system loader. The plant: the jar holds a trivial copy of `jdk/jshell/JShellException` (extends `Exception`)
  and `kotlin/review/ZException`, which extends it.
  - The default render does not root `ZException` (its chain passes a JDK class) and renders 20 roots.
  - Under `--limit-modules=java.se` the copy is read as a library class, `ZException` is modeled, and the render then stops
    (`unresolved reach call: jdk/jshell/JShellException#<init>()V`).

  Extra roots and stops only. A name that a module of the renderer's layer holds and the jar holds too stops in `header` first, so no
  root is lost.

### The sets

- **Filed: `review/M6-T2d-f1`, round 3.**
  - Section 6 gains the `ProgramBootLayer` check and O4/O5 (seven checks). Section 7 is new (F3, eight checks).
  - `tools/Witness2df1.java` gains `row46`.
  - New plants: `revert-F2`, `revert-O4`, `linker-parent-first`, and the candidate `fix-F3`. `fix-F2` is retired, being the branch's
    code in the builder's form. `want` 65 to 81.
  - Sections 1 to 6 before the additions: 66 ok, 0 FAIL, so F2's lines clear.
  - With them, on `a84636ae7`, alone: **82 checks, 79 ok, 3 FAIL (F3)**, W19.5 s, 28.8 user s and 1.7 sys s (1-minute load 3.1).
  - `scripts/gate.sh --prove-reads M6-T2d-f1` gives the same lines in a copy holding only what the set declares. It exits 1, as the
    set fails.
  - *Power* (`plants.sh`, 5m21, exit 0):
    - round 2's plants with round 2's numbers: `roots-five` 5, `roots-no-string` 8, `roots-all` 8, `no-n9` 21, `n9-next-any` 19,
      `n9-skip-to-test` 6, `n9-final-any` 20, `n9-receiver-exempt` 1, `n9-ctor-exempt` 1, `n9-arrays-closed` 1,
      `roots-image-names` 2;
    - `revert-F1` 7;
    - the new plants: `revert-F2` 4, `revert-O4` 1, `linker-parent-first` 1;
    - `fix-F3` clears 3 and adds 0 (82 ok).
- **`review/M6-T2d`.**
  - Two plants no longer applied to the branch's text and are ported with their meaning kept: `jar-access-any`, and `revert-F5`'s
    `JarLinker` line (a boot-layer name the image lacks falls back to the jar).
  - Alone: **216 ok**, W20.4 s.
  - `plants.sh` in two halves (4m27 and 4m36, load 11 to 12, both exit 0): all 25 caught, with `jar-access-any` 1 and `revert-F5` 3.
- **Unchanged, alone:** `review/M5-T2d` **568 ok** (W3.2 s); `review/M6-T2c` **75 ok, 0 failed** (W14.9 s).
- **Not run:** as in round 1.

**Next.** This is the third round. By PLAN 11.8 the change is rejected and the current version (`main`'s) stays; `STATUS.md` records
the finding, and the person decides. For example, the person may allow a fourth round on F3's repair alone, as M6-T2d's fourth round
was allowed. No gate ran here; nothing timed ran.

## Round 4 (the builder's repair of F3): requested

**Diff range:** `main...M6-T2d-f1` as before; the repair since round 3 is `762c79324..M6-T2d-f1` (builder, 2026-10-23, lane L2, cores 9,11).
Round 3's rejection is committed (`762c79324`, `status: rejected (round 3)`), checked first. **Limited to F3's repair** (the person's
fourth round); rounds 1 to 3 stand as the reviewer filed them. **Implements:** F3's repair as the operator recommended it and the person
allowed it (below); `docs/ir-spec.md` KU3's link sentence ("derives and links … a failed resolution, access, derivation or link stops the
render"); `docs/decisions.md` "M6-T2a-wording" N10; PLAN 11.8 (the fourth round). Record: `docs/notes/m6-t2d-f1.md`, section 8.

**The reviewer's repair paragraph for F3, kept** (round 3, "F3", *Repair*):
> *Repair* (the builder's choice of words). The link's outcome must be the program's JVM's: a renderer whose boot layer differs from the
> program's in what a link reads stops the render. That means the exports to an unnamed module, and the classes of its modules.
> - The reviewer's candidate is `fix-F3` in `tools/plants.py`. Once per JVM, `JarLinker.link` stops in two cases:
>   - a module that both layers hold exports a package to an unnamed module (`Module.isExported(pkg, getUnnamedModule())`) while
>     `ProgramBootLayer` does not export it;
>   - the JVM's input arguments hold `--patch-module` or `--upgrade-module-path`.
> - `fix-F3` clears F3's three lines and adds none (82 ok).
> - With it the pin renders equal under the default layer, `--limit-modules=java.se`, `--add-modules=jdk.jcmd`,
>   `--add-modules=ALL-SYSTEM` and `--add-opens=java.base/java.lang=ALL-UNNAMED`. It stops under
>   `--add-opens=java.base/sun.nio.ch=ALL-UNNAMED`.
> - Its second half names two options. The lifter's own form, an allow-list of the renderer's arguments as in
>   `ConstantExtraction.permitted`, plus the two module options that `ProgramBootLayer` makes inert, would close the same lines without
>   a list of what to refuse. So would refusing any renderer whose own layer is not the default, but that changes
>   `JdkClosureCommandTest`'s limited-layer expectation.

**The answer, recorded.** A fourth round, limited to F3, is allowed by the person (the person to the operator, 2026-10-23 about 09:02
-0700: "4th round"), with the repair the operator recommended with that question: **by class, in the lifter's own form, never a list of
options to refuse: jdk-closure renders only in a JVM whose input arguments, as the JVM received them from every source (the start
script's `JAVA_OPTS` and `ACHATES_OPTS`, `JDK_JAVA_OPTIONS`, `JAVA_TOOL_OPTIONS`, argfiles), are each on an allow-list of the form
`ConstantExtraction.permitted` has, plus the two module options that `ProgramBootLayer` makes inert (`--add-modules` and
`--limit-modules`, in each spelling the JVM accepts); any other argument stops the render with a reason that names it. The allow-list
is written in `frontend/jdkclosure` (`frontend/lift` is not the builder's).** The reviewer's second option (refuse any renderer whose own
layer is not the default) is not taken: it would change `JdkClosureCommandTest`'s limited-layer expectation, and the text gives no other.

**What changed (`frontend/jdkclosure` and one CLI test; no trusted path, no fixture, no golden, no promise text; the listing keeps its 34162 bytes)**
1. `RendererArguments` (new): `permitted(arg)` is `ConstantExtraction.permitted`'s form written again (its method is package-private in a
   trusted module): the exact flags, the sized flags, the gate's class-loading log, the properties by name, plus the one property that this
   module's build passes to its tests (`achates.closure.listing`). `refused(arguments)` is the first argument that is neither on it nor
   `--add-modules=V` / `--limit-modules=V` (a value that is no option and holds no space), nor the launcher's pair `--add-modules` `V`;
   `require()` reads `ManagementFactory.getRuntimeMXBean().getInputArguments()` (the lifter's reader: the JVM's arguments from every
   source, the argfile, the three environment variables and the start script's `JAVA_OPTS`/`ACHATES_OPTS` expanded) and stops with
   `jdk-closure renders only in a JVM whose input arguments are all on its allow-list; this JVM was started with <argument>, which is
   not …`. No option is named as one to refuse. A JVM that cannot say (no `java.management`) stops.
2. Called first in `ClosureListing.render` and in `JarLinker.link` (the one place a jar class is defined in this JVM). The CLI prints the
   stop as `JDK_CLOSURE_UNRESOLVED`, exit 2.
3. `ProgramBootLayer.get()`'s javadoc: the value is the same under the options a render admits; `--patch-module` (O6) is not one.
4. `docs/testing.md` section 7's row names the rule.

**Module tests** (`RendererArgumentsTest`, 13, new; `RenderProbe`; one test added to `JdkClosureCommandTest`; the four test classes that render in
the Gradle test JVM say how its arguments pass the list, and `theGradleTestJvmsOwnArgumentsPassTheListAsTheyAre` asserts it: eleven arguments,
each on the list as it is):
- **Round 3's three renderer options** (`--add-exports=java.base/sun.security.util=ALL-UNNAMED`, `--add-opens=` the same,
  `--patch-module=jdk.unsupported=<dir>`) each stop a render of row 46 in a child JVM, with the reason naming the argument, and the CLI
  (`JdkClosureCommandTest`, and `bin/achates` under `JAVA_OPTS`, `ACHATES_OPTS`, `JAVA_TOOL_OPTIONS`, `JDK_JAVA_OPTIONS`) exits 2.
- **Rendering as before**: the full 49-root render under no option, `--add-modules=jdk.jcmd`, `--add-modules=ALL-SYSTEM`,
  `--limit-modules=java.se` and under `-Xss8m -Xmx768m -XX:-UsePerfData -ea -Dfile.encoding=UTF-8` is the default render's bytes (which are
  the committed listing's lines but for `jdk`, `vendor`, `image-sha256`); the launcher's two-token spellings render; an argfile,
  `JAVA_TOOL_OPTIONS`, `JDK_JAVA_OPTIONS` and `_JAVA_OPTIONS` with only listed and module arguments render; the same sources stop on the
  first argument off the list.
- **By class**: sixty-two forms of other arguments are each refused and named, the function knowing none of them; a refusal list in place
  of the allow-list (everything but the three) fails three tests. The list never exceeds the lifter's (reflection pins it).
- `JdkClosureCommandTest.limitedBootLayerStillReadsTheImageWithoutReexecution` is **kept, its expectation unchanged** (the text gives no
  other): its child is started with `-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC --limit-modules=java.se`, all
  allowed or inert. Green.
- *Mutants*, each alone: no check in `render`, 3 of 13 fail; none in `link`, 1; the module options not admitted, 6; the refusal list, 3.

**Run on this lane** (foreground, cores 9,11, no gate, nothing timed; 1-minute load 0.9 to 6.6): `./gradlew -q -Pachates.t0=true test
:frontend:cli:installDist` exit 0 (W3m49s) before the first commit; two fresh `jdk-closure` renders `cmp` equal and equal to
`docs/jdk-model-closure.txt`; `jdk-closure --check` exit 0 (49 roots); the render under `JAVA_OPTS` = the gate's three flags,
`--add-modules=jdk.jcmd`, `--add-modules=ALL-SYSTEM`, `--add-modules jdk.jcmd`, `--limit-modules=java.se`,
`--limit-modules java.se -Xss8m -Xmx768m` and the class-loading log is `cmp` equal to the listing too.

**The reviewer's sets, alone, unedited**
- `review/M6-T2d-f1`: **82 ok, 0 FAIL** (W17.2 s, user 27.9 s; round 3: 79 ok, 3 FAIL). Section 7's lines read `exit 2, … this JVM was
  started with --patch-module=…`, and the controls (default layer, `--add-modules=jdk.incubator.vector`) still stop at the link.
- `review/M5-T2d`: **568 ok** (W3.1 s).
- **`review/M6-T2d`: 69 ok, 31 FAIL (W14.4 s), one reason.** Its `run.sh` (line 53) and `tools/plants.sh` (line 23) start the probe JVM with
  `-Dprobe6d.listing=<path>`, a property off the list: every render in that probe stops naming it. The rule is working as the person's text
  says; the files are the reviewer's. **For the reviewer's round 4:** drop the property (the tool reads
  `System.getProperty("probe6d.listing", "docs/jdk-model-closure.txt")`, whose default is the path from the root) or pass the path as an argument.
  A scratch copy with that one argument deleted from `run.sh`: **216 ok, 0 FAIL** (W19.7 s). Neither `plants.sh` was run here; whether `fix-F3`
  in `review/M6-T2d-f1/tools/plants.py` still applies to the new text, or is retired as `fix-F2` was, is the reviewer's to see.

**For the reviewer, to attack in the limit:** every source of an argument that `getInputArguments()` might not list (an agent attached
later, an argument the launcher keeps for itself: `-cp` is the one found, and it changes no layer, export or class of the boot layer);
a spelling of `--add-modules`/`--limit-modules` the pattern admits that is not inert (its value is the JVM's to check; a module that
exports to an unnamed module more than the default layer is never read, by round 3's linker change); an entry of the written-again list
that changes a link (the list is the lifter's, with `achates.closure.listing`); whether the two call sites suffice (`render` and `link`).
*For the trusted builder or the architect, no need:* KU3 could name the rule in a sentence (`docs/ir-spec.md` is not the builder's). O7 is unchanged.

**Next.** Round 4, the last allowed, reads the repair and reruns the three sets and both `plants.sh`. After an approval, the lane-T gate
and the merge follow. No gate ran here; nothing timed ran.

## Round 4 (the reviewer, on F3's repair): rejected

Reviewer, 2026-10-23, lane L2 (cores 9,11), on `0012400da` (the builder's repair `762c79324..0012400da`; `main` = merge base
`bb2d3a90b`). Checked first: this file's first line read `status: requested (round 4)`, committed in `0012400da`. This round is the
person's fourth (the person to the operator, 2026-10-23 about 09:02 -0700: "4th round"), limited to F3's repair and what followed
round 3. Read:
- the repair (`RendererArguments`, its calls in `ClosureListing.render` and `JarLinker.link`, `ProgramBootLayer.get()`'s javadoc,
  `RendererArgumentsTest`, `RenderProbe`, `JdkClosureCommandTest`'s added test, `docs/notes/m6-t2d-f1.md` section 8,
  `docs/testing.md`'s row) against F3's statement, its repair paragraph and the person's recorded answer;
- the list's source, `ConstantExtraction.permitted` and `JvmVerifier.measurementProblem`, and every reader of a property in
  `frontend/lift`, `frontend/ir`, `frontend/kotlin` and `frontend/jdkclosure`;
- the sources of a JVM's configuration: the launcher's own options, the main jar's manifest, argfiles, the three environment
  variables, `-XX:VMOptionsFile`, `.hotspotrc`;
- `docs/ir-spec.md` 7.2 (KU3 and its link sentence), 2.6.1's KS4, L29, L35 and N9; F1 and F2 again.

The product paths since round 3 are `frontend/jdkclosure` and one test of `frontend/cli`. There is no trusted path, no golden, no
`docs/promise/**` and no new `assumes` word, and the listing keeps its bytes.

**Property** (round 3's, with the launch). The roots and the reach follow KU3's rule for where the pinned JVM's application loader
reads a name. Each class of the jar that G reads for a row is one that the pinned JVM derives and links: "A failed resolution,
access, derivation or link stops the render." "The pinned JVM" and "the boot layer" are those of the program's run: a class-path
application (a main class on a class path) with the tool's permitted JVM arguments. A link in the renderer's JVM stands for that
run's only when what it reads there (the exports to an unnamed module, the classes of the boot layer's modules) is the program's,
however the renderer's JVM got its configuration: from its arguments or from its launch.

### F3's repair: holds against its statement

- *Section 7.* F3's three FAIL lines are ok. The CLI exits 2 under `--add-exports=java.base/sun.security.util=ALL-UNNAMED`,
  `--add-opens=` the same, and `--patch-module=jdk.unsupported=<Unsafe, not final>`. Each stop names the option: `jdk-closure renders
  only in a JVM whose input arguments are all on its allow-list; this JVM was started with …`. The controls still stop at the link.
- *The plants.* `revert-F3` (the two `require()` calls taken out) brings back 3 lines, and so does `module-option-any` (the module
  options' pattern widened to any `--<name>=<value>`). Taking out the call in `link` alone is no plant: the CLI reaches a link only
  through `render` (`JdkClosureCommand`'s one path, `--check` included), which calls first.
- *The list.* It is the lifter's, text for text (`EXACT`, the four patterns, `PROPERTIES`), plus `achates.closure.listing`. No entry
  changes what a link reads:
  - the sized flags, `-Xint`, the tiered and GC flags, assertions and the class-loading log change no export, class or check;
  - no property on the list has a reader in `frontend/lift`, `ir`, `kotlin` or `jdkclosure`. The only property reader is
    `JvmVerifier`'s canary key; `jdkclosure` reads `java.home`, `java.runtime.version` and `java.vendor`, none on the list.
- *Sources, by hand.*
  - A `-XX:VMOptionsFile` holding `--add-exports=java.base/sun.security.util=ALL-UNNAMED`: its line is an input argument, and the
    render stops naming it (exit 2).
  - A `.hotspotrc` in the working directory holding `-BytecodeVerificationRemote`: the product JVM ignores it ("Run with
    -XX:Flags=.hotspotrc to load the file"), and `-XX:Flags=` is off the list. The render stops at the link (exit 2).
  - The launcher's own options are another matter: F4 below.
- *The module options.* They do not change what a link reads. Sections 6 and 7 under `--add-modules=jdk.jcmd`, `ALL-SYSTEM`,
  `jdk.incubator.vector` and `--limit-modules=java.se` are ok. O7 (round 3) is unchanged: `--limit-modules` still changes what
  KS4's function reads, giving extra roots or stops only. So `docs/testing.md`'s "inert" is exact for the link and the boot
  layer's readers, not for O7's roots.
- *F1 and F2 again.* Section 3's three lines and section 6's F2 lines are ok, and `revert-F1` (7) and `revert-F2` (4) are caught as
  in round 3.

### F4: the launch that the input arguments do not show, a main jar's manifest

`RendererArguments.require()` reads `RuntimeMXBean.getInputArguments()`: the command line, argfiles, `JAVA_TOOL_OPTIONS`,
`JDK_JAVA_OPTIONS`, `_JAVA_OPTIONS` and a `VMOptionsFile`'s lines. The launcher keeps `-jar` for itself (the request found `-cp`, which
changes nothing a link reads; `-jar` does). `java -jar <main jar>` reads the main jar's manifest:
- `Add-Exports` and `Add-Opens` export or open a package of a boot-layer module to every unnamed module, which is what
  `--add-exports`/`--add-opens=…=ALL-UNNAMED` give;
- `Launcher-Agent-Class` starts an agent (`java.lang.instrument`) before the main class.

None of them is an input argument. The program's run is a class-path application with a main class (KU3; the lifter's link check
trusts its JVM by its arguments alone, see O8). So the person's rule ("input arguments, as the JVM received them from every source")
misses this source, and F3's repair paragraph ("a renderer whose boot layer differs from the program's in what a link reads stops
the render. That means the exports to an unnamed module …") is not met.

- **Fixture:** `review/M6-T2d-f1`, section 8. The CLI's own `jdk-closure` renders section 7's plant (a) in child JVMs. In that plant
  row 46 first calls the jar's `kotlin/review/ExportSub`, which extends `sun/security/util/Cache`; the pinned JVM's class-path run
  throws `IllegalAccessError` (section 7's control (a)). Each child is started as
  `java -XX:ActiveProcessorCount=1 -XX:+UseSerialGC -XX:-UsePerfData -jar <main jar> jdk-closure --versions <repo>/versions.toml`,
  every option on the list.
  - The main jar's manifest: `Main-Class: achates.cli.Main` and `Class-Path` (the CLI's class path as `cliRender`'s, file URIs).
    For the agent, the jar also holds `tools/Agent2df1.class`.
  - Control (ok): a manifest with `Main-Class` and `Class-Path` only stops at the link.
  - **FAIL** `Add-Exports: java.base/sun.security.util`: exit 0, `verdict 46 admitted`.
  - **FAIL** `Add-Opens: java.base/sun.security.util`: the same.
  - **FAIL** `Launcher-Agent-Class: Agent2df1`: the same. When a loader other than the JDK's defines a class, the agent exports
    `sun.security.util` to that loader's unnamed module (`Instrumentation.redefineModule`), so the export is made during the link,
    after `require()` has passed.
  - Two more launches of the `Add-Exports` jar pin that the launch's own words are no reading of the launch:
    - **FAIL** with `-jar <main jar>` in an argfile (`java @<file>`). The process's command line
      (`ProcessHandle.current().info().arguments()`) then shows `@<file>`, not `-jar`.
    - **FAIL** with `_JAVA_OPTIONS=-Dsun.java.command=achates.cli.Main`. The JVM leaves `-Dsun.java.command`,
      `-Dsun.java.launcher` and `-Djava.class.path` out of its input arguments, so that property then names a main class while
      `java.class.path` is the main jar. By hand: the input arguments are `[-XX:+UseSerialGC]`.
- So a row is admitted whose call the pinned JVM's class-path run cannot link: a wrong admission, in the class of F3, by a launch
  instead of an option. At the pin the render under a main jar with `Add-Exports: java.base/sun.security.util` and
  `Add-Opens: java.base/sun.nio.ch` is the listing's bytes (exit 0), while the same `--add-opens` as an argument stops it. Like F1 to
  F3, F4 matters for a changed pin, here rendered by a JVM launched from a main jar.

*Repair* (the builder's choice of words). The link's outcome must be the program's JVM's whatever source the renderer's
configuration came from, its launch included. Two forms close section 8; the choice between them is the builder's, or the person's if
the rule's form is in question (the answer recorded for round 4 says "never a list of options to refuse").
- *What the link reads, read after it.* This is the reviewer's candidate, `fix-F4` in `tools/plants.py`. After each link,
  `JarLinker.link` stops when a module that `ProgramBootLayer` holds exports a package to the linker's unnamed module and the program's
  layer does not export it. It clears F4's five lines and adds none (88 ok). With it the CLI renders the pin equal to
  `docs/jdk-model-closure.txt` under the default layer, `--add-modules=jdk.jcmd`, `--limit-modules=java.se` and `--add-modules=ALL-SYSTEM`.
  It reads exports only. It catches the agent of section 8 because that agent exports; an agent can do more, for example rewrite the
  jar's bytes as the linker defines them, which no check of exports sees.
- *The launch on the allow-list too*, the person's form carried over to the launch: a main class on a class path, and `-jar` is not on
  the list. It must be read from the launch itself. Section 8's last two lines show that the launch's own words are no such reading:
  `sun.java.command` and `java.class.path` (`_JAVA_OPTIONS` sets them unseen) and the process's command line alone (an argfile hides
  `-jar` there). This form also refuses the agent, whatever it does.

### Observations (no finding against the branch; by hand)

- *O8 (the lifter's own link check; outside this task's paths and the round's limit).* `JvmVerifier.link` (`frontend/lift`, trusted)
  decides whether its JVM stands for the pinned JVM by the same reading: `ConstantExtraction.permitted` over the input arguments, plus
  the verifier canaries. `tools/byhand/o8.sh` asks it about `review/O8Sub`, a class that extends `sun/security/util/Cache`.
  - On a class path: no measurement problem, `NOT_LINKED` (`IllegalAccessError: superclass access check failed`).
  - Launched from a main jar whose manifest has `Add-Exports: java.base/sun.security.util`: no measurement problem, `LINKED`.

  So a lifter run from such a main jar trusts a link that the program's run fails. **For the person:** a task for the trusted lifter
  (and its text), of its own; it is not this branch's, and nothing is filed against it.
- *Not attacked:* a process that attaches an agent to a running renderer (`jcmd … JVMTI.agent_load`): that is no launch.

### The sets

- **Filed: `review/M6-T2d-f1`, round 4.**
  - Section 8 (F4, six checks); `tools/Agent2df1.java`.
  - Plants `revert-F3` and `module-option-any`, and the candidate `fix-F4`. `fix-F3` is retired (the branch repaired F3 in another
    form, where its text no longer applies). `want` goes from 81 to 88.
  - `tools/byhand/o8.sh` and `O8.java` (O8).
  - Sections 1 to 7 before the additions: 82 ok, 0 FAIL, so F3's lines clear.
  - With them, on `0012400da`, alone: **88 checks, 83 ok, 5 FAIL (F4)**, W22.4 s, 36.0 user s and 2.0 sys s (1-minute load 2.0).
  - `scripts/gate.sh --prove-reads M6-T2d-f1` gives the same lines in a copy holding only what the set declares. It exits 1, as the
    set fails.
  - *Power* (`plants.sh` in two halves of nine, 4m10 and 4m11, both exit 0):
    - round 3's plants with round 3's numbers: `roots-five` 5, `roots-no-string` 8, `roots-all` 8, `no-n9` 21, `n9-next-any` 19,
      `n9-skip-to-test` 6, `n9-final-any` 20, `n9-receiver-exempt` 1, `n9-ctor-exempt` 1, `n9-arrays-closed` 1,
      `roots-image-names` 2, `revert-F1` 7, `revert-F2` 4, `revert-O4` 1, `linker-parent-first` 1;
    - the new plants: `revert-F3` 3, `module-option-any` 3;
    - `fix-F4` clears 5 and adds 0 (88 ok).
- **`review/M6-T2d`, ported.** Its `run.sh` and `tools/plants.sh` gave the probe `-Dprobe6d.listing=<path>`, a property off the list,
  so every render stopped (the builder's 69 ok, 31 FAIL). The path now comes in the environment (`PROBE6D_LISTING`, same default),
  and no check changes. Alone: **216 ok**, W19.8 s. `plants.sh` in two halves (3m52 and 5m07, both exit 0): all 25 caught.
- **Unchanged, alone:** `review/M5-T2d` **568 ok** (W3.1 s); `review/M6-T2c` **75 ok, 0 failed** (W12.5 s).
- **Not run:** as in round 1.

**Next.** This round was the person's fourth, limited to F3. F3's repair holds against its statement, and F4 is a source that the
repair's rule misses. By PLAN 11.8 the change stays rejected and `main`'s version stays. `STATUS.md` records F4 and O8, and the person
decides: for example, a fifth round on F4 alone, in one of the two forms above. No gate ran here; nothing timed ran.

## Round 5 (the builder's repair of F4): requested

**Diff range:** `main...M6-T2d-f1` as before; the repair since round 4 is `e210add68..M6-T2d-f1` (builder, 2026-10-23, lane L2, cores 9,11).
Round 4's rejection is committed (`e210add68`, `status: rejected (round 4)`), checked first. **Limited to F4's repair** (the person's fifth
round); rounds 1 to 4 stand as the reviewer filed them. **Implements:** F4's repair as the operator recommended it and the person allowed it
(below); `docs/ir-spec.md` KU3's link sentence ("derives and links … a failed resolution, access, derivation or link stops the render");
`docs/decisions.md` "M6-T2a-wording" N10; PLAN 11.8 (the fifth round). Record: `docs/notes/m6-t2d-f1.md`, section 9.

**The reviewer's repair paragraph for F4, kept** (round 4, "F4", *Repair*):
> *Repair* (the builder's choice of words). The link's outcome must be the program's JVM's whatever source the renderer's
> configuration came from, its launch included. Two forms close section 8; the choice between them is the builder's, or the person's if
> the rule's form is in question (the answer recorded for round 4 says "never a list of options to refuse").
> - *What the link reads, read after it.* This is the reviewer's candidate, `fix-F4` in `tools/plants.py`. After each link,
>   `JarLinker.link` stops when a module that `ProgramBootLayer` holds exports a package to the linker's unnamed module and the program's
>   layer does not export it. It clears F4's five lines and adds none (88 ok). With it the CLI renders the pin equal to
>   `docs/jdk-model-closure.txt` under the default layer, `--add-modules=jdk.jcmd`, `--limit-modules=java.se` and `--add-modules=ALL-SYSTEM`.
>   It reads exports only. It catches the agent of section 8 because that agent exports; an agent can do more, for example rewrite the
>   jar's bytes as the linker defines them, which no check of exports sees.
> - *The launch on the allow-list too*, the person's form carried over to the launch: a main class on a class path, and `-jar` is not on
>   the list. It must be read from the launch itself. Section 8's last two lines show that the launch's own words are no such reading:
>   `sun.java.command` and `java.class.path` (`_JAVA_OPTIONS` sets them unseen) and the process's command line alone (an argfile hides
>   `-jar` there). This form also refuses the agent, whatever it does.

**The answer, recorded.** A fifth round, limited to F4, is allowed by the person (the person to the operator, 2026-10-23 about 11:15
-0700: "5th round"), with the repair the operator recommended with that question, **by class rather than by reading the launch (neither of
the review's two forms): the link no longer runs in the renderer's JVM. jdk-closure launches a child JVM itself for it, in the program's
run's form: the pinned JVM's own `java` (the renderer's `java.home`, whose version jdk-closure already checks), a main class on a class path
(never `-jar`, never an argfile), only arguments on F3's allow-list, the environment variables that a JVM or its launcher reads for options
(`JAVA_TOOL_OPTIONS`, `JDK_JAVA_OPTIONS`, `_JAVA_OPTIONS`) removed from its environment, and a fresh empty working directory. The child
defines and links the jar classes as `JarLinker` does now (the program layer's delegation, verification included) and reports each outcome;
the parent stops the render on any failed link as now, and on a child that does not start, ends abnormally or reports no outcome.
`RendererArguments` stays as round 4 left it.**

**What changed (`frontend/jdkclosure`, the tests of that module, `docs/testing.md`'s row and the note; no trusted path, no fixture, no golden,
no promise text; the listing keeps its 34162 bytes; `RendererArguments.java` is not touched)**
1. `LinkChild` (new): the child's main class. It reads the jar's entries from its standard input once, builds a `JarLinker` over them and
   answers each requested name with one line (`ok`, or `fail` with the `IOException`'s message and its cause's class and message), until its
   input closes; it prints nothing else on the standard output.
2. `LinkProcess` (new): the parent's side, one child per `KotlinJar`. `command(classPath)` is the pinned `java` (`java.home/bin/java`),
   `-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData` (all on `RendererArguments`' list, no module option), `-cp <the code sources of
   LinkChild and ASM>`, `achates.jdkclosure.LinkChild`. The environment is the renderer's without the three option variables; the working
   directory is a fresh temporary directory, removed with the child. A failed link is the child's `IOException` ("pinned JVM cannot derive
   or link jar class: X") with its cause rebuilt as the same JDK error class; a child that does not start, ends before it reports (its status
   and standard error are in the reason), sends a reply that is neither `ok` nor `fail`, or ends abnormally when closed (status not 0, or not
   ended in ten seconds), stops the render. A failed link leaves the child serving.
3. `KotlinJar` holds a `LinkProcess` where it held a `JarLinker`; `JdkImage.endLinks()` ends it. `ClosureListing.render` ends it when the
   render is done or has stopped (its `RendererArguments.require()` call stays: the render happens only in a JVM with the allowed arguments,
   the round-4 answer). `JarLinker` is unchanged but its javadoc and one comment (it runs only in the child; its `require()` call stays and
   checks the child's own arguments); `LinkProcess.link` calls `require()` too, so F3's tests keep their expectations.
4. `docs/testing.md` section 7's row names the child. Tests below.

**Module tests** (`LinkProcessTest`, 16, new; `RenderProbe` gained the modes `both` and `inspect`; `ExportAgent`, `FakeLinkChild`; two edits in
`KotlinListingTest`). Round 3's three renderer options and F1's and F2's forms are the tests of round 4 and before, all green and unedited
(`RendererArgumentsTest`, `ProgramBootLayerTest`, `LibraryRootsTest`, `JdkClosureCommandTest`).
- **Section 8's launches stop at the link as the pinned JVM's class-path run does**, each started with arguments of the allow-list only (so the
  renderer passes `RendererArguments`): a main class on a class path and a plain main jar (controls: the render and a `JarLinker` in the
  renderer's own JVM both stop with the `IllegalAccessError`); a main jar whose manifest has `Add-Exports: java.base/sun.security.util`;
  `Add-Opens: java.base/sun.security.util`; `Launcher-Agent-Class` (`ExportAgent`: exports `sun.security.util` to the unnamed module of a
  non-JDK loader when it defines a class); the Add-Exports jar with `-jar` inside an argfile; and with
  `_JAVA_OPTIONS=-Dsun.java.command=achates.jdkclosure.RenderProbe`. In each of the five launches that give the renderer the export, **the
  render stops at the link of `kotlin/review/ExportSub` with the child's `IllegalAccessError`, while a `JarLinker` in the renderer's own JVM
  links the same class** (`in-process: ok`): the old place of the link would have admitted row 46, and the control shows the launch really
  gave the renderer the export.
- **The child's own command line and environment pinned**: `LinkProcess.command` has the pinned `java`, the three arguments, `-cp`, the main
  class, no `-jar`, no `@`, no `--`, every argument on the list; the real child's `/proc` command line equals it and its working directory
  is an empty directory of its own, removed with it; a renderer launched through `-jar` in an argfile with `JAVA_TOOL_OPTIONS`,
  `JDK_JAVA_OPTIONS` and `_JAVA_OPTIONS` set has a child whose environment holds none of the three (and still holds `PATH`).
- **One child per render**: successive links and a failed one go to the same child, which goes on serving; `endLinks`, a render that
  finishes and one that stops at a failed link each leave no `LinkChild` descendant of the test JVM; a closed image starts another child.
- **A child that does not do what it should** (`FakeLinkChild`): does not start; exits at once (small and large entries); ends without a
  reply; replies neither `ok` nor `fail`; prints lines that are no replies and one with the wrong sequence number; fails with an unknown
  cause class, a `VerifyError`, an escaped message; exits 3 when closed; does not end when closed.
- *Mutants*, each alone, tests run, restored: the link in the renderer's own JVM, 13 of the 25 tests of `LinkProcessTest` and `KotlinListingTest`
  fail (the three manifest launches and the two hidden ones among them); no environment removal, 1; no working directory, 2; a module option among the
  child's arguments, 11; the exit status of a closed child not read, 1; any marked line taken for a reply, 1.

**Run on this lane** (foreground, cores 9,11, no gate, nothing timed as a tier; 1-minute load 6 to 10): `./gradlew -q -Pachates.t0=true test
:frontend:cli:installDist` exit 0 (W3m53s) before the first commit. Its first run stopped in `MutateCommandTest.selfTestUsesTheSameRunnerAsTheGate`
(item 7, "reflective call sites are the declared sites"): the first version of `LinkProcess` rebuilt the cause with reflection; it is a switch
now, so `mutation/reflective-sites.tsv` is untouched. That stop is not M6-flake3's. Three fresh `ACHATES_NO_REBUILD=1 bin/achates jdk-closure`
renders `cmp` equal to each other and to `docs/jdk-model-closure.txt` (34162 bytes, no edit); `jdk-closure --check` exit 0 (49 roots); the render
under `JAVA_OPTS` = `--add-modules=jdk.jcmd`, `--add-modules=ALL-SYSTEM`, `--add-modules jdk.jcmd`, `--limit-modules=java.se` and
`--limit-modules java.se -Xss8m -Xmx768m` is `cmp` equal too; `--add-exports=…` and `--add-opens=…` through `JAVA_OPTS` still exit 2 naming the
argument. **The render's time with the child**, five renders each, load 7: with the link in the renderer's own JVM (the old place, as a
mutant, restored) W1.10 to 1.39 s, user 1.96 to 2.39 s; **with the child W1.11 to 1.38 s, user 1.91 to 2.47 s**: no difference above this
host's noise (`--check` W1.46 s). By hand during a render the child is one `java` of the pinned runtime, `-cp` the two jars, an empty
working directory, none of the three variables.

**The reviewer's sets, alone, unedited**
- `review/M6-T2d-f1`: **88 ok, 0 FAIL** (W23.0 s, user 36.3 s; round 4: 83 ok, 5 FAIL). Section 8's six lines read `exit 2, … pinned JVM cannot
  derive or link jar class: kotlin/review/ExportSub` (the CLI's own `jdk-closure` from a main jar with `Add-Exports`, `Add-Opens`,
  `Launcher-Agent-Class`, through an argfile and with `_JAVA_OPTIONS`), and its control still stops at the link.
- `review/M6-T2d`: **216 ok** (W21.9 s). `review/M5-T2d`: **568 ok** (W3.1 s).
- Neither `plants.sh` was run here. Plants that edit `JarLinker.java` or `ClosureListing.java` by text (`revert-F2`, `revert-O4`, `revert-F3`,
  `fix-F4`, `linker-parent-first`) are the reviewer's to apply to the new text: `JarLinker.link` keeps its `RendererArguments.require();` line and
  `ClosureListing.render` keeps its own. `linker-parent-first` is an equivalent mutant now (the linker runs in a default JVM that holds no module
  outside the program's layer), and `fix-F4` has nothing left to repair.

**For the reviewer, to attack in the limit:** a source of the child's configuration that its form does not close (files every JVM reads under
`java.home`, an environment variable the launcher reads that is not one of the three, the temporary directory's contents); the class path (the
two code sources, from where this JVM read `LinkChild` and `ClassReader`); the protocol (a name may hold a tab or a newline: the replies carry
the sequence number, not the name); whether the two `require()` calls still need to be where they are (the round-4 answer); the cause rebuilt
as a JDK class by a switch (a diagnostic: the outcome is the stop). *For the trusted builder or the architect, no need:* KU3 could name the rule
(`docs/ir-spec.md` is not the builder's); **O8** (the lifter's `JvmVerifier` has the same gap) is a task of its own, not this branch's.
`RendererArguments`' javadoc still says the link runs "in this JVM": the file is left as round 4 left it, by the instruction.

**Next.** Round 5, the last allowed, reads the repair and reruns the three sets and both `plants.sh`. After an approval, the lane-T gate and
the merge follow. No gate ran here; nothing timed ran.

## Round 5 (the reviewer, on F4's repair): approved

Reviewer, 2026-10-23, lane L2 (cores 9,11), on `4f2b98f7a` (the builder's repair `e210add68..4f2b98f7a`; `main` = merge base
`bb2d3a90b`). Checked first: this file's first line read `status: requested (round 5)`, committed in `4f2b98f7a`. This round is the
person's fifth (the person to the operator, 2026-10-23 about 11:15 -0700: "5th round"), limited to F4's repair and what followed round 4.
Read:
- the repair (`LinkProcess`, `LinkChild`, the changes to `ClosureListing`, `JarLinker`, `JdkImage` and `KotlinJar`; `LinkProcessTest`,
  `FakeLinkChild`, `ExportAgent`, `RenderProbe`'s new modes, `KotlinListingTest`'s two edits; `docs/testing.md`'s row;
  `docs/notes/m6-t2d-f1.md` section 9) against F4's statement, its repair paragraph and the person's recorded answer;
- the sources of the child's configuration: what the JVM and the `java` launcher read from the environment, the launcher's own
  options, the files under `java.home`, the working directory, the class path, and the CLI's check of its own JVM
  (`achates.verify.JdkImage.checkedTool`, M6-P1-f1), which `achates.cli.Main` runs before every command;
- `docs/ir-spec.md` 7.2 (KU3 and its link sentence), 2.6.1's KS4, L29, L35 and N9; F1 to F3 again.

The product paths since round 4 are `frontend/jdkclosure` (main and test). There is no trusted path, no golden, no `docs/promise/**` and no
new `assumes` word. The listing keeps its bytes (34162), and `RendererArguments.java` is untouched.

**Property** (round 4's, with the link's place). The roots and the reach follow KU3's rule for where the pinned JVM's application loader
reads a name. Each class of the jar that G reads for a row is one that the pinned JVM derives and links, and "a failed resolution,
access, derivation or link stops the render". "The pinned JVM" is the program's run: a class-path application with the tool's permitted
JVM arguments. A link stands for that run when it runs in a JVM of that form, the pinned java under no other configuration, whatever
source the renderer's own configuration came from, and when its outcome reaches the render as the JVM gave it.

### F4's repair: holds against its statement

- *Section 8.* F4's five FAIL lines are ok. The CLI's `jdk-closure` launched from a main jar whose manifest has `Add-Exports`,
  `Add-Opens` or `Launcher-Agent-Class`, through an argfile, and with `_JAVA_OPTIONS=-Dsun.java.command=…`, exits 2:
  `pinned JVM cannot derive or link jar class: kotlin/review/ExportSub` (the link child's `IllegalAccessError`). The control still stops
  at the link. `revert-F4` (`KotlinJar` holds a `JarLinker` again, round 4's code) brings back exactly those five lines.
- *The person's form, clause by clause, from `/proc` of the real child* (section 9 (d)). The renderer is started with
  `JAVA_TOOL_OPTIONS`, `JDK_JAVA_OPTIONS` and `_JAVA_OPTIONS` set to listed arguments, in a working directory that holds `.hotspotrc`
  and `.hotspot_compiler`. The child's command line is `java.home/bin/java` (`/proc/<pid>/exe` agrees), its three listed options,
  `-cp` (the code sources of `LinkChild` and ASM) and `achates.jdkclosure.LinkChild`, with no `-jar`, `@` or `--` option. Its
  environment holds none of the three variables and keeps `PATH`. Its working directory is empty, is not the renderer's, and is gone
  once the child has ended with status 0.
- *The child's java* (section 9 (b)). A `java` first on PATH that relaunches the child from a main jar with `Add-Exports` is a real
  wrong child: used as a `LinkProcess` launch, it links `ExportSub`, which a `JarLinker` in the probe's JVM cannot link. The CLI with
  that script first on PATH still stops at the link: the child is `java.home`'s. `child-java-from-path` is caught (2 lines).
- *The protocol* (section 9 (e)). Eighteen requests go to one child and to one `JarLinker` in the probe's JVM. The names hold a
  forged reply line (the first request: `\n`, the mark, `0\tok\n`), tabs, line ends, backslashes, NUL, U+2028/U+0085, a non-BMP letter
  and a lone surrogate. The links fail with each of `IllegalAccessError`, `IncompatibleClassChangeError`, `ClassNotFoundException`,
  `NoClassDefFoundError` (twice), `ClassCircularityError`, `UnsupportedClassVersionError`, `ClassFormatError`, `VerifyError` and
  `SecurityException`, and some link ok. Every outcome, message and cause class is the same in both, and the child ends with status 0.
  Two things are set aside in the messages: identity hashes, and UTF-8's `?` for a lone surrogate (both diagnostics). `no-escape`
  (`LinkChild.escape` returns its field) is caught.
  - Requests travel as `writeUTF`, which is exact for every `String`. An entry name that does not fit 65535 bytes of modified UTF-8
    stops the render when the child starts. A class file cannot carry such a name, so this is a stop and never a link.
  - The parent takes the first line that carries the request's mark and sequence, and a reply always starts with `ok` or `fail` before
    any name. The JVM's own output on the child's stdout (unified logging's default `all=warning:stdout`, `_JAVA_LAUNCHER_DEBUG`) has
    no mark.
- *Stops, as stated.* The module tests' fake children cover a child that does not start, ends before it reports, replies otherwise,
  or ends abnormally when closed. I added no case of my own: no input I could build makes the real child do any of these.

### What I tried that did not break it (all filed as section 9)

- **The launch sets `java.home` with no input argument** (section 9 (c)). This is the one source I found that the child's form reads
  from the renderer. `java -XXaltjvm=<dir>/lib/server` loads `<dir>`'s `libjvm.so`, and HotSpot then takes `java.home` from that
  path. With `<dir>` laid out as a JDK (a copy of the pinned `libjvm.so`, every other entry a link to the pinned home, `bin/java` the
  relaunching script), that JVM has `java.home = <dir>`, the pinned version (its image is the pinned one through the link) and only
  listed input arguments: `-Dsun.java.launcher.is_altjvm` is among the properties HotSpot leaves out.
  - Its child would be `<dir>/bin/java`, the script. In the in-process link of round 4 this launch changed nothing.
  - The CLI launched this way stops before it renders: `JDK_IMAGE_MISMATCH home=<dir> … actual=process-image-inconsistent`.
    `checkedTool` requires `/proc/self/exe`, the mapped `libjvm.so` and `java.home` to share one home, and it hashes that whole home
    (`bin/java` included, `*.jsa` excluded) against the pin.
  - So the child's "pinned JVM's own java" holds, but by that check (O9), not by the version check that `LinkProcess`'s javadoc
    names. With a plain `-Djava.home=` the render stops at `RendererArguments` (an input argument off the list).
- **Environment variables.** The JDK 21 VM and launcher read options from `JAVA_TOOL_OPTIONS`, `_JAVA_OPTIONS` and
  `JDK_JAVA_OPTIONS`, and the child removes all three. Of the others:
  - `CLASSPATH` is overridden by `-cp`, and `JAVA_HOME` is read only with `-XXaltjvm`, as above.
  - `_JAVA_LAUNCHER_DEBUG` prints lines without the mark.
  - `LD_PRELOAD` and `LD_LIBRARY_PATH` load native code, which the program's run reads alike; they are no source of JVM options.
  - The renderer is always started by the pinned `java` launcher (`checkedTool`), so `JDK_JAVA_OPTIONS` also reaches the renderer's
    own input arguments. Its hidden forms, `-XXaltjvm` and the three properties left out, either stop at `checkedTool` or do not
    change a link. The removal is therefore defence in depth; section 9 (d) pins it (`child-env-kept`, 1 line).
- **Files.** The product JVM ignores `.hotspotrc` and `.hotspot_compiler` in its working directory, and the child's directory is fresh
  anyway (`child-cwd-kept`, 1 line). The files under `java.home` are the pinned home's, which the program's run reads alike; the CDS
  archives (`*.jsa`) are outside the hash and are read alike too.
- **The class path.** `JarLinker`'s parent is the platform loader and it sends every other name to the jar's entries, so the child's
  class path (the two code sources) is never read for a jar class. `linker-parent-first` is now an equivalent mutant (0 new lines,
  alone): the child's own layer is the default one.
- **The child's arguments.** `child-args-export` (the child given `--add-exports=java.base/sun.security.util=ALL-UNNAMED`, and
  `JarLinker` no `require()`) is caught by sections 7 and 8 (10 lines): what the child is configured with reaches the set.
- **The `require()` calls** (asked by the request).
  - The call in `render` is still needed. `ProgramBootLayer`'s `ModuleFinder.ofSystem()` follows `--patch-module` (O6), and KS4's
    function reads the renderer's system loader (O7). Section 9 (a) pins the person's rule: an off-list argument that changes nothing
    a render reads (`--add-exports=java.base/java.lang=ALL-UNNAMED`) stops the render, named. `revert-F3` now takes out the renderer's
    two calls (`render`, `LinkProcess.link`) and is caught there, and so is `module-option-any`.
  - The call in `LinkProcess.link` is redundant on the CLI's one path (`render` calls first). The one in `JarLinker.link` runs in the
    child, on its listed arguments.

**F1 to F3 again.** Section 3's F1 lines, section 6's F2 lines and section 7's F3 lines are ok.
- `revert-F1` brings back 7 lines and `revert-O4` 1, as in round 4.
- `revert-F2` brings back 3 (round 4: 4). The fourth was the renderer's link reading its own `ModuleLayer.boot()`, and the child's
  layer is the default one.
- `revert-F3` and `module-option-any` bring back 1 each, now through section 9 (a): a renderer argument no longer reaches a link.

KU3 7.2, KS4 2.6.1, L29, L35 and N9: sections 1, 2, 4 and 5 are ok, and their plants give round 4's counts.

### Observations (no finding against the branch)

- *O9 (text).* `LinkProcess`'s javadoc and the request's answer say the child's java is the pinned one because jdk-closure "has
  checked" `java.home`'s version. The version check reads the image of the running JVM, not `java.home/bin/java`. What holds the
  clause under `-XXaltjvm` is `checkedTool` (M6-P1-f1), which every CLI command runs first. A `ClosureListing` used outside the CLI
  (module tests, this set's probe) has no such guard. No product path does that, so there is nothing to file.
- `RendererArguments`' javadoc still says that a link runs "in this JVM" (the request says so; the file is round 4's).
- *Not attacked:* a process that attaches an agent to the running child (no launch); native code injected by `LD_PRELOAD`; a
  modified CDS archive (outside the image hash, and read alike by the program's run).

### The sets

- **Filed: `review/M6-T2d-f1`, round 5.**
  - Section 9 (the link child, nine checks) and `tools/Form2df1.java`.
  - The plants `revert-F4`, `child-java-from-path`, `child-env-kept`, `child-cwd-kept`, `child-args-export` and `no-escape`;
    `revert-F3` retargeted at the renderer's two calls.
  - `fix-F4` retired (the branch repaired F4 in another form). `linker-parent-first` moved to `EQUIVALENT`.
  - `want` goes from 88 to 97; `README.md` and `reads` updated.
  - Sections 1 to 8 before the additions: 88 ok, 0 FAIL, so F4's lines clear (W21.5 s, 33.5 user s, 2.3 sys s).
  - With them, on `4f2b98f7a`, alone: **97 checks, 97 ok, 0 FAIL**, W23.0 s, 35.9 user s and 2.5 sys s (1-minute load 0.3 to 1.0).
  - `scripts/gate.sh --prove-reads M6-T2d-f1` passes with only what the set declares (97 ok, W26.9 s).
  - *Power* (`plants.sh` in two halves of eleven, 4m40 and 4m54, both exit 0). Every plant is caught:
    - `roots-five` 5, `roots-no-string` 8, `roots-all` 8, `no-n9` 21, `n9-next-any` 19, `n9-skip-to-test` 6, `n9-final-any` 20,
      `n9-receiver-exempt` 1, `n9-ctor-exempt` 1, `n9-arrays-closed` 1, `roots-image-names` 2;
    - `revert-F1` 7, `revert-F2` 3, `revert-O4` 1, `revert-F3` 1, `module-option-any` 1;
    - the new plants: `revert-F4` 5, `child-java-from-path` 2, `child-env-kept` 1, `child-cwd-kept` 1, `child-args-export` 10,
      `no-escape` 1.
- **The other sets that read the listing, each alone, unedited:** `review/M6-T2d` **216 ok** (W21.3 s). Its `plants.sh` ran in two
  halves of twelve and thirteen (4m12 and 4m53, both exit 0), and all 25 plants are caught (`revert-F6` 22, `revert-F7` 4).
  `review/M6-T2c` **75 ok, 0 failed** (W12.2 s).
- **Unchanged, alone:** `review/M5-T2d` **568 ok** (W3.1 s).
- **Not run:** as in round 1.

**Next.** Approved: F4's repair holds against its statement and against every source of the child's configuration I could build, and
F1 to F3 hold. The builder's gate on lane T and the merge follow. No gate ran here; nothing timed ran.
