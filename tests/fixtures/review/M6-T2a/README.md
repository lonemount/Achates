# Review set M6-T2a: step 0 of "Task 2: the design" (the unsigned rows)

The reviewer's probes of KU1 to KU4 (`plan/M6-tasks.md`, "Task 2: the design"; decision "M6-plan", item 4), on M5's E1 to E3,
written before any text or code. The rounds are in `docs/reviews/M6-T2a.md`. No file here carries the fixture marker: the row
names and the reason codes are the text's to name, and the set waits for the unsigned tasks (M6-T2b, M6-T2c) from the switch on.

| File | What it is |
|---|---|
| `kt/Unsigned2a.kt` | every unsigned construct of the test-writer list (arithmetic with wraparound, division, remainder, comparison, the conversions among `UByte`, `UShort`, `UInt`, `ULong` and the signed types, shifts, bitwise operations, `inv`), mixed widths, literals, `when`, ranges and loops, the unsigned arrays, a typealias, a value class over `UInt`, a companion with `const val`, `val` and `@JvmStatic`, fields, a nullable box, generics, default arguments, text, the stdlib's bit helpers, an extension receiver |
| `java/kotlin/jvm/internal/Intrinsics.java` | a class of the unit with the name of a class of the pinned standard library (finding F1): `compare` returns 42 |
| `tools/Rows2a.java` | compiles both with the CLI's compilers and the fixture flags; prints every method's instructions and the census of calls by exact descriptor; reads E3's grammar over each platform callee's closure (the image, then the pinned jar); runs the JVM with the unit's `Intrinsics` before and after the jar; asks today's lifter; runs the rows on the edge values against a BigInteger reading, interpreted and C2-compiled with the intrinsics |
| `kt/Ranges2a.kt` | round 2: the range and loop constructs of KU1's closed list written in place, stored in a local, taken as a parameter, reversed and with `contains`; the mixed-width comparisons, divisions and conversions the first file does not hold; `inR`, `loopU` and `touch` for the runs |
| `tools/P2k2a.java` | round 2: compiles `kt/Ranges2a.kt` and prints its platform calls by function (the `invokestatic` descriptors outside KU1's fourteen listed); builds with ASM the unit classes of F1's class's members (`kotlin.UInt$Companion`, `kotlin.KotlinNullPointerException`) and of the two names the jar's reflection loads (`kotlin.reflect.jvm.internal.ReflectionFactoryImpl`, `android.os.Build$VERSION`), a multi-release unit jar whose only class entry is the shadow `Intrinsics` under `META-INF/versions/9/`, a byte-identical copy of the pinned jar and a re-zipped copy; asks the lifter's class-path index (`achates.lift.ClassPath`, the one P2k is to be built on) which analysed names lie in a package of the jar on each class path and from where a name is read; runs the pinned JVM with the harness's loader on each, before and after the jar; runs today's lifter on the multi-release class path; and runs `tools/Reach2a.java` |
| `tools/Reach2a.java` | round 2: the jar's code that the seven K rows, L29's three calls and KS4's constructor can run, at method granularity, as an over-approximation (resolved callees, overrides in jar subclasses, every static initializer the reach touches, every override of an image method of a class the reach instantiates), with every string and class constant, every `invokedynamic` and every reflective loader in it |
| `expected/p2k.txt` | the pin of `tools/P2k2a.java`'s output |
| `tools/Forms3a.java` | round 3: plants the r2 note's section 1 forms of a class-path element (a directory, multi-release jars, versioned paths, a manifest's `Class-Path`, a jar index, a nested jar, a directory's manifest, misnamed entries, a name twice, two elements, the shadow after the jar, signed and sealed jars, `!`/`#` paths, a non-zip, a missing element) and the forms it did not plant (a directory entry, an empty and a truncated entry and a module descriptor under a trusted name, `ACC_MODULE` below version 53, symbolic links, the manifest's spellings that `java.util.jar` reads, a backslash, a leading slash, a `.` segment, an uppercase extension, an empty element); reads each with the harness's loader (`url`) and today's index (`index`), and with the application loader of a child JVM (`tools/Who3a.java`, `app`) for `-Xbootclasspath/a` and the empty element; runs F1's class, part (b) (`kt/Side3a.kt`'s `g` after the program's own code defined a shadow `Intrinsics` with `Lookup.defineClass` whose `checkNotNullParameter` behaves as pinned on what it is given and writes the extracted constant `g` reads), on the JVM and through today's lifter and checker; censuses `kt/Extra3a.kt` |
| `tools/Who3a.java` | round 3: the child JVM's main class (where the application loader defines a name from; the index asked of an empty element) |
| `kt/Extra3a.kt` | round 3: in-place forms KU1's grammar does not name by their spelling (`rangeTo`/`until` by name, a typed loop variable, `while (x in r)`, parentheses, several `when` arms, a negated or stored test, `break` and a labeled `continue`, a `MAX_VALUE`, `!!` or `?:` bound, mixed widths), compound assignment and `++`/`--`, and forms outside the grammar |
| `kt/Side3a.kt` | round 3: `g(x: IntArray) = T[0]` with `@JvmField val T = intArrayOf(7)`: L29's call and an extracted constant, the member of F5 |
| `expected/forms.txt` | the pin of `tools/Forms3a.java`'s output |
| `tools/Meta2a.java` | the `kotlin.Metadata` facts that KU4 reads (classifier, nullability, abbreviated alias, JVM signature) for every class, with the pinned `kotlin-metadata-jvm` in strict mode; runs only when that jar is on the install's path or in `ACHATES_KOTLIN_METADATA_JAR` |
| `expected/probes.txt`, `expected/meta.txt` | the pins of those outputs |
| `expected/reading.md` | the design's verdict for each probe group, by hand from KU1 to KU4 and E1 to E3, beside what the probe shows |
| `tools/Spell4a.java` | the text's round 1: a backslash inside a class's own binary name (`review/M4-T2a`'s S26 shape: a jar entry `p\Sub.class`, a directory file `q\Sub.class`) and a module descriptor at a versioned path (`META-INF/versions/9/kotlin/jvm/internal/Intrinsics.class` before the pinned jar; `META-INF/versions/9/p/Sub.class` beside a root `p/Sub`), each read by the harness's loader, the application loader (`tools/Who3a.java`) and today's index; the text's round 2 adds the `bsself` group: a class whose own binary name is `kotlin\jvm\internal\Intrinsics` (backslashes, the unnamed package), in a jar and a directory before the pinned jar |
| `expected/text.txt` | the pin of `tools/Spell4a.java`'s output |
| `tools/text4a.py` | the text's round 1: reads `docs/ir-spec.md` 2.6 and its headings and `docs/notes/kotlin-unsigned.md` section 3 against `expected/text.txt`, `expected/inventory4a.txt` (written constructs the class-path rules read, missing from the inventory) and `expected/texts4a.txt` (the sections of the texts that merge before this one): findings F1 to F3 of the text; check 4 (the text's round 2) on Spell4a's `bsself` lines |
| `run.sh` | runs the drivers and compares; `--update` rewrites the pins. About 39 CPU s (37.5 user, 1.6 sys, at a 1-minute load of about 1) |

## Findings of round 1 (the details are in `docs/reviews/M6-T2a.md`)

- **F1.** KU3 keeps E3's grammar for the standard library's rows, but G's by-construction claims ("no code of the program runs
  inside a row", "no state but the arguments") rest on P2, which the JVM gives for `java.*` only. A class of the unit named
  `kotlin.jvm.internal.Intrinsics` is an analysed class (ir-spec 2.6, 7.1) that the fixture class path puts before the jar, and the
  JVM runs it inside the library's `UnsignedKt.uintCompare` (`shadow unit before the jar`: `inR(5) = false`, `loopU(4) = 0`,
  `cmpB(1, 2) = 42`), while the JDK rows are untouched (`ltI`, `maxI`). Only standing condition 2's "Behaviour" bullet puts the
  execution outside A; the design has no choke point (R7) and the text would restate G's claims falsely for the jar.
- **F2.** KU1's "measured so far" ("no `kotlin/UnsignedKt` helper appears at `-jvm-target 21`") is false for the constructs the
  list names: every `UByte` and `UShort` comparison is `kotlin/jvm/internal/Intrinsics.compare(II)I`, and `in`, `until`, `downTo`
  and the unsigned `for` loop are `UnsignedKt.uintCompare(II)I` and `ulongCompare(JJ)I` (`call` census, 8 and 2 sites). Both
  `Intrinsics` overloads are also task 5's (KI1), and the two designs do not say which owns them.

## Findings of round 2, on the redesign (decision "M6-T2a-r1"; the details are in `docs/reviews/M6-T2a.md`)

- **F3.** P2k ("no analysed class may lie in a package of the jar", checked by the class-path index) does not close F1's class:
  the index reads a multi-release jar as its root entries only (`docs/scan.md` section 2, `achates.lift.ClassPath`), while the
  pinned JVM, with the harness's loader and the application loader alike, loads a versioned entry. A unit jar whose only class
  entry is `META-INF/versions/9/kotlin/jvm/internal/Intrinsics.class` passes P2k (`index unit-mr.jar:kt:jar`: no analysed name in
  a package of the jar, `Intrinsics` read from the pinned jar), today's lifter writes `check.nonnull` for `touch` and the rows'
  names for `inR` and `loopU`, and the JVM runs the unit's class inside `uintCompare` and in place of `checkNotNullParameter`
  (`mr`: `inR(5) = false`, `loopU(4) = 0`, `touch(null) = 1` where the model throws). A fourth member of the class, open on `main`
  today for L29, and outside A by no word but standing condition 2's "Behaviour" bullet.
- **F4.** KU1's measured table says a reversed literal range writes `uintCompare`/`ulongCompare` (its member was `(0u..n).reversed()`);
  `(0u until n).reversed()`, `(0u..<n).reversed()` and the `ULong` forms write `invokestatic kotlin/ranges/URangesKt.until-J1ME1BU`
  and `URangesKt.reversed`, outside the fourteen (`ranges outside`). A range of the list stored in a local, taken as a parameter or
  tested by `contains` writes `until-J1ME1BU`, `downTo-J1ME1BU`, `UIntRange.<init>` and the getters too: the list must say "written
  in place".

## Finding of round 3, on the second redesign (decision "M6-T2a-r2"; the details are in `docs/reviews/M6-T2a.md`)

- **F5.** KU3's part (b) and KU5's sentence 3 place a class of a package of the jar that the program's own code, an agent or a
  JVM option defines under "standing condition 2 puts an execution that runs it outside A" (N13: the "Behaviour" bullet "binds
  each method that the activation calls and that Achates did not read to the pinned versions"). The bullet binds a method's
  outcome, its exception class and its writes "into what it is given". `kt/Side3a.kt`'s `g(x: IntArray) = T[0]` reads an
  extracted constant (`T = [7]`); today's checker accepts it with `nonnull(x)`, `unshared(x)`, `clinit_ok`, `extracted_constants`,
  `no_stack_overflow`, `no_oom`. A shadow `kotlin.jvm.internal.Intrinsics` defined by `Lookup.defineClass` before the activation
  (the r2 note's `inject`), whose `checkNotNullParameter` returns on a non-null value, throws `NullPointerException` on `null`
  and writes `T[0] = 99`, gives `g(new int[0]) = 99` on the pinned JVM where the model gives 7 (`inject with the shadow`).
  Every word of A holds on that execution, `extracted_constants` included (the write is the activation's own thread's, inside a
  method it calls: not "from outside", not an initializer's). So the claim is false on a member unless "Resolution" is read as
  "the member of the pinned jar's own class", which its text does not say. Open on `main` today for L29; the person's (PLAN §11.8).
- CP1 to CP4, "One reading", P2k, F1's part (a), KU1's grammar and KU5's sentences 1 and 2 held on the 49 forms, the 26 functions of
  `kt/Extra3a.kt` and the set (notes N17 to N25 in the review).

## Findings of the text's round 1 (text `ee9467fe`; the details are in `docs/reviews/M6-T2a.md`, "The text, round 1")

- **F1** (a claim false on a member, in the sound direction): 2.6's CP4 stops every entry spelled with a backslash and says that
  the pinned JVM matches no such spelling; the JVM defines `p\Sub` from `p\Sub.class` (a jar) and `q\Sub` from `q\Sub.class` (a
  directory) on both loaders, JVMS 4.2.1 allowing `\` in a binary name: `review/M4-T2a`'s S26, pinned on `main` since M4, would
  stop, unplanned. `expected/text.txt`, `spell` lines; `tools/text4a.py`, check 1.
- **F2** (wording only): `docs/notes/kotlin-unsigned.md` section 3 misses eleven written constructs that the class-path rules read
  (`expected/inventory4a.txt`); `tools/text4a.py`, check 2.
- **F3** (wording only): the text's validator section is numbered 10e like M6-T3a's approved one, which merges first, and the text
  says that its own amendment alone permits a true `unsigned` flag, which KN5 gives to task 1's V-FLAG-1 row
  (`expected/texts4a.txt`); `tools/text4a.py`, check 3.
- Note N1: a module descriptor at `META-INF/versions/9/kotlin/jvm/internal/Intrinsics.class` in a multi-release unit jar passes
  CP1, CP4 and P2k as worded and makes the JVM throw `NoClassDefFoundError` for the trusted name (no later element tried; `p.K.f`
  throws where it returns 7 without the jar); standing condition 1 ("the resolution succeeds") places it. `expected/text.txt`,
  `vmd` lines.
- `expected/probes.txt` keeps only the rows' own C2 intrinsics (`java.lang.Integer::`, `java.lang.Long::`): the other JDK methods
  that C2 compiled with an intrinsic varied with the load (`Thread::currentThread` came and went).

## The text's round 2 (the repair `2e6e56ad`; the details are in `docs/reviews/M6-T2a.md`, "The text, round 2")

- No finding. Checks 1 to 3 of `tools/text4a.py` pass on the repair: CP4 holds S26 (a backslash is a name character), section 3
  names the eleven constructs, and the validator section is 10g, colliding with no earlier text's number.
- `bsself` (`expected/text.txt`; `tools/text4a.py`, check 4): the repaired CP4 holds a class whose own binary name is
  `kotlin\jvm\internal\Intrinsics`, and P2k counts no package of the jar for it (the unnamed package). On both loaders, in a jar and
  in a directory before the pinned jar, the JVM defines that class under its own name only: `kotlin.jvm.internal.Intrinsics` comes
  from the pinned jar, and L29's caller `p.K.f(new int[] {7})` returns 7 (the class would write 99). So holding the name is sound.

## Brought to M6-T2g's index (the reviewer's ordered step (4) at the merge of `main`, 2026-10-20; `docs/reviews/M6-T2g.md`, "Step before round 1")

M6-T2g's `PathIndex` checks CP1 to CP4 and P2k at `ClassPath.of` and raises its decided stop at every lookup (L18's checked carrier),
so the pins moved to the text's stops and nothing else moved: `expected/probes.txt`'s ten `achates shadow` lines (the unit's
`kotlin.jvm.internal.Intrinsics` before the pinned jar, lifted) are one `P2k` stop line, the text's part (a) of "Why P2k closes the
class-path case"; `tools/P2k2a.java`'s `index` lines catch the stop and pin it (the shadow before and after the jar, L29's
`KotlinNullPointerException` and the K row's `UInt$Companion` under P2k; `unit-mr.jar` under CP1, before P2k; the re-packed jar under
P2k at its first class in UTF-8 order; the byte-identical copy and the two reflection names as before), and its `achates mr` lines are
one CP1 stop; `tools/Forms3a.java`'s `index` field moved for 27 forms (CP1 for the versioned files, a versioned class called
`module-info` included, while the versioned module descriptor passes; CP2 for the five manifests and `cp`; CP3 for `dup`; CP4 for the
wrong names, `ext-case`, `backslash`, `leading-slash` and `dot-segment`; P2k for `after`, `md-under-name`, `md-dir` and `acc-module-52`;
the cut class file in the reader's own form; the junk zip as the element that cannot be read). `expected/text.txt` and `expected/meta.txt`
did not move (the versioned descriptors of `vmd` pass as note N1 says). The scratch directory and the checkout root are written as
`<out>` and `<root>` in a stop that names a path.

## What the probes show (pinned; for the text and for `docs/notes/kotlin-unsigned.md`)

- The pinned kotlinc, with the fixture flags, writes for the unsigned constructs: `iadd`/`isub`/`imul` (and the `long` forms) followed
  by `kotlin/U<T>.constructor-impl`; `Integer.divideUnsigned`/`remainderUnsigned` and `Long.divideUnsigned`/`remainderUnsigned` for
  `/`, `%`, `floorDiv` and `mod`; `Integer.compareUnsigned`/`Long.compareUnsigned` then a branch for `<`, `<=`, `>`, `>=` and
  `compareTo` of `UInt` and `ULong`; `Intrinsics.compare(II)I` on `iand 255`/`iand 65535` for `UByte` and `UShort`; `if_icmpne`/`lcmp`
  for `==`; `ishl`/`iushr`/`lshl`/`lushr` for shifts; `iand`/`ior`/`ixor` and `iconst_m1 ixor` (narrowed by `i2b`/`i2s`) for the
  bitwise operations; `i2b`, `i2s`, `i2l`, `l2i` and `land` with `255`, `65535` or `4294967295` for the conversions.
  `Integer.toUnsignedLong` is never called (`i2l; ldc2_w 4294967295; land` inline). The `UByte`/`UShort` constructors are reached
  with a narrowed (`i2b`/`i2s`) value or a `B`/`S` parameter.
- Not in the list but on the way: `UnsignedKt.uintCompare`/`ulongCompare` (ranges and loops, F2); `UIntArray.get-pVg5ArA`,
  `set-VXSXFK8`, `getSize-impl` and their `UByteArray`/`ULongArray` kin (G admits them; `UIntArray.constructor-impl(I)[I` is dropped,
  its callee holds `ldc "storage"`); `UComparisonsKt.maxOf-J1ME1BU` and `URangesKt.coerceAtLeast-J1ME1BU` (in G, but resolution
  finds them in the `___UComparisonsKt`/`___URangesKt` superclass: E2's P1 "declares the row" does not hold for a multifile facade);
  `Integer.bitCount`, `rotateLeft`, `numberOfTrailingZeros` (M5 rows), `highestOneBit`, `Long.lowestOneBit`.
- The seven JDK rows and the four constructors are in G (closures of one or two methods: `toUnsignedLong`, `Integer.compare`,
  `Long.compare`). On the edge values 0, 1, 2, 7, 2^31 - 1, 2^31, 2^31 + 1, 2^32 - 2, 2^32 - 1 (and 2^32, 2^63 - 1, 2^63, 2^63 + 1,
  2^64 - 2, 2^64 - 1 for `long`), every cell equals the BigInteger reading, interpreted and after C2 compiled the wrappers with the
  six HotSpot intrinsics; a divisor of 0 is `ArithmeticException` at both widths.
- The forms of a class-path element (`expected/forms.txt`): the harness's loader and today's index read the same bytes under the
  same names for every planted form but a jar's versioned entries and a manifest's `Class-Path` (as the r2 note measured), and for
  the forms the note did not plant they differ only where the JVM defines nothing and throws (a directory entry, an empty, a
  truncated or an `ACC_MODULE` file under a trusted name) or where the index stops (a symbolic-link loop, names with `\`, a
  leading `/` or a `.` segment). The JVM honours `Class-Path` under `meta-inf/manifest.mf`, as `CLASS-PATH`, on a continuation
  line, with a directory value, and in the lowercase manifest beside an uppercase one; not in a named section. `ACC_MODULE` at
  version 52 is a class for the JVM and for the index. An empty element of `-cp` is the working directory for the application
  loader; the CLI dropped it after the unit when round 3 ran (exit 0, a document from the unit alone) and, since C2-T4a, refuses it
  wherever it stands (`cli empty element`: exit 2, one line with its 1-based position, no document; `extract` and `jvm-run`). A class defined with `Lookup.defineClass` through a lookup on a jar class carries the jar's code source.
- P2k on the index (`expected/p2k.txt`): the unit's shadow `Intrinsics` before the jar, a unit `kotlin.UInt$Companion` and a unit
  `kotlin.KotlinNullPointerException` are analysed names in a package of the jar (P2k stops them); with the jar first the unit's
  shadow is dropped from the analysed names (the first hit decides the origin); the two reflection targets and a multi-release
  unit jar's versioned entry are not seen; a byte-identical copy of the pinned jar is a platform element, a re-zipped copy is
  994 analysed classes. The jar's 47 packages equal the r1 note's. The reach of the eleven roots: 94 methods of 20 jar classes,
  0 reflective loaders, 0 `invokedynamic`, class constants of `Intrinsics` alone.
- `kotlin.Metadata` (`expected/meta.txt`): a typealias of `UInt` keeps the classifier `kotlin/UInt` (the alias is the abbreviated
  type); a companion's `val D: UInt` has its fact in `K$Companion` while the field `D:I` is in `K`; a `@JvmStatic` bridge in the
  outer class and a `$default` method have no fact; a primary constructor with unsigned parameters names the synthetic marker
  constructor in its fact; an extension receiver is `this:` of the function, not a value parameter; `UInt?` is `Lkotlin/UInt;`.

**M6-T2c's reviewer step before round 1 (2026-10-22, `docs/reviews/M6-T2c.md`).** The branch links KU2's seven J rows. One pin
moves, by the text (KU2, KU5; `expected/reading.md`'s last table): `achates plain review.Unsigned2aKt#divI-feOb9K0(II)I` is
`LIFTED`, where it was `UNKNOWN_EXTERNAL(java.lang.Integer#divideUnsigned(II)I)`. `tools/Rows2a.java` now writes the call targets of
a lifted method's IR on its line (`LIFTED calls [java.lang.Integer#divideUnsigned(II)I]`), so the callee stays pinned; the two
lifted accessors have no call and keep their bytes. Every K line, `p2k.txt`, `forms.txt`, `text.txt` and `meta.txt` hold.

**M6-T2f's reviewer step before round 1 (2026-10-22, `docs/reviews/M6-T2f.md`).** The branch links KU2's seven K rows after
approved promise v4. Six pins move, by the text (KU2, KU5; `expected/reading.md`'s last table): the `achates plain` lines of
`B2b`, `addB`, `twice`, `fieldRead` (K constructors), `cmpB` (`Intrinsics.compare(II)I`) and `inR` (`uintCompare`) are `LIFTED`
with their call targets, where each was `UNKNOWN_EXTERNAL` at its K rows. `achates shadow` still stops at P2k; `p2k.txt`,
`forms.txt`, `text.txt` and `meta.txt` hold.
