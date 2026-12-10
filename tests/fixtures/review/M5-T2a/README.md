# Review set M5-T2a: step 0 on the table of JDK models and its `Error` check, and the review of the text

The reviewer's step 0 of M5-T2a (`plan/M5-tasks.md`, "Task 2: the design" and M5-T2a's "Reviewer step 0"; the record is
`docs/reviews/M5-T2a.md`, "Step 0"). There is no text and no code of E2 yet: the probes attack the design. Round 1 (`1fa3c64c`)
attacked the first form, E1 to E3 with M5-T2d's first listing beside them, and found F1 and F2. Round 2 attacks the redesign of
decision "M5-T2a redesign" (`1403fd86`): E3 is a closed grammar G over each row's closure by `invokestatic` alone, with the class
initializers left to `clinit_ok` and two natives named, and E2 is L19's link, (a) to (d), with the row in place of an analysed method.
Its note is `docs/notes/m5-t2a-redesign.md`, with `GClosure.java` and its outputs. Then the builder-trusted text (`docs/ir-spec.md`
7.2 and 10d, `docs/ownership.md` 5.2, `docs/naming.md` "JDK models (M5; M5-T2a)" and "The external template (M5)"; `ab652ce2`,
request `e99d534f`) has its own review: **the text's round 1** (`docs/reviews/M5-T2a.md`, "The text, round 1") adds `tools/Text2a.java`,
`tools/Words2a.java`, `Template.asm` and `JavaPkg.asm`, and finds F1 (the template's entry rule). **The text's round 2** (the repair
`ebc6e1ce`: entries are the `UNKNOWN_EXTERNAL` callee ids absent from the document's records) adds `tools/Template2a.py`,
`Receiver.asm` and `Recorded.asm`, and finds F2 (the signature line and the receiver) and F3 (a replaced detail against D). **The
text's round 3** (the repair `088f88be`: no signature line, `R` on the ids and the details, a fixed site and escape form) adds
`tools/Form2a.py` and `Escapes.asm`, and finds nothing: F2 and F3 are answered (R5-P0 to R5-P4).

**The property** (`plan/M5.md`, "Reviewer scope"; the design's question; `docs/promise/assumptions.md`, standing condition 2 and
section 5): a call that E2 links reaches only JDK code that its E3 listing shows, and every outcome of that code is one that its
model can give: the pinned JDK's value, exception class and writes, and never an `Error`. E3 admits a row only when that holds. In
round 2, also: no instruction of G has an outcome that depends on more than its operands and the primitive arrays they reach; no
execution inside A on which leaving the initializers to `clinit_ok` lets a model differ from the JVM; and E3's reading of section 5
changes no word. For the text: each admitted row's model, as the text gives its behaviour, summary and write-back, has the pinned
JDK's outcome, exception class and writes on every input; the text's tables are G's verdicts; and what the text asks of a component
is a function of that component's input.

**Run:** `tests/fixtures/review/M5-T2a/run.sh [--deep] [--update] [<repo root>]`. About 34 CPU s (71 checks); `--deep` about 46
(80; it also runs `lean` from `lean/`, when on the path, on `Escapes.asm`'s rendered template). It needs java, javac, python3 and the CLI's install (`bin/achates --version` builds it): the test assembler, the pinned ASM
jars, the kotlin-stdlib jar and `achates extract`. `reads`: `cli`, `docs/notes/m5-t2a-redesign` (the gate part compares with the
note's `g-closure.txt`; `--deep` runs the note's `GClosure.java` over `java.base`), and `docs/naming.md` and `docs/ir-spec.md` (the
text's round 1 audits their tables and reads F1's rule there; round 3 reads naming.md's example form). On the text's round 1 it
fails one check, F1's; on round 2's (`fc4665d4`) two, F2's and F3's, and from round 3 on also R5-P0, R5-P1 and R5-P2's template.

**No marker.** No file carries `// achates-fixture`: the reason codes are for M5-T2a's text to name, and the directory waits for
the JDK tasks (`STATUS.md`, "Waiting fixtures"). The extract lines pin today's lifter, which refuses every platform call; M5-T2c's
reviewer step brings them to the pipeline that links the rows (`FakeMath`'s call then links to a model, `ItfAbs`'s must not, and
`NarrowFill`'s calls must not: E2's (d)).

## The tools

- `tools/Probe2a.java --g [<g-closure.txt>]`: a second reading of the redesigned E3 for the 35 rows of E1, over the pinned JDK's
  own class files (`jrt:/`). The class files are read by the tool's own parser, not by ASM: the instructions are the raw ones
  (`ldc` and `ldc_w`, the short forms, `wide`, `goto_w`), and a constant is read by its constant pool tag. Resolution is JVMS
  5.4.3.3 for a `Methodref` (step 1: the class is not an interface; then the class and its superclasses), with the access of 5.4.4
  (the class, by its module's exports; the member, nestmates included); the resolved method must be static. The closure is the row
  and every method that an `invokestatic` of a method of the closure resolves to; each method gets its verdict (in G, the named
  native, or its first instruction outside G, by its ordinal from 1 and its offset); a row's classes initialized are those that
  declare the resolved methods (JVMS 5.5). It compares the 35 rows with the note's `g-closure.txt` (verdict, methods, first
  instruction outside G, classes initialized), and reads five static methods beside E1 (the note's section 4, and `--deep`'s finds).
- `tools/Probe2a.java --plant`: one planted closure per clause or reading that the round asks about, generated with ASM, read by G
  (and by the other reading where there is one), and run on the pinned JVM in a loader of its own; then a method of the image,
  `com.sun.tools.javac.tree.TreeInfo.firstFlag(J)J`, run on the JVM (run.sh exports its package to the tool).
- `tools/Probe2a.java --g-image <dir>` (`--deep`): G over every static method of the image (27,777 classes, 31,661 static methods),
  with the counts of the constructs on which two readings of the text can differ, and the ids of `java.base`'s 12,796 static
  methods for the note's `GClosure.java --ids`; run.sh compares the two readings method by method, with the `wide` forms outside G
  (as the list is written) and inside (`-Dwide.in=true`, as a reading by ASM takes them).
- `tools/Probe2a.java --init` and `--e2` (round 1, unchanged): which classes of the rows the pinned JVM initializes before the main
  class, under three flag sets and in a program whose first use of `Long` is `Long.bitCount`; the E2 probes from a class path
  directory under a `URLClassLoader` whose parent is the platform loader, with their class files for `achates extract`.
- `Rows.java` (round 1, unchanged): every row of E1 at its edges (518 calls), in three JVMs: interpreted, C1, and C2 warmed past its
  compile threshold with `-XX:+PrintIntrinsics`. The three outputs must be equal; the interpreter's is pinned.
- `tools/Text2a.java` (the text's round 1): a second reading of the text's rules for the 29 admitted rows, written from the text
  alone (`docs/naming.md`'s "Behaviour on the pinned JDK", ir-spec 7.2's order of exceptions and writes, ownership 5.2's summaries and
  equal-path copy through a saved source value; scalars bit by bit, arrays on value lists), against direct typed calls of the rows:
  edge and seeded random inputs, arraycopy on two arrays and on one array as both, every position and length at the edges of arrays of
  0 to 5 elements and of `int`, nulls, all six element types; the arguments after each call and copyOf's freshness compared too. Three
  JVMs (interpreted; C1; C2 that compiles only the typed calling methods, `-XX:CompileCommand=compileonly`, with
  `-XX:+PrintIntrinsics`) must give one output, pinned. `--plants` runs nine wrong readings of the text, each of which must disagree
  on its line.
- `tools/Words2a.java` (the text's round 1): writes `Template.asm`'s classes (caller and the user's `kotlin/ranges` class apart) and
  `JavaPkg.asm`'s, and runs `JavaPkg`'s caller under the application loader (`--app`) and a fresh loader (`--fresh`). From the text's
  round 2 it also writes `Receiver.asm`'s two worlds (the listing split at its `;; world` lines) and `Recorded.asm`'s classes (the
  escape texts of U+0085, U+0086 and U+FFFD in its names replaced by the characters first: the assembler takes no escape in a name),
  and `--kinds` asks the JVM whether each world's `review/Ext.g(I)I` is static. From the text's round 3 it writes `Escapes.asm`'s
  classes too, with each text `\uXXXX` in the listing replaced by that UTF-16 unit (so a pair gives U+1F600).
- `tools/Template2a.py` (the text's round 2): a second reading of the new entry rule (ir-spec 7.2, naming.md "The external template
  (M5)"): `D` the ids of `methods`, `U` the `detail`s of `UNKNOWN_EXTERNAL` in refused records and rejected manifest entries, an entry
  per id of `U` not in `D` with its sites deduplicated and sorted. Per document it prints the entries, the ids of `U` in `D` (no
  entry), an entry that is the V-RSN-1 replaced form of a recorded id, and a checker's detail that keeps a control character.
  Four planted wrong readings (`D` the lifted records only; `U` without the manifest; sites not deduplicated; no `D`) each move the
  pinned lines (run once by hand: the review record has them). Kept as round 2's reading (the raw comparison), unchanged.
- `tools/Form2a.py` (the text's round 3): a second reading of the repair `088f88be`: `R` (each control character to U+FFFD) on the
  record ids and on the details, an entry per key of `U` not in `D`, sites deduplicated by the original caller id, `at` and `line`,
  keys and callers sorted by UTF-8 bytes before escaping, `\\` and `\u{HEX}` escapes, and naming.md's form with its header and
  model line read from naming.md's example block (its first check renders the example's own input and compares it with the block).
  Per document it prints the template (or "no template file"), the keys in `D` with the records they match, a checker's raw detail
  and its key, and the round trip of every printed key and caller. What the text leaves open is read one way and said there (N10:
  no blank line between entries, one LF per line). `--plant` gives six wrong readings (sort after escaping; UTF-16 order and
  escapes; dedup by the replaced caller; `D` without `R`; lower-case, padded hex; a signature line); run.sh counts the lines each
  moves.
- `Escapes.asm` (the text's round 3): four refused callers `a`, `a~`, `a<U+0085>`, `a<U+FFFD>` of one absent callee, absent callees
  `u<U+E000>` and `u<U+1F600>` (UTF-8 and UTF-16 orders differ), a descriptor `(Lp-/-A;)I` with both block-comment delimiters, the
  constructors `review/Gone5.<init>(I)V` and `java/lang/Object.<init>()V`, and `java/lang/String.length()I`.

`expected/probes.txt` pins G's reading, the plants, the initialization lines, the E2 probes and the extract lines;
`expected/rows.txt` pins `Rows.java`; `expected/text.txt` pins `Text2a.java`. `run.sh --update` rewrites the three (read the diff).
Round 2 moved only the first two parts of `probes.txt` (the readings of the first E3, R1 and R2 gave way to G, and the plants are
new); the initialization lines, the E2 lines, the extract lines and `rows.txt` are byte for byte round 1's. The text's round 1 adds
F1's 19 lines at the end of `probes.txt` and the new `text.txt`; every earlier line is unchanged. The text's round 2 adds 44 lines at
the end of `probes.txt` (the rule on every document); every earlier line, `rows.txt` and `text.txt` are unchanged. The text's round 3
adds 109 lines at the end of `probes.txt` (the templates of every document and `Escapes.asm`'s, and the six plants' counts); every
earlier line, `rows.txt` and `text.txt` are unchanged.

## M6-T1b's reviewer step (2026-10-19)

`docs/ownership.md` section 7 now gives the checker the lifter's spelling of a generated `detail` (every control character to U+FFFD,
U+0085 included; the sanitized bytes compared and ordered), which closes N8. On `Recorded.asm` the checker's `UNKNOWN_EXTERNAL` of
`Nel2.f` names `review.Nel2#g<U+FFFD>([I)V`; `Nel2.g`'s record keeps its id with U+0085 (2.2), so round 2's reading (`Template2a.py`,
no `R` on `D`) shows the detail as an entry that is the replaced form of a lifted record, round 3's rule (`Form2a.py`, `R` on both sides)
still gives it no entry, and neither tool prints a raw-detail line. `expected/probes.txt` moved by exactly those lines (`recorded:
... 3 entries`, the `Nel2` entry and its "replaced form" line in place of the `no entry` and `keeps a control character` lines, the
`the checker's raw detail` line gone, and `plant d-unreplaced` 18 → 16 lines, since `Nel2`'s detail is already sanitized); every other
line, `rows.txt` and `text.txt` are unchanged. The N8 check of `run.sh` became three checks of the closed finding. The record:
`docs/reviews/M6-T1b.md`, "The reviewer step before round 1".

## The probes

The text's round 3 (`088f88be`; the request in `docs/reviews/M5-T2a.md`):

| File | What | The text | Form2a / the pinned Lean | Verdict |
|---|---|---|---|---|
| naming.md's example | `p.C#f(II)I` calls `java.lang.Integer#sum(II)I` at 2 | the five lines of the example block | the form's rules give the block byte for byte | R5-P0 |
| `Receiver.asm` | the static and the instance world | no inferred signature; a descriptor does not say static (JVMS 4.3.3) | one template for both; every printed line has one of the five shapes; no signature line | R5-P1 (F2 answered) |
| `Escapes.asm` | constructors, `String.length()I` | "A constructor entry uses the same form", `<init>` and `V` kept | `review.Gone5#<init>(I)V`, `java.lang.Object#<init>()V`, `java.lang.String#length()I` entries in the form | R5-P1 |
| `Recorded.asm` | as in round 2 | `R` on both sides; a recorded key suppresses; equal keys combine | one entry, `review.Gone#m\u{FFFD}(I)I` with `k` at 1 and 5 (naming.md's own example of a replaced name); none for `Nel`, `Nel2` (the checker's raw C1, N8, until M6-T1b: see "M6-T1b's reviewer step" below) and `Nel3` | R5-P2 (F3 answered) |
| `Escapes.asm` | four callers of one absent callee; `u<U+E000>`, `u<U+1F600>`; `(Lp-/-A;)I` | sites by the original caller id, UTF-8 order before escaping; scalars as `\u{HEX}` | four sites `a(`, `a~`, `a\u{85}`, `a\u{FFFD}`; `\u{E000}` before `\u{1F600}`; every printed key and caller printable ASCII and decoded back; `--deep`: Lean reads the template as comments, the definition after it elaborates | R5-P3 |
| `tools/Form2a.py --plant` | six wrong readings | | each moves lines (10, 10, 3, 18, 10, 17) | R5-P4 |

The text's round 2 (`ebc6e1ce`; the request in `docs/reviews/M5-T2a.md`):

| File | What | The text | Today / the pinned JVM | Verdict |
|---|---|---|---|---|
| `Template.asm`, `tools/Template2a.py` | the caller of `coerceAtLeast` on the three class paths, with and without `--closure` | 7.2: the same entry on the three documents without `--closure`; with it and the user's class, the callee is recorded and accepted, no entry | the rule gives one entry (`coerceAtLeast`, from `f` at 2) on the five documents that have no record of the callee, and none on the sixth, where `achates check` accepts both methods | R4-P1 |
| `Receiver.asm` | `review.Ext#g(I)I` static in one world and an instance method in the other; one caller `f(Lreview/Ext;I)I`, no `--closure` | naming.md's entry form has a `model signature` from the descriptor (`JInt -> JInt -> JResult JInt` for `Integer#sum(II)I`); nothing on a receiver | the two documents are one byte for byte, and so are the manifests; the JVM runs `g` as static in one and with a receiver in the other | **F2** |
| `Recorded.asm` | callees whose names hold U+0085, U+0086, U+FFFD, `--closure` | an entry per id of `U` not in `D`; "a recorded callee gets none, even if refused or unlinked"; "its exact JVM id"; IR 7 replaces a control character of a `detail` by U+FFFD | an entry for the recorded, refused `Nel#g<U+0085>` under `Nel#g<U+FFFD>`; one entry for the two absent `Gone#m<U+0085>`, `Gone#m<U+0086>`; no entry for the absent `Nel3#h<U+0085>`, whose replaced id is the recorded `Nel3#h<U+FFFD>`; the checker spells `Nel2#g<U+0085>` as it is (in `D`, no entry) | **F3** |

The text's round 1 (`ab652ce2`; the request `e99d534f`):

| File | What | The text | Today / the pinned JVM | Verdict |
|---|---|---|---|---|
| `tools/Text2a.java` | the 29 admitted rows' rules, 40 lines, 276,848 cases | naming.md's behaviour, 7.2's order, 5.2's summaries and equal-path copy | the JVM equals the text on every case, interpreted, under C1 and under C2 with the intrinsics; each of the nine plants disagrees on its line | R3-P1 |
| run.sh's audit | naming.md's JDK table; ir-spec 7.2's dropped rows | 29 JVM rows, 29 models, 34 operations; six dropped fills | exactly G's 29 admitted rows (`--g`) and G's six blocked | R3-P2 |
| `Template.asm` | one caller of `kotlin.ranges.RangesKt___RangesKt.coerceAtLeast(II)I`, extracted on three class paths | an entry "per distinct platform callee": for the first class path (the pinned stdlib's callee), not the second (no class) or the third (a user's class of that name, which `--closure` lifts) | the three documents are one, byte for byte; so are their manifests | **F1** |
| `JavaPkg.asm` (`--deep`) | `java.lang.Foo`, `jdk.internal.misc.Foo`, `sun.misc.Foo`, `javax.crypto.Foo` (none in the image) on the class path, and callers | 2.6's word covers `java.*` | `java -cp`: `NoClassDefFoundError` for all four; a fresh loader: `SecurityException` for `java.lang`, the others run; today's lifter stops on `java.lang.Foo` (its link check; since M5-T1-f1's G5, `ClassNotFoundException`, L12's Link(T)) and lifts the others, accepted | N4 (vacuous under standing condition 1; older than the diff) |

Round 2 (the redesign):

| File | What | The redesign | The pinned JVM | Verdict |
|---|---|---|---|---|
| `tools/Probe2a.java --g` | the 35 rows | G admits 29 (every row but the range fills; closures of 1 to 3 methods; `copyOf`'s clone on its own type); the six `fill([TIIT)V` are blocked at `Arrays.rangeCheck(III)V` instruction 4 (offset 5), `new java/lang/IllegalArgumentException`. The note's `GClosure.java` reads all 35 alike | | R2-P1 |
| `--g-image` (`--deep`) | every static method of the image | G admits 2,125 of 31,661. Over `java.base`'s 12,796 the raw reading and `GClosure.java` differ on one, `sun.nio.cs.SingleByte#initC2B([C[C[C[C)V` (`wide iinc`), and on none with the `wide` forms in G | | R2-P1, R2-N1 |
| plant `Wide`, and `SingleByte.initC2B` | `wide istore`, `wide iinc`, `wide iload` | the list names "their short forms" and not the `wide` forms: outside as written; a reader by ASM sees `istore`, `iinc`, `iload` | `row(-5)` returns 2 | R2-N1 |
| plant `Condy` | `ldc` of a `CONSTANT_Dynamic` of type `I` | outside by the tag; inside if "an `ldc` of an `int`" is read by the type of the value pushed | the bootstrap method runs: 11 and 21 for one call in two loaders with a static set apart; `BootstrapMethodError` when it throws | R2-N2 |
| plants `ItfRef`, `Hidden` | an `invokestatic` of a `Methodref` whose class is an interface; of a public static method of a class the caller cannot access | neither resolves ("the render stops"); a reading without JVMS 5.4.3.3 step 1, or with the member's flags alone (the note's `GClosure.java`), admits it | `IncompatibleClassChangeError`; `IllegalAccessError` | R2-N3 |
| plant `Nest` | an `invokestatic` of a private static method of a nestmate | accessible by JVMS 5.4.4 (Java 11): admitted; a reading that leaves nestmates out, as L19 and `GClosure.java` do, blocks it | returns 5 | R2-N4 |
| plant `Loop`, and `TreeInfo.firstFlag(J)J` | a backward jump; a method of the pinned image in G with a loop | admitted: G gives no bound (255 admitted static methods of the image have a loop) | `row(1)` and `firstFlag(0L)` do not return | R2-N5 |
| plant `Nested` | the clone of an `int[][]` | admitted: "an array type with one of the six leaves" | the clone shares its rows: 9 | R2-N6 |
| plant `Boom` | a static method in G of a class whose initializer throws | admitted: initialization is no edge | `ExceptionInInitializerError`, then `NoClassDefFoundError`: `clinit_ok`'s | R2-P3 |
| `--init` | which row classes are initialized before main | | `System`, `Integer`, `Math`, `Arrays` before main; `Long` inside a first call | R2-P3 |
| `NarrowFill.asm` | a raw 2, 300, −1, 70000 to the narrow `fill` rows | E2's (d): each argument is a `const` out of its type's range (3.2.3, case 1), so no call is linked | element 0 is 0, 44, 65535, 4464 | F2, answered |
| `ItfAbs` (generated) | an `InterfaceMethodref` to `Math.abs` | E2's (a) | `IncompatibleClassChangeError` | P3, answered |

Round 1 (the first form; kept, and read again under the redesign):

| File | What | The first form | The pinned JVM | Verdict |
|---|---|---|---|---|
| (the first E3, R1, R2; `1fa3c64c`) | the 35 rows' closures over every edge | E3 admitted none of the 13 report lines; R1 admitted the 29 that G admits | | **F1**, answered by the redesign |
| `NarrowFill.asm` | as above | E2 linked by the callee alone | as above | **F2**, answered by E2's (d) |
| (E1 lines of `--g`) | the 35 rows in the image | every row exists, is public static, and its class is final, of `java.base` | | P1 |
| `FakeMath.asm` | a class file `java/lang/Math` on the class path, and a caller of `Math.abs` | today's lifter reads it as the JDK's (`UNKNOWN_EXTERNAL`, no record) | the JDK's `Math` runs: `f(-5)` = 5 | P2 (E2's word beside 2.6) |
| `ItfAbs` (generated) | as above | today's callee id is the same as a `Methodref`'s | as above | P3 |
| `ZBool.asm` | a `boolean[]` passed where `[B` is declared, at versions 49 and 50 | E2's same-type test reads the IR types `[Z` and `[B` | `VerifyError` for both | P4 |
| `Rows.java` | 518 calls of the 35 rows at their edges | the reference for the models | equal interpreted, under C1 and under C2 with the intrinsics; every exception before any write; a null operand throws `NullPointerException` first; `ArrayIndexOutOfBoundsException` from `arraycopy`; `fill` checks `from > to` first; `copyOf` returns a fresh array for every length; a reference `arraycopy` that fails leaves a partial write | P5 |

**Round 2 has no finding against the redesign.** R2-P1 to R2-P5 pass; R2-N1 to R2-N7 are notes for M5-T2a's text and for M5-T2d's
program (the record says which). F1 and F2 of round 1 are answered by the redesign, and P1 to P5 still pass.

**The text's round 1 is rejected for F1** (the text's own numbering: its F1 is not step 0's). R3-P1 and R3-P2 pass, and so does every
step-0 check. When the text's template rule changes, the F1 check passes by itself if the two sentences it names are gone or if the
three documents differ; the next round then judges the new rule against `Template.asm`.

**The text's round 2 is rejected for F2 and F3.** F1 is answered (R4-P1: the rule is a function of the document and the manifest, and
gives what 7.2 says on `Template.asm`). The F2 check passes by itself when naming.md's form has no `model signature` line or the
template sections say how a receiver or a static callee is shown; the F3 check passes by itself when the template sections say how a
detail with a replaced character meets `D` (they name U+FFFD or the replacement), when IR 7 no longer replaces it in an
`UNKNOWN_EXTERNAL`, or when the documents no longer show it. The next round then judges the new words against `Receiver.asm` and
`Recorded.asm`'s pinned lines.

## Files

- `FakeMath.asm`, `NarrowFill.asm`, `ZBool.asm`, `Rows.java`: round 1's probes; each header says what E1 to E3 do with it and what the
  JVM does. `Template.asm`, `JavaPkg.asm`: the text's round 1 (F1, N4); `Receiver.asm`, `Recorded.asm`: the text's round 2 (F2, F3);
  each header says what the text says and what happens.
- `tools/Probe2a.java`: the second reading of G, the plants, the image-wide reading, the initialization probe, the E2 driver, and the
  generated `ItfAbs` and plants. `tools/Text2a.java`, `tools/Words2a.java`: the text's round 1. `tools/Template2a.py`: round 2.
- `expected/probes.txt`, `expected/rows.txt`, `expected/text.txt`: the pinned outputs.
- `reads`: `cli`, `docs/notes/m5-t2a-redesign`, `docs/naming.md`, `docs/ir-spec.md`.

**M5-T2c reviewer step (2026-10-09).** The extract lines read the lifter that links E2's rows (M5-T2c's reviewer step): FakeMath's call of `Math.abs` is lifted (the class path's java/lang/Math is the image's, 2.6); ItfAbs (an InterfaceMethodref, L19 (a)) and NarrowFill's five calls (constants out of range, 3.2.3 and L19 (d); the range fill that E3 blocks) stay UNKNOWN_EXTERNAL; ZBool's classes do not verify, so no run lifts their methods. Each is a `has` check; `expected/probes.txt` moved at those lines only.

**Since C1-S2-f3 (2026-10-12).** `--deep`'s N4 pinned the stop of today's lifter on `java.lang.Foo` as the JVM's
`SecurityException: Prohibited package name: java.lang`. Since M5-T1-f1's G5 (`b9097b93`, approved and merged), the link's loader
follows L12's Link(T): "The loader answers an image name from the platform loader; otherwise a class-path name outside `java/` from
World's bytes; otherwise not found." So it never defines `java.lang.Foo`, and the stop is `cannot be linked ...:
java.lang.ClassNotFoundException: java.lang.Foo` (still exit 2, still the link check, still before any document). The check pins
that whole line. The JVM's own lines (the application loader, the fresh loader) and the three others' acceptance are unchanged.
