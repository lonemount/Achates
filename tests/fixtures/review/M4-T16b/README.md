# Reviewer fixtures for M4-T16b: rule 4 of the class set, the classes that cannot be written, and V-CLS-2

Filed by the reviewer on 2026-10-06 (round 1) on branch `M4-T16b`, against `git diff main...M4-T16b` (`docs/ir-spec.md` 2.6, L31,
L34, L35, sections 0, 1, 3.3, 7, 9, 10c and 11; `frontend/ir`'s `IrValidator.reached()` and `endsAtPredefined`, its tests and
the example `m4-leaf`). The request is `docs/reviews/M4-T16b.md`, which also holds the verdict.

**Property.** The class set of a document (2.6, rules 1 to 4 over the analysed classes that can be written) holds a record of
each analysed class that extends a member of kind `class` that is an object class, so a member of kind `class` that no record
names as its `super` has no analysed subclass, writable or not; and V-CLS-2 accepts every document that the rules give and
refuses a record that nothing of 10c reaches (the named classes, `super`, a field's type, rule 4 from a reached record of kind
`class` whose chain of `super` members does not end at a predefined class).

**Run.** `tests/fixtures/review/M4-T16b/run.sh [<repo root>] [--deep]`; the gate runs it (about 6 CPU s alone: the tools of
three sets compile in 4, the JVM runs in 2; `--deep` about 16 CPU s with 20,000 random inputs in place of 3,000; `-Dinputs`
and `-Dseed` through `ACHATES_REVIEW_JVM`). It needs `java`, `javac` (the pinned JDK 21) and the CLI's install (`bin/achates
--version` builds it), whose `ir`, `jackson-core`, `asm` and `asm-tree` jars the tools compile against. It compiles the M3-R2
set's tools and the M4-T1a set's `Probes4.java` with its own: the text read a second time by a reviewer, with no code of
`frontend/ir` in it. No file of the set carries the fixture marker: the judged artefacts are documents the tools write.

| Tool | What it is |
|---|---|
| `tools/Probes16.java` | 77 hand-written documents with the verdict the text gives each, in the form of `../M3-R2/tools/Probes.java` with the vocabulary of `../M4-T1a/tools/Probes4.java`: the shapes rule 4 reaches (a subclass alone, a chain of five, two subclasses, a subclass of kind abstract, a subclass's field type, rule 4 from a member that rule 2 or rule 3 reached, from a member that rule 4 reached, a member whose `super` is an unknown name, a platform class that is no predefined exception, `java.lang.Record`, a cycle, itself); what it does not reach (a subclass of a member of kind final, abstract or interface, below a rule 4 member of those kinds, two unreferenced records, a `super` spelled otherwise, a chain whose middle is cut, `classes` with no named class); an exception class's subclass (named by a throw: reached; unreferenced: V-CLS-2, through chains of one, two and three records; a chain that ends at `java.io.IOException`, `java.lang.Error` or a record named `java.lang.RuntimeException`: the text's reading, reached); the edges of a subclass record (a `super` with a space, a name with `#`, U+0085 or U+FFFD, a field's descriptor or name); section 7 (`UNSUPPORTED_INSN:<mnemonic>` for the nine instructions the rows name, `UNRESOLVED_DISPATCH` with and without `detail` and `at`, `UNSUPPORTED_TYPE` details with a space, `#`, `"`, `\`, U+FFFD; U+0001, U+007F and U+0085 unreplaced are V-RSN-1; `UNKNOWN_EXTERNAL` with U+0085 unreplaced and replaced; two reasons equal after the replacement; the order of reasons; a lone surrogate's bytes) |
| `tools/ClassSet16.java` | Two readings written from the text alone. The **class set of 2.6** over a universe of analysed classes (name, kind, super, fields, and whether a name or a field holds a character 2.2 forbids): the words (throwable, object class, modeled exception class, a class that cannot be written with its closure up the superclasses), the smallest set of rules 1 to 4 from the roots, and the document the lifter must write (the records, the methods that name the roots, the refusals of section 7 for the other classes, with the replacement in a `detail`); random universes with chains through `java.lang.RuntimeException`, `java.io.IOException`, `java.lang.Error`, a class outside the class path (`q.Out`), `java.util.AbstractList`, names with `#`, U+0001 and U+0085, fields with a space. The **reach of V-CLS-2** as 10c states it, with four other readings for the power checks (the brief's plain form; rule 4 not closed under itself; rule 4 from a record of kind abstract; a rule 4 record that is no root of `super` and field types) |
| `tools/Review16.java` | The driver: 1 the probes through `Review.probe` of M3-R2 (the validator; for a valid document the reader, the writer against `Canon2`, the round trip); 2 `m4-leaf`: canonical under section 9 (`Canon2`) and under `IrWriter`, the file is the text of section 11 byte for byte, and its records and its two bodies are those of the class files of the source printed with it (compiled with the pinned javac, read with ASM: kind, super, fields in order, `aload_0; getfield; ireturn` and its lines); 3 the reach on 3,000 random records of any shape against the validator's V-CLS-2 errors (record by record), then the power of those records (each other reading disagrees with the validator somewhere); 4 the class set on 3,000 random universes: the document the lifter must write is valid, every record of it is reached by 10c's reading, the leaf shape is honest (a member of kind `class` with `super` `java.lang.Object` that no record names is extended by no analysed class, writable or not), and every record the rules do not put in the set that neither a member's `super` nor a member's field type names is V-CLS-2 when added; the one gap the text names is counted, not failed: one rule 4 record dropped leaves a valid document |

**What the set does not judge.** The lifter (M4-T2a step 1 writes rule 4, the index, the unwritable set, the two refusals and
the replacement): the documents of part 4 are what the text says the lifter must write, derived by the reviewer's reading,
not what any lifter wrote. A missing rule 4 record cannot be seen by the validator (it has no class files), and the set
pins that as the text states it; M4-T2a's review carries the question.

**What the set reads** (`reads`): the CLI's install (`cli`), `frontend/ir/src/test/resources/ir/valid/m4-leaf.json`,
`docs/ir-spec.md` (the example's text and source), `tests/fixtures/review/M3-R2/tools` and
`tests/fixtures/review/M4-T1a/tools/Probes4.java`. Nothing of `STATUS.md` or `plan/`.
