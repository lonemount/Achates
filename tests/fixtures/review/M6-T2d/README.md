# Reviewer fixtures for M6-T2d: the closure listing with the unsigned rows and the pinned standard library

Filed by the reviewer on 2026-10-20, round 1, on branch `M6-T2d` (`240172a9`, the builder's commit), against `git diff
main...M6-T2d` (`frontend/jdkclosure`, `frontend/cli`'s `jdk-closure`, `docs/jdk-model-closure.txt`, the gate's closure key). The
verdict is `docs/reviews/M6-T2d.md`. The image's part of the listing (E1's 35 rows and KU1's seven J rows, G, the six blocked range
fills) is `review/M5-T2d`'s, brought to the 42 rows and format 3 in the same commit.

Round 2 (reviewer, 2026-10-20, on `6b20137b`: the builder's repairs `57b40d48` and `main` merged): F1 to F4's fifteen lines pass, and
nothing else moved (the one check fewer is `nest52`'s reach comparison, which the set makes only when the branch renders). Round 2
adds 13 plants and their JVM witnesses for findings F5 and F6, the rules they need in `tools/Raw6d.java`, and `revert-F1` to
`revert-F4`, `fix-F5`, `fix-F6` and `fix-all2` in `tools/plants.py`.

Round 3 (reviewer, 2026-10-20, on `16576d5c`: the builder's repairs `4b4bbba1` and `main` merged): F5 and F6's 27 lines pass, and
nothing else moved (the twelve checks fewer are the reach comparisons of the twelve plants on which the branch now stops, as for
`nest52` in round 2). Round 3 adds three plants and their JVM witnesses for finding F7 (`nest-host`, `nest-host-version`,
`nest-host-final-super`), JVMS 5.4.4's resolution of the nest host in `tools/Raw6d.java`, and `revert-F5`, `revert-F6` and
`fix-F7` in `tools/plants.py`.

M6-T2d-f1, its reviewer step (reviewer, 2026-10-23, on `87e097fe9`): the set brought to that branch, which reads KS4's constructors
through the lifter's function (`ModelRoots.reach(JdkImage)`, `LibraryRoots`). `tools/Probe6d.java` asks `ModelRoots.reach` on the
pinned jar; `run.sh` and `tools/plants.sh` add the install's `lift`, `ir`, `kotlin`, `kotlin-metadata-jvm` and `asm-analysis` jars
(a render over a jar loads `achates.lift`); `revert-F1` is ported to `ModelRoots.l29()` and `reach(JdkImage)`. That branch asks the
lifter's reader about every class of the jar, which stops `nest52` (CF4) and `wrong-name` first, so `revert-F2` and
`no-wrong-name-stop` showed no FAIL line: two plants, `nest52-unparsed` and `wrong-name-unparsed`, give the same forms names that the
function's name rule leaves unread (a `-`), and each of those mutants shows two FAIL lines again. 216 checks, all ok.
Round 2 there (on `1e7261eee`, whose `JdkImage.header` stops on a jar class that an image module outside the boot layer also holds):
`jar-first` makes that stop fire on every jar class, so `Probe6d` ends in an uncaught `IOException` with no FAIL line; `run.sh` fails
on it (exit 1, 5 ok), but `tools/plants.sh` judged FAIL lines only. It now counts a probe that ends without its summary line as a
FAIL line of its own (`FAIL probe ended without its summary: …`), and `jar-first` shows it. 216 checks, all ok; no check changes.
Round 3 there (on `a84636ae7`, whose `ProgramBootLayer` answers the program's boot layer for every reader of it): the branch's text
moved under two plants, so `jar-access-any` (the jar's access now reads `layer.isExported`) and `revert-F5`'s `JarLinker` line (the
linker asks the layer once, `if (boot) …`) are ported to it with their meaning kept (`revert-F5`: a boot-layer name the image lacks
falls back to the jar). 216 checks, all ok; `plants.sh` (two halves, 4m27 and 4m36) catches all 25 (`jar-access-any` 1,
`revert-F5` 3, the others as in round 2).
Round 4 there (on `0012400da`, whose `RendererArguments` stops every render in a JVM with an input argument off the lifter's
allow-list): `run.sh` and `tools/plants.sh` gave the probe the listing's path as `-Dprobe6d.listing=<path>`, a property off that
list, so every render in `Probe6d` stopped (69 ok, 31 FAIL, all that stop). The path now comes in the environment
(`PROBE6D_LISTING`, read by `Probe6d.pinnedListingPath`, the same default); no check changes. 216 checks, all ok (W19.8 s);
`plants.sh` (two halves, 3m52 and 5m07) catches all 25 (`jar-access-any` 1, `revert-F5` 3).

Round 4 (reviewer, 2026-10-20, allowed by the person after round 3; on `bc299e7e`: the builder's repair `13661b3e` and `main`
merged): F7's 4 lines pass, and nothing else moved (the two checks fewer are the reach comparisons of `nest-host-version` and
`nest-host-final-super`, on which the branch now stops). No check changes. `tools/plants.py` adds `revert-F7` and leaves `fix-F7`
out of `--list`.

**Property** (`plan/M6-tasks.md`, "Task 2: the design", KU1 to KU3 with N12, and M6-T2d; `docs/ir-spec.md` 7.2 on branch `M6-T2a`;
L29 and KS4 of `docs/ir-spec.md` on this branch). The listing adds KU1's seven J rows to the image's root set and the seven K rows
as a second root set, each edge resolved as the pinned JVM's application loader resolves it (in the image, a package of a module of
the boot layer from that module alone; then in the pinned jar; with JVMS 5.4.4's access), each class of the jar that G reads being
one that the pinned JVM derives and links (JVMS 5.3.5, 5.4.1), with E3's grammar unchanged, so that an admitted K row's call enters
no code the listing does not show and ends in no `Error`;
and it renders, as facts for review, each K row's owner and flags, the jar's packages and its facts under CP1 to CP4, each K row's
initializers' string, class and dynamic constants, and the reach of every call whose pinned code a model stands for (KU3's trusted
names: the K rows, L29's calls, KS4's constructors) with its counts of reflective loaders and dynamic sites, so that a changed pin
shows in each.

**Run.** `tests/fixtures/review/M6-T2d/run.sh [--deep] [<repo root>]`; the gate runs it (about 28 CPU s alone since round 2: javac,
one probe JVM, one JDI debuggee, 17 child JVMs, 20 since round 3; about 19 CPU s on `16576d5c`, where the branch links each jar class G reads), and
`make deep` runs `--deep` too (about 42 CPU s; 26 on `16576d5c`). It needs `java` and `javac` (the pinned
JDK 21, with `jdk.jdi`) and the CLI's install (`bin/achates --version` builds it), whose `jdkclosure`, `asm`, `asm-tree` and
`asm-util` jars the tools compile against and whose one `kotlin-stdlib` jar is the jar the CLI renders (`Compilers.kotlinStdlib()`:
where its loader found `kotlin.Unit`). No file of the set carries the fixture marker: the judged artefacts are the listings that the
branch's program writes.

| File | What it is |
|---|---|
| `tools/Raw6d.java` | The reviewer's second reading of G with the second root set: `review/M5-T2d`'s `Raw2d` (raw class files, no ASM; JVMS 5.4.3.3, 5.4.4, 5.5), copied and extended by what the JVM does with a jar on the application class path: a name of an image class resolves in the image alone, a name of a jar class in the image first, then in the jar's root entries; a jar class is in the unnamed module (it reads every module; an image class is accessible to it when public and in a package exported to everyone); the nest of a class file below version 55.0 is the class alone (JVMS 4.7.28 and 4.7.29 are attributes of 55.0 and above, and the pinned JVM ignores them below). Round 2: a name that the image lacks and whose package a module of the boot layer holds, or that is in `java/`, is never read from the jar (the application loader asks such a package's module alone; `defineClass` refuses `java.*`): the render stops (F5); each class of the jar that G reads (a root's owner, each edge's symbolic class, each target's declaring class) is derived and linked by the probe's own JVM, in a loader that reads the jar as the application loader does, without initializing it (`Class.forName(name, false, loader)`, then `getDeclaredMethods()`, before which HotSpot links the class), and a `LinkageError` or `SecurityException` stops the render (F6); a superclass chain that comes back stops it too. Round 3: a private call's access asks each class's nest host (JVMS 5.4.4); the host that a 55.0 class names is resolved (5.4.3.1), so a class of the jar is derived (`Class.forName(name, false, loader)`, not linked), and when the pinned JVM cannot derive it the class is its own nest host (`docs/notes/nestmates.md`; HotSpot's `InstanceKlass::nest_host`), and the call's access fails (F7). It prints the listing's G lines in format 3. |
| `tools/Facts6d.java` | The second reading of the Kotlin facts: the jar's facts (SHA-256; `Class-Path`, `Multi-Release`, `Implementation-Version` as `JarFile` reads the main section; the packages of the root class entries; the versioned class entries, a module descriptor told by `ACC_MODULE` at 53.0 and above; the names twice, read from the central directory itself; the root class files that declare another name), each initializer's counts, and the reach walk as the builder's note words it (resolved calls, overrides in jar subclasses of a virtual call's owner, initialization, overrides of image methods by an initialized jar class; image methods counted, not expanded). Beside the format's lines it records a dynamic constant's `ldc` and a call that resolves to a reflective loader through another class's name. |
| `tools/Probe6d.java` | In package `achates.jdkclosure` (it calls the branch's `ClosureListing`, `JdkImage.withKotlin` and `ModelRoots` from the install's jar). (1) **texts**: the J and K tables against KU1's fourteen descriptors written out here; L29's exact signatures and KS4's modeled classes read from `docs/ir-spec.md` (four and five on this branch), and the reach's roots against them. (2) **pinned**: the branch's render of its 49 roots over the pinned jar: its G lines equal `Raw6d`'s byte for byte; each K row its own owner's, `public static`, in G, admitted; the jar's facts equal `Facts6d`'s and the r2 note's (the module descriptor alone, no `Class-Path`, `Multi-Release: true`, 994 classes in 47 packages); every class of a K row's initialize facts has a `kotlin-initializer` line and every line's counts are `Facts6d`'s; the reach equals `Facts6d`'s walk from the branch's own roots, and is checked against the walk from the texts' roots; the fresh render equals the committed `docs/jdk-model-closure.txt`. (3) **jvm**: the pinned JVM under JDI (one debuggee, the jar on its application class path; `probes/review6d`) runs each of the texts' reach roots (the K rows on edge values, the four L29 calls on a reference and on `null`, the nine KS4 constructors) and each K row: every method of the jar it enters must be a `reach method`; every method a K row enters from the driver or an in-G closure method must be a closure method or the initializer of an initialize class; and a power check. (4) **plants**: 18 copies of the pinned jar with one change each, built with ASM, rendered by the branch and read by the reviewer (equal, or both stop), each with the facts the texts give it, and the branch's reach against `Facts6d`'s walk: `none`, `dup-name`, `dup-resource` (CP3), `wrong-name` (CP4), `versioned-class` (CP1), `class-path` (CP2), `blocked-k`, `missing-edge`, `clinit-ldc`, `field-init`, `loader` and `indy` (the census's controls), `loader-subclass` (F4), `condy` (F3), `image-first`, `unexported`, `nest52` (F2) and `nest55` (its control). A child JVM (`probes/review6d/Run.java`) runs four of them: the bootstrap of `condy` runs, `loader-subclass` loads `review6d.Marker`, `nest52` throws `IllegalAccessError`, `nest55` returns. Round 2's 13, in each of which `uintCompare` first calls `f()I` of a new class of the jar: F5's `split-package` (`javax/swing/Foo6d`), `split-java` (`java/lang/Foo6d`), `java-package` (`java/foo6d/Foo6d`) and their control `jar-package` (`kotlin/Foo6d`); F6's `edge-version` (66.0), `edge-sealed` (implements the sealed `java.lang.constant.ConstantDesc`), `edge-final-super` (extends `Integer`), `edge-unexported-super` (extends `jdk.internal.misc.VM`), `edge-circular`, `edge-format` (a method both public and private), `edge-verify` (a method that does not verify), `edge-symbolic` (the call names a 66.0 subclass), and `root-verify` (`UnsignedKt` itself does not verify). For each, a child JVM runs `review6d.Call6d`, which Probe6d writes into the app dir: a `main` whose own `invokestatic` calls `uintCompare(1, 2)`, as a program's call site does (`Run`'s method-handle lookup links the class before the call and reports a failed link as a missing method); the JVM's throwable is checked, and the listing must not admit the row (the control: `-1`, admitted). Round 3's 3, in each of which `UInt` and `UnsignedKt` (55.0) name a new class of the jar, `kotlin/Host6d`, as `NestHost`, `Host6d` lists both in `NestMembers`, and `uintCompare` first calls `UInt`'s new private static `cmp6d(II)I`: F7's `nest-host-version` (`Host6d` is 66.0) and `nest-host-final-super` (`Host6d` extends `Integer`), and their control `nest-host` (`Host6d` is a 55.0 class). `Call6d` runs each: on the two F7 plants the JVM throws `IllegalAccessError`, and HotSpot's message names each nestmate's failed host resolution (`UnsupportedClassVersionError`, `IncompatibleClassChangeError`); on the control it returns `-1` and the listing admits the row with `cmp6d` in its closure. `--deep`: every static method of the jar (6,769) in batches of 63 roots, both readings equal on their 16 flag bits (`review/M5-T2d`'s note N1: ASM's `ACC_DEPRECATED` on 421 root lines). |
| `probes/review6d/` | `Gate` (the window), `Debuggee` (the JDI side), `Run` (a child JVM's call through a method handle: `Method.invoke` reads an NPE whose stack trace kotlin's `sanitizeStackTrace` cut as its own argument error), `Marker`, `Marker2` (what the `loader-subclass` and `condy` plants load). `Call6d` is no file: Probe6d writes it (round 2). |
| `probes/Cast6d.kt` | `--deep` only: compiled with the pinned kotlinc (the install's compiler jars, the fixtures' flags), it calls all four L29 signatures; `x as IntArray` writes `Intrinsics.checkNotNull(Object, String)`. |
| `tools/plants.py`, `tools/plants.sh` | By hand, not in the gate: 18 plants of the branch's `frontend/jdkclosure` sources (the jar's facts, the jar's access to the image, the order image-then-jar, the initializer facts, the reach's walk and census, the tables), each shown by at least one FAIL line that the unchanged copy does not have; and the reviewer's candidate repairs `fix-F1` to `fix-F4` and `fix-all`, each clearing its finding's FAIL lines and adding none (the committed listing's check set aside for them: a repair renders other bytes). Round 2 (on `6b20137b`): the 18 again, `revert-F1` to `revert-F4` (each round-1 repair undone: 12, 2, 1 and 1 new FAIL lines), and the candidates `fix-F5` (the reader's package rule: clears F5's 9 lines), `fix-F6` (the JVM's derivation and linking in a loader that reads the jar as the application loader does: clears all 27, F5's too) and `fix-all2` (both: all 27, none added); round 1's candidates apply to `240172a9` only, and `--list` leaves them out. Round 3 (on `16576d5c`): the 18 and `revert-F1` to `revert-F4` again (12, 2, 1 and 1), `revert-F5` (the reader's package rule and the linker's boot packages both undone: 3 new FAIL lines, `split-package`'s; the linker alone still refuses a new `java/` class, as `defineClass` does) and `revert-F6` (no jar class linked: 18), and the candidate `fix-F7` (the nest host that G reads is linked by the branch's `JarLinker`, which stops the render when the JVM cannot derive it: clears F7's 4 lines, adds none); round 2's candidates apply to `6b20137b` only and `--list` leaves them out too. Round 4 (on `bc299e7e`): the 18, `revert-F1` to `revert-F6` again (12, 2, 1, 1, 3 and 22: with no jar class linked, F7's 4 lines fail too) and `revert-F7` (the builder's nest-host link undone, which gives back round 3's `ClosureListing.java` byte for byte: 4); `fix-F7` applies to `16576d5c` only and `--list` leaves it out. |

**Findings** (`docs/reviews/M6-T2d.md`). Round 1's F1 to F4 are repaired (`57b40d48`): their lines pass on `6b20137b`. Round 2's F5
and F6 are repaired (`4b4bbba1`): their 27 lines pass on `16576d5c`. Round 3's F7 was 4 FAIL lines of the set on `16576d5c` (two
for each of its two plants); it is repaired (`13661b3e`), and its 4 lines pass on `bc299e7e` (round 4).
- **F7** (a changed pin): G reads a nest host for a private call's access, a class of the jar that is neither a root's owner, an
  edge's symbolic class nor a target's declaring class, and the repair of F6 never asks the JVM to derive it. When the pinned JVM
  cannot derive the host, JVMS 5.4.4 makes each nestmate its own host, and the private call throws `IllegalAccessError`; the
  listing admits the row (`nest-host-version`, `nest-host-final-super`).

Round 2's findings:
- **F5** (a changed pin): a jar class in a package of a module of the boot layer (`javax/swing`, `java/lang`) is resolved from the
  jar, where the pinned application loader asks that module alone and the call throws `NoClassDefFoundError`; one in a new `java/`
  package throws `SecurityException`. The listing admits the row (`split-package`, `split-java`, `java-package`).
- **F6** (a changed pin): a class of the jar that G reads but the pinned JVM does not derive or link (an unsupported version, a
  sealed, final, interface or inaccessible supertype, a circular chain, a format error, a method that does not verify; the K row's
  own class not verifying) gives an admitted row that the JVM ends in that `LinkageError` (the `edge-*` plants and `root-verify`).

Round 1's findings:
- **F1** (at the pin): the reach renders the plan's eleven roots, but `docs/ir-spec.md` on this branch trusts twenty calls of the
  pinned jar: L29 has four signatures since M6-T1a's text (`checkNotNull(Object, String)`, which kotlinc writes for `x as T`), and
  KS4 models five library exception classes since M6-T4a's text, nine constructors. Ten methods and four classes of the jar that
  the JVM runs under those calls are not rendered (`texts`, `pinned`, nine `jvm reach-*` lines).
- **F2** (a changed pin): G's private access honours `NestHost`/`NestMembers` in a class file of version 52.0; the pinned JVM ignores
  them below 55.0 and throws `IllegalAccessError`, which the listing admits (`plant nest52`, two lines).
- **F3** (a changed pin): the census reads an `ldc` of a dynamic constant as nothing; its bootstrap runs and loads a class, and
  neither count moves (`plant condy`).
- **F4** (a changed pin): the census matches a reflective loader by the call's spelled owner; `SecureClassLoader.loadClass`, which
  resolves to `ClassLoader.loadClass(String)`, is not counted (`plant loader-subclass`).

**What the set does not judge.** The image's rows (`review/M5-T2d`). The outcomes of the K rows on their edge values (M6-T2b's
models and M6-F3's cases). Whether a K row links (M6-T2f; KU2). The text's choices (G, leaving initializers to `clinit_ok`, the
census's families), which M6-T2a's step 0 attacked. The gate's key (`jdk_closure_tree`), probed by hand: `docs/reviews/M6-T2d.md`.

**What the set reads** (`reads`): the CLI's install (`cli`), `docs/ir-spec.md` (L29's signatures and KS4's classes) and
`docs/jdk-model-closure.txt` (the committed listing).
