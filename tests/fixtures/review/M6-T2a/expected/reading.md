# The design's verdict for each probe group, by hand

Round 1 (`plan/M6-tasks.md`, "Task 2: the design", KU1 to KU4 as first written; `git show 9ad4c4a1:plan/M6-tasks.md`) read
`kt/Unsigned2a.kt` through `expected/probes.txt` and `expected/meta.txt`. Round 2 read the first redesign (decision "M6-T2a-r1";
`git show 534e1823:plan/M6-tasks.md`) through those pins and `expected/p2k.txt`. Round 3 reads the second redesign (decision
"M6-T2a-r2", KU1 to KU5; `docs/notes/m6-t2a-r2.md`, "r2 note") through all of them and `expected/forms.txt`, by the r2 note's
sections 1 (the forms of a class-path element), 3 (what kotlinc writes in place) and 6 (round 2's set read by this form).
"Design" is what the design as written gives; "probe" is what the pins show on the pinned toolchain. A group whose two columns
disagree, or whose design column cannot be filled from the text, is a finding or a note of `docs/reviews/M6-T2a.md`.

## Round 3: the set's functions, read by the second redesign (r2 note, section 6)

The second redesign changes nothing for `kt/Unsigned2a.kt`: under promise v2 the call-free and J-only functions are taken by the
rows and every function with a K call is `UNKNOWN_EXTERNAL`; from v4 and M6-T2f the K functions are taken; the functions outside
the list stay `UNKNOWN_EXTERNAL` either way. The round-2 table below stands, with its `shadow` row read by P2k over every element.

| Group (`kt/Unsigned2a.kt`, `probes.txt`) | Design: under promise v2 (J alone) | Design: from v4 and M6-T2f (J and K) | Probe | Verdict |
|---|---|---|---|---|
| no platform call: `eqI`, `neI`, `eqL`, `eqB`, the 16 conversions to a signed type, `maxC`, `minC`, `maxCL`, `litL`, `litB`, `litS`, `maxB`, `mulWrap`, `whenI`, the accessors of `F`, `G`, `K`, `K2`, `wrap`, `unwrap`, `id`, `callDflt`, `dflt$default`, `len`, `arrOf`, `nulB` | no row needed | the same | the `shape` lines hold no `invokestatic` of a platform class (`call` census) | agrees |
| J only: `ltI`, `leI`, `gtI`, `geI`, `cmpI`, `uIntCmpRaw`, `divI`, `fdivI`, `divZero`, `remI`, `modI`, `ltL`, `cmpL`, `divL`, `fdivL`, `divRaw`, `remL`, `modL`, `toUL`; M5's `bits`, `trail`, `lead` | taken (KU2: as M5's rows link) | taken | one of the seven J descriptors, and nothing else; today `UNKNOWN_EXTERNAL` (`achates plain`) | agrees |
| K, a constructor: `addI` … `addIL`, `b2s` … `C2i`, `shlI` … `sh`, `andI` … `invS`, `F.sum`, `K.get`, `K2$Companion.sf`, `alias`, `retOnly`, `retB`, `retL`, `dflt`, `sumArr`, `twice`, `ext`, `fieldRead` | `UNKNOWN_EXTERNAL` (the constructor is a K row, unlinked under v2) | taken | `kotlin/U<T>.constructor-impl` alone; today `UNKNOWN_EXTERNAL` | agrees |
| K with J: `ltIB`, `ltBI`, `loopW`, `noUcmp`, `absDiff`, `divB`, `fdivB`, `divS`, `divIB`, `divSB`, `noU`, `noUB`, `remB`, `remS`, `modB`, `modIB`, `modS`, `modLS`, `ltIL`, `ltLI`, `ltLB`, `cmpIL`, `divBL`, `divLB`, `divIL`, `remLI`, `noUL`, `rot`, `rotR` | `UNKNOWN_EXTERNAL` | taken | a J descriptor and a constructor | agrees |
| K, `Intrinsics.compare(II)I`: `ltB`, `cmpB`, `ltS`, `cmpS`, `ltBS`, `cmpBS` | `UNKNOWN_EXTERNAL` | taken | `iand 255`/`65535` on both, then `compare(II)I`; the catalog's "R" today | agrees (one owner: KU1; KI1 says so too) |
| K, `uintCompare`, `ulongCompare`: `inR`, `inU`, `inL`, `inB`, `loopU`, `loopD` | `UNKNOWN_EXTERNAL` | taken | the two descriptors, with a constructor for the loops | agrees |
| no row: `high`, `low`, `maxI`, `minL`, `coerce`, `coerceIn`, `toD`, `toF`, `fromD`, `fromDL`, `str`, `strR`, `parse`, `hc`, `eqAny`, `cmpIface`, `boxed`, `nul`, `lst`, the arrays, `Meters`' `toString-impl`, `hashCode-impl`, `equals-impl0` | `UNKNOWN_EXTERNAL` | `UNKNOWN_EXTERNAL` | as round 1 | agrees |
| `shadow`, `achates shadow` (the unit's `Intrinsics` before the jar) | today: as pinned | the run stops at P2k (M6-T2g on): a class file of another element in a package of the jar, at any position | `index shadow:kt:jar`: the unit's `Intrinsics` is a class file in a package of the jar | agrees (P2k's purpose) |
| `edge` | the cells M6-T2b's models must give (N1) | the same | 898 cells equal the BigInteger reading; 615 C2 cells equal | nothing found |
| `meta` (KU4, N4 placed) | the flag at KN1's positions; a typealias flagged; a companion's `val`, a `@JvmStatic` bridge, a `$default`, a private primary constructor, a `UIntArray`, a box unflagged | the same | `expected/meta.txt` as round 1 | agrees |

## Round 3: round 2's probes, read by the second redesign (r2 note, sections 3 and 6; `expected/p2k.txt`)

| Group | Design (second redesign) | Probe | Verdict |
|---|---|---|---|
| `member shadow`, `member L29`, `member companion` | part (a) of F1's class: each is a class file of another element in a package of the jar; P2k stops the run at any position (`index shadow:kt:jar`, `knpe:kt:jar`, `companion:kt:jar`: 1 analysed name in a package of the jar each) | the JVM's record of each member with the harness's loader: the unit's bytes run with the unit first, the jar's with the jar first | agrees (the members' records, N14) |
| `index jar:shadow:kt` (the jar first) | P2k over every class file of every other element at any position: stops (round 2's N10 answered) | today's index lists no analysed name (the first hit is the platform jar); the design's P2k reads the unit's file by path | agrees: the text states P2k over every element |
| `index unit-mr.jar:kt:jar`, `mr`, `achates mr` (F3's member) | CP1: a class file beneath `META-INF/versions/` that is no module descriptor stops the run, whatever the manifest; P2k by `this_class` too | today's index lists no analysed name; the JVM loads the versioned entry (`mr`: `inR(5) = false`, `loopU(4) = 0`, `touch(null) = 1`); today's lifter writes `check.nonnull` and the rows' names (`achates mr`) | agrees: F3 closed by CP1 (the `index` and `achates mr` lines are the cost on record, r2 note section 5) |
| `index refl:kt:jar`, `reflect`, `reach` | the two names reflection loads lie in no package of the jar; nothing a K row, L29 or KS4 runs reaches them (94 methods, 0 reflective loaders, 0 `invokedynamic`); M6-T2d's listing renders the reach (N12) | as round 2 | agrees |
| `index kt:copy:jar`, `index kt:rezip:jar` | the pinned jar is the element whose bytes are the install's (N11): a copy passes, a re-packed copy is 994 class files in the jar's packages and P2k stops | as round 2 | agrees; KU5's sentence 3 says "no other element" where the mechanism passes a byte-identical copy (round 3's N24) |
| `packages` | 47, read from the jar's root class entries | 47 | agrees |
| `ranges`, in place: `inR`, `loopU`, `shortDown`, `longUntilOpen`, `byteFor`, `whenByte`, `untilWhen`, `notInUntil`, `whileLe`, `idxLoop`, `revClosed`, `revDown`, `revClosedL`; the mixed widths | KU1's grammar: a test of `..`, `..<`, `until` written right there; a `for` over those, `downTo`, `(..).reversed()`, `(downTo).reversed()` | one of the fourteen, each | agrees |
| `ranges`, out of place: `revUntil`, `revOpen`, `revUntilL` (a `for` over a reversed `until` or `..<`), `inReversed` (a test of a reversed range), the five `stored…`, `paramIn`, `paramFor`, `containsCall`, `stepLoop` | KU1's "Outside the list, each by name": `URangesKt.until-…`, `reversed`, `UIntRange.<init>`, the getters, `contains`, `step`; `UNKNOWN_EXTERNAL` by the call's name | the descriptors outside the fourteen, as named | agrees (F4 closed by class) |
| the owners (KU1, KI1) | one owner each | no third claimant; `compare(JJ)I` reached by `ulongCompare` alone | agrees (N14) |
| KU5 | v2's externals are JDK models; the K rows need v4; the J rows do not; sentence 3 claims part (a) and names part (b) | `soundness.md` section 5 and standing condition 2 as round 2 read them | agrees on sentences 1 and 2; sentence 3's placement of part (b): **F5** (below) |

## Round 3: the forms of a class-path element (r2 note, section 1; `expected/forms.txt`, `form` lines)

The r2 note's rows first, each reproduced byte for byte in `url` (the harness's loader) and `index` (today's index), then the forms
the note did not plant. "Design" is the rule that CP1 to CP4, "One reading", P2k or the "Held" and "Not claimed" lists of KU3
give the form; "verdict" says whether the measured readings bear it out.

| Form | Design (KU3) | Probe (`url`; `index`) | Verdict |
|---|---|---|---|
| `dir`, `two-elements`, `bang`, `hash` | Held: read as the JVM reads it | the same bytes from the same element | agrees |
| `mr-v9`, `mr-f3`, `mr-module-info-class`, `mr-n5` | Refused (CP1): the JVM loads a versioned entry (under its own name for `mr-n5`) that the index does not enumerate | `url` the versioned bytes; `index` the root entry, the pinned jar's, nothing, or an unenumerated name | agrees: CP1 refuses exactly the rows where the readings differ |
| `plain-v9`, `mr-v22`, `plain-s27` | Refused (CP1): one rule for every versioned path | the JVM reads the root entry, or `META-INF.versions.9.p.Sub` under its own name; the index agrees today | agrees (a cost, no unsoundness today) |
| `mr-module-descriptor` | Held: the JVM defines no class from a descriptor (`ACC_MODULE`) | `NoClassDefFoundError`; the index lists no name | agrees |
| `mr-metainf` | Held: a class file beneath `META-INF/` outside `versions/` is a root entry | `META-INF.x.Y` from both | agrees |
| `class-path` | Refused (CP2): the JVM searches `s.jar`, which the class path does not list | `url` the shadow and `q.Hidden` from `s.jar`; `index` the pinned jar's, none | agrees |
| `index-list`, `nested`, `dir-manifest` | Held: no loader of the pinned JVM reads a jar index, a nested jar or a directory's manifest; `dir-manifest`'s versioned file is refused by CP1 (today it stops at the name check) | the pinned jar's `Intrinsics`, no `q.Hidden`, from both; the index enumerates the directory's versioned path under its own name | agrees |
| `wrong-name`, `wrong-name2` | Refused (CP4, and P2k by path or by `this_class`): the JVM defines no class under another name and tries no later element | `NoClassDefFoundError (wrong name)` for the misnamed name; the index enumerates the misnamed file | agrees |
| `duplicate` | Refused (CP3): which entry a reader takes is the zip reader's | both take the second | agrees |
| `after-std` | Refused (P2k at any position); harmless on the JVM | the pinned jar's from both; the index lists no analysed name today | agrees (round 2's N10 answered) |
| `signed`, `signed-changed`, `sealed` | Not claimed: the JVM defines the bytes the index read or throws `SecurityException`; standing condition 1 places the throw | `SecurityException` for the changed entry and the split package; the index reads both | agrees |
| `not-a-zip`, `missing` | Held: the index stops where the JVM skips (the sound direction) | `ZipException`, `NoSuchFileException`; the JVM reads the next element | agrees |
| `bootclasspath` (`app`) | Not claimed: part (b), a JVM option | the shadow from the boot loader | agrees on the measurement; part (b)'s placement is **F5** |
| **New:** `dir-entry-class`, `empty-class-entry`, `truncated-class-entry` | not planted by the note. The JVM finds the first element's entry, defines nothing (`ClassFormatError`) and tries no later element; the index skips a directory entry and reads the pinned jar's (`dir-entry-class`), or enumerates the empty or truncated file, which CF3 stops today and CP4 stops ("cannot be read") | as said | agrees in the sound direction: the JVM defines no bytes but the jar's (standing condition 1: the resolution fails); the text should say that a directory entry named `*.class` is no class file (N17) |
| **New:** `md-under-name`, `md-under-name-dir` | a module descriptor at a root path in a package of the jar: CP4 says a descriptor "declares no class, at whatever path"; P2k reads "class file", by path | the JVM throws `NoClassDefFoundError` (ACC_MODULE) and tries no later element; today's index enumerates the name (a descriptor is recognized by name only) | agrees in the sound direction (no bytes defined); P2k's "class file" must count a descriptor by its magic, or the stop rests on the JVM's throw (N17) |
| **New:** `acc-module-52`, `module-info-52` | a descriptor is `ACC_MODULE` at version 53 or above (CP1, CP4): below 53 the flag is ignored and the file is a class | the JVM defines the class from both (MARK `acc52`, `mi52`); the index enumerates both as classes | agrees: the design's version bound is the JVM's |
| **New:** `symlink-dir`, `elem-symlink`, `dangling` | Held: a directory read as the JVM reads it (links followed, a dangling link no file) | the same bytes from both; the dangling link found by neither | agrees |
| **New:** `symlink-loop` | not named: the index stops (`FileSystemLoopException`) where the JVM reads the file | as said | agrees in the sound direction (a stop); a cost, named in N21 |
| **New:** `mf-lower-name`, `mf-attr-case`, `mf-continuation`, `cp-dir-value`, `mf-two-names` | Refused (CP2): "a jar whose manifest's main section holds `Class-Path`, whatever its value" | the JVM honours a manifest called `meta-inf/manifest.mf`, an attribute spelled `CLASS-PATH`, a value on a continuation line, a directory value, and the lowercase manifest beside an uppercase one: the shadow and `q.Hidden` come from the named element in every row; today's index reads the manifest through `java.util.jar.JarFile`, the JVM's own reader | agrees, provided CP2's "manifest" is `JarFile`'s (N19) |
| **New:** `mf-named-section` | Held: `Class-Path` in a named section is read by no loader | the pinned jar's `Intrinsics`, no `q.Hidden` | agrees |
| **New:** `class-ext-case`, `backslash`, `leading-slash`, `dot-segment` | an entry name the JVM never matches: CP4 (the path is not the class's name) or no class file at all | the JVM reads the pinned jar's; the index does not enumerate `.CLASS`, and enumerates `kotlin\jvm\internal\Intrinsics`, `.kotlin.jvm.internal.Intrinsics`, `kotlin...jvm.internal.Intrinsics` as names, which CF3 stops today (no file at the name, or the name check) and CP4 stops | agrees in the sound direction (N20) |
| **New:** `empty-element` (`app`) | "One reading": every reader takes its classes from the index, checked where every reader makes its class path | the application loader reads the working directory for an empty element (`q.Empty` from `empty-cwd`); the index asked of `Path.of("")` there enumerates the same; at round 3 the CLI's parse dropped the element (`cli empty element`: exit 0, a document from the unit alone); since C2-T4a (2026-11-17) the parse stops: `extract` and `jvm-run` exit 2 with one line naming the element's 1-based position and write no document, after the unit, in the middle and before it | agreed for the tool's own runs (the lifter and the harness got the parsed list); the text should say so, or the parse should stop (N22). C2-T4a took the second route, so no run of the tool has a class path with an empty element; `docs/ir-spec.md` 2.6 still says "drops" (docs/reviews/C2-T4a.md, O1) |

## Round 3: F1's class, part (b) (`expected/forms.txt`, `inject` lines)

| Probe | Design (KU3 part (b), KU5 sentence 3) | Probe | Verdict |
|---|---|---|---|
| `inject without the shadow` | the pinned `Intrinsics`: `g` returns `T[0] = 7`; `g(null)` throws `NullPointerException` (L29) | as said | the baseline |
| `inject with the shadow` | "standing condition 2 puts an execution that runs it outside A"; N13: the "Behaviour" bullet "binds each method that the activation calls and that Achates did not read to the pinned versions" | the shadow's `checkNotNullParameter` returns on `new int[0]` and throws `NullPointerException` on `null`, as the pinned one does, and writes `T[0] = 99`; `g(new int[0]) = 99` | **F5**: the "Behaviour" bullet holds (the same outcome, the same exception class, the same writes into what it is given: nothing), `extracted_constants` holds (the write is the activation's own thread's, in no initializer, from no outside), and the model gives 7 |
| `inject achates extract g`, `inject achates check g` | today's lifter writes `check.nonnull` and the static read; the checker accepts with `nonnull(x)`, `unshared(x)`, `clinit_ok`, `extracted_constants`, `no_stack_overflow`, `no_oom` | as said: ACCEPTED, `constants` `T = [7]` | the member is open on `main` today for L29 (as the r2 note says of the `inject` form), and the design's word for it does not reach it |

## Round 3: KU1's grammar on forms it does not name (`expected/forms.txt`, `ranges3a` lines; `kt/Extra3a.kt`)

| Group | Design (KU1) | Probe | Verdict |
|---|---|---|---|
| `rangeToName`, `untilName`, `forRangeToName` (`rangeTo`/`until` by name), `forTyped`, `whileIn`, `inOpenParen`, `forParen`, `negIn`, `inAsValue`, `whenMulti`, `forBreak`, `forLabeled`, `forMax`, `inBytesL`, `inShortsB`, `forLongIdx` | in place by the grammar's meaning (a test or a `for` whose range is written there), though the grammar names `a..b`, not `a.rangeTo(b)` | within the fourteen, each (`forLongIdx`'s `checkNotNullParameter` is L29's) | agrees: the grammar is a sufficient condition; a form it does not name costs a fixture's verdict, never a model (N23) |
| `compound`, `compoundL`, `compoundB` (`+=`, `-=`, `*=`, `/=`, `%=`, `++`, `--`) | arithmetic with wraparound, division, remainder: J rows and the constructors | within the fourteen | agrees |
| `elvisBound`, `forBang` (`n ?: 0u`, `n!!` as a bound) | an operand's own code is its own construct's: boxing (`unbox-impl`) and L29 | `unbox-impl`, `checkNotNull`, then the fourteen | agrees |
| `inDownTo` (`x in n downTo 0u`) | outside, by name (`URangesKt.downTo-…`, boxing, `CollectionsKt.contains`) | as named | agrees (the member the redesign added) |
| `downToStep` | outside (`step`) | `uintCompare` and a constructor only: kotlinc folds `step 1` away | agrees in the harmless direction (a fixture's verdict) |
| `forCapturedVar`, `inlinedForEach` | a lambda and an `Int` range are their own constructs (boxing, `invokedynamic`, `RangesKt.until`) | as said | agrees |

## M6-T2c's reviewer step before round 1: the `achates plain` lines, read by the text

`docs/ir-spec.md` 7.2 (KU2: "J links by E2 unchanged"; KU5: "Until v4 is approved, M6-T2c can link J only"), `docs/ownership.md`
5.3 and `docs/naming.md`, "Unsigned boundaries and external rows (M6)". `expected/probes.txt` re-pinned on `7161d6379`.

| Line | Text | Probe | Verdict |
|---|---|---|---|
| `divI-feOb9K0(II)I` | the round-3 table's "J only" group under promise v2: taken; its one platform call is the J row `Integer.divideUnsigned(II)I`, linked by E2 | `LIFTED calls [java.lang.Integer#divideUnsigned(II)I]` (before: `UNKNOWN_EXTERNAL` at that call); the line now names the call targets of a lifted method, so the callee its refusal named stays pinned | agrees |
| `B2b`, `addB`, `fieldRead`, `twice` (a K constructor), `cmpB` (`Intrinsics.compare(II)I`), `inR` (`uintCompare`) | K rows, inactive before v4 and M6-T2f: `UNKNOWN_EXTERNAL` | unchanged | agrees |
| `getL`, `getS` (field accessors, no call) | no row needed | unchanged, `LIFTED` | agrees |
| `achates shadow` | P2k stops the run (M6-T2g) | unchanged | agrees |

## M6-T2f's reviewer step before round 1: the K lines, read by the text

`docs/ir-spec.md` 7.2 (KU2: "K links only after approved v4 and M6-T2f, when CP1 to CP4/P2k have let the run through, its symbolic
owner is a platform class read from the byte-pinned jar ..."; "A `UByte`/`UShort` constructor argument is proved in range by 3.2.3
...: kotlinc supplies an `i2b`/`i2s` result, a `B`/`S` parameter through its boundary conversion, or a `baload`/`saload` result"),
KU5 ("After approval M6-T2f may activate K"), 7.1's M6 paragraph, `docs/ownership.md` 5.3 and `docs/naming.md`'s M6 table.
`expected/probes.txt` re-pinned on M6-T2f's `c58ee3fd3`; the round-3 table's column "from v4 and M6-T2f (J and K)" is the one that
applies now.

| Line | Text | Probe | Verdict |
|---|---|---|---|
| `B2b(B)B` (`a.toUByte()` on a `Byte`) | "K, a constructor": taken; the argument is the `B` parameter through its boundary conversion (KU2's second producer) | `LIFTED calls [kotlin.UByte#constructor-impl(B)B]` (before: `UNKNOWN_EXTERNAL` at that call) | agrees |
| `addB-YVftJsw(BB)I` (`UByte + UByte`: two `toUInt`, the sum) | "K, a constructor": taken | `LIFTED calls` three `UInt.constructor-impl(I)I` | agrees |
| `twice-WZ4Q5Ns(I)I` (`this * 2u`) | "K, a constructor": taken | `LIFTED calls [kotlin.UInt#constructor-impl(I)I]` | agrees |
| `fieldRead(Lreview/F;)J` (`f.l + f.s`: a `ULong` and a `UShort` getter) | "K, a constructor" (in the table's K group since round 3): taken | `LIFTED calls` the two getters (lifted callees, as `getL`/`getS` below) and two `ULong.constructor-impl(J)J` | agrees |
| `cmpB-YVftJsw(BB)I` (`UByte.compareTo`) | "K, `Intrinsics.compare(II)I`": taken | `LIFTED calls [kotlin.jvm.internal.Intrinsics#compare(II)I]` | agrees (one owner: KU1) |
| `inR-WZ4Q5Ns(I)Z` (`a in 1u..10u`) | "K, `uintCompare`": taken | `LIFTED calls` two `UnsignedKt.uintCompare(II)I` | agrees |
| `divI-feOb9K0(II)I`, `getL`, `getS` | as at M6-T2c's step | unchanged | agrees |
| `achates shadow` | P2k stops the run before any link (KU2: "when CP1 to CP4/P2k have let the run through") | unchanged | agrees |

No `achates` line names a "no row" function (round-3 table), so none of those is read here; review/M6-T2c's `Meters` lines keep
`UInt.equals-impl0` and `hashCode-impl` unknown, and review/M3-T1a keeps `UByteArray.getSize-impl`, after this branch.
