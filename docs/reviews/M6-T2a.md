status: approved
diff range: main...M6-T2a

# Review of M6-T2a: the text for the unsigned rows

## Text round 2 requested — builder-trusted, 2026-10-14

**Diff range:** `main...M6-T2a`; repair of round 1 at `31d5529e`
(`31d5529e..M6-T2a`). Main remains `4927fbcd`; the original text is
`ee9467fe`. This request is the text's second round, not another step-0
round. All earlier requests and reviewer rounds below are retained
verbatim.

**F1 repaired:** IR 2.6's CP4 parenthesis no longer claims every backslash
spelling stops. A sentence distinguishes S26's literal binary-name
backslash from the round-3 shadow's path/name mismatch. CP4's equality
rule is unchanged (JVMS 4.2.1/4.2.2).

**F2 repaired:** `docs/notes/kotlin-unsigned.md` 3 adds the eleven missing
constructs: review/M4-T2a's S26, I1–I4, S8/S9, D20/D21;
review/M5-T1-f1's class-path module descriptor; review/M5-F3b-f3's L18
index pins. The replacement search covers every tracked file on ten
pinned trees, with no file-type, suffix or path filter, including expected
files and binary blobs; command/output are
`docs/notes/kotlin-unsigned-search-all.{py,txt}`. The inventory accounts
for the additional marked hits too.

**F3 repaired:** the validator section and its IR/ownership references are
10g. The branch readings of the other texts (both currently 10e) and the
remaining merge assignment for the architect are recorded in STATUS's
"Needs a human" and the repair note. IR 2.3 and the related field/flag
sentences cite **task 1's V-FLAG-1 row (KN5)** for both flags; 10g keeps
this text's consequences without a duplicate slot rule.

**Sections implemented:** PLAN 3, 4 (D12), 6.1, 6.3, 7 and 8;
`plan/M6-tasks.md`, "Every text task" item 2, KU1–KU5 and KN5;
`docs/ir-spec.md` 2.3, 2.6, 4, 7.1, 7.2 and 10g;
`docs/ownership.md` 3 and 5.3; `docs/naming.md`, "Unsigned boundaries and
external rows (M6)". The repair changes only the F1–F3 documentation and
handoff records: the fourteen rows, in-place grammar, CP1–CP4 rule,
One reading, P2k, KU2–KU5 and the person's part-(b) clause retain the
reviewed design. No product, fixture, golden, promise or key edit.

**Acceptance:** `bash tests/fixtures/review/M6-T2a/run.sh .` **PASS,
exit 0**, the whole set, W28.473 s, raw U+S37.953 s. All pins match and
all three text checks pass (all eleven inventory entries). Its existing
metadata check explicitly skips for the absent metadata jar. The
historical validator/examples/CF rules/JVM meanings/rows/link/closure
and naming audit passes; `git diff --check` passes. Foreground T0 **PASS**,
exit 0, W73.3/180 s, C/f221.2/240.0 CPU s, f1.00, Q4/1; recorded in `docs/notes/m6-t2a-text-round2.md` with the full acceptance log.

**Gate:** the one text-task gate already passed at `ee9467fe` (110 check
rows, 87 sets; W198.1 s, C/f698.4/2400 s), recorded in
`docs/notes/m6-t2a-gate.md`. No new gate for this docs-only repair under
the person's brief and the plan's once-only text rule; the updated set
ran alone. No new T1/T2 record or affected deep is claimed. The reviewer's
round-2 verdict, C1's close, the reviewed closure listing and the
operator's merge gate remain required. Repair record:
`docs/notes/m6-t2a-text-round2.md`.

## Text review requested — builder-trusted, 2026-10-13

The specification text is `ee9467fe`, following the design closed by the
person's decision "M6-T2a-r3" at `8b24cf10`: the second redesign, with the
chosen part-(b) clause. The three step-0 rounds below are retained verbatim;
their last status preceded that decision and is preserved as history below.
This request is for the text's round under "Every text task", item 3.

**Diff range:** `main...M6-T2a` (main at the gate `4927fbcd1ea8c77e1fcd9a5d201abb47f2f2014a`;
merge base `9ad4c4a13b14d2314a9250e916c03bbcf290c759`; text `ee9467fe2e19a02792b85317e62c4d9e658900ce`).

**Sections implemented:** PLAN 3, 4 (D12), 6.1, 6.3, 7 and 8;
`plan/M6-tasks.md`, "Every text task" item 2, "Task 2: the design" KU1 to
KU5, "The notes, placed" (including N17 to N25), and the task's text section;
decisions "M6-T2a-r1", "M6-T2a-r2" and **"M6-T2a-r3"**. The written text is:

- `docs/ir-spec.md` 2.3, 2.6, 4, 7.1, 7.2 and 10e: unsigned flag and JVM
  meaning; CP1 to CP4, One reading and P2k; the exact J/K descriptors,
  in-place grammar, link/closure rules, refusal order and validator rules;
  the part-(b) clause attributed to approved v4 alone.
- `docs/ownership.md` 3, 5.3, 7 and 9: unchanged JVM carriers, summaries,
  boundary checks and external-refusal/activation rules.
- `docs/naming.md`, "Unsigned boundaries and external rows (M6)": carrier
  types, fourteen model/operation names, descriptor JSON spelling, fallible
  call form and names with hyphens.
- `docs/notes/kotlin-unsigned.md` and its inventory script/output: pinned
  measurements, source/API readings and the complete written fixture/probe
  inventory from the nine saved trees.

**Validation:** acceptance document/reader-form audit and `git diff --check`
PASS. One foreground `make gate` on lane T (CPUs 0,2,4,6) **PASS, exit 0**:
all 110 check rows / 87 review sets ok; wall 198.1/1800 s, judged CPU
698.4/2400.0 s, f1.00, Q4/1. The text-sensitive readers passed fresh; no
retry, cap failure, cancellation or limit end. Full table/log and triage's
run-entry patch: `docs/notes/m6-t2a-gate.md` and its linked records. Final foreground T0 **PASS, exit 0** (W4.2/180 s, C/f4.8/240.0 s);
the ordinary commit hook enforces T0 again, without bypass.

The continuation changes records only; the specification bytes stay at
`ee9467fe`. The admitted list waits for its reviewed closure listing, and
the merge waits for C1's close and the reviewer's approval. No new promise,
product, fixture, golden, set expectation or code activation is part of this
text step. The J/K activation boundary remains as specified.

## Previous step-0 status, before the person's closing decision

status: step 0 round 3 done: finding F5 goes to the person (PLAN §11.8, a rejection after round 3): the second redesign places F1's class, part (b) (a class of a package of the pinned jar that the program's own code, an agent or a JVM option defines) under "standing condition 2 puts an execution that runs it outside A", and the condition as v2 words it does not reach a shadow whose methods behave as the pinned ones on what they are given and write elsewhere (measured: `g(new int[0]) = 99` on the pinned JVM where the model gives the extracted constant 7, accepted today with `extracted_constants`); CP1 to CP4, "One reading", P2k, part (a), KU1's grammar and KU5's sentences 1 and 2 held on 49 planted forms, 26 more functions and the set (N17 to N25); there is no text yet

## Step 0, round 1 (reviewer, 2026-10-13): "Task 2: the design", KU1 to KU4, on M5's E1 to E3

**What was read.**
- `plan/M6-tasks.md`: "Task 2: the design" (KU1 to KU4, "What the table refuses that a list would take", the reviewer's question),
  "Every text task" item 1, M6-T2a, M6-T2d, M6-T2b, M6-T2e, M6-T2c, M6-F3, the rules (rule 1, R7, R9), "Waiting lines at the switch"
  (group U), "The machine" (lane L2, B3).
- `plan/M6.md`: task 2, "Carried from M3-T9c" (unsigned values equal by their bits; the standard library resolves as pinned),
  "Carried from M3-T9d", "Carried from M5-S3".
- `plan/M5-tasks.md`, "Task 2: the design" as redesigned (E1 to E3, G, "What G gives, by construction", "The promise's sentence", the
  listing); `docs/ir-spec.md` 7.2 (E1 to E3 as written, P1 to P5), 7.1 ("The platform"), 2.2, 2.6 (a platform class is decided by
  where it was read from, never by its name), 3.2.3 and L19 (d); `docs/naming.md` ("Types", "JDK models (M5; M5-T2a)", "Names");
  `docs/notes/m6-plan.md` sections 1 and 2; decision "M6-plan", item 4.
- `docs/promise/assumptions.md`: section 1 ("Analysed classes"), section 3 (the standing conditions, "Resolution" and "Behaviour"),
  section 5 (no JDK model throws an `Error`); `docs/promise/same-behavior.md` section 2 (the `unsigned` row: the same bits at the
  type's width); `docs/fixture-format.md` section 5 (the kotlinc flags) and 6.3 (the fresh loader).
- The pinned kotlinc 2.4.20 and `kotlin-stdlib` 2.4.20 of the CLI's install, with the fixture flags; the pinned JDK's image
  (`jrt:/`); `kotlin-metadata-jvm` 2.4.20 from Maven Central for the metadata probes (sha1 `779f05a8ace2ec0612af15f12ccc4820284d28e2`,
  under `build/`, not committed, as M6-T1a's step 0 did); `frontend/lift`'s `Calls.isIntrinsic` and `World.platform`, read only to
  explain today's verdicts in the `achates` section.

No text and no code exist. This round attacks the form, as rule 1 says, with probes of seconds on lane L2 (1-minute load about 1),
under `build/rv6t2a/` and then the set; `ACHATES_CACHE` under `build/` for every `achates` command; no store, no gate, no record (B3).

**The property.** Every call that the pinned kotlinc writes for an unsigned construct is either a row of KU1's table, whose model
agrees with the pinned JVM on every execution in A (E3's G keeps a row's outcome a function of its arguments, and no code of the
program runs inside a row), or stays `UNKNOWN_EXTERNAL`; and the `unsigned` flag changes no operation, only the boundary
(`same-behavior.md` section 2: the same bits at the type's width).

**The set:** `tests/fixtures/review/M6-T2a/` (`run.sh`, about 11 CPU s; `README.md` has the tables, `expected/reading.md` the design's
verdict for each probe group by hand). `tools/Rows2a.java` compiles `kt/Unsigned2a.kt` (every construct of the test-writer list, the
52 conversions, mixed widths, literals, `when`, ranges, loops, the unsigned arrays, a typealias, a value class, companions, fields, a
nullable box, generics, defaults, text, the bit helpers, receivers) with the pinned kotlinc and `java/kotlin/jvm/internal/Intrinsics.java`
with javac, through `achates.fixture.Compilers` and the fixture flags. It pins every method's instructions (243 shapes), the census of
calls by exact owner, name and descriptor, a second reading of E3's grammar over the closure of every platform static callee (45
closures, resolved in the image and then the pinned jar, as the harness's loader would), the JVM with the unit's `Intrinsics` before
and after the jar, today's lifter on seven entries with and without it, and the seven JDK rows, `uintCompare`, `ulongCompare` and
`Intrinsics.compare` on the edge values against a BigInteger reading (898 cells), once more in a child JVM after C2 compiled each
row's wrapper with the row's HotSpot intrinsic (615 cells equal). `tools/Meta2a.java` pins the `kotlin.Metadata` facts KU4 reads
(224 facts); without the jar that check is skipped and said so. No file carries the fixture marker; the set waits under group U's line
from the switch on.

### Findings (each one stays caught by the set)

**F1. KU3 carries G's by-construction claims to a root set for which the JVM does not give them, with no choke point** (`shadow` in
`expected/probes.txt`). E3's "What G gives, by construction", claim 1, "there is no dispatch, so no code of the program runs inside a
row", and claim 2, "no state but the arguments", hold for the JDK rows because of P2: a `java.*` name always comes from the image, so
every `invokestatic` edge of a closure resolves to the method the listing read (`docs/ir-spec.md` 7.2, E2 item 1; 2.6). For the pinned
`kotlin-stdlib` jar nothing of the kind holds. By 2.6 and 7.1 a class of the unit named `kotlin/jvm/internal/Intrinsics` is an
analysed class ("where a class was read from decides it, never its name"; "a class of the user's in a package called `kotlin` is not
[a platform class]"), javac compiles one (`package kotlin.jvm.internal`), the fixture class path puts the unit's directory before the
jar (`Compilers.classPath`), and the JVM's application loader finds the unit's class first. So the library's `UnsignedKt.uintCompare`,
whose closure G admits (an edge to `Intrinsics.compare(II)I`), runs the unit's `compare` on the pinned JVM: with `compare` returning
42, `inR(5)` is `false` and `loopU(4)` is `0` (`shadow unit before the jar`), against `true` and `6` with the jar's class; `ltI` and
`maxI`, whose edges go to the image, are untouched. The analysed class runs the bytes Achates read (standing condition 1), so nothing
in G or in the listing excludes the execution; as I read it, only standing condition 2's "Behaviour" bullet does (`uintCompare` "behaves
… as it does in the versions that `versions.toml` pins"), which makes a run of such a unit a mismatch to investigate, never a wrong
pass (section 5). That is a word, not the form: KU3's "E3's grammar is unchanged" would let the text restate claims 1 and 2 for the
jar, where they are false, and the design has no choke point of R7's kind for the one thing the lifter can see (a class of the run
whose name the pinned jar defines). Today the direct call is sound: with the unit's class present, `cmpB` links to the analysed
`compare` and is lifted with its body, which is what the JVM runs (`achates shadow`). Repair, one of: (i) KU3 admits a standard-library
row only when every edge of its closure resolves in the image (the four `constructor-impl` rows, whose closure is the row alone; not
`uintCompare`); (ii) the class-path index stops the run, as CF3 does for an unreadable class, when an analysed class has the name of a
class of the pinned jar (or any name under `kotlin/`: the pinned kotlinc writes none without `-Xallow-kotlin-package`, and no fixture on
record has one), so that every `kotlin/` name resolves in the jar for the lifter and the JVM alike; (iii) a promise sentence that says
in so many words that a class of the run with a standard-library name is outside A, which M6's own promise round would carry. (ii) is
the choke point; (i) is the smallest form.

**F2. KU1's "measured so far" is contradicted by the constructs the list names, and `Intrinsics.compare` has two owners** (`call` and
`shape` in `expected/probes.txt`). KU1 says "no `kotlin/UnsignedKt` helper appears at `-jvm-target 21`" and names the JDK rows for
comparison. With the fixture flags the pinned kotlinc writes `kotlin/jvm/internal/Intrinsics.compare(II)I` for every comparison of
`UByte` and `UShort` (`ltB`, `cmpB`, `ltS`, `cmpS`, `ltBS`, `cmpBS`: `iand 255`/`65535` on both operands, then the call; 6 sites), and
`kotlin/UnsignedKt.uintCompare(II)I` and `ulongCompare(JJ)I` for `in` over a range, `until`, `downTo` and the unsigned `for` loop
(`inR`, `inU`, `inL`, `inB`, `loopU`, `loopD`; 10 sites). "Comparison" is in the test-writer list, and a loop over `0u until n` is the
first thing a Kotlin fixture of "unsigned arithmetic including wraparound" writes. Both `Intrinsics` overloads are also task 5's
(KI1: "every `kotlin.jvm.internal.Intrinsics` method seen in fixtures, classified modeled / no-op under assumptions / rejected"), and
M6-T5's catalog is written now, before M6-T2a's text; neither design says which owns them, so the catalog can say "rejected" while
the table says "modeled". All three closures are in G (`uintCompare` is `ixor MIN` on both then `Intrinsics.compare`; F1 is about
their edge). Repair: KU1 names its construct list closed (the test-writer list, plus ranges and loops or not, the architect's
choice), replaces the "measured so far" sentence by the census of this set, and says that a `kotlin/jvm/internal/Intrinsics` row
of KU1 is listed in the catalog as "modeled (KU1)" and nowhere else.

### Notes (no design change needed, or the text's to decide)

- **N1. The edge values.** On the pinned JVM the seven JDK rows agree with the BigInteger reading at every edge the question names:
  `Integer.divideUnsigned(2^31, 2^32 - 1) = 0`, `(2^32 - 1, 2^32 - 1) = 1`, `remainderUnsigned(2^32 - 1, 2^32 - 2) = 1`, the `long` forms
  at 2^63 and 2^64 - 1 alike, a divisor of 0 is `ArithmeticException` at both widths, and `compareUnsigned` across the sign boundary
  is the unsigned order. Interpreted and C2-compiled with the six HotSpot intrinsics the tables are equal cell by cell. These cells
  are what M6-T2b's models must give and what M6-F3's cases should hold; nothing here is for the architect.
- **N2. `Integer.toUnsignedLong(I)J` is reached from Java callers only.** kotlinc writes `i2l; ldc2_w 4294967295; land` for `toLong()`
  and `toULong()`. The row is harmless (one `land`) and its closure is itself; the text should say the measurement found no kotlinc
  site.
- **N3. The unsigned arrays.** `UIntArray.get-pVg5ArA([II)I`, `set-VXSXFK8([III)V`, `getSize-impl([I)I` and the `UByteArray`/
  `ULongArray` kin are in G (an `iaload`/`iastore`/`arraylength` and a constructor), so a later row list could take them with an M5-style
  summary (read, or write into the array); `UIntArray.constructor-impl(I)[I` is dropped (its callee `constructor-impl([I)[I` holds
  `ldc "storage"` for a parameter check). KU1 refuses them by its construct list, which is the sound direction; KU4 gives a `UIntArray`
  parameter (`[I`, classifier `kotlin/UIntArray`) no flag, so its elements print as `int`s. The text should say both, since `review/M3-T1a`
  pins `UByteArray.getSize-impl` and M6-T2c's reviewer step reads that pin.
- **N4. What the metadata says, for KU4's one function (`expected/meta.txt`).** A typealias of `UInt` keeps the classifier `kotlin/UInt`
  (the alias is only the abbreviated type), so KU4 sets the flag. Four shapes get no flag, each sound because the bits are the same
  and only the Lean name and the input builder's edge values change: a companion's `val D: UInt` (the fact is in `K$Companion`, the
  field `D:I` in `K`; KD2's production reads it as `getstatic K.D`); a `@JvmStatic` bridge in the outer class and a `$default` method
  (no fact); the private primary constructor `(IBJS)V` of a class with unsigned parameters (the fact names the synthetic marker
  constructor `(IBJSLkotlin/jvm/internal/DefaultConstructorMarker;)V`, KD3's shape). An extension receiver is the function's `this:`
  type, not a value parameter: KU4 and KN2 must map it to JVM parameter 0, which matters for `nullable` too (`IntArray?.len()` has
  `this: kotlin/IntArray?`); the texts of M6-T1a and M6-T2a should say so.
- **N5. E2's P1 for a multifile facade.** `UComparisonsKt.maxOf-J1ME1BU(II)I` and `URangesKt.coerceAtLeast-J1ME1BU(II)I` are in G, but
  resolution finds them in the `___UComparisonsKt`/`___URangesKt` superclass: the owner the call names does not "declare the row". E2's
  P1 refuses such a row, which is sound; a later text that wants one must say what resolution finds. `kotlin/jvm/internal/Intrinsics`
  is `public` and not `final`; E2's string equality on the owner still refuses a subclass's spelling.
- **N6. The narrow constructors and L19 (d).** Every kotlinc site of `UByte.constructor-impl(B)B` and `UShort.constructor-impl(S)S`
  passes an `i2b`/`i2s` result, a `B`/`S` parameter or a `baload`; 3.2.3 on the block form must prove each, as it does for M5's narrow
  fills, and the text should name these three producers. A caller that pushes an out-of-range `int` (an assembler) is refused by (d).
- **N7. The Lean name of the type (KU4).** `JInt` is `abbrev JInt := BitVec 32` (`docs/naming.md`, "Types"), and every operation the
  emitter writes is typed on it. A new name for an `unsigned` place must be an `abbrev` of the same `BitVec` (or `JInt` itself), never
  a `def`: a distinct type would fail the build of generated code, which is the backstop.
- **N8. Names with `-`.** Every function with an unsigned parameter gets a mangled name (`addI-feOb9K0`, `arrSize--ajY-9A`); a return
  alone does not (`retOnly(I)I`). The ids pass 2.2 and `--entry` (the `achates` section); the Lean name is quoted by guillemets; the
  fixture selectors' `-*` covers them. Nothing to change.
- **N9. What G alone would take.** `UInt.hashCode-impl(I)I` and `equals-impl0(II)Z` are in G; `box-impl`, `equals-impl`, `toString-impl`,
  `Integer.toUnsignedString`, `UStringsKt.toUInt`, the `double` conversions and `URangesKt.coerceIn` are dropped. The table by
  descriptor excludes the first two, as "What the table refuses that a list would take" says.

### Also tried, not broken

- A row whose closure G admits and whose behaviour depends on JVM state: none among the 45 closures read; every admitted method reads
  its arguments, `int`/`long` constants and primitive arrays only; `kotlin/UInt`'s `<clinit>` (its companion and constants) is left to
  `clinit_ok`, as M5's are.
- A `UInt?`, a `List<UInt>`, a `Comparable<UInt>`, `==` against `Any`: boxed (`Lkotlin/UInt;`, `box-impl`/`unbox-impl`), refused as the
  design says; today's lifter gives `UNKNOWN_EXTERNAL` for every row (`achates plain`), the record M6-T2c's reviewer step re-pins.
- `==` and `!=` on unsigned values (`if_icmpne`, `lcmp`): equal iff the same bits, which is the promise's row.
- Wraparound (`UInt.MAX_VALUE * 2u` folds to `bipush -2`; `0u - a` is `isub`), shifts (`shr` is `iushr`/`lushr`, the distance masked by the
  JVM), `inv` (`iconst_m1 ixor`, narrowed before a narrow constructor): all the bytecode's, with no row.

### For the architect (rule 1 (e))

F1 asks for a redesign of KU3 (one of (i) to (iii)); F2 for KU1's inputs and the ownership of `Intrinsics.compare` between KU1 and KI1.
N3 to N7 are sentences for the text. The set is brought to the redesign in round 2.

## Step 0, round 2 (reviewer, 2026-10-13): the redesign of decision "M6-T2a-r1", KU1 to KU5, by its question for round 2

**What was read.** `plan/M6-tasks.md`, "Task 2: the design" as redesigned (KU1 to KU5, "What the table refuses", "The notes of round
1, placed", "The set, read by this form", "The reviewer's question for round 2"), "Task 5: the design" (KI1 to KI3), "Every text
task" item 1, M6-T2a, M6-T2d, M6-T2b, M6-T2c, M6-T2f, "Reviewer scope"; decision "M6-T2a-r1" (`docs/decisions.md`); the r1 note
`docs/notes/m6-t2a-r1.md`, sections 1 to 6, with `probe.sh`, `probe.txt`, `Calls.java`, `Refs.java`, `Loops.kt`, `Add.kt` and
`src/`; `docs/ir-spec.md` 2.6 (the words, CF1 to CF4, the class set), 7.1, 7.2 (E1 to E3, G), L29; `docs/scan.md` section 2 (a
multi-release jar is read as its root entries only); `docs/promise/soundness.md` section 5, `docs/promise/assumptions.md` sections 1
and 3 (`closed_world`, the standing conditions); `docs/fixture-format.md` section 5 (the pinned library on each run's class path)
and 6.3 (the fresh loader); `PLAN.md` §8, "JDK models"; `versions.toml`. Of the product, as a record of today: `frontend/lift`'s
`ClassPath` (the index P2k is to be built on: the first element that holds a name wins, `classes()` enumerates names by path and
drops a name whose first hit is a platform element, a multi-release jar's `META-INF/versions/` entries are skipped, a platform
element is the pinned jar by bytes), `ExtractCommand`, `JvmRunCommand` and `Scanner` (the pinned jar is appended last unless the
user lists it), `GoldenIr.GeneratedClassPaths`, `WorkerMain`, `MonitorRun` and `WitnessRunner` (a `URLClassLoader` over the class
path, parent the platform loader). Probes of seconds on lane L2 (1-minute load 0.5 to 2.3), under `build/rv6t2a-r2b/` and then the
set; no store, no gate, no record (B3).

**The property.** P2k, the redesign's choke point: in a run whose class path holds the pinned standard library, every name that a
J row, a K row, L29's three calls or KS4's class trusts resolves, on the pinned JVM, to the pinned jar's bytes or the image's, so
that G's claims hold for a K row as for a J row and no promise word is needed for F1's class; KU1's list is closed and measured, so
that every platform `invokestatic` a construct of it writes is one of the fourteen; each method of `Intrinsics` and `UnsignedKt` has
one owner; and promise v2's externals are JDK models, so the K rows need v4 and the J rows do not.

**The set, brought to the redesign.** `expected/reading.md` is rewritten by the r1 note's section 5 (each group of
`kt/Unsigned2a.kt` under v2 and from v4) and by the new probes. `tools/P2k2a.java` (with `tools/Reach2a.java` and
`kt/Ranges2a.kt`; pin `expected/p2k.txt`, 235 lines) adds: the platform calls of 41 range, loop and mixed-width functions, with the
`invokestatic` descriptors outside the fourteen listed; the jar's packages as P2k reads them; the lifter's class-path index
(`achates.lift.ClassPath`) on seven class paths (the shadow before and after the jar, the architect's second and third members,
the two names the jar's reflection loads, a multi-release unit jar, a byte-identical and a re-zipped copy of the pinned jar); the
three members of F1's class on the pinned JVM with the harness's loader, the unit before and after the jar (`member`); the
multi-release jar on the JVM (`mr`); the reflection targets reached on purpose (`reflect`); today's lifter on the multi-release
class path (`achates mr`); and the reach of the eleven roots over the jar (`reach`: 94 methods of 20 classes, with every constant,
`invokedynamic` and reflective loader in it). The unit classes of the members and the targets are built with ASM inside the driver
(they need the library on no compile path) and mark a system property when they run. `run.sh` fails loudly when the reach gains a
reflective loader or an `invokedynamic`, or when the JVM stops loading the versioned entry (F3's member). About 17 CPU s in all;
no marker.

### Findings

**F3. P2k does not close F1's class: a multi-release unit jar's versioned entry passes the index and runs on the JVM under a name
the rows and L29 trust** (`index unit-mr.jar:kt:jar`, `mr`, `achates mr` in `expected/p2k.txt`). *A claim false on a member.*
KU3 says: "In a run that P2k lets through, every name of a package of the jar that any code of the run resolves through the class
path, by whatever means, finds the jar's class or none of the class path's, whatever the order of the elements", and "A promise
word (repair (iii)) is not needed: P2k is a mechanism". The member: a unit jar with `Multi-Release: true` whose only class entry is
`META-INF/versions/9/kotlin/jvm/internal/Intrinsics.class` (the set's shadow), on the class path before the pinned jar, as
`ExtractCommand` and `JvmRunCommand` order it. The index reads a multi-release jar as its root entries only (`docs/scan.md`
section 2; `ClassPath.addClass`), so it lists no analysed class in a package of the jar and reads `kotlin.jvm.internal.Intrinsics`
from the pinned jar: P2k, as designed ("no analysed class may lie in a package of that jar", checked by "the class-path index,
which parses every analysed class"), lets the run through, and today's lifter writes `check.nonnull` for `touch` (L29: the owner is
a platform class) and the rows' names for `inR` and `loopU`. The pinned JVM reads the jar as `JarFile` with the runtime version
(`URLClassPath.JarLoader`), for the harness's `URLClassLoader` and the application loader alike, and loads the unit's class:
`inR(5) = false`, `loopU(4) = 0` (the unit's `compare` inside `uintCompare`) and `touch(null) = 1`, where `check.nonnull` throws.
That is F1's class with a fourth member, which P2k's wording cannot reach because a versioned entry is no "analysed class" by
the index's reading; it is open on `main` today for L29 and outside A by no word but standing condition 2's "Behaviour" bullet, as
in round 1. The pinned JVM takes entries up to version 21, and standing condition 1 admits a later JVM, which takes more. Repair,
one of: (i) the index refuses a non-platform jar that holds any class entry under `META-INF/versions/` (the sound direction: then
"read as its root entries only" has nothing else to read, and P2k's package check covers every class the JVM can load from the
run's elements); (ii) the index enumerates the versioned entries too and P2k reads their names (and the lifter still reads the
root entry, so the two views must be reconciled for every class, not only the jar's packages). Either way P2k's sentence must
speak of every class entry of every non-platform element, not of analysed classes. `closed_world` does not cover it: its three
cases are dispatch, leaf classes and matches.

**F4. KU1's measured table is false on a reversed `until` range, and the closed list does not say where a range is written**
(`ranges outside` in `expected/p2k.txt`). *A claim false on a member.* The r1 note's table (KU1, "Measured") says `uintCompare` and
`ulongCompare` are written for "every range test and every `for` bound over `..`, `..<`, `until`, `downTo`, a reversed literal
range", and KU1 says "every platform `invokestatic` that a construct of the list writes is one of fourteen descriptors". The
measured reversed range was `revI`, `(0u..n).reversed()`, which kotlinc lowers in place, as it does `(n downTo 1u).reversed()`
(`revClosed`, `revDown`, `revClosedL`: a constructor and `uintCompare`). `for (i in (0u until n).reversed())`, `(0u..<n).reversed()`
and the `ULong` forms (`revUntil`, `revOpen`, `revUntilL`) write `invokestatic kotlin/ranges/URangesKt.until-J1ME1BU(II)Lkotlin/ranges/UIntRange;`
(`until-eb3DHEI(JJ)` for `ULong`) and `URangesKt.reversed(Lkotlin/ranges/UIntProgression;)…`, then the progression's getters:
two `invokestatic` descriptors outside the fourteen, and no row can take them (`until-J1ME1BU` allocates a `UIntRange`, outside
G). The same `until-J1ME1BU` and `downTo-J1ME1BU` appear for a range of the list stored in a local and then looped or tested
(`storedUntil`, `storedOpenFor`, `storedDown`, `storedIn`), and for `(0u until n).contains(x)`; a stored `..` writes
`UIntRange.<init>` and the getters (`storedClosed`, `storedClosedIn`), a range parameter the getters (`paramIn`, `paramFor`), and
`x in (0u..n).reversed()` boxes (`box-impl`, `CollectionsKt.contains`). The constructs written in place, at every width and across
widths (`shortDown`, `longUntilOpen`, `byteFor`, `whenByte`, `untilWhen`, `notInUntil`, `whileLe`, `cmpIB`, `cmpBL`, `cmpLB`, `divSB`,
`modLB`, `modIS`, `fdivLI`, `b2us`, `s2ub`, `sizeBits`, `minMax`) are within the fourteen. Repair: the table's row drops "a reversed
literal range" or says `..` and `downTo` only; KU1's list says that a range is written in place, in the loop header or the `in`
test, and that a range stored, passed, reversed from `until` or `..<`, or tested by `contains` is outside the list (so
`UNKNOWN_EXTERNAL`), which M6-F3's cases and the U group's fixtures need to know.

### Notes (wording that misstates nothing, or for the text)

- **N10. P2k over analysed classes, and the order of the elements** (`index jar:shadow:kt`). The index drops a name whose first
  hit is a platform element ("Origin is that of the first hit"): with the pinned jar before the unit, the unit's shadow is no
  analysed name, P2k would not fire, and the JVM with the same order runs the jar's class. KU3's "whatever the order of the
  elements" holds for the tool's runs because `ExtractCommand`, `JvmRunCommand` and the harness give the lifter and the JVM one
  order, with the pinned jar last unless the user lists it. The text should state P2k over every class file of every non-platform
  element in whatever position, or state that agreement; "no analysed class may lie in a package of that jar" says less than
  KU3 claims of it. Not false on a member of the tool's own runs.
- **N11. The cost of "pinned" by bytes** (`index kt:copy:jar`, `index kt:rezip:jar`). `ClassPath.of` flags an element as the pinned
  jar when its bytes equal the install's; a byte-identical copy is a platform element, and the same entries written again (a
  re-packed artifact, a normalized or re-signed jar) are 994 analysed classes in the jar's packages, so P2k stops that run. KU3's
  "a second standard library" includes a re-packed copy of the pinned version; the text and M7's "the pinned library as the
  platform" should say "the same bytes".
- **N12. The reach, and what M6-T2d's listing renders** (`reach`). From the seven K rows, L29's three calls and KS4's constructor,
  the over-approximate reach is 94 methods of 20 jar classes (the four unsigned classes and companions, `UnsignedKt`,
  `Intrinsics`, `NoWhenBranchMatchedException`, and the `IntRange`/`IntProgression` family through `checkRadix` of the
  `toString` overrides the image may call), with 0 reflective loaders, 0 `invokedynamic`, and class constants of `Intrinsics`
  alone (`sanitizeStackTrace`). So the two names reflection loads are unreached, as KU3 says, though P2k lets both through and the
  jar runs them for any unit code that touches `Reflection` or `addSuppressed` (`reflect`; such a call is the unit's own,
  `UNKNOWN_EXTERNAL`). The r1 note's section 3b checks `<clinit>`s for an `ldc` of a string or a class; a `Class.forName` in a
  reached method body would pass that check, so M6-T2d's listing should render the reach's "0 reflective loaders" at each pin,
  which this set pins today.
- **N13. KU5 holds.** `soundness.md` section 5 defines an external by "a JDK model of `AchatesExec` (PLAN §8)" and says "every name
  in an accepted method's `externals` has a JDK model"; standing condition 2 lists two kinds. No sentence of v2 covers a model of
  a method of the standard library; the J rows are the names PLAN §8 gives for M6, which section 5 cites by reference, so they
  need no v4. One wording point for M6-P1: standing condition 2's "Behaviour" bullet already binds "each method that the
  activation calls and that Achates did not read" to the pinned versions, so a K row's reference is in v2 already; what v4 adds is
  the model-side sentence and the third kind in the list.
- **N14. The owners hold.** KU1 and KI1 agree; `compare(JJ)I` is reached by `ulongCompare` alone (`reach method`); the twenty
  `UnsignedKt` methods are task 2's with two rows; L29's three are the catalog's "modeled" column while their rule stays L29's
  (KI3). Nothing found.
- **N15. The cost on record holds.** The four places of the r1 note's section 4 are the only definitions of a class in a `kotlin`
  package on record; `review/M5-F3b-f3`'s `kotlin.Unit` is a loader plant with no class path, and `review/M2-T1e`, `review/M2-T2b`
  and `review/M5-F4` name `Intrinsics` as a call owner only. No corpus and no jar is on this branch. P2k changes nothing on record
  but the set's `shadow` run, as the note says; from round 2 on, the set's `member` and `mr` lines are the four members' records.
- **N16. The promise's "class file of that name on the class path"** (standing condition 1, "The classes that linking loads") reads
  the class path as the JVM does; the index reads a multi-release jar as its root entries. With F3's member the two readings name
  different bytes for one name. The text of 2.6 (or M6-P1) should say which reading the promise's words take; this is the
  architect's to route.

### Also tried, not broken

- The nested name (`kotlin.UInt$Companion`), L29's class (`kotlin.KotlinNullPointerException`) and the shadow in the harness's
  order: each is an analysed name in a package of the jar on the index (`index`), so P2k stops the run; on the JVM each runs the
  unit's bytes with the unit first (`member`), as the r1 note's section 2 measured, and the jar's with the jar first.
- A directory beside the jar, two platform elements (a byte-identical copy), `module-info` (an `ACC_MODULE` descriptor is dropped
  by the index; a class named `module-info` in a package of the jar stays an analysed name): nothing passes P2k that the JVM
  loads otherwise, the multi-release jar apart.
- The jar's packages read from the jar: 47, the r1 note's list.
- The fourteen on the in-place constructs at every width and across widths, including the `UByte` and `UShort` loops, a `when`
  with a `UByte` range, `..<` on `ULong`, `while (<=)` on `ULong`, mixed-width `compareTo`, `/`, `mod`, `floorDiv`, the narrow
  conversions and the constants: within the fourteen (`ranges`).
- The edge values and the C2 table: round 1's pins, unchanged.

### For the architect (rule 1 (e))

F3 asks for a redesign of P2k's reading of a non-platform jar (one of (i) or (ii), and the sentence over class entries rather than
analysed classes); F4 for KU1's list and table (where a range is written; the reversed row). N10, N11, N13 and N14 are sentences
for the text; N12 for M6-T2d's listing; N16 for the architect to route. The set is brought to the next redesign in round 3.

## Step 0, round 3 (reviewer, 2026-10-13): the second redesign of decision "M6-T2a-r2", KU1 to KU5, by its question for round 3

**What was read.** `plan/M6-tasks.md`, "Task 2: the design" as redesigned again (KU1 to KU5, "What the table refuses", "The
notes, placed", "The set, read by this form", "The reviewer's question for round 3"), "Every text task" item 1, M6-T2a, M6-T2d,
M6-T2g, M6-T2h, M6-T2f; decision "M6-T2a-r2" (`docs/decisions.md`); the r2 note `docs/notes/m6-t2a-r2.md`, sections 1 to 7, with
`probe.sh`, `probe.txt`, `Forms.java`, `Who.java`, `Readers.java`, `Census.java`, `ranges.py`, `Calls2.java`; the r1 note's
sections 2 to 6; `docs/ir-spec.md` 2.6 (the words, CF1 to CF4, R5-N1, the class set), L29, L38.2, L38.3; `docs/scan.md` section
2; `docs/promise/assumptions.md` sections 1 (activation, a write from outside, analysed classes), 2 (`clinit_ok`,
`extracted_constants`, `closed_world`) and 3 (the standing conditions, each bullet); `docs/promise/soundness.md` section 5; PLAN
§11.8. Of the product, as a record of today: `frontend/lift`'s `ClassPath` (`classes()` walks a directory with `FOLLOW_LINKS`,
reads a jar's manifest through `java.util.jar.JarFile`, skips a multi-release jar's versioned entries, recognizes a module
descriptor by its name, flag and version; `find()` takes the first element whose file or non-directory entry exists; the platform
element by bytes), `ExtractCommand` and `JvmRunCommand` (picocli splits `--classpath`), `WorkerMain`, `WitnessRunner`,
`MonitorRun`, `JvmBatch` and `NearMissCommand`, `GoldenIr` and `Scanner` (every reader builds its loader's URLs with
`toUri().toURL()` or asks `ClassPath.of`). Probes of seconds on lane L2 (1-minute load 1 to 2.5), under `build/rv3a/` and then
the set; no store, no gate, no record (B3).

**The property.** CP1 to CP4 and "One reading" make the class files from which the pinned JVM's loaders can define a class, under
the names they give them, exactly the class files the index enumerates under the same names, or the run stops; P2k over every
class file of every other element at any position then leaves no element of the class path given to Achates from which the JVM
could define a trusted name but the pinned jar (part (a)); a trusted name defined otherwise (part (b)) is placed outside A by
promise v2's standing condition 2, so that KU5's sentence 3 claims (a) only; KU1's grammar of in-place positions has every
member within the fourteen descriptors; and KU5's sentences 1 and 2 read v2 as round 2 held.

**The set, brought to the second redesign.** `expected/reading.md` is rewritten by the r2 note's sections 1, 3 and 6: round 2's
probes and the set's functions read by the second redesign, the forms of a class-path element with the rule each gets, part (b)'s
member, and KU1 on forms its grammar does not name. `tools/Forms3a.java` (with `tools/Who3a.java` in a child JVM; pin
`expected/forms.txt`, 175 lines) plants the r2 note's section 1 forms (the same ids; each reproduced byte for byte in `url`, the
harness's loader, and `index`, today's index) and twenty-one forms the note did not plant; runs part (b)'s member
(`kt/Side3a.kt`) with and without the shadow and through today's lifter and checker; and censuses `kt/Extra3a.kt` (26 functions:
in-place forms the grammar does not name by their spelling, compound assignment, forms outside). `run.sh` fails loudly when the
injected shadow no longer runs inside `g` with the pinned behaviour on what it is given, or when today's checker no longer accepts
`g` with `extracted_constants` (then the member has moved: read the diff). About 26 CPU s in all (24.4 user, 1.4 sys, load about 1);
`expected/probes.txt` and `expected/p2k.txt` unchanged; no marker.

### Finding

**F5. Part (b)'s placement: standing condition 2, as v2 words it, does not reach a class of a package of the jar that the
program's own code defines when its methods behave as the pinned ones on what they are given and write elsewhere** (`inject with
the shadow`, `inject achates extract g`, `inject achates check g` in `expected/forms.txt`). *A claim false on a member.* KU3's
part (b) says "for the standard library a promise word places it, and promise v2 has it: standing condition 2's 'Behaviour' bullet
binds each method that the activation calls and that Achates did not read to the pinned versions"; KU5's sentence 3, as reworded:
"A class of one of those packages that the JVM defines in another way (by the program's own code, an agent, or a JVM option) is
not the pinned library's code, and standing condition 2 puts an execution that runs it outside A"; the r2 note's section 4 and
its `inject` row say the same. The member: `kt/Side3a.kt`, `@JvmField val T = intArrayOf(7)` and `fun g(x: IntArray): Int = T[0]`
(kotlinc writes `checkNotNullParameter(x, "x")`, then `getstatic T; iconst_0; iaload`). Today's lifter writes `check.nonnull`
and the static read, with the constant `T = [7]`, and today's checker accepts `g` with `nonnull(x)`, `unshared(x)`, `clinit_ok`,
`extracted_constants`, `no_stack_overflow`, `no_oom`: the model of `g` returns 7. Before the activation, the program's own code
defines `kotlin.jvm.internal.Intrinsics` with `Lookup.defineClass` through `privateLookupIn(Ref.class)` in the harness's loader
(the r2 note's `inject` form, in process here); its `checkNotNullParameter(Object, String)` throws `NullPointerException` when its
first argument is `null`, and otherwise writes `T[0] = 99` and returns. On the pinned JVM `g(new int[0]) = 99` and `g(null)`
throws `NullPointerException`, as without the shadow. Every word of A holds on the execution of `g(new int[0])`:
- `nonnull(x)`, `unshared(x)` (an empty array that nothing else reaches), `no_stack_overflow`, `no_oom`;
- `clinit_ok`: the one initializer the activation can need (`Side3aKt`'s) is `g`'s own class's, run before the entry;
- `extracted_constants`: part 1, `T` holds `[7]` at its anchor (entry); part 2, no initializer the activation starts writes it;
  part 3, the write of 99 is made by the activation's own thread, inside a method the activation calls, so it is not a write
  "from outside" (section 1: "code that is not part of the activation"), and the word's rationale leaves "the activation's own
  code outside initializers" as the one writer, which "the checker refuses" only in code it read;
- standing condition 1: the pinned JVM; the analysed class runs the bytes read; the resolution of `Intrinsics` succeeds, to a
  class with the library's name (the design's own reading: were a shadow outside "a class of the Kotlin standard library" by this
  bullet, sentence 3 would cite condition 1, not 2); nothing outside the JVMS (`defineClass` is a class loader's definition,
  JVMS §5.3); the values are a JVMS instruction's;
- standing condition 2, "Behaviour": the shadow's method "gives the same outcome, throws the same exception class, and writes the
  same values into what it is given": it is given `x` and `"x"`, and writes into neither; "Resolution", read as its own example
  reads it (which member the reference selects; `NoSuchMethodError` otherwise): the reference resolves to
  `checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V` of the class named `kotlin.jvm.internal.Intrinsics`, as in the
  pinned version;
- standing condition 3.

So the execution satisfies A and the model is wrong on it. The design's claim holds only under a reading of "Resolution" as
"the member of the pinned jar's own class, by its bytes", which the bullet's text does not give and which would make the
"Behaviour" bullet redundant for the library. The same shadow, placed on the program's JVM's class path in an element that was not
given to Achates, is the same case by another route (sentence 3's "that class path" is the one given to Achates). The member is
open on `main` today for L29, as the r2 note's `inject` row already says; from M6-T2f it is every K row's (a `compare` that
returns the right value and writes a static), from KS4 its constructor's. It is not a mechanism's to close: no reading of the
class path sees part (b). Repair, one of (the person's, PLAN §11.8; for M6-P1's draft): (i) sentence 3 places part (b) itself,
"an execution in which the JVM has defined such a class, before or during the activation, is outside A", and cites no standing
condition; (ii) v4's "Resolution" bullet says "to the member of the pinned library's own class (the jar's bytes)", so that a
class of another origin under the name breaks it; (iii) the "Behaviour" bullet gains "and writes nothing else that the activation
reads", which also binds a JDK external the same way. (i) is the narrowest; (iii) changes v2's meaning for every external.

### Notes (wording that misstates nothing, or for the text)

- **N17. An unusable first hit under a trusted name** (`dir-entry-class`, `empty-class-entry`, `truncated-class-entry`,
  `md-under-name`, `md-under-name-dir`). A directory entry `kotlin/jvm/internal/Intrinsics.class/`, a zero-byte or truncated
  entry, or a module descriptor (`ACC_MODULE`, version 53) at that root path, before the pinned jar: the JVM finds the first
  element's entry, defines nothing (`ClassFormatError: Truncated class file`; `NoClassDefFoundError: ... is not a class because
  access_flag ACC_MODULE is set`) and tries no later element, as for `wrong-name`. Today's index skips the directory entry and
  reads the pinned jar's `Intrinsics` (the lifter writes L29's model; the JVM throws: outside A by standing condition 1, the
  resolution fails), and enumerates the other four, which CF3 stops (unreadable) or which P2k stops by path. Sound in every row
  (no bytes but the jar's are defined), but two sentences for the text: a directory entry whose name ends in `.class` is no
  class file (the design's "every class file ... at every position" must not read it as one, and need not); and P2k's "no class
  file of any other element ... lies in a package of that jar" must count a module descriptor by its magic, whatever CP4 says of
  what it declares, or P2k's stop for `md-under-name` rests on the JVM's throw, not on the index.
- **N18. `ACC_MODULE` below version 53 is a class** (`acc-module-52`, `module-info-52`). The JVM defines a class from the shadow
  with `0x8000` set at version 52 (MARK `acc52`), and from `p/module-info.class` with the flag at 52 (MARK `mi52`); today's index
  enumerates both as classes. The design's "`ACC_MODULE`, version 53 or above" is the JVM's bound: held.
- **N19. CP2's "manifest" is `java.util.jar.JarFile`'s** (`mf-lower-name`, `mf-attr-case`, `mf-continuation`, `cp-dir-value`,
  `mf-two-names`, `mf-named-section`). The JVM's loaders honour `Class-Path` in a manifest entry called `meta-inf/manifest.mf`,
  spelled `CLASS-PATH`, with its value on a continuation line (`s.` then ` jar`), with a directory value (`sdir/`), and in the
  lowercase manifest when an uppercase one without `Class-Path` sits beside it (`ZipFile`'s case-insensitive scan, the last
  match); they ignore `Class-Path` in a named section. Today's index reads the manifest through `JarFile.getManifest()`, the same
  code, so a CP2 built on it agrees on every row; the text should say "the manifest as `java.util.jar.JarFile` reads it, its main
  attributes, the attribute name compared as `Attributes.Name` compares it", and name these rows, so that a later reader does not
  look for `META-INF/MANIFEST.MF` by exact name.
- **N20. Entry names the JVM never matches** (`class-ext-case`, `backslash`, `leading-slash`, `dot-segment`). For
  `Intrinsics.CLASS`, `kotlin\jvm\internal\Intrinsics.class`, `/kotlin/jvm/internal/Intrinsics.class` and
  `kotlin/./jvm/internal/Intrinsics.class` the JVM reads the pinned jar's class (`getEntry` is exact). Today's index enumerates
  the last three as the names `kotlin\jvm\internal\Intrinsics`, `.kotlin.jvm.internal.Intrinsics` and
  `kotlin...jvm.internal.Intrinsics`, which CF3 stops today (no file at the name, or the name check) and CP4 stops (the path is
  not the class's name); the first it does not enumerate. Sound; a cost on such a jar only. The text's CP4 may say that an entry
  whose name is no `p/A.class` path of a binary name is no class file, as the JVM reads it; either way nothing is defined from it.
- **N21. Symbolic links** (`symlink-dir`, `elem-symlink`, `dangling`, `symlink-loop`). The index follows links as the JVM's
  `File.exists` does, and a dangling link is a file for neither; a link that loops stops the run (`FileSystemLoopException`)
  where the JVM reads the element's files. Sound; "a directory, flat" in KU3's "Held" list should say "links followed; a loop
  stops the run".
- **N22. An empty element** (`empty-element`, `cli empty element`). The application loader reads the working directory for an
  empty element of `-cp` (`java -cp a::b`), and the index asked of `Path.of("")` there enumerates the same files; the CLI's
  parse of `--classpath` drops an empty element (`achates extract --classpath '<unit>::'` exits 0 with a document from the unit
  alone), and `JvmRunCommand` gives `WorkerMain` the parsed list, so the tool's own runs have one reading. A program run by hand
  with the string Achates was given reads one element more. The text should say that the CLI drops (or, cleaner, stops on) an
  empty element, so that "the class path given to Achates" is the parsed list.
- **N23. KU1's grammar on forms it does not name by their spelling** (`ranges3a`). `x in 0u.rangeTo(n)`, `x in 0u.until(n)`,
  `for (i in 0u.rangeTo(n))`, a typed loop variable, `while (i in 0u until n)`, parentheses, a `when` with three range arms,
  `!(x in r)`, a test stored in a `Boolean`, `break`, a labeled `continue`, a `MAX_VALUE` bound, a `ULong` value against a `UByte`
  range and a `UByte` value against a `UShort` range: each within the fourteen. Compound assignment and `++`/`--` are the
  arithmetic constructs (the constructors, `divideUnsigned`, `remainderUnsigned`). `n ?: 0u` and `n!!` as a bound add
  `unbox-impl` and L29's `checkNotNull`, the operand's own construct. `x in n downTo 0u` is outside by name, as the redesign
  says; `for (i in n downTo 0u step 1)` is within the fourteen (kotlinc folds `step 1`), a harmless direction. So the grammar is a
  sufficient condition, as KU1 means it ("a form that the list misplaces costs a fixture's expected verdict, never a model");
  the text may say "written there, by whatever spelling resolves to `rangeTo`, `rangeUntil`, `until`, `downTo`, `reversed`".
- **N24. KU5's sentence 3, the wording** (for M6-P1). (a) "no other element of that class path holds a class file in one of
  its packages (it stops the run otherwise)" is false for a byte-identical copy of the pinned jar, which the mechanism passes by
  design (`index kt:copy:jar`; N11): say "no element whose bytes are not the pinned jar's". (b) "Achates reads every element as
  the JVM's class loaders do" overstates the rows the design does not claim (`signed-changed`, `sealed`: the JVM throws where the
  index reads) and the rows where the index stops and the JVM reads (`not-a-zip`, `missing`, `symlink-loop`): say "or stops the
  run". (c) "(by the program's own code, an agent, or a JVM option)" should name "or from a class path of the program's JVM that
  is not the one given to Achates" (F5's other route). None of these changes the meaning the person approved.
- **N25. The cost on record and the census hold.** `git grep` for `Multi-Release`, `META-INF/versions`, `Class-Path` and
  `INDEX.LIST` over `tests/`, `frontend/`, `conformance/`, `generator/`, `mutation/` and `scripts/` names exactly the r2 note's
  section 5: `ClassPath`, `ClassIndexTest`, `review/M4-T2a` (`Scenarios`, `Index2a`, `Build2a`, its README and `run.sh`) and
  this set. Of the install's jars, those with a versioned class file that is no descriptor are `jackson-core` (7) and
  `kotlin-reflect` (1), as the census says; `jackson-databind`, `kotlinx-coroutines`, `picocli` and the pinned jar hold the
  descriptor alone; none holds `Class-Path`.

### Also tried, not broken

- The r2 note's section 1 table: every row reproduced (`url` and `index` as `probe.txt` has them), the two JVM-option rows and
  the application loader's readings left to the note (its two loaders agreed on every row; `bootclasspath` and `empty-element`
  are the child JVM's here).
- Every reader of a class path builds its loader's URLs with `toUri().toURL()` (a directory's URL ends with `/`, so
  `URLClassLoader` reads it as a directory) or asks `ClassPath.of` of the same list; `ExtractCommand` and `JvmRunCommand` add the
  pinned jar last unless listed (round 2's N10).
- The pinned jar under CP1 to CP4: one versioned entry, the module descriptor; no `Class-Path`; no name twice; every class file
  named by its path (the census and the set's `packages`).
- A class defined with `Lookup.defineClass` through a lookup on a jar class carries the jar's code source (`inject with the
  shadow`: "from kotlin-stdlib-2.4.20.jar, MARK side-effect"), so no reader of code sources tells part (b) apart: the word is
  the only way, as the design says.
- KU1's fourteen on the in-place constructs, the edge values and the C2 table (round 1's pins), the owners and the reach (round
  2's pins): unchanged.

### For the person (PLAN §11.8)

F5 is a claim false on a member, so the design does not pass round 3; the current version stays (PLAN §11.8), and the
question is the promise's wording for part (b): one of F5's repairs (i) to (iii), carried into M6-P1's draft of KU5's sentence 3
(or v4's standing condition 2). Nothing else of the second redesign was broken: CP1 to CP4, "One reading", P2k and part (a) hold
on 49 forms; KU1's grammar on 26 more functions; sentences 1 and 2 as round 2 held them. N17 to N25 are sentences for the text
and for M6-P1. The set is brought to the design as it stands; a redesign of part (b)'s placement needs no new probe (the member is
pinned), only the sentence.

## The text, round 1 (reviewer, 2026-10-13): `ee9467fe`, the request at `c00ff9fb`

**Under review.** The diff `main...M6-T2a` of `docs/ir-spec.md` (section 0's M6 paragraph; 2.3's flag sentence and "The unsigned
boundary (KU4, M6)"; 2.6's module-descriptor sentence, "The class-path index (CP1 to CP4, M6; KU3)", "One reading", "Held and not
claimed", "P2k", "Stops and their order", "Why P2k closes the class-path case" with part (b), the field sentence; 4's "Unsigned flags
and external calls (M6)" with the fourteen meaning rows and "Index stops and the JVM"; the reserved `flag` row; 7.1's "M6 unsigned
callees"; 7.2's "M6 unsigned rows (KU1 to KU5)": the table, KU1's boundary, "One owner", KU2, KU3, KU5, the rule 3 (c) paragraph;
10e), `docs/ownership.md` (the amendment note, 3's unsigned bullet, 5.3), `docs/naming.md` ("Unsigned boundaries and external rows
(M6)") and `docs/notes/kotlin-unsigned.md` with its inventory script and output, read against "Task 2: the design" as step 0 closed it
(KU1 to KU5, "The notes, placed" with N17 to N25), decisions "M6-T2a-r1" to "M6-T2a-r3", "Every text task" item 2 and M6-T2a's
section of `plan/M6-tasks.md`. Probes of seconds under `build/rv6t2a-text/`: the pinned kotlinc (fixture flags) on the 519 Kotlin
sources of `main` and the nine M6 branches, a constant-pool scan of their classes and of the 3,138 built fixture classes, the JVM on
two backslash names and on a versioned descriptor, trial merges of the texts. The set ran on the branch. No store, no gate, no set run
as a record (C1 beside me; 1-minute load about 1 to 2).

**The property.** The text says what the closed design says and nothing more. That covers the class-path index read as the JVM reads
it, or stopped (CP1 to CP4, "One reading", "Held", "Not claimed"), and P2k over every class file of every element whose bytes are not
the install's jar. It covers F1's class in two parts, with the person's sentence for part (b) verbatim and citing no standing
condition, and KU1's fourteen descriptors with the in-place grammar and every out-of-place form named. It covers one owner per method,
KU2's link, KU3's second root set and its listing, KU4's flag changing no operation, and KU5's J-only scope under v2. Every new flag,
row and stop needs a sentence saying what it means on the JVM, and the rule 3 (c) list must be complete. M6-T2g's builder (2.6),
M6-T2b's, M6-T2c's and M6-T2f's (7.2, naming) and the test writer (KU1's list, the operations) must be able to build exactly the
design from the three documents.

**Verdict: rejected**, on three findings. F1 is a claim false on a member: the JVM-meaning sentence of CP4's spelling stop, measured.
Its direction is sound (a stop), but it turns a document pinned on `main` since M4 into a stop that nobody planned. F2 and F3 are
wording only. The design's content held everywhere else (below). The repair is small: one parenthesis of CP4, eleven names in the
inventory, a section number and two sentences on V-FLAG-1. This is the text's first round of three.

### Findings (each stays caught by the set)

**F1. CP4 stops every entry spelled with a backslash and says the pinned JVM matches none, but the JVM defines a class whose binary
name holds a backslash from exactly such an entry** (a claim false on a member, in the sound direction; `tools/Spell4a.java`, lines
`spell s26-jar` and `spell s26-dir` of `expected/text.txt`; `tools/text4a.py`, check 1).
- **What 2.6 says.** CP4: "An entry whose spelling is no `p/A.class` path of a binary name (a backslash, leading `/`, dot segment or
  different-case extension: `backslash`, `leading-slash`, `dot-segment`, `class-ext-case`) stops rather than receiving a repaired
  name; the pinned JVM matches no such entry spelling, so defines nothing from it."
- **What the JVM does.** JVMS 4.2.1 lets a binary name hold `\` (an unqualified name excludes only `.`, `;`, `[` and `/`). On the
  pinned JDK, the harness's loader and the application loader both define `p\Sub`, a subclass of `p.Base`, from the jar entry
  `p\Sub.class`, and `q\Sub` from a directory file `q\Sub.class`. Today's index reads both as the classes their paths name
  (`ClassPath.addClass`: "a backslash can be a literal name character", the repair of M4-T2a's F5).
- **The member on record.** This is `review/M4-T2a`'s S26 (`tools/Scenarios.java`; the document
  `expected/S26-backslash-in-jar.ir.json`: `p.Use#get` refused because the analysed subclass `p\Sub` cannot be written). Under the
  text as written, an M6-T2g that implements CP4 stops that run. None of these names it: the text's cost line ("no product fixture,
  golden, conformance case or verdict changes"; the review probes "inventoried"), its inventory, or M6-T2g's reviewer step (S22,
  S27, S28, I6).
- **Section 4's sentence is false for it too.** Section 4 says: "A CP4 stop declines a file whose path and declared class name
  cannot name one JVM definition; the JVM either never matches that entry or fails that first hit". For S26, `p\Sub.class` and
  `p\Sub` name one definition, and the JVM makes it.
- **Round 3's `backslash` form is a different case.** There the shadow's bytes (`this_class` `kotlin/jvm/internal/Intrinsics`) sit at
  the entry `kotlin\jvm\internal\Intrinsics.class`, and CP4's first sentence (`this_class` equals the path) stops it by itself.
- **Where it came from.** The design's N20 ("names the JVM never matches ... nothing on record") comes from my round-3 note N20. That
  note listed the `backslash` form among names the JVM never matches, without separating a backslash inside the class's own binary
  name. By the design's own rule ("an entry whose name is no `p/A.class` path of a binary name"), `p\Sub.class` is the path of the
  binary name `p\Sub`. So the design holds S26, and the text's parenthesis claims more than the design does.
- **Repair (the text's, within the design).** Drop "a backslash" and `backslash` from the parenthesis. Say that a backslash is a name
  character (JVMS 4.2.1), so `p\Sub.class` is the path of `p\Sub` and CP4's equality judges it (S26 held as today), while the
  `backslash` form stops by that equality. Stopping S26 instead would change the design (the architect's call), with S26 in the cost
  and in M6-T2g's reviewer step.
- **The check** passes when no CP4 sentence stops a backslash spelling, or when 2.6 names S26.

**F2. The rule 3 (c) inventory misses written constructs that the class-path rules read** (wording only, apart from S26, which F1
moves; `tools/text4a.py`, check 2; `expected/inventory4a.txt`).
- **What the text claims.** 7.2's paragraph and `docs/notes/kotlin-unsigned.md` section 3 say the inventory "names the written
  constructs that exercise them, including unmarked generated review inputs".
- **The search.** Every tracked file of `tests/fixtures` and `conformance/cases`, on `main` and the nine M6 branches, with no suffix
  filter, searched for the forms the rules name: module descriptors and `ACC_MODULE`, `META-INF/` and versioned paths, manifests
  and `Class-Path`, jar writers, links, backslash spellings, wrong-place and non-class `*.class` files, and classes in `kotlin`
  packages. It finds eleven that section 3 does not name.
- **`review/M4-T2a` (nine).**
  - S26 (F1).
  - I1 and I2: a `p/Junk.class` that is no class file, in a directory and in a jar. CP4's "a file without that magic"; CF3's
    failure.
  - I3: a root module descriptor.
  - I4: `p/Wrong.class` holding `q/Other`. CP4's own member, a stop today and under CP4.
  - S8 and S9: one name in two elements. CP4 "at every position", "entries that lose to an earlier element".
  - D20 and D21: `ACC_MODULE` at 52 and at 45.3 on a dispatch target. 2.6's "at version 52 or below that flag does not identify a
    module descriptor", the same construct as S32 to S37, which the list names.
- **`review/M5-T1-f1`.** `Form2f1.java` and `expected/form2.txt`: a class-path `module-info.class` with `ACC_MODULE` (no class, not
  linked).
- **`review/M5-F3b-f3`.** `L18.cf2`, `L18.asm` and `L18.crash` (`tools/lift/ReviewF3.java`, `expected/checks.txt`): the index's read
  of a root `module-info.class` that breaks CF2, that ASM refuses, and a crash. They are pinned with the message "class path: the
  class path cannot be read: the class file cannot be read: module-info", which a stop that names "the element and entry" may move
  at M6-T2g.
- **What moves.** Only S26 changes under the text as written; the rest hold. Their owners still need the list, and so does M6-T2g's
  reviewer step, for S26 and the L18 lines.
- **The rows' side is complete.**
  - I compiled all 519 Kotlin sources of `main` and the M6 branches with the pinned kotlinc: `kotlin/**`, `review/**` and the F
    branches' new files. One of them, `review/M6-T1a`'s `Clash2.kt`, fails to compile, by design.
  - A constant-pool scan of those classes and of the 3,138 built fixture classes finds no call of any of the fourteen rows outside
    this set.
  - Members of `kotlin/UInt` (`box-impl`, `unbox-impl`, `hashCode-impl`, `toString-impl`, `equals-impl0`) appear only in
    `review/M6-T1a`'s `Kn2r3.kt`, which the list names.
  - No Java or assembler fixture calls a J row. The only class in a `kotlin` package among the fixtures is `review/M3-T1c`'s shadow,
    which the list names.

**F3. The validator section takes the number 10e of a text that merges before it, and claims the unsigned-flag rule that task 1's
text writes** (wording only; `tools/text4a.py`, check 3; `expected/texts4a.txt`).
- **The merge order.** `plan/M6-tasks.md`, "Order", 4.2: the texts of tasks 1, 3 and 4 merge in the first window; M6-T2a's merges
  after M6-T2d.
- **Two sections 10e.** M6-T3a's approved text (`f7df5da5`) adds "## 10e. Validator rules for M6 default-argument markers"; its set's
  `tools/text10e.py` reads from the first "## 10e.". This text adds "## 10e. Validator rules for M6 unsigned boundaries and calls"
  and cites "10e" seven times (section 0; 2.3, twice; 2.6's field sentence; the reserved table; `docs/ownership.md`'s amendment note and 5.3). A trial
  merge of the three texts gives two sections 10e. M6-T4a's text (`84856746`, under review) adds a third "## 10e."; that one is for
  the architect and M6-T4a's reviewer, and is not pinned.
- **Two owners for one rule.** KN5 (task 1's design) gives V-FLAG-1's new rule, for both flags, to task 1's text. M6-T1a's text
  writes it in section 10's row: "`unsigned` may be true only on a parameter, return or such field with type `B`, `S`, `I` or `J`",
  in a document whose methods are all `kotlinc`. This text says "Only V-FLAG-1's M6 amendment in 10e permits a true unsigned flag"
  (2.3, line 105) and "the unsigned amendment in 10e and the metadata text permit true flags" (2.3, line 59), and restates the slot
  rule in its own 10e. The two rules agree in content today. Once both texts merge, a reader has two rules for one flag and a
  sentence saying that one of them is the only one.
- **Repair.** Another number (10f, or whatever the architect assigns), and V-FLAG-1 cited as task 1's text amends it. 10e's bullet
  may keep what is this text's own: no flag on a local or expression record, and the validator reads no metadata.
- **The check:** no heading number appears twice; M6-T3a's 10e keeps its number for its own title; no sentence of the text claims
  that its own amendment alone permits a true unsigned flag.

### What held (checked claim by claim against the design)

- **2.6, the class-path index**, except F1's parenthesis:
  - CP1: a jar or a directory, whatever the manifest, JVM version or properties (I6 named).
  - CP2: the manifest as `JarFile` reads it, its main attributes, `Attributes.Name`'s comparison, N19's five forms and the named
    section.
  - CP3: any entry name, whichever duplicate a reader takes.
  - CP4: every class file at every position, including entries that lose, non-versioned `META-INF/` and classes called
    `module-info`. On a case-folding file system the class file is read. A magic file that cannot be read stops; a file without the
    magic is left to CF3 and `docs/scan.md`; a directory entry is no class file (N17; N20 apart from the backslash).
  - The module descriptor: `ACC_MODULE` at 53 or above, never by its file name alone (N18).
  - "One reading": the lifter, each scan unit, the fixtures and the harness; the scan's finding goes to M6-T2h.
  - "Held": a flat directory with links followed, a dangling link no file, a loop a stop (N21); root entries including non-versioned
    `META-INF/`; the first element; `INDEX.LIST`, nested jars and directory manifests read by no loader; `!/`, `#` and `%`; a missing
    element or a non-zip a stop.
  - "Not claimed": a changed signed entry and a split sealed package under standing condition 1; another JDK.
  - The parsed class path and the empty element (N22: `JvmRunCommand` gives `WorkerMain` the parsed list).
- **P2k.** The pinned library is the element whose bytes are the install's jar (N11; N24 (a)). It applies at every position, with
  the packages from the root class entries (47). A class file counts by its magic, a descriptor included; a directory entry is none;
  a run with no library element is asked nothing. The stops are tool failures that name the element and entry, write no document and
  carry no reason code. There is a deterministic order: elements in parsed order, CP3 before CP2, then paths in UTF-8 order with
  CP1, CP4 and P2k.
- **F1's class.** Part (a) is closed by the mechanism, with the reach (94 methods, 20 classes, zero reflective loaders, zero
  `invokedynamic`) and the two reflective targets outside the jar's packages. Part (b) carries the person's sentence verbatim: "an
  execution in which the JVM has defined such a class, before or during the activation, is outside A". It is given as the second
  clause of KU5's sentence 3 for v4 and cites no standing condition. The L29 member stays open until v4, with `Side3a.kt` cited;
  N24's wording points are left to M6-P1's draft.
- **KU1.**
  - The fourteen descriptors exactly (J's seven, K's seven).
  - The grammar at each width and across widths, in its two positions, read by the function a spelling resolves to (N23); an
    operand's code is its own construct's.
  - Every out-of-place form the design names, by name, including `x in a downTo b`.
  - `toUnsignedLong` for Java callers (N2); the measurements cited; no name pattern; no row by G alone (N9); a facade spelling
    refused by E2 (N5); a subclass spelling of `Intrinsics` refused.
- **One owner.** `compare(II)I` is task 2's; every other `Intrinsics` method is task 5's, `compare(JJ)I` included; every
  `UnsignedKt` method is task 2's, with two rows and eighteen non-rows.
- **KU2.** J links by E2. K links after v4 and M6-T2f, with the owner a platform class of the byte-pinned jar, an `invokestatic` of
  a Methodref, and the public static row declared in the owner the call names. N6's three narrow producers, then L19 (d). No new
  reason code; the run-level stops come before section 7's scan.
- **KU3.** The second root set, resolved in the image and then the jar, with G unchanged and outside rows dropped. The listing renders
  the reach of the eleven roots and the jar's CP1 to CP4 facts (N12). The four constructors are identity bodies; `uintCompare` and
  `ulongCompare` flip the sign bit, then call `compare`.
- **KU4.** The flag is set by KN3's function at KN1's slots: the extension receiver of `fun UInt.twice()` is descriptor parameter 0,
  and a typealias keeps its flag. The five unflagged cases are named. No operation changes. The value format keeps the signed
  carrier's bits (`same-behavior.md` 2: "a `UByte` of 255 is the JVM `byte` −1"). The Lean types are `JByte`, `JShort`, `JInt` and
  `JLong`, or an `abbrev` of one, never a `def` (N7).
- **KU5.** v2's externals are JDK models. M6 runs on J; the text lists what M6 takes under v2 and leaves K until approval. No promise
  or `assumes` word changes; no file under `docs/promise/**`, no golden.
- **The meaning sentences.**
  - Section 4's fourteen rows, checked against the pinned bodies and the set's 898 edge cells: an `ArithmeticException` for a zero
    divisor at both widths; −1, 0 or 1 from every comparison; `Intrinsics.compare` signed; the constructors are identities.
  - The flag's sentence.
  - One sentence for each stop (apart from F1's case).
- **`docs/naming.md`.** The models, types and fourteen distinct operations; K's names fixed now; no K operation for
  `compare(JJ)I`. The N8 names (`addI-feOb9K0`, `arrSize--ajY-9A`, `retOnly`) are those in the set's `meta.txt`.
- **`docs/ownership.md`.** 3: the flag adds no footprint; `in_range` is read on the carrier. 5.3: empty summaries for all fourteen
  rows; `externals`, never `callees`; no row writes a static.
- **10e's rows.** V-CALL and V-JDK, V-HEAP and V-DIV, and V-RSN agree with 10d.
- **Forms kept.** Section 10's Violation column and the rows of 10 to 10d are untouched (M1-T1a). naming's M5 slice is unchanged:
  `review/M5-T2a` reads its 29 models and 34 operations. The builder's gate ran every set on the branch; I did not rerun it.

### Notes (no finding)

- **N1. A versioned module descriptor under a trusted name passes CP1, CP4 and P2k as worded** (`expected/text.txt`, `vmd` lines).
  - **The form.** A multi-release unit jar whose one class entry is a descriptor at
    `META-INF/versions/9/kotlin/jvm/internal/Intrinsics.class`, before the pinned jar.
  - **Why it passes.** CP1 and CP4 except a descriptor, and P2k takes the package from the path
    (`META-INF/versions/9/kotlin/jvm/internal`, no package of the jar).
  - **What the JVM does.** Both loaders throw `NoClassDefFoundError` ("is not a class because access_flag ACC_MODULE is set") for
    `kotlin.jvm.internal.Intrinsics` and try no later element: `p.K.f(new int[] {7})`, L29's form, throws, where without the jar it
    returns 7.
  - **Placement.** No bytes other than the jar's are defined. Standing condition 1's "the classes the code names" bullet ("the
    resolution succeeds") puts the execution outside A. So it is sound, and stands where round 3's reading put the root
    `md-under-name` before P2k counted descriptors.
  - **The wording.** 2.6's "Thus `md-under-name` cannot block a trusted name while escaping P2k" is true of the root form only. The
    text may say so, or P2k may read a versioned path's package after `META-INF/versions/<n>/`. Either is the builder's choice; no
    rule changes.
- **N2.** 7.2's sentence "`countOneBits`, rotations and zero counts can call M5's listed rows, but an unsigned result can also need
  K's constructor" goes beyond the design. It is true as "can" for `UInt` and `ULong` (the set's `bits`, `trail`, `lead`, `rot`,
  `rotR` shapes; `high`/`low` call `highestOneBit`/`lowestOneBit`, which are no rows, as the text's out-of-place list says).
  `UByte`/`UShort` rotations were not measured. It adds no rule.
- **N3.** M6-T5's catalog on its branch (`c4f6270d`, `docs/notes/kotlin-intrinsics.md`) lists `compare(II)I` as "rejected
  (`UNKNOWN_EXTERNAL`, R)" without the label "KU1's K row (task 2)". KU1, KI1 and this text give it that label. This is a point for
  M6-T5's review, not a defect of this text.
- **N4.** The request cites `docs/ownership.md` 3, 5.3, 7 and 9. The diff changes the amendment note, 3 and 5.3 only, and I found
  nothing in 7 or 9 that needs a change.
- **N5.** Section 0's "This text adds no node or descriptor" reads oddly beside the fourteen row descriptors; "no node and no IR type"
  may be meant.
- **N6.** 2.6's trusted name is "a name resolved by a row's body-call closure, by verification, an initializer or reflection on a
  string". The design says "by its constant pool": the `new` of L29's `KotlinNullPointerException` is no call edge. P2k covers every
  package of the jar, so no rule moves.
- **N7.** M6-T1a's, M6-T3a's and this text edit the same lines (section 0's M6 paragraph, 2.3's flag sentence, 2.6's field sentence,
  the reserved `flag` row). Trial merges conflict four times between T1a and T3a, and again with this text. The second merge's owner
  resolves them (keep both; F3 names what must not be kept twice).
- **N8.** The set's `expected/probes.txt` keeps only the rows' own C2 intrinsics. The other JDK methods that the child JVM compiled
  with an intrinsic varied with the load: `Thread::currentThread` appeared in one run and not in another, a latent flake in the gate.
  Five lines were dropped; the six rows' lines stay.

### The set

`tests/fixtures/review/M6-T2a/` gains:
- `tools/Spell4a.java` (pin `expected/text.txt`, 20 lines: S26's shape in a jar and a directory, the versioned descriptor under a
  trusted name and beside a root `p/Sub`, each read by both loaders and today's index);
- `tools/text4a.py` (the three checks above, with `expected/inventory4a.txt` and `expected/texts4a.txt`);
- `run.sh`'s text section;
- `tools/Rows2a.java`'s intrinsic filter (N8).

On the branch, the set's pins are equal (243 shapes, 45 closures, 898 cells, 49 forms, 4 text class paths, 224 metadata facts) and
`text4a.py` fails on F1, F2 and F3 (four FAIL lines). That is about 39 CPU s (37.5 user, 1.6 sys, at a 1-minute load of about 1),
under the 60 CPU s cap. Plants under `build/rv6t2a-text/fixed-*`: a copy with all three repairs is green; each copy missing one repair
is red on its own check alone.

**Round 2** reads the repair's diff. I'll rerun the set and expect `text4a.py` ok, with no pin changed unless the repair changes a
reading.

## The text, round 2 (reviewer, 2026-10-14): the repair `2e6e56ad`, the request at `2e6e56ad`

**Under review.** The repair, `git diff 31d5529e..2e6e56ad`. In `docs/ir-spec.md`: section 0's M6 paragraph, 2.3's two flag
sentences, CP4, 2.6's field sentence, the reserved `flag` row, and the validator section's heading and V-FLAG-1 bullet. In
`docs/ownership.md`: the amendment note and 5.3 (10e to 10g). In `docs/notes/kotlin-unsigned.md`: section 3, and 10e to 10g in
section 4. Also the new search (`kotlin-unsigned-search-all.{py,txt}`), the repair note with its logs, STATUS and this file's
request. I read it against round 1's three findings, "Task 2: the design" (KU3, N20), KN5, task 1's text at `054389b9`, M6-T3a's
text at `f7df5da5` and M6-T4a's at `1d75b373`. Probes of seconds ran under `build/rv6t2a-text2/` (1-minute load 0.7 to 3.3). No
store, no gate, no record; C1 runs beside me.

**The property.** As in round 1: the text says what the closed design says and nothing more. And the repair changes only what F1
to F3 name.

**Verdict: approved.** F1, F2 and F3 are closed, there is no new finding, and the repair changed nothing else. This was the text's
second round of three. **The branch is ready for its merge after C1 closes** (then the operator's merge gate).

### The three findings of round 1

**F1 (a claim false on a member, in the sound direction): closed.**
- **The parenthesis.** CP4's parenthesis now names only a leading `/`, a dot segment and a different-case extension
  (`leading-slash`, `dot-segment`, `class-ext-case`). "A backslash" and `backslash` are gone from it.
- **The new sentence.** A backslash can be a literal character of a binary name (JVMS 4.2.1/4.2.2), so `p\Sub.class` is the path
  of `p\Sub`, and CP4's equality holds `review/M4-T2a`'s S26 as today. That is what the pinned JVM does: Spell4a's `s26-jar` and
  `s26-dir` lines (both loaders define `p\Sub` and `q\Sub`; today's index reads both) are unchanged byte for byte.
- **Round 3's `backslash` form.** It holds `kotlin/jvm/internal/Intrinsics` at `kotlin\jvm\internal\Intrinsics.class` and stops
  by CP4's name equality, as the sentence says (`expected/forms.txt`).
- **Section 4.** "A CP4 stop declines a file whose path and declared class name cannot name one JVM definition; the JVM either
  never matches that entry or fails that first hit" is now true of every CP4 stop:
  - a wrong `this_class` fails the first hit;
  - the three spellings are never matched (`forms.txt`);
  - a magic file that cannot be read fails the first hit.

  S26 is no longer a stop.
- **Nowhere else.** No other sentence of `docs/ir-spec.md`, `docs/ownership.md`, `docs/naming.md` or the notes says that a
  backslash stops.
- **An attack on the new sentence (`bsself`, new; no finding).** CP4 now holds a class whose own binary name is
  `kotlin\jvm\internal\Intrinsics`. P2k counts no package of the jar for it: its package is the unnamed one, not among the jar's
  47. I put it before the pinned jar, in a jar and in a directory, and read it on both loaders:
  - The JVM defines it under its own name only (`MARK bsself`).
  - `kotlin.jvm.internal.Intrinsics` comes from `kotlin-stdlib-2.4.20.jar`.
  - L29's caller `p.K.f(new int[] {7})` returns 7; the class would write 99.
  - Today's index reads the class as `kotlin\jvm\internal\Intrinsics` and finds the trusted name in the jar.

  So holding such a name is sound.

**F2 (wording only): closed.**
- **The eleven constructs.** Section 3 names all eleven, and each row agrees with its source and pin:
  - **S26:** held; still refused by the name rule (2.2).
  - **I1 and I2:** stopped by CF3 (`Scenarios.java`: "a class file that cannot be parsed ... stops the run").
  - **I3:** a root module descriptor, no class.
  - **I4:** a CP4 stop, as today ("a failure of the run", the set's README).
  - **S8 and S9:** both positions are read, and the first definition is kept.
  - **D20 and D21:** classes below version 53, so dispatch candidates.
  - **`review/M5-T1-f1`:** `Form2f1` writes its `module-info` at `Opcodes.V9`, that is 53, `ACC_MODULE`; it stays `NOT_LINKED`.
  - **`review/M5-F3b-f3`'s `L18.cf2`, `L18.asm`, `L18.crash`:** three root module descriptors (`ReviewF3.cls` gives a
    `module-info` `ACC_MODULE` at 65): one with a duplicate field, one with major version 32767, and one read with the reader
    hooked to crash. "Stops and their order" reads every candidate, a descriptor included, through the shared reader, and "a read
    failure stops there as CF3 does". So they remain stops, and only the message may move (the stops name "the element and
    entry"), which the row hands to M6-T2g's reviewer.
- **The search, as stated.** Section 3 states it as one over every tracked file, with no filter on file type, suffix or path
  (`git grep -a`, ten pinned trees). I reran it: the output is byte for byte the committed one (2,846 path/blobs, 24 with fixture
  headers; 24 s wall). Section 3 names all 24 marked sources.
- **My own rerun (the method that found the M6-T1a text's misses).**
  - *The script.* A different one, `build/rv6t2a-text2/search2.py`. It reads every blob of every tracked file with
    `git cat-file --batch`, with no filter.
  - *What it looks for:* eleven families of forms:
    - versioned entries and `Multi-Release`;
    - manifests and `Class-Path`;
    - module descriptors and `ACC_MODULE`;
    - jar and zip writers, the `jar` and `zip` tools included;
    - links;
    - backslash spellings;
    - a leading slash, a dot segment, `.CLASS` and `INDEX.LIST`;
    - non-class and wrong-named class files;
    - duplicate entries;
    - `defineClass`, agents and `-Xbootclasspath`;
    - classes in `kotlin` packages.
  - *The trees* (fourteen): the repair, round 1's head, `main`, the nine M6 branches (M6-P1 included), C1-host-depth, and
    M5-mutdeep-f2 (open, not merged).
  - *The hits:* 571 matching path/blobs, 144 of them under `tests/` or `conformance/`.
  - *What I read by hand.* Every hit outside section 3's list:
    - jackson-jar lookups in M2's `run.sh` files (a shell function named `jar`);
    - the agent jars of M5-T1a and M5-T1-f1 (`-javaagent`, package `review`);
    - symbolic-link farms of a repository copy (M5-F3a, M5-F3b-f2, M4-F4) and M3-T13a's linked Lean module;
    - copies of the CLI's own jar: M3-T13a's `det-tools.sh`, and M5-mutdeep-f2's `Sub16.java`, `probes16r.sh` and
      `probes17r.sh` (multi-release copies of `cli-0.1.0.jar`, which are the tool's class path, never one given to
      `achates extract`);
    - "two entries" in control-flow comments;
    - `ClassKind.CLASS`.

    None of them is a class path that CP1 to CP4 or P2k read.
  - *The assembler runs.* The section's assembler entries (`review/M3-T1c`'s `Refusals`, `review/M5-T2a`'s user class) get no
    pinned jar: `Compilers.classPath`, `ExtractCommand` and `Scanner` add it for `kotlinc` only. So "P2k asks nothing" holds.

**F3 (wording only): closed.**
- **The numbers each text takes** (headings against `main`):
  - **M6-T2a (this text):** `docs/ir-spec.md` 10g; `docs/ownership.md` 5.3; `docs/naming.md`'s unnumbered "Unsigned boundaries and
    external rows (M6)".
  - **M6-T1a** (`054389b9`, approved): ir-spec 6a; ownership 5.0 and 6.2.
  - **M6-T3a** (`f7df5da5`, approved): ir-spec 10e; naming's "Default-argument markers (M6)".
  - **M6-T4a** (`1d75b373`, in review): ir-spec 10e, 2.6.1, 3.2.4, 4.1, 6.1, 7.3 and "M6 closed-tree examples"; ownership 3.1;
    naming's "Closed class trees (M6, KS2 and KS3)".
  - **M6-T5, M6-F1, M6-F2, M6-F4, M6-F5:** none.

  Only M6-T3a and M6-T4a collide (10e), and not with this text; 10f is free. The architect assigns them at their merge.
- **No old reference left.** None of this text's files still cites "10e" (ir-spec four times 10g, ownership twice, the notes
  once), and the plan cites no section number for it.
- **The flag's rule.** 2.3, 2.6's field sentence and the reserved row now give V-FLAG-1's slots for both flags to task 1's text
  (KN5). Its row at `054389b9` says: every method `kotlinc`; `unsigned` only on a `B`, `S`, `I` or `J` parameter, return or field.
  10g's bullet adds no slot rule. It keeps only this text's own points:
  - no flag on a local, expression, call or constant record;
  - the validator reads no metadata;
  - `unsigned` waives none of `nullable`'s rules.

  The dropped "forbidden on `Z`, `C`, `V`, an array or class descriptor" is in task 1's "only ... `B`, `S`, `I` or `J`".

**Nothing else changed.**
- **`docs/ir-spec.md`.** Its hunks are the seven places above. Section 4's sentences, 7.1, 7.2, CF1 to CF4, sections 10 to 10d
  and section 11 have no hunk.
- **The other documents.** `docs/ownership.md` has two cross-references; `docs/naming.md` is untouched.
- **`docs/notes/kotlin-unsigned.md`.** Its one other change: M6-T1a's probe row now cites `054389b9`, where the four probes exist
  and whose blobs the output pins.
- **This file.** Only the status line was replaced and the request added; the earlier rounds are verbatim.
- **STATUS.** The builder's Done entry and the numbering line under "Needs a human"; the builder dropped round 1's in-progress line.

### Notes (no finding)

- **N9. A duplicated heading turns the set's check 3 red, by design.** The check fails on any `## <n>.` heading that appears
  twice in the `docs/ir-spec.md` it reads. If M6-T3a's and M6-T4a's 10e are both on `main`, unresolved, when M6-T2a merges, then
  M6-T2a's merge gate is red on check 3. The architect's numbering at M6-T4a's merge ("Needs a human") avoids that.
- **N10. The repair note leaves out a branch.** The note's "the eight other current M6 branch heads" omits M6-P1, the promise
  branch (`docs/promise`, reviews and notes only, no fixture). My rerun includes it; there is nothing to add.
- **N11. The plan's N20.** It still lists `backslash` among "names the JVM never matches". That is true of round 3's form, which
  the text now places by CP4's equality. The text implements the design's rule ("no `p/A.class` path of a binary name"). The
  architect may leave N20 as it is.
- **N12. One sentence, written twice.** 2.3's flag paragraph says on this branch "Before M6's flag activation V-FLAG-1 requires
  false; task 1's metadata text amends that row", and on task 1's branch "From M6, section 6a defines their metadata source and
  V-FLAG-1 admits true flags only at its allowed slots". This is the same sentence, round 1's N7 conflict. The two agree (one
  speaks of the activation, the other of the text). The second merge's owner keeps task 1's sentence and this text's pointer.

### The set

`tests/fixtures/review/M6-T2a/` gains:
- **Spell4a's `bsself` group:** a jar and a directory; `expected/text.txt` grows from 20 to 31 lines.
- **`tools/text4a.py`, check 4:** it fails when the trusted name or L29's caller reads the backslash class. I planted three edited
  copies of the output (the run returns 99; the application loader reads `bsself.jar`; the group is missing), and each is red on
  check 4 alone.
- **`run.sh`:** the text lines.
- **The README.**

The whole set exits 0 on the branch: all pins equal and four text checks ok. It took 38.6 CPU s (37.0 user, 1.6 sys) at a
1-minute load of 0.8, with the metadata check skipped as in the gate. Before the `bsself` group, a run with
`ACHATES_KOTLIN_METADATA_JAR` set also matched the 224 metadata facts of the pin (39.4 CPU s).

## The merge, limited round (d) (reviewer, 2026-10-20): `b60c5c53a`, decision "M6-T2a-wording" item 7 (d)

**Verdict: APPROVED, no finding.** The first line stays `status: approved`; the earlier rounds are kept. No fixture is filed
(nothing broke), so the set `tests/fixtures/review/M6-T2a/` is unchanged; it exits 0 on `b60c5c53a` (W31.7 s, 43.6 user s,
1-minute load 5.7; the metadata facts skipped as in the gate).

**The property.** The merge of `main` (`96a122c98`) keeps every meaning of both texts of `docs/ir-spec.md` and
`docs/ownership.md`, adds no sentence of its own, and item 5's commit (`3f3ff6228`) carries the decision's sentences word for
word with `main`'s listing's numbers; the branch adds nothing else that the merge gate would not catch.

**Steps (a) to (c), checked first.** (a) `c78340f94`; (b) `96a122c98` (parents `c78340f94`, `main`'s `4cf7bbbab`, still
`main`'s head), `322dedee9`, `3f3ff6228`, the record `e5c7d0260`; (c) `9b36e4928`, whose `git patch-id` equals
`c0818b2e`'s (`40058399…`), then the record `b60c5c53a`. `git diff --name-only main HEAD` names STATUS, decisions,
ir-spec, ownership, naming, `plan/M6-tasks.md`, `plan/M7.md`, the notes under `docs/notes/m6-t2a-*` and `kotlin-unsigned*`,
this file and the set: no `docs/promise/**`, no product code, no golden, no `versions.toml` (item 2's pin holds), no fixture
outside the set. `docs/jdk-model-closure.txt` equals `main`'s.

**The merge's resolutions, against both sides.** Read by two scripts over the merge base `9ad4c4a13`, the branch
`c78340f94`, `main` and the merge (`build/rv2a-d/sets.py`, `regions.py`; not part of the set, they read git only):
- *Line sets.* `docs/ownership.md`: every line that either side added is in the merge, no line that a side removed survives,
  and the merge has no line that neither side had. `docs/ir-spec.md`: the same, except the two paragraphs below, which the
  note (`docs/notes/m6-t2a-merge.md`, IR 2 and IR 5) says were combined by hand.
- *The seven conflict regions* (`git merge-tree --write-tree c78340f94 main`, tree `8efda680`): in each, both sides' lines
  stand in the merge in their order, except the four hand resolutions, read one by one:
  - IR 2, section 1's flag paragraph: `main`'s paragraph verbatim (section 6a as the metadata source, V-FLAG-1's slots and the
    `kotlinc` condition), with this branch's one sentence "Section 10g describes the unsigned flag's consequences …" inserted
    before the null-parameter sentence. That is what text round 2's N12 directed ("keeps task 1's sentence and this text's
    pointer"). The branch's "Before M6's flag activation V-FLAG-1 requires false; task 1's metadata text amends that row"
    is the same sentence as `main`'s, one speaking of the activation and the other of the text (N12); nothing is lost.
  - IR 3, 2.6's two parsing bullets: `main`'s first bullet ("CF1 to CF6 below") and this branch's second (the module
    descriptor by `ACC_MODULE` and version at any path; a file called `module-info.class` without that interpretation is a
    class). `main`'s second bullet differs only in that descriptor sentence, which this text's round 2 approved; `main`'s
    CF5 and CF6 count is kept.
  - IR 4, the reader heading: `main`'s "(CF1 to CF4, M5-T1-f2; CF5 and CF6, M5-T2-f1)" replaces the branch's "(CF1 to CF4,
    M5-T1-f2)"; the branch's 23 other lines of the region (CP1 to CP4, One reading, Held, P2k, Stops, Why P2k, (b)) are in
    order.
  - IR 5, 2.6's field paragraph: the branch's sentence "`nullable` and `unsigned` obey V-FLAG-1 (D12), as task 1's metadata
    text amends it for both flags (KN5), from the flag activation. Only these instance-field records can carry a field flag."
    stands where `main` had "obey V-FLAG-1 and section 6a (D12); only these instance-field records can carry a field flag."
    Both name the same rule: KN5 is section 6a's validator-boundary item (line 1199), and section 1's paragraph (above) keeps
    `main`'s pointer to 6a as the flags' metadata source for every field of a class record. The restriction to
    instance-field records is in both. No slot is added or removed.
  - IR 1 and Ownership 1 (the introductory amendments) and IR 6 (10e, 10f, then 10g): both sides verbatim, in that order;
    the headings 6a, 10e, 10f, 10g are each once.

**Item 5's commit, word for word.** `build/rv2a-d/item5.py` takes every quoted sentence of decision item 5 and the long
7.2 paragraph with `<m>`, `<c>` set to 104 and 24, and finds each in `docs/ir-spec.md` at HEAD; the old sentences it replaces
("L29's calls and task 4's modeled constructor", "none of the eleven roots", "eleven roots … 94 methods of 20 classes",
"`ldc` or `invokedynamic`") are gone. The one quote the script could not find literally begins with the decision's ellipsis;
its sentence ("no model throws an `Error`, and the same E3 Error analysis applies, with the derivation and linking of the jar's
classes, which the application loader verifies.") is present once. The commit touches only the four prescribed paragraphs and
the note's marker (`git show 3f3ff6228 --stat`: 8 lines of ir-spec, 8 of `kotlin-unsigned.md`); from "the jar has 994 root
classes" on, the bytes are the old ones.

**The numbers against `main`'s listing.** `main`'s `docs/jdk-model-closure.txt`, line 344: `reach counts roots=20
methods=104 classes=24 initialized=23 … invokedynamic=0 reflective-loaders=0`; its 20 `reach root` lines are the four
`constructor-impl`, `uintCompare`, `ulongCompare` and `Intrinsics#compare` (the seven K rows), the four `Intrinsics`
null-check signatures (L29) and nine `<init>` of the five KS4 classes. The text's "twenty roots", "five classes, which declare
nine such constructors", "104 methods of 24 classes", "zero reflective loaders and zero dynamic sites" are those. The note's
marker names `4cf7bbba` as the listing's commit; that is `main`'s head, which holds `7069ebb6`'s listing unchanged.

**M6-T2d's R3-N1 and R3-N2 against the merged text.** No defect by the texts; two observations, each with the repair that
the next wording commit could take. They are not findings: neither changes a reading at the pin, and the decision fixed these
bytes ("No other byte of the text moves").
- **O1 (R3-N1).** KU3 now says "resolve each static edge as the pinned JVM's application loader resolves its name: a name in
  a package of a module of the boot layer from that module alone, a `java/` name never from the jar, any other name from
  the jar's root entries". E3's closure follows `invokestatic` edges inside image methods too. The JVM resolves a symbolic
  reference by the *referring* class's defining loader (JVMS 5.3, 5.4.3.1), so for an edge whose referring class is the
  image's, the boot or platform loader never reads the jar. The rule above agrees with that for a boot-layer name and a
  `java/` name, and for any name the image lacks that is not the jar's (both fail, so the render stops, N10). It differs only
  when an image class names one of the jar's root entries, all `kotlin/**`: the text resolves it from the jar where the JVM
  fails. No image class of the pin does (R3-N1's count, 130,262 `invokestatic` of 27,846 classes), and such a closure would
  show in the listing as a jar method under an image method. Repair, when the sentence next moves: "… resolves its name,
  and an edge from a class of the image by that class's loader, which never reads the jar: such an edge to a name outside the
  image stops the render".
- **O2 (R3-N2).** KU3's derive-and-link words are scoped to "each class of the jar that G reads for a row" and to "E3's
  `Error` analysis" of the K rows, as decision item 3 scopes them. The reach's other roots (L29's four signatures, KS4's
  constructors) are rendered as a measurement ("not a claim that an unrendered changed pin passes"); the text does not ask the
  render to derive or link their classes, and R3-N2's case (a changed pin whose KS4 class fails verification) is held by item
  2's "that pin does not change" until M6-T2d-f1 merges. Consistent; the question stays the architect's, and M6-T2d-f1, which
  builds the reach's roots, is where the same derive-and-link guard would naturally extend to every root.
- **O3 (the architect's "lowercase join").** 7.2's paragraph now reads "… (M6-T2d's listing, its `reach counts` line). the jar
  has 994 root classes …": a sentence that begins lowercase, because the old text joined it with a semicolon and the decision
  kept "the jar has 994 root classes" on unchanged. The meaning is intact. Repair: capitalize "The", one byte, in the next
  commit that touches 7.2.

**Also tried, no finding.** `git merge-tree --write-tree --name-only HEAD main` exits 0 and names nothing (the branch merges
clean). `main`'s own text never uses "task 1's metadata text" (the phrase is this branch's, in 2.6, the reason table's `flag` row
and 10g); KN5 resolves it. The required foreground run `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` exits 0
(W4.6 s, cached; no MutationNativeTraceTest stop).
