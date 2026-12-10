# M6-T2a, the architect's second redesign after step 0's round 2: the evidence (2026-10-13)

Decision "M6-T2a-r2" and `plan/M6-tasks.md`, "Task 2: the design" (as redesigned again), cite this note as "r2 note, section n". It holds what the second redesign measured: the forms of a class-path element and how the pinned JVM and today's index read each (section 1), the same forms in real jars (section 2), what the pinned kotlinc writes in place for ranges and loops (section 3), F1's class restated with its two parts (section 4), the cost on record (section 5), round 2's set read by the form (section 6), and the promise's sentence (section 7). Nothing here is a rule: the rules are M6-T2a's text, after round 3 of step 0. The first redesign's evidence is the r1 note (`docs/notes/m6-t2a-r1.md`).

**Where it ran.** The architect's container, lane L2 (`--cpus=2`), 1-minute load 0.9 to 2.3. Probes of seconds under `build/m6-t2a-r2/` and then `build/m6-t2a-r2-probe/`; no store, no tier, no gate, no review set; `bin/achates` only for section 1's readers, with a scratch cache. Today's index (`achates.lift.ClassPath`, from the CLI's install) is asked as a record of today.

**The command.** From the repository root, `docs/notes/m6-t2a-r2/probe.sh > docs/notes/m6-t2a-r2/probe.txt` (about 25 s wall, 37 CPU s; two runs gave the same bytes). It ran once in `env -i HOME=/tmp PATH=/opt/java/openjdk/bin:/usr/bin:/bin`, and `probe.txt` is that run's output. The files beside it: `Forms.java` (the plants of section 1, read by the JVM's `URLClassLoader` in process and by `Who.java` on the application loader of a child JVM), `Readers.java` (section 1, "Readers": plants for `bin/achates scan`, `extract` and `check`, run with a scratch cache), `Census.java` (section 2), `ranges.py`, which writes `Ranges.kt`, and `Calls2.java` (section 3). `probe.txt`'s sections are 1 (forms), 2 (census), 3 (ranges) and 4 (readers).

## 1. The forms of a class-path element, and how each is read

`probe.txt`, section 1. Each row plants one form; each planted class carries a `MARK` string that says which bytes it is. Two readings of the pinned JVM: the harness's loader (a `URLClassLoader` over the class path, parent the platform loader: `url`) and the application loader (`java -cp`: `app`). **They agree on every row.** Beside them, today's index: the non-platform names it enumerates, and where `find` reads a name from.

| Row | Form | The pinned JVM (both loaders) | Today's index | The redesign (KU3) |
|---|---|---|---|---|
| `dir` | a directory's `p/A.class` | `p/A.class` | the same | **Held**: read as the JVM reads it |
| `two-elements` | `p/A` in two jars | the first element's | the same | **Held** (first hit, both) |
| `mr-v9` | `Multi-Release: true`, `p/A` at the root and at `META-INF/versions/9/` | the versioned entry | the root entry | **Refused (CP1)** |
| `mr-f3` | F3's member: the shadow `Intrinsics` at `META-INF/versions/9/` only, before the jar | the shadow | the pinned jar's (no analysed name: P2k as worded passes) | **Refused (CP1, and P2k by `this_class`)** |
| `mr-module-info-class` | a class (no `ACC_MODULE`) called `module-info` at `META-INF/versions/9/` only | that class, under `module-info` | no such name | **Refused (CP1)** |
| `mr-n5` | `META-INF/versions/9/p/Sub.class` that says `META-INF/versions/9/p/Sub` (M4-T2a's N5) | that class, under `META-INF.versions.9.p.Sub` (the JDK versions no name under `META-INF/`) | not enumerated, though `find` reads it | **Refused (CP1)** |
| `plain-s27` | the same entry without the attribute (M4-T2a's S27) | the same class | enumerated, read | **Refused (CP1)**: one rule for every versioned path |
| `plain-v9`, `+force`, `mr-v22` | no attribute; the same with `-Djdk.util.jar.enableMultiRelease=force`; a version above 21 | the root entry in all three | the root entry | **Refused (CP1)**: a later JVM reads `22` and up; `jdk.util.jar.version` (a property that `JarFile` reads) selects among versions; CP1 makes all of it moot |
| `mr-module-descriptor` | a module descriptor at `META-INF/versions/9/module-info.class` | `NoClassDefFoundError` ("not a class because access_flag ACC_MODULE is set") | no name | **Held**: no class at any name (2.6 already drops the root one) |
| `mr-metainf` | `META-INF/x/Y.class` that says `META-INF/x/Y` | that class, under `META-INF.x.Y` | the same | **Held** |
| `class-path` | a jar whose manifest says `Class-Path: s.jar` (beside it, not on the class path: the shadow `Intrinsics`, `q/Hidden`), before the pinned jar | **both from `s.jar`**: the shadow runs in place of the pinned `Intrinsics` | neither (the pinned jar's `Intrinsics`; no `q.Hidden`) | **Refused (CP2)** |
| `index-list` (`+enable`) | `META-INF/INDEX.LIST` naming another jar, with and without `-Djdk.net.URLClassPath.enableJarIndex=true` | ignored in both | ignored | **Held**: the pinned JVM reads no jar index (21 of 405 real jars hold one: section 2) |
| `nested` | a jar holding `lib/s.jar` | nothing from the inner jar | nothing | **Held** |
| `dir-manifest` | a directory with `META-INF/MANIFEST.MF` (`Multi-Release`, `Class-Path`) and a versioned path | neither: a directory is read flat | the versioned file is an analysed name whose class file says another name: the run stops today | **Held** for the manifest; **refused (CP1)** for the versioned file, as today |
| `wrong-name` | `kotlin/jvm/internal/Intrinsics.class` that says `q/Other`, before the pinned jar | `NoClassDefFoundError` (wrong name), and **no later element is tried** | an analysed name in a package of the jar; the run stops today when it is read (the name check) | **Refused (CP4, and P2k by path)** |
| `wrong-name2` | `q/Fake.class` that says `kotlin/jvm/internal/Intrinsics`, before the pinned jar | the pinned `Intrinsics`; `q.Fake` is wrong-named | `q.Fake` an analysed name; its read stops the run today | **Refused (CP4, and P2k by `this_class`)** |
| `duplicate` | one jar with `p/A.class` twice | the second | the second (the same `ZipFile`) | **Refused (CP3)**: the choice is the zip reader's |
| `after-std` | the shadow `Intrinsics` in a directory after the pinned jar | the pinned jar's | no analysed name (first hit: the jar) | **Refused (P2k over every element at any position)** |
| `signed`, `signed-changed` | a signed jar; the same after its `p/A.class` changed | the class; `SecurityException` (digest error) | reads either | **Not claimed**: the JVM defines the bytes the index read or throws; standing condition 1 ("the JVM runs the bytes that Achates read") puts the throw outside A |
| `sealed` | `Sealed: true` on a jar with `p/A`, a directory with `p/B` | `p/A`; `p/B` throws `SecurityException` ("sealing violation") | reads both | **Not claimed**, as `signed` |
| `bang`, `hash` | elements at `…/bang!/u.jar` (beside a jar called `…/bang`) and `…/h#x %20/u.jar` | the element's own class | the same | **Held** |
| `not-a-zip`, `missing` | a file that is no zip; a path that does not exist | skipped | the run stops | **Held** (the index stops: the sound direction) |
| `inject` | the program's own code defines the shadow `Intrinsics` with `Lookup.defineClass`, through a full-privilege lookup on `kotlin.jvm.internal.Ref`, before anything loads it | the shadow: `uintCompare(1, 2) = 42` | (no element holds it) | **Not claimed** (section 4): standing condition 2 (*amended at decision "M6-T2a-r3": v2's standing condition 2 does not place it, round 3's F5; the person's sentence in KU5's sentence 3 does*) |
| `bootclasspath` | `-Xbootclasspath/a:boot.jar` (the shadow) | the shadow, from the boot loader | (not on the class path) | **Not claimed** (section 4) |

What the table shows: the rows in which the JVM and the index read different bytes or names are exactly `mr-v9`, `mr-f3`, `mr-module-info-class`, `mr-n5` (versioned paths) and `class-path`; CP1 and CP2 refuse them. `duplicate` agrees today only because both readers are the same `ZipFile`; CP3 removes the dependence. Every other form is read as the JVM reads it, or stops the run (the sound direction), or is placed by a standing condition.

**Readers** (`probe.txt`, section 4; `Readers.java`). The index is not the only reader of a class path: `achates scan` cuts it into units and makes its own list of each unit's classes (`Scanner`), which it then gives the lifter as the unit's analysed classes. Three plants, each `p.Base`, `p.Use` and one subclass of `p.Base` that the JVM loads: `p/module-info.class` declaring a class (no `ACC_MODULE`) in a directory and in a jar, and `META-INF/x/Sub.class` in a jar. For `p.Use#get(Lp/Base;)I`:

| Plant | The JVM loads | `achates scan --all` | `achates extract`, then `achates check` |
|---|---|---|---|
| `mi-dir` | `p.module-info extends p.Base` | **ACCEPTED**, `closed_world` with `p.Base` among its leaf classes | classes `p.Base`, `p.module-info`; REJECTED, `UNSUPPORTED_TYPE:Lp/Base;` |
| `mi-jar` | the same | REJECTED | the same |
| `metainf-jar` | `META-INF.x.Sub extends p.Base` | **ACCEPTED**, `p.Base` a leaf class | classes `META-INF.x.Sub`, `p.Base`; REJECTED |

`Scanner` skips, by its file name, every class file called `module-info.class` in a directory (at any depth) and every class file beneath a jar's `META-INF/`; the index reads both as classes, as the JVM does (M4-T2a's round 2 fixed the index, not the scan). So the scan's verdict rests on a leaf class that is not one, on a class path whose every class file is on the class path given to Achates: a finding on `main`, outside F1's class (no trusted name) but inside the class that this redesign closes for the index: every reader of a class path sees every class the JVM can load from it. "One reading" (KU3) is its rule; M6-T2h is its repair.

Not measurable here: a directory on a case-insensitive file system. The JDK's directory loader asks `File.exists()` of `dir/<name>.class` (`javap` of `URLClassPath$FileLoader.getResource`: the `..` check, then `File.exists`), so on such a file system `KOTLIN/…/Intrinsics.class` can answer for `kotlin.jvm.internal.Intrinsics`; the JVM then defines it only if its `this_class` says `kotlin/jvm/internal/Intrinsics`. That is why P2k reads `this_class` as well as the path (KU3).

## 2. The forms in real jars

`probe.txt`, section 2. `Census.java` over 405 distinct jars (by SHA-256): the CLI's install (37), Gradle 8.10's distribution (300) and the Gradle dependency cache (68 distinct). Neither fixtures nor conformance cases are jars: `achates fixtures build` writes directories, and the one jar on every fixture class path is the pinned library. So the fixtures need none of the forms; this census is the stand-in for M7's libraries, which are not chosen yet.

| Form | Jars | Which |
|---|---|---|
| `Multi-Release: true` | 27 | 16 whose only versioned class file is the module descriptor (read, no stop), 1 with no versioned class file, and the 10 below; no jar without the attribute holds a versioned class |
| a versioned class (not a descriptor): **CP1 stops** | 10 | `jackson-core` (2 versions), `kotlin-reflect` (2), `bcprov-jdk18on`, `jsch`, `junit-platform-commons` (2), `plexus-utils`, `snakeyaml`; none above version 21 |
| `Class-Path`: **CP2 stops** | 3 | Gradle's own launcher jars (`gradle-launcher`, `gradle-daemon-main`, `gradle-gradle-cli-main`) |
| an entry name twice: **CP3 stops** | 0 | |
| a class file not named by its entry: **stops today** | 1 | `gradle-api` (1,136 relocated entries) |
| `META-INF/INDEX.LIST` | 21 | Groovy's 16, Ant's 4, `objenesis`: read by no loader of the pinned JVM (section 1), so no stop |
| a jar inside a jar | 2 | Gradle's wrapper |
| signed | 7 | `ecj`, `jgit` (2), Bouncy Castle (3), `gradle-api` |
| sealed | 0 | |
| a class file beneath `META-INF/` outside `versions/` | 0 | |
| a class in one of the pinned jar's packages | 2 | another `kotlin-stdlib` (1.9.24) and its instrumented copy: P2k stops a run that holds one beside the pinned jar |

**14 of the 405 would stop a run under CP1 to CP4** (10 + 3 + 1; the 1 stops today). The pinned jar itself: `Multi-Release: true`, its one versioned entry the module descriptor, no `Class-Path`, no jar index, no name twice, no signature, not sealed; M6-T2d's listing renders these at each pin.

## 3. KU1's boundary: what the pinned kotlinc writes in place

`probe.txt`, section 3. `ranges.py` writes one function per position, range kind (`..`, `..<`, `until`, `downTo`) and width (`UByte`, `UShort`, `UInt`, `ULong`), and every pair of a value's width and the range operands' width: 338 functions that compile, and 42 forms that the pinned kotlinc refuses (a `UByte` or `UShort` value tested against a progression: "type inference failed"; kept in `Ranges.kt` as comments). `Calls2.java` lists, for each function, every instruction that names a class outside the unit (calls, fields, `new`, casts, `ldc` of a class, `invokedynamic`), and marks a function **in** when every one is an `invokestatic` of KU1's fourteen.

| Position | `..`, `..<`, `until` | `downTo` | `reversed()` of `..` or `downTo` | `reversed()` of `..<` or `until` |
|---|---|---|---|---|
| `x in r`, `x !in r`, a `when`'s `in r`/`!in r` arm (a literal bound or not; every width; every pair of widths) | **in** | out (`URangesKt.downTo-…`, `UInt.box-impl`, `CollectionsKt.contains`); with a `UByte` or `UShort` value, not Kotlin | out (`URangesKt.reversed`, boxing, `CollectionsKt.contains`) | out |
| `for (i in r)` (a literal bound or not; every width) | **in** | **in** | **in** | out (`URangesKt.until-…`, `URangesKt.reversed`, the progression's getters) |
| `while`, `do`-`while` on a comparison; `repeat` | **in** | | | |
| `r` stored in a local, returned; `r.contains(x)` by name; `r step k`; `r.first`, `r.isEmpty()`, `r.count()` | out (`UIntRange.<init>`, `URangesKt.until-…`/`downTo-…`, `URangesKt.step`, `UProgressionUtilKt.getProgressionLastElement-…`, the getters, `CollectionsKt.count`) | out | | |

The r1 note's census counted call instructions only. Read the same way as `Ranges.kt` (`probe.txt`, 3b), the set's `kt/Unsigned2a.kt` (round 1's 243 shapes) has a reference outside the unit that is no `invokestatic` in five functions, all outside the list: boxing (`boxed`, `nul`, `lst`), `Comparable` (`cmpIface`) and text (`toString`). So KU1's "every instruction that names a class outside the unit" holds for the whole list, not only its calls.

Round 2's set adds a range taken as a parameter (`paramIn`, `paramFor`: the getters): out. So the boundary is positional: **a range is written in place exactly when `a..b`, `a..<b` or `a until b` is the right side of an `in` test, or when `a..b`, `a..<b`, `a until b`, `a downTo b`, `(a..b).reversed()` or `(a downTo b).reversed()` is a `for`'s range**, and only then; `x in a downTo b` is a new member of F4's class (neither round measured it).

## 4. F1's class, restated, and its two parts

KU3 stated the class as "a name that a model trusts resolves, at run time, to bytes that the unit or the class path supplies". Section 1 splits it by where the bytes come from:
- **(a) From an element of the run's class path.** Every member found so far is here: the set's `shadow`, L29's `KotlinNullPointerException`, the `UInt$Companion` (r1 note, section 2), F3's versioned entry (`mr-f3`), and two more on `main` today for L29, found here: a manifest's `Class-Path` (`class-path`) and the order (`after-std` is harmless, but a shadow after the jar is no analysed name, so a P2k over analysed names depends on the order: round 2's N10). A tool that reads the class path can close this part, and only by reading it as the JVM does: P2k with CP1 to CP4.
- **(b) Defined otherwise.** The program's own code can define a class in a package of the jar with `Lookup.defineClass` before anything loads that name (`inject`: the shadow's `compare` then runs inside `uintCompare`); an agent, a class loader of the program's, or a JVM option (`-Xbootclasspath/a`, `bootclasspath`) can too. No reading of the class path sees these. For `java.*` the JVM closes this part too (`defineClass` prohibits the package, and `java.base`'s packages cannot be split); for the standard library only a promise word can. Promise v2 already has it: standing condition 2's "Behaviour" bullet binds each method that the activation calls and that Achates did not read to the pinned versions (round 2's N13), and standing condition 1 ("one class loader", "nothing outside the JVMS") binds the rest. KU5's third sentence must therefore claim (a) only, and name (b).

  *Amended at decision "M6-T2a-r3":* the paragraph's reading of v2 is wrong. Step 0's round 3 (F5) measured a shadow defined this way that behaves as the pinned method on what it is given and writes an extracted constant, and every word of v2's A holds on it. The person chose the sentence that places (b): "an execution in which the JVM has defined such a class, before or during the activation, is outside A", in KU5's sentence 3, citing no standing condition. The measurements above stand.

## 5. The cost on record

- **Fixtures, goldens, conformance cases, generated programs:** none moves. Their class paths are directories and the pinned jar (`docs/fixture-format.md` section 5); the four places on record that define a class in a package of the jar are the r1 note's section 4, unchanged (P2k over every element at any position adds none: the three that are not the set's run without the jar).
- **Review sets** (`git grep` for `Multi-Release`, `META-INF/versions`, `Class-Path`, `INDEX.LIST` over `tests/`, `frontend/`, `conformance/`, `generator/`, `mutation/`, `scripts/`):
  - `review/M4-T2a` (`tools/Scenarios.java`): S22 (a multi-release jar's versioned `p/Sub`: M4-T2a's note N1), S27 (a plain jar's `META-INF/versions/9/p/Sub` that says so), S28 (the same in a multi-release jar: N5), each a lifted document today, stop under CP1; I6 (a directory's versioned `p/Sub`) stops today and under CP1, with another message; I5 (a directory's versioned module descriptor) is unchanged. `tools/Index2a.java`, the set's second reading of 2.6, reads a multi-release jar as its root entries and must read CP1. N1 and N5 have been open questions for the text since M4-T2a; CP1 answers both.
  - `review/M6-T2a` (`tools/P2k2a.java`, `expected/p2k.txt`): the `index` lines of `shadow:kt:jar`, `knpe`, `companion`, `unit-mr.jar`, `rezip` and now `jar:shadow:kt` become stops; `achates mr`'s three lines become one stop; `member`, `mr` and `reflect` are the JVM's and do not move.
- **Module tests:** `frontend/lift`'s `ClassIndexTest.versionedPathsAreExcludedOnlyByTheMainMultiReleaseAttribute` pins today's reading for five manifests; under CP1 each stops.

## 6. Round 2's set, read by this form

`tests/fixtures/review/M6-T2a/expected/p2k.txt` at `481b5530`:
- `ranges`: the functions within the fourteen are the in-place forms of section 3 (`inR`, `loopU`, `shortDown`, `longUntilOpen`, `byteFor`, `whenByte`, `untilWhen`, `notInUntil`, `whileLe`, `idxLoop`, `revClosed`, `revDown`, `revClosedL`, and the mixed widths); every function outside them is an out-of-place form of KU1's list by name (`revUntil`, `revOpen`, `revUntilL`, `inReversed`, the five `stored…`, `paramIn`, `paramFor`, `containsCall`, `stepLoop`). No line stands against the form.
- `index`, `achates mr`: as section 5.
- `member`, `mr`: the JVM's readings of members of part (a); every one is in a run that P2k with CP1 stops.
- `reflect`: the two names that the jar's reflection loads lie in no package of the jar, and no K row, L29 call or KS4 constructor reaches them (`reach`, round 2's N12); a unit call of `Reflection` or `addSuppressed` is the unit's own `UNKNOWN_EXTERNAL`.

## 7. The promise: KU5's third sentence

As M6-P1's draft has it from the first redesign: "Beside 'the classes of the JDK are the JVM's own': in a run whose class path holds the pinned standard library, no analysed class lies in one of its packages (the tool stops the run otherwise), so its names are its own." Two things are wrong with it after round 2: "analysed class" is the index's reading, which missed F3's versioned entry (the premise held and the conclusion did not), and "its names are its own" claims part (b) of section 4, which no mechanism gives. The meaning that the person approved (the rows of the standard library, the kind in standing condition 2, and the stop) stands. The sentence as redesigned is in KU5.
