# Review set M6-T1b

The reviewer's set for M6-T1b (`plan/M6-tasks.md`, M6-T1b; the record `docs/reviews/M6-T1b.md`). Opened at the reviewer step
before round 1 (2026-10-19) with M5-F4's repro of the value-format refusal; round 1 (2026-10-20) adds parts 3 to 6; round 2
(2026-10-20, after the F1 repair) adds parts 7 and 8.

**The properties.**
- `docs/ownership.md` section 3, the class-name requirement of `docs/value-format.md` 5 and 7, applied before the type fixed point: a
  class whose binary name is not an ASCII name `[A-Za-z_$][A-Za-z0-9_$]*` in each dot-separated segment is open, so a method that
  names it, directly or through a containing class, is `REJECTED` with `UNSUPPORTED_TYPE:<descriptor>` and no `line`, before a runner
  has to encode it; a class whose name the format spells is judged as before. A closed tree's node is a class like another (section
  3.1 adds a condition for a node to be a type; it exempts none from section 3).
- `docs/ownership.md` section 7: the checker writes every control character of a `detail` it generates as U+FFFD (the lifter's
  spelling, `docs/ir-spec.md` 7), compares and orders the replaced bytes (so two details that differ only in replaced characters are
  one reason), and changes no method id.
- `docs/ir-spec.md` 6a, KN1 to KN3: `frontend/kotlin`'s reader gives each member of a kotlinc class file the facts and flags the
  text gives it: KN1's class conditions and table of values, KN2's three guards, the placement by the descriptor, no flag on a static
  field.

| File | What |
|---|---|
| `run.sh` | Parts 1 to 8 below; `--update` rewrites the five pins (read their diff; parts 3 and 7 have no pin). About 25 CPU s; one JVM at a time. |
| `probes/HyphenName.asm` | Part 1 (the step before round 1): M5-F4's repro from `tests/fixtures/CATALOG.md`, "Findings of the M5-F4 files (repro)", F1 (`useHy(Lspec/module-info;)I`), the catalog's `Module-info` (`useCap`), a containing class `spec/Holder` (`useHolder`), and the control `spec/Plain` (`usePlain`). |
| `probes/Tree1b.json` | Part 3 (finding F1): `docs/ir-spec.md` 11's closed-tree example `m6-tree` five times, one package each: as written (`tc`, ACCEPTED), its root node named `S-hape` (`th`) and `S<U+0085>` (`tn`, written `\u0085`), its intermediate node named `M-id` with a local of that node's type (`tm`), and a variant named `A-v` (`tv`). `th`, `tn` and `tm` are REJECTED with the node's `UNSUPPORTED_TYPE` (U+FFFD for U+0085), no line; `tv` with the variant's and its root's. No pin: the checks are the text's verdicts. |
| `probes/Tree2b.json` | Part 7 (round 2, the F1 repair attacked by construction): `m6-tree` once more per case, one package each. Inside the grammar, ACCEPTED: every name nested with a `$` (`ua`), an intermediate node with one more dot segment held in a local (`ug`, `ug.M.id`), a root named `S$1` (`uh`), and the intermediate node named `M-id` while the method holds only the root's type (`uk`: a node's conditions in 3.1 speak of fields and variants, not of another node's name). Outside it, REJECTED with the node's `UNSUPPORTED_TYPE`, no line: a nested root `Outer$S-hape` (`ub`), U+0080 and U+009F (`uc`, `ud`: the ends of the C1 range 2.2 allows in a name, U+FFFD in the detail), U+00A0 (`ue`) and a supplementary character (`uf`), kept in the detail, a non-ASCII letter (`uo`). `ui`: the root `S-hape` named by a `test` alone, at no judged place (O6: the text gives no verdict; the entry is printed). Written with JSON escapes, so the file is ASCII. No pin. |
| `probes/Tree2b-um.json`, `probes/Tree2b-un.json` | Part 7: a space and U+007F in a root's name, no class name of 2.2: V-CLS-1 refuses each document (exit 1) before the guard sees it. |
| `probes/Trees2b.kt` | Part 8 (round 2): Kotlin sealed classes with backticked names outside the grammar (`` `Sh-ape` ``, a nested `` Outer.`In-ner` `` whose class file is `Outer$In-ner` where the metadata writes a dot) and a control (`Good`), with final subclasses, through the install's kotlinc into its own directory, `extract --closure` and `check`. The text's verdicts on these unmarked records (no lifter marks a record before M6-T4c): `useShape` and `useGood` REJECTED with the class's `UNSUPPORTED_TYPE` (open by the name, or as an unmarked abstract class; a node at a parameter after M6-T4c, KS7). Since M6-T4e's reviewer step before round 1, `useGood` is ACCEPTED with `closed_world` (a node a type at a parameter under promise v4, docs/ownership.md 3.1; the activation names it); `useShape` stays refused by its name; the other entries are printed, not checked, since their verdicts move with the lifter's marks. Then the production reader against the text's reading on its nine class files: `expected/reader2.txt` (the hidden-marker constructors get no fact; the nested names are the class file's). |
| `probes/Detail1b.asm` | Part 4: callees whose ids differ only in U+0085/U+0086, rejected by the checker (ALIAS_ARGS) and called by one method without a line: one `UNKNOWN_EXTERNAL`; a mixed pair (two reasons); `order`, where the raw bytes and the replaced bytes order two details differently (the replaced bytes decide); classes named with U+0085 and U+0086: open by the name, one reason. Written with the text `\u0085` etc., which `tools/Asm1b.java` replaces. |
| `probes/Names1b.asm` | Part 4: the grammar's edges: a digit-first segment, a hyphen in the package, a non-ASCII letter, a leaf class outside the grammar that another class extends (REJECTED); a segment of `$` alone, `_` alone, `C$1` (ACCEPTED). |
| `probes/Holder1b.asm` | Part 4, O2: a containing class whose field has a class outside the grammar, read directly (both reasons) and through a callee (the containing class's alone). |
| `probes/Names1b.kt` | Part 5: Kotlin classes with backticked (`Ham-let`, `9Lives`) and non-ASCII (`Ünï`) names, a class with a field of one, and two controls, through the install's kotlinc, `extract --closure` and `check`. The one non-ASCII file of the set: Kotlin takes no escape in an identifier. |
| `probes/Kn1b.kt` | Part 6: member shapes beside `review/M6-T1a`'s probes (interface bodies and `DefaultImpls`, a sealed class, `@JvmOverloads`, `lateinit`, `T & Any` and `T?`, type aliases, projections, a value class's members and mangled accessors, extension properties, a data class, a companion's `@JvmStatic`/`@JvmField`, an object, delegation to a property, a local delegate, a `fun interface`, `Unit?`/`Nothing?`, abstract and reified members, unsigned fields of every width, a covariant override, a private property, top-level `const`/`@JvmField`, an explicit setter parameter). |
| `tools/Asm1b.java` | `Asm1b <listing>... <out dir>`: listings through `achates.fixture.Assembler` (the CLI install's fixture jar) into class files, after replacing the text `\uXXXX`. |
| `tools/show1b.py` | Prints a document's records and a manifest's entries with `<U+XXXX>` escapes, and the census of control characters in the details and of placed `UNSUPPORTED_TYPE` reasons. |
| `tools/Reader1b.java` | Part 6: every member of every class file, by the production `achates.kotlin.MetadataFacts` (compiled from `frontend/kotlin/src/main`, which no install holds) and by the text's reading: KN1's class conditions and table written from the text, KN2/KN3 by `review/M6-T1a`'s `tools/Facts.java` (`kn2`, `kn2Field`), flags named by descriptor position. Then forged annotations (kinds 3, 4 and absent, versions 1.0.0 to 2.6.0 and malformed ones, the strict-semantics bit, two or an invisible `kotlin.Metadata`, emptied `d1`) and the four document compilers on three class files. |
| `expected/probes.txt` | Part 1's pin. |
| `expected/round1.txt` | Parts 4 and 5's pin: the assembled classes, the class records, the records and every manifest entry, and the census line. |
| `expected/reader.txt`, `expected/forged.txt` | Part 6's pins: each member's agreed verdict (`agree flags [...]` or `agree no fact (...)`); a `DISAGREE` line would name both readings. |
| `expected/reader2.txt` | Part 8's pin: the same, on `probes/Trees2b.kt`'s nine class files. |
| `reads` | `cli`, and the paths part 6 compiles and reads. |

Part 6 needs the pinned `kotlin-metadata-jvm` jar (`gradle/libs.versions.toml`): the install's lib, a Gradle cache (the checkout's
private `.gradle-user`, where the gate's build puts it; its SHA-1 must equal its directory's name) or `ACHATES_KOTLIN_METADATA_JAR`.
Without one, part 6 is skipped and `run.sh` says so (a declaration proof's world holds no Gradle cache).

Before M6-T1b the checker accepted `useHy` (the catalog's record: the manifest said `ACCEPTED` and the differential run ended in a
`ValueFormatException`), so part 1's pin is the text's verdict and not a record of the old tool. The test writer's independent fixture of
the same shape is requested in `docs/ownership.md` 6.2 and is not this probe.
