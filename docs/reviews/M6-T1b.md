status: approved

Diff range: `main...M6-T1b`.

# Review of M6-T1b: `frontend/kotlin` and the checker's two leftovers

## Round 2 (reviewer, 2026-10-20, lane T): approved, no finding

On the branch at `4d0149ca6` (main `afb69cb3e` merged at `fdc613f3d`; the F1 repair `71db5b375`), lane T (nproc 4, cpuset `0,2,4,6`,
checked), the CLI install of the branch (its `own` jar's `classify` calls `valueClassName` once, by `javap`; `bin/achates` found it
current). The gate is recorded green on the head (`STATUS.md`, "M6-T1b · gate green on lane T; round 2 next": `ed20792df`, PASS, 130
rows / 107 review sets ok, W555.4/600 s, judged 1672.0/2400 CPU s), so the round ran. Read: the request, `docs/notes/m6-t1b-f1.md`,
`git show 71db5b375` (`TypeClasses.classify`, `ClosedTreesTest`), `docs/ownership.md` 3, 3.1 and 7, `docs/value-format.md` 5 and 7,
`docs/ir-spec.md` 2.2, 2.5, 2.6, 2.6.1, 7 (V-RSN-1's control range, the spelling of `detail`), 10f and the `m6-tree` example; in the
product, `MethodAnalysis.unsupportedTypes` and `flow`, `Scan` (a `test` adds its class to no set), `ClassTrees`, `Reasons.sanitize`
and the emitter's `ObjectTypes.test`.

**The property** (round 1's): a class whose binary name is not ASCII identifier segments `[A-Za-z_$][A-Za-z0-9_$]*` joined by single
dots is open, whatever else it is, and a method that names it at a judged place (a parameter, a result, a local, a `const`, or through
a containing type) is REJECTED with `UNSUPPORTED_TYPE:<descriptor>` and no line, the detail's control characters U+FFFD; section 3.1's
conditions for a node add to section 3 and exempt nothing; a name the format spells is judged as before.

**F1's repair against the finding.** The repair is the condition the finding named, at the one place it named: the node rule now reads
`clean && valueClassName(c.name()) && <every variant of the tree not open>`, and `plain` keeps its guard. `kinds.put` has these two
sites and no other, and `kind()` defaults to OPEN, so no class is a type without passing `valueClassName`, which reads the whole
binary name (every segment, every character) and is value-format 7's grammar exactly (a leading, trailing or doubled dot, a leading
digit, a non-ASCII character and a surrogate are refused; `$` and `_` are letters). The variant rule and the clean-tree condition are
unchanged, so a badly named node opens itself alone: its variants and the other nodes of its tree keep their kinds, which is what 3.1
says (a node's conditions speak of fields and of variants, not of another node's name). The module test
(`ClosedTreesTest.aNodeOutsideTheValueFormatNameGrammarIsOpenAtTheRootOrInsideTheTree`) covers the root and an intermediate node, both
characters, both variant kinds and the exact reason without `at` or `line`; its result file under item 11's command here (exit 0, up
to date) is 10 tests, 0 failures, the new case among them. The part-3 checks
of the set, which found F1, are green on the head with the four pins byte for byte round 1's (SHA-256 checked against
`docs/notes/m6-t1b-f1-data/reviewer-pins.sha256`).

**Filed** (set `review/M6-T1b`, `run.sh` parts 7 and 8, `README.md`; the round-1 parts untouched):
- part 7, `probes/Tree2b.json` (ir-spec 11's `m6-tree` once per case, JSON escapes so the file is ASCII; no pin, the checks are the
  text's verdicts): inside the grammar and ACCEPTED, every name nested with a `$` (`ua`), an intermediate node named with one more dot
  segment and held in a local (`ug`), a root named `S$1` (`uh`), and the intermediate node named `M-id` while the method holds only
  the root's type (`uk`: the root stays a type); outside it and REJECTED with the node's `UNSUPPORTED_TYPE` and no line, a nested root
  `Outer$S-hape` (`ub`), U+0080 and U+009F, the ends of the C1 range that 2.2 allows in a name (`uc`, `ud`: U+FFFD in the detail),
  U+00A0 (`ue`) and a supplementary character (`uf`), both kept in the detail, and a non-ASCII letter (`uo`); `ui`, the root `S-hape`
  named by a `test` alone (O6 below, the entry printed, no verdict of the text); `probes/Tree2b-um.json` and `Tree2b-un.json`, a space
  and U+007F in a root's name, which V-CLS-1 refuses (exit 1, the violation naming the record) before the guard sees them; the census
  (no control character or unpaired surrogate in a detail, no placed `UNSUPPORTED_TYPE`).
- part 8, `probes/Trees2b.kt` and `expected/reader2.txt`: Kotlin sealed classes with backticked names (`` `Sh-ape` ``, a nested
  `` Outer.`In-ner` `` that the metadata spells with a dot and the class file `Outer$In-ner`) and a control (`Good`), through the
  install's kotlinc into their own directory (parts 5 and 6's pins stay), `extract --closure` and `check`: the record carries the class
  file's name; `useShape` and `useGood` REJECTED with the class's `UNSUPPORTED_TYPE`, no line (the lines that hold whether or not a
  lifter marks the records; the others are printed, since their verdicts move at M6-T4c); then the production reader against the
  text's reading on its nine class files: 24 members, 0 disagreements, the hidden-marker constructors without a fact (KN2's arity).

**What I tried that did not break it.**
- *Another name outside the grammar that reaches the node rule:* every case of part 7 and part 8 above; each is refused exactly as
  the text says, and the four inside the grammar are accepted. The JSON escapes decode before the validator reads a name, so an
  escaped hyphen or U+0085 is round 1's case; what 2.2 forbids (U+0000 to U+0020, U+007F, `/ ; [ # ( ) < > " \`) never reaches the
  checker (V-CLS-1), and what it allows outside the grammar (C1 controls, U+00A0 and above, supplementary characters) the guard refuses.
- *The sanitizer on the node path:* U+0080 and U+009F, the ends of V-RSN-1's second range, are U+FFFD in the detail; U+00A0 (the
  first character after it) and a surrogate pair are kept, as ir-spec 7 says (`Character.isISOControl` is exactly V-RSN-1's two ranges).
- *The Kotlin spelling:* the reader keys facts by the class file's member signatures and takes the class's name from the class file
  (`MetadataFacts.read(ClassNode, …)`), never from `kotlin.Metadata`; the nested name's two spellings give no disagreement, and the
  checker's records are the lifter's class-file names. No lifter on the branch reads `PermittedSubclasses` (kotlinc writes the
  attribute at `-jvm-target 21`; the records are unmarked abstract classes), so the node rule is reached only by a document.
- *The emitter after the repair* (`achates lean` on `Tree2b.json` and its manifest, scratch `build/rv1b-r2/lean2a`): exit 0, 5
  methods modeled, 6 not emitted (`UNSUPPORTED_TYPE`); no name outside the grammar reaches Lean: `ub`'s intermediate node `Outer$M`
  gets its inductive and its open root none, `uk`'s `S` has the two variants' cases and no `M-id`.
- *Plants* (`build/rv1b-r2/plant/plant.sh`: the install's jars linked, one `own` jar with a patched `TypeClasses`; the whole set on
  each root):

  | Plant | Node guard | Caught by |
  |---|---|---|
  | P1 | removed (F1 as found) | 9 FAIL: th, tn, tm, ub, uc, ud, ue, uf, uo |
  | P2 | `valueClassName(root)` instead of the node's name | 1 FAIL: tm |
  | P3 | the name before the first `$` only | 1 FAIL: ub |
  | P4 | ASCII only (`ch < 0x80`) | 3 FAIL: th, tm, ub |
  | P5 | Unicode letters and digits admitted | 1 FAIL: uo |

  P3 and P5 pass every round-1 check: `ub` and `uo` are the checks that tell the repair from those two.
- *The rejection rules:* no golden changed (no `tests/fixtures/expected`, `tests/fixtures/{java,kotlin,public}` or `conformance` path
  in `main...M6-T1b`), no `docs/promise/**` path, no new `assumes` word; the diff's product files are round 1's plus `ClosedTreesTest`.

**O6** (no finding; a question for the owner of `docs/ownership.md` 3.1's text, M6-T4b): `ui`, a method whose root node `S-hape` is
named by a `test` over a variant-typed parameter and by nothing else, is ACCEPTED. By the text as written that is right: section 3
judges a class at a parameter, a result, a local or a `const`, and a `test`'s class is none of these (`Scan` adds it to no set); the
emitter folds the test by `ClassTrees.below` to a constant (`1#32` on a non-null variant), so no name reaches Lean or the value
format, and the same holds of a node open for any other reason. Whether a `test` should name only a node that is a type is for that
text, not a defect of this diff.

**Runs** (lane T, one at a time, the gate's short JVM flags; CPU is user+sys):

| Run | Result | Wall s | CPU s |
|---|---|---|---|
| `tests/fixtures/review/M6-T1b/run.sh` on the head, before parts 7 and 8 | 51 ok, 0 skipped (part 3 green) | 7.2 | 10.9 |
| the same, with parts 7 and 8 | 76 ok, 0 skipped | 9.6 | 14.3 |
| `scripts/gate.sh --prove-reads M6-T1b` | 76 ok, passes with only what `reads` declares | 13.2 | 18.6 |
| the set on each plant P1 to P5 | caught (the table above) | 9.6 each | 14.3 each |
| `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` (item 11, once before the commit) | exit 0, up to date; `ClosedTreesTest` 10 tests, 0 failures | 2.6 | 0.9 |

**Next:** the affected deep on lane T at 12 GB in a stack, never beside M6-T1e (`plan/M6-tasks.md`, "M6-W<n>"); then the merge.

## Round 2 requested (builder-trusted, 2026-10-20): F1 repaired

Diff range: `main...M6-T1b`. **F1 repair commit: `71db5b375`**
(`M6: own: reject unencodable closed-tree node names`). Round 1 and the
reviewer step before it are retained below.

The closed-tree node rule in `TypeClasses.classify` now requires
`valueClassName(c.name())`, the same condition already applied to plain
classes and variants before their type fixed point. This implements
`docs/value-format.md` sections 5 and 7 and `docs/ownership.md` sections 3
and 3.1 (PLAN §4 D9, §6.1/§6.2 and §7). A node outside the grammar stays
OPEN and a method naming it gets `UNSUPPORTED_TYPE:<descriptor>` with no
location; section 7 still sanitizes the generated detail. No other
classification condition changed.

The new `ClosedTreesTest` regression checks root and intermediate nodes,
hyphen and U+0085 names, and value and owned variants. It checks the exact
reason, including the replaced descriptor and absent `at`/`line`, and that
the variants and correctly named nodes retain their classifications.

Lane L1 checked: nproc 2, cores `8,10`. Each command ran alone in the
foreground:

| Check | Result |
|---|---|
| `./gradlew -q :frontend:kotlin:test :frontend:own:test` | PASS, 15 Kotlin + 433 ownership tests; zero failures/errors/skips |
| `bin/achates fixtures build --out build/fixtures` | PASS, 1,932 built, 0 errors |
| `bin/achates fixtures golden` | PASS, all 1,932 IR documents, 1,932 manifests and 9,988 Lean modules equal; no golden changed |
| `tests/fixtures/review/M6-T1b/run.sh` alone | PASS, 51 checks / 0 skips; part 3 green (`th`, `tn`, `tm` refused as specified; `tc` and `tv` unchanged) |
| Item 11 root command once before the repair commit | PASS, exit 0, W191.621 s; 523 CLI tests pass; no native-trace stop |
| Repair commit's normal `make t0` hook | PASS, exit 0; W23.2 s, C32.4/f1.00 = 32.4/120 CPU s, Q2/1; all rows ok |

The four pins `expected/probes.txt`, `round1.txt`, `reader.txt` and
`forged.txt` are byte for byte `d0162e070`'s; their SHA-256 values were checked
after the set. No review set, fixture or comparison was edited. Logs,
timings, pin hashes and the spec reading:
`docs/notes/m6-t1b-f1.md` and `docs/notes/m6-t1b-f1-data/`.

### Gate for round 2 (builder-trusted, 2026-10-20, lane T)

**Gate commit: `ed20792df83ff366890528545d5c63eba74c37a1`. Result: PASS,
exit 0, `total ok`.** Main `afb69cb3e` merged cleanly at `fdc613f3d`; rule
5's STATUS reading is the separate gate commit, with no removed line
restored. The required root command passed once before each commit, and
both normal T0 hooks passed. Lane T checked: nproc 4, cpuset `0,2,4,6`,
7 GiB; every validation command ran alone in the foreground.

| Run | Result | Wall / limit (budget) | CPU / factor = judged / share | Cores |
|---|---|---|---|---|
| One `make gate` on `ed20792df` | 130 check rows / 107 review sets ok, 24 memoized; exit 0 | 555.4 / 1800 s (600 s) | 1698.7 / 1.01 = 1672.0 / 2400 CPU s | 4/1 |

No set exceeded its cap, no step was cancelled or ended by the limit, and
the gate was not rerun. `review/M6-T1b` passed 51 checks / 0 skips, including
F1's cases; its four pins remain byte for byte round 1's. Kotlin 15/15 and
ownership 433/433 pass; native-trace ordinary tests 60/60 and gate guard
plants 2/2 pass, with no new stop. All 1,932 IR/manifests and 9,988 Lean
modules equal their goldens; differential 14,212/14,212 pass with zero
mismatches; evidence 12,375/12,375 pass. No product, fixture, review set or
comparison changed in this continuation. Full table, log, timings, load
and prerequisite checks: `docs/notes/m6-t1b-round2-gate.md` and
`docs/notes/m6-t1b-round2-gate-data/`.

**Handoff:** `M6-T1b · gate green on lane T; round 2 next`, diff
`main...M6-T1b`. The full implementation follows PLAN §3.1, §4 D9/D12,
§6.1/§6.2 and §7; `docs/ir-spec.md` 6a and 7; `docs/ownership.md` 3, 3.1
and 7; `docs/value-format.md` 5 and 7. The already green R12/R6 acceptance
below remains on record. The affected deep still follows approval in the
later stack. O1 to O5 remain notes for their owners, including the install
comment and metadata-version question; no scope or text decision was made
for them here. Round 1 and the reviewer step before it are retained below.

## Round 1 (reviewer, 2026-10-20, lane S1): rejected, finding F1

On the branch at `9aca424f` (main `c57fc6be5` merged), lane S1 (nproc 4, cores 12-15, checked with `taskset -cp`), the CLI install of
the branch (its `own` jar holds `valueClassName` and `sanitize`). Read: `docs/reviews/M6-T1b.md` (the request, the step before round 1
and O1 to O4); `plan/M6-tasks.md`, M6-T1b; `docs/ir-spec.md` 2.6.1, 6a (KN1 to KN3, KN5, "Refusal and order"), 7 and 10f;
`docs/ownership.md` 3, 3.1 and 7; `docs/value-format.md` 5 and 7; `docs/notes/kotlin-metadata-jvm.md`, `m6-t1b-checker.md`,
`m6-t1b-merge.md`; then `git diff main...M6-T1b -- frontend/kotlin frontend/own` (`MetadataAnnotation`, `MetadataFacts` and their three
test classes; `Reasons.of`/`sanitize`, `TypeClasses.plain`/`valueClassName` and their two tests), and, for the reader's exception path,
the pinned library's sources (`kotlin-metadata-jvm-2.4.20-sources.jar`: `JvmReadUtils.readMetadataImpl`,
`wrapIntoMetadataExceptionWhenNeeded`, `KotlinClassMetadata.Class`'s internal constructor, `MetadataVersion`, `JvmMetadataVersion`).

**The property.**
1. `docs/ownership.md` 3: a class whose binary name is not an ASCII name `[A-Za-z_$][A-Za-z0-9_$]*` in each dot-separated segment is
   open and reports `UNSUPPORTED_TYPE:<descriptor>` with no line, before the type fixed point, so a field of it makes its containing
   class open and a method that names it directly or through a containing type is refused; a name the format spells is judged as before.
   Section 7: every control character of a `detail` the checker generates is U+FFFD by the lifter's spelling; reasons compare and
   order by the replaced bytes (two details that differ only in replaced characters are one reason); no method id changes.
2. `docs/ir-spec.md` 6a: a member of a kotlinc class file gets a fact only through KN1's class conditions and table and KN2's three
   guards, and its flags only by KN3's descriptor-decided placement (none on a static field, none on the dispatch receiver).

**F1 (`frontend/own`, `TypeClasses.classify`): a closed-tree node whose name the value format cannot spell is a type.** The guard is in
`plain`, around its three alternatives (the merge's resolution), but a node is not plain: the loop after the fixed point
(`for (Ir.ClassRecord c : records.values()) if (c.isSealed()) { ... }`) makes every node of a clean tree whose variants are all types
`VALUE` or `OWNED`, and reads no node's name. The text: ownership 3, "A class whose binary name is not an ASCII name ... is open and
reports `UNSUPPORTED_TYPE:<descriptor>` with no line, as every other open class does", with no exception, and "In particular
`spec.module-info` is not a model type even if its class file is a valid object class"; section 3.1 gives a node a further condition
("It is a type only when no node of its tree declares an instance field and every variant of its tree is a type") and names a single
exception to section 3's rules, the variant's superclass, none for a name. The program, `tests/fixtures/review/M6-T1b/probes/Tree1b.json`
(ir-spec 11's valid `m6-tree` five times, one package each; the validator takes it, `achates check` exits 0):
- `th`: the root node named `S-hape`, the method `th.Use#tag(Lth/A;Lth/B;)I` holding it in its local `s`: the branch **ACCEPTED**; the
  text: REJECTED `UNSUPPORTED_TYPE:Lth/S-hape;` (its variants `A`, `B` keep their type: the variant rule reads the superclass's kind);
- `tn`: the root node named `S<U+0085>`: the branch **ACCEPTED**; the text: REJECTED `UNSUPPORTED_TYPE:Ltn/S<U+FFFD>;`;
- `tm`: the intermediate node named `M-id` and a local `m` of its type (an injection from `A`): the branch **ACCEPTED**; the text:
  REJECTED with `UNSUPPORTED_TYPE:Ltm/M-id;`;
- the controls: `tc` (as written) ACCEPTED; `tv` (a variant named `A-v`) REJECTED `UNSUPPORTED_TYPE:Ltv/A-v;; UNSUPPORTED_TYPE:Ltv/S;`
  on the branch, as the text says (`plain` refuses the variant, and the node's every-variant condition then refuses its tree).

In the first form a node is a type of locals only (ownership 3.1, KS7), so no runner encodes one today, and no lifter writes a `sealed`
record before M6-T4c, so no golden is reached; but the checker types a class the text makes open, the emitter names it, and M6-T4e's
boundary rule (nodes at parameters, results and fields, the value format's class tag) would take that type to a runner.
**Repair:** apply the name guard to the node rule too (for instance `if (clean && valueClassName(c.name()) && trees.variants(root)...`),
with a module test of a badly named root and intermediate node. Planted alone in a copy of the install's `own` jar, exactly that
condition makes the whole set pass (51 ok); the repaired checker writes `tm`'s one reason `UNSUPPORTED_TYPE:Ltm/M-id;`. No golden of
record moves by it (all 872 class records of the IR goldens are inside the grammar).

**Filed** (all in `tests/fixtures/review/M6-T1b/`, run by its `run.sh`; `reads` gains the four paths part 6 reads; `README.md` says
what each file is): part 3 `probes/Tree1b.json` (F1; no pin, the checks are the text's verdicts); part 4 `probes/Detail1b.asm`,
`Names1b.asm`, `Holder1b.asm` and part 5 `probes/Names1b.kt` with `expected/round1.txt`; part 6 `probes/Kn1b.kt`, `tools/Reader1b.java`,
`expected/reader.txt` and `expected/forged.txt`; `tools/show1b.py`; `tools/Asm1b.java` takes several listings and the text `\uXXXX`.
Part 1's pin `expected/probes.txt` is byte for byte the step's.

**What I tried that did not break it** (each a check of the set, green on the branch):
- *The name guard through the CLI* (part 4, assembler; part 5, kotlinc): a digit-first segment (`spec/8C`), a hyphen in the package
  (`my-pkg/C`), a non-ASCII letter (`spec/C<U+00E9>`), a class outside the grammar that another analysed class extends (`spec/Leaf-y`),
  classes named with U+0085: REJECTED with exactly their `UNSUPPORTED_TYPE`, no line; `spec/$`, `spec/_`, `spec/C$1`: ACCEPTED. Kotlin
  `` `Ham-let` ``, `` `9Lives` ``, `Ünï` and a class `Box` with a field of `` `Ham-let` ``: REJECTED with each open class named;
  `KtPlain`, `Kt_Under`: ACCEPTED. O2 (`Holder1b.asm`): the method that reads through the callee `Holder.get` names the containing class
  alone (`UNSUPPORTED_TYPE:Lhold/Holder;`), the one that reads the field itself both, in section 7's order. No fixture on record is newly
  refused: every class record of the IR goldens is inside the grammar, and the builder's gate has all goldens equal.
- *The sanitizer* (part 4): two callees whose ids differ only in U+0085/U+0086, both rejected by the checker (ALIAS_ARGS), called by one
  method without a line: one reason `UNKNOWN_EXTERNAL:spec.D#g<U+FFFD>([I)V`; the order by the replaced bytes where the raw bytes order
  otherwise (`g<U+00E9>` before `g<U+FFFD>`; raw `g<U+0085>` would come first); the callees' manifest ids keep U+0085; two open classes
  whose names differ only in U+0085/U+0086: one reason `UNSUPPORTED_TYPE:Lspec/C<U+FFFD>;`; no manifest detail holds a control
  character or an unpaired surrogate. `Reasons.of(code, detail, line)` is the checker's one constructor of a reason with a detail
  (`OwnChecker` 257, `MethodAnalysis` 201 to 216 and 250), its order compares UTF-8 bytes (`Scan.BYTES`), and `ExternalTemplate` applies
  the same replacement to the details it keys (the step's `review/M5-T2a` pin).
- *The reader* (part 6): `frontend/kotlin`'s main sources compiled here (no install holds them, O1) and compared, member by member, with
  the text's reading (KN1's class conditions and table written from the text; KN2's guards and KN3's placement by `review/M6-T1a`'s
  `tools/Facts.java`), on every class file kotlinc writes for M6-T1a's nine probes and `probes/Kn1b.kt` (interface bodies and
  `DefaultImpls`, a sealed class, `@JvmOverloads`, `lateinit`, `T & Any`/`T?`, type aliases, projections and `Array<UIntArray>`, a value
  class's members and mangled accessors, extension properties, a data class, a companion's `@JvmStatic`/`@JvmField`, an object,
  delegation to a property, a local delegate, `Unit?`/`Nothing?`, unsigned fields of every width, a covariant override, a private
  property, top-level `const`/`@JvmField`): **128 classes, 901 members, 599 with a fact, 0 disagreements**; forged annotations on a
  class, a file facade and a multi-file part (kinds 3, 4 and absent, `mv` 1.0.0 to 2.6.0, two- and zero-component `mv`, the
  strict-semantics bit at 2.5.0, two or an invisible `kotlin.Metadata`, emptied `d1`) and the four document compilers: 0 disagreements.
  The library turns every exception but a VM error into `IllegalArgumentException` and builds the model inside that wrapper (the
  version object too), so malformed data cannot leave `read` as another exception.
- *Plants* (scratch roots under `build/rv1b-r1/plant/`: the install's jars linked, one planted `own` jar or `frontend/kotlin/src/main`):
  the name guard removed (20 FAIL), the sanitizer removed (10), C0 controls only (10), contexts after the receiver (5), the arity guard
  loosened (9), `unsigned` on a boxed descriptor (6), static fields given flags (7), no upper version bound (5); each count holds F1's
  three, and each plant fails at least one check of its own part.
- *The rejection rules:* no golden changed (the diff has no `tests/fixtures/expected` path), no `docs/promise/**` path, no new `assumes`
  word.

**Observations** (no finding): O1: M6-T1b's section names the module and its tests, not the install; KN1's extraction key over the
library jar is the lifter's (M6-T1c), so the install's missing `kotlin-metadata-jvm` is no finding, and `review/M6-T1a`'s "M6-T1b puts
it there" should name M6-T1c (its owner's change, at M6-T1c's reviewer step); this set finds the jar in a Gradle cache, checking its
SHA-1 against the cache directory's name. O4: the module tests and the note do what the section asks (`LibraryModelTest` reads the
pin's own metadata with nullability, the seven signatures, the classifier and variance cases; `ReviewedMetadataTest` reads M6-T1a's
forged, context-parameter, value-class, boxed-array and default-setter classes). O5: a four-component `mv` (`[2, 5, 0, 7]`) reads as
2.5.0 (`JvmMetadataVersion` keeps three components), so the reader gives facts where a strict reading of "above 2.5.0" might not;
kotlinc writes three components and a flag is a coverage limit either way (KN3), so it is a question for the text's owner, not a
finding.

**Runs** (lane S1, one at a time, the gate's short JVM flags; CPU is user+sys):

| Run | Result | Wall s | CPU s |
|---|---|---|---|
| `tests/fixtures/review/M6-T1b/run.sh` on the branch | 3 FAIL (F1: `th`, `tn`, `tm`), 48 ok | 12.4 | 18.1 |
| `scripts/gate.sh --prove-reads M6-T1b` (only what `reads` declares) | the same 3 FAIL, 48 ok | 22.2 | 26.7 |
| the set on the F1 repair plant | 51 ok | — | — |

**Next:** builder-trusted repairs F1 on this branch (`frontend/own` and its module test), then round 2 on `main...M6-T1b`; the set's
part 3 judges it. The affected deep follows an approval.

## Round 1 requested (builder-trusted, renewed acceptance 2026-10-20)

Implements PLAN §4 D12, §6.1/§6.2 and §7; `docs/ir-spec.md` §6a
(KN1/KN2 and KN3's single monotone flag function), §7 (V-RSN-1/V-RSN-2);
`docs/ownership.md` §3 (the value-format class-name refusal before the type
fixed point) and §7 (sanitized generated details); `docs/value-format.md`
§5 and §7. The implementation commits are `12e48583` and `8be33d37`.
Main at `c57fc6be5`, including the R12 repair, is merged at `5815afc22`;
rule 5's reading is committed separately at `5e8c5a9a1`.

Review the metadata annotation reader, library-model census, exact signature /
arity / positional-type guards and flag placement in `frontend/kotlin`, plus
the two checker changes in `frontend/own`. The merge resolution keeps the name
guard around all three plain-class alternatives, including main's closed-tree
variant rule (ownership §3.1); its hunk record is
`docs/notes/m6-t1b-merge.md`. The prerequisite below is complete at `8c81d120`;
its record, observations O1–O4 and fixtures remain intact. No lifter producer
is activated by this task.

Validation on lane T (nproc 4, cpuset `0,2,4,6`, 7 GiB; commands alone):

| Command | Result |
|---|---|
| Item 11 root command before the separate rule 5 commit | Completed quietly, W155.559 s; normal commit hook passed |
| `./gradlew -q :frontend:kotlin:test :frontend:own:test` | PASS, exit 0, W3.440 s; 15 Kotlin + 432 ownership tests, no failures/errors/skips |
| R12: `scripts/gate.sh --prove-t0-key` | PASS, exit 0, W367.941 s; install equality and history-free scratch tests |
| R12: `scripts/gate.sh --check-gradle-reads` | PASS, exit 0, W9.892 s; declared reads checked |
| R12: `scripts/gate.sh --prove-gradle-lock` | PASS, exit 0, W83.829 s; eight locked rounds, 0 failed builds / 0 incomplete cache entries |
| `bin/achates mutate --check-planting --one-per-path --tier quick` | PASS, exit 0, W162.198 s; all eight selected paths ok |
| One foreground `make gate` | PASS, exit 0; all 130 check rows / 106 review sets ok, 23 memoized; W586.4/600 s; C1814.4, f1.04, judged1732.9/2400 CPU s, Q4/1; no cap or limit failure |
| Item 11 root command before the final STATUS commit | PASS, exit 0, W0.695 s |

**The prior R12 acceptance blocker is closed.** The failed first command and
two unrun commands from `d0d36d58` are historical. All three now pass after
main's repair of the history-dependent test setup; the history-free scratch
uses the same historical baselines from content-keyed test resources. The
former empty-CONTROL permission diagnostics are absent. The unchanged,
unjudged unlocked comparison reports 1 failed round / 2 incomplete entries;
the eight judged locked rounds report 0 / 0.

Full current table, outputs, timings and load:
`docs/notes/m6-t1b-acceptance-20261020.md` and its data directory. The gate's
1,932 IR/manifests and 9,988 Lean modules are all equal, the differential
passes 14,212/14,212 methods with zero mismatches, and evidence passes
12,375/12,375 judgments. The earlier failure and gate remain in
`docs/notes/m6-t1b-lane-t.md` and its saved XML/table. O1 remains for round 1's
reading of task scope.

The affected deep remains a stack's under decision "M6-runs", item 1 (a),
and `plan/M6-tasks.md`, M6-W<n>, Members, after source review. No affected
deep ran here. The older Next paragraph below is the prerequisite's historical
record; this continuation uses the stack rule. **Next: round 1.**

## The reviewer step before round 1 (reviewer, 2026-10-19, lane T)

**The step.** `plan/M6-tasks.md`, "Every task", "A reviewer step before round 1": a trusted task that changes what a reviewer's set
reads has a step on its own branch before round 1, which brings those sets to the change. M6-T1b's section names them: "the sets
that pin a checker detail with U+0085, or the value-format refusal (`review/M5-T2a`, M5-F4's repro)". On the builder's branch at
`9813b274` (`12e48583` the metadata reader, `8be33d37` the checker's two leftovers), lane T (nproc 4, cpuset 0,2,4,6, checked with
`taskset -cp`), nothing beside the runs, the CLI install of the branch (its `own` jar holds `TypeClasses.valueClassName` and
`Reasons.sanitize`). The step brings the pins to the text where the change is what the text says, and files a finding where a pin
and the change disagree with the text. **No verdict on the code: that is round 1's.**

**The property the pins now hold** (the two sentences of the approved text that the change implements; round 1 judges the diff
against them):
1. `docs/ownership.md` section 7: "The checker sanitizes every control character in a generated `detail` to U+FFFD, by the lifter's
   spelling in `docs/ir-spec.md` 7 (including U+0085); compare/order the sanitized bytes. This changes no method id in the IR or
   callee list." In ir-spec 7 a control character is U+0000 to U+001F and U+007F to U+009F, an unpaired UTF-16 unit is replaced the
   same way, and two details that differ only in the characters replaced are one reason (V-RSN-2).
2. `docs/ownership.md` section 3: "A class whose binary name is not an ASCII name `[A-Za-z_$][A-Za-z0-9_$]*` in each dot-separated
   segment is open and reports `UNSUPPORTED_TYPE:<descriptor>` with no line, as every other open class does. This is the class-name
   requirement of `docs/value-format.md` 5 and 7, applied before the type fixed point, so a field of such a class makes its
   containing class open too. In particular `spec.module-info` is not a model type even if its class file is a valid object class. A
   method that names it directly, or through such a containing type, is refused before a runner has to encode it."

**What was read.** `plan/M6-tasks.md`, M6-T1b and "Every task"; `plan/M6.md`, "Carried from M5-S3" (the two leftovers);
`docs/ownership.md` sections 3, 7 and 6.2 (its row for `review/M5-T2a/expected/probes.txt`: "the pins of raw U+0085 in
UNKNOWN_EXTERNAL's detail become U+FFFD, including the later raw-detail/key account. The reason code, IR method id and callee list
stay; the sanitized bytes determine detail order. M6-T1b's reviewer step owns this pin"); `docs/ir-spec.md` 2.2 and section 7
(V-RSN-1, the replacement sentence); `docs/value-format.md` 5 ("Codable classes") and 7 ("Class name spelling");
`docs/reviews/M5-T2a.md`, N8 in the text's rounds 2 and 3; `tests/fixtures/CATALOG.md`, "Findings of the M5-F4 files (repro)", F1
(the 12-line listing; the old record: manifest `ACCEPTED`, the differential run ended in a `ValueFormatException`); the diff of
`8be33d37` under `frontend/own` (`Reasons.of(code, detail, line)` sanitizes; `TypeClasses.plain` requires `valueClassName` before
the final-class or leaf test) and `docs/notes/m6-t1b-checker.md`.

**The search for the sets.** `git grep` over `tests/fixtures/review` for U+0085 in every spelling (`\u0085`, `U+0085`, `\x85`, the raw
bytes C2 85: no file holds them raw), `FFFD`, `module-info`, "cannot spell", "value format", `Nel`; every `.class` name of every review
listing against the grammar; the class-name strings of the tools.
- A checker detail with U+0085 is pinned by `review/M5-T2a` alone: `Recorded.asm`'s `Nel2.f` (N8), `expected/probes.txt` lines 282,
  284 and 357 before this step. Every other hit is the lifter's or the validator's: `review/M4-T1c` (`review/Ctl<U+0085>`, the
  lifter's `UNKNOWN_EXTERNAL`; the set runs no checker), `review/M4-T16b` and `review/M3-R2` (validator probes, where a raw U+0085 in
  a `detail` is V-RSN-1's own example), `review/M5-F4`'s plant "a U+FFFD of a detail written as the control character U+0085" (on the
  IR goldens), `review/M2-T1e`'s `Linked.detail7` (the lifter's spelling), `review/M1-T4b` (a value-format vector). `review/M6-T1a`'s
  `expected/nullable-parts.txt` names M5-T2a's pin by path and selector (`review.Nel2#f([I)V`: both still there), and its `reads`
  declares that path, so its key moves with the pin. `review/M5-T2c` extracts the same `Recorded.asm` package (`pkg recorded`) and reads
  the product's template against a reading that applies `R` on both sides; it pins no raw detail. M6-F5's `UnsupNelDetail.asm` (the
  test writer's fixture of N8, on its branch, waiting) is not a reviewer's file and was not run.
- No reviewer set pins a checker verdict on a class name outside the grammar. The `.class` names of every review listing fit it, but
  for `review/M5-F4`'s `spec/S1Bad#` family, names that ir-spec 2.2 excludes (the lifter's, never analysed classes); `review/M4-T2a`'s
  S29 to S31 (`module-info` classes) are IR pins of the lifter; `"a.é"` is a validator probe. M5-F4's repro lives in the catalog and
  no set held it (PLAN §11.9: its evidence could not pass).

**What moved, and how it was brought to the text.**
- `review/M5-T2a`, alone before any edit (the gate's short JVM flags exported, as `review_begin` does): 2 FAIL of 80, the pin and the
  N8 check R5-P2. The pin's diff is exactly the text's (`recorded` block of `Template2a.py`, round 2's reading with no `R` on `D`, and
  of `Form2a.py`, round 3's with `R` on both sides):
  - `recorded: D 8 ids, U 4 ids, 2 entries` → `3 entries`; the line `no entry: review.Nel2#g<U+0085>([I)V is in D (lifted)` became
    `entry review.Nel2#g<U+FFFD>([I)V: review.Nel2#f([I)V at - line -` with `the replaced form of the recorded id
    review.Nel2#g<U+0085>([I)V (lifted; manifest REJECTED)` under it: the checker's detail is the lifter's spelling, the record's id
    keeps U+0085 (2.2), round 2's pre-`R` reading sees an entry (the defect round 3's `R` repaired, now visible on the checker's side
    too), and round 3's rule still gives it no entry (`no entry: review.Nel2#g\u{FFFD}([I)V matches the recorded
    review.Nel2#g\u{85}([I)V`, unchanged);
  - the two raw-detail lines are gone (`the checker's UNKNOWN_EXTERNAL of review.Nel2#f([I)V keeps a control character`, `the
    checker's raw detail review.Nel2#g\u{85}([I)V ... key review.Nel2#g\u{FFFD}([I)V, in D: no entry`);
  - `plant d-unreplaced: 18 lines differ` → `16`: the plant that leaves `D` unreplaced moves two lines fewer once `Nel2`'s detail is
    sanitized before it;
  - every other line of `probes.txt`, and `rows.txt` and `text.txt`, byte for byte: the records and their manifest statuses (`Nel2.f`
    and `Nel2.g` `REJECTED`, `Nel2.h` `ACCEPTED`), the templates, the other plants.

  `run.sh --update .` rewrote `probes.txt` by those lines (read above). The N8 check became three checks of the closed finding: the
  "replaced form of the recorded id ... (lifted; manifest REJECTED)" line for `Nel2`, the round-3 "no entry ... matches the recorded"
  line for `Nel2`, and no `the checker's raw detail` or `keeps a control character:` line in the output of the 10 pairs. README gains
  "M6-T1b's reviewer step". Alone after the edit: **82 ok**, 13.4 s wall, 16.7 CPU s.
- `review/M5-T2c`, alone: **272 ok**, nothing moved (16.5 s, 24.7 CPU s). Its reading and the product's emitter agree as before:
  `Nel2.g` gets no template entry under the sanitized detail.
- `review/M6-T1a`, alone: **49 ok, 0 failed, 1 skipped**, nothing moved (10.3 s, 18.5 CPU s). The skip is its Facts check (O1).
- `review/M5-F4`, alone: **all ok** (13 checks; 4.0 s, 6.3 CPU s). Its probes name no class outside the grammar, and its manifest
  goldens are `main`'s: the branch's `make t0` (the builder's record) reports all 1,903 IR documents and manifests equal, so no golden
  of record moves by the two leftovers (the goldens whose classes are named outside the grammar are throwables the lifter refuses;
  `NamesDetailControl`'s detail was the lifter's U+FFFD already). Round 1 reads that again on the gate's output.
- **M5-F4's repro → the new set `tests/fixtures/review/M6-T1b/`** (`run.sh`, `probes/HyphenName.asm`, `tools/Asm1b.java`,
  `expected/probes.txt`, `README.md`, `reads` = `cli`). The probe is the catalog's listing (`spec/HyphenName.useHy(Lspec/module-info;)I`,
  a `getfield` on `spec/module-info`), the catalog's second name `Module-info` (`useCap`), a containing class `spec/Holder` whose field
  has that type (`useHolder`), and the control `spec/Plain` with the same shape under a name the format spells (`usePlain`); assembled
  with the product's assembler, lifted by `achates extract --compiler=assembler`, judged by `achates check`. On the branch:

  ```
  class record Module-info kind class super java.lang.Object fields v:I
  class record spec.Holder kind class super java.lang.Object fields c:Lspec/module-info;
  class record spec.Plain kind class super java.lang.Object fields v:I
  class record spec.module-info kind class super java.lang.Object fields v:I
  manifest spec.HyphenName#useCap(LModule-info;)I REJECTED UNSUPPORTED_TYPE:LModule-info;
  manifest spec.HyphenName#useHolder(Lspec/Holder;)I REJECTED UNSUPPORTED_TYPE:Lspec/Holder;; UNSUPPORTED_TYPE:Lspec/module-info;
  manifest spec.HyphenName#useHy(Lspec/module-info;)I REJECTED UNSUPPORTED_TYPE:Lspec/module-info;
  manifest spec.HyphenName#usePlain(Lspec/Plain;)I ACCEPTED reads p0 writes  returns {"kind":"value","updated":[]} assumes nonnull(p0),unshared(p0),clinit_ok,closed_world,no_stack_overflow,no_oom
  ```

  Each line is what section 3 says: the four classes are analysed (a hyphen fits 2.2; 2.6's module descriptor is one by its flag),
  the three named outside the grammar are open though each is a leaf class by kind and super, the method that names one directly and
  the method that names one through a containing class are `REJECTED` with `UNSUPPORTED_TYPE:<descriptor>` and no `line` or `at`
  (`useHolder` with one reason for each open class it names, in section 7's order by the bytes of the detail), and the control is
  `ACCEPTED`. Before the change the catalog records `ACCEPTED` for `useHy`, so this pin is the text's verdict, not the old tool's.
  Alone: **13 ok**, 1.1 s, 1.8 CPU s.

**Findings for round 1.** None from the pins: no pin disagrees with the change where the change is what the text says.

**Observations for round 1** (not findings of this step; each is a probe round 1 runs or a question it asks).
- O1. After `12e48583` the CLI install's `lib` holds no `kotlin-metadata-jvm` jar (`frontend/kotlin` has the dependency; nothing of
  `frontend/cli` depends on the new module, and the plan says no producer of the flags exists before M6-T1c). `review/M6-T1a`'s
  `reads` and `run.sh` say "the jar from the install's lib (M6-T1b puts it there)", so its Facts check keeps skipping. Round 1 reads
  whether M6-T1b's section asks for the jar in the install (its text names the module and its module tests, not the install); if it
  does not, the owner of `review/M6-T1a` changes that comment to the task that installs it, in that task's reviewer step.
- O2. `useHolder` has two reasons, `Lspec/Holder;` and `Lspec/module-info;`: section 7's "A method that names several open classes has
  one reason for each"; the second comes from the value of the `getfield` of `c`. Round 1 reads which IR place names it (a local of
  that type) and that a method with the field read only through a call to a callee gets the containing class's reason alone.
- O3. `Reasons.of(String code, String detail, Optional<Integer> line)` is the one constructor of a reason with a detail in
  `frontend/own` (`OwnChecker` 257, `UNKNOWN_EXTERNAL`; `MethodAnalysis` 201 to 214 and 248, `UNSUPPORTED_TYPE`), so every generated
  detail passes the sanitizer, and reasons copied from a refused IR record do not (section 7: "copied as they are"). Round 1's
  programs: two `UNKNOWN_EXTERNAL` of one line whose callee ids differ only in a control character (one reason after sanitizing,
  V-RSN-2; the builder's module test has the shape, a fixture here will); a descriptor of an open class whose name holds U+0085
  (`UNSUPPORTED_TYPE:Lp/C<U+FFFD>;`, and the class is open by its name as well); a Kotlin class whose backticked name holds a hyphen
  or a non-ASCII letter, through kotlinc; a segment that starts with a digit, a `$`-only segment, a doubled or trailing dot (the
  builder's unit test lists them; a fixture through the CLI will); the leaf path (a class of kind `class` named outside the grammar
  that another analysed class extends); the Kotlin names of the N-group fixtures on the F branches, which the guard must not refuse.
- O4. The new module's tests and `docs/notes/kotlin-metadata-jvm.md` are round 1's, with KN1's test of the reader's table against the
  library's own model and KN2's three guards on `review/M6-T1a`'s forged classes (decision "M6-T1a-r2").

**Runs** (lane T, alone, one after another, the gate's short JVM flags exported; CPU is user+sys of the run):

| Set | Result | Wall s | CPU s |
|---|---|---|---|
| `review/M5-T2a` before the edit | 2 FAIL (the pin; the N8 check) | 13.1 | 16.4 |
| `review/M5-T2a` after | 82 ok | 13.4 | 16.7 |
| `review/M5-T2c` | 272 ok | 16.5 | 24.7 |
| `review/M6-T1a` | 49 ok, 1 skipped (O1) | 10.3 | 18.5 |
| `review/M5-F4` | all ok (13) | 4.0 | 6.3 |
| `review/M6-T1b` (new) | 13 ok | 1.1 | 1.8 |

Item 11 of decision "M4-S3" (this commit changes `STATUS.md`): `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` once in
the foreground before the commit, exit 0 (2 min 31 s wall; `build/rv1b/item11.log` of this worktree). No gate: a reviewer step runs
its sets alone; the task's gate is the builder's lane-T line.

**Filed.** `tests/fixtures/review/M6-T1b/` (new); `tests/fixtures/review/M5-T2a/expected/probes.txt`, `run.sh` and `README.md`.
Nothing of the product, the text or any other set changed.

**Next.** The builder's lane-T lines (R12, R6, `make gate`, the affected deep), then round 1 on `git diff main...M6-T1b --
frontend/kotlin frontend/own`, with the programs of O3 as fixtures of `review/M6-T1b`.
