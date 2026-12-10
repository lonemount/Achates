# Review set M12-T4c: `Types.lean` declares its classes through `achates_class` and `achates_node`

Round 1 (2026-11-03) of `docs/reviews/M12-T4c.md`, on the writer `ObjectTypes.structures` (`frontend/emit`). Spec: `docs/naming.md`,
"The IR semantics", the paragraph "Structures and their abstraction instances share one declaration"; `docs/notes/m12-t1.md` section 6;
the macros of `lean/AchatesExec/Sem/Abs.lean` (unchanged by the task).

**Property.** Each generated `Types.lean` declares exactly the structures and inductives it declared before (names, field order,
types, constructors, payloads), and each class's abstraction reads the record's own flags: a nullable or unsigned field gets its
flag, no other field does, and the binders are in record order; nothing else in the package moves.

What `run.sh [<repo root>]` checks (needs the installed CLI and the Lean library built; about 25 s wall, 45 CPU-s):

1. `tools/readback.py <X.ir.json> <Types.lean> [--old <main's Types.lean>]`, a parser independent of the writer and of the builder's
   `ClassDeclarationsTest`: every `achates_class` binder is its field record (IR name after unescaping the literal, Lean type, both
   flags written exactly where one is true, record order, the count), every `achates_node` binder is its variant in the depth-first
   traversal of `permitted` with the variant's type, every declared class has a record of the right kind. Run over every golden
   `Types.lean` with a declaration (566). With `--old`, the text converted back to the bare `structure`/`inductive` form (the field
   `«#…»` by `Sem.leanField`, the constructors `«#v<i>»`) must equal main's text: this is how round 1 confirmed all 566 golden moves
   (971 structures, 68 nodes; byte-identical after the conversion; no other golden file moved).
2. `tools/mutants.py`: the three plants under `patches/` (the M3-T18 form), each applied strictly to a copy of `ObjectTypes.java`
   outside any repository, compiled against the installed CLI's jars and run as the CLI with the mutant class first on the class
   path over the goldens `kotlinc/review/M6-T4e/Round4e` (a nullable class field, arrays, closed trees with intermediate nodes) and
   `kotlinc/kotlin/spec/KtUnsignedTypes` (unsigned fields). `expected/plants.tsv` pins, per patch and golden, the first line of
   `Types.lean` that differs from the golden and the read-back's message; the unpatched CLI writes both goldens byte for byte.
   `expected/changed-lines.sha256` pins the patches' changed lines.
   - `1-flag-dropped`: the nullable flag is never written (`if (f.unsigned())`): Round4e line 135, `review4er.HN.s` short binder.
   - `2-flag-next-field`: the flags written are the next field record's: KtUnsignedTypes line 10, `spec.UBox.s` loses its unsigned flag and
     `spec.UBox.n` gets it.
   - `3-binders-swapped`: the first two field records written in the other order: line 7 of both goldens.
   The same plants fail the builder's `ClassDeclarationsTest` (`bindersAreTheRecordsInOrder…`, `everyGoldenDeclarationReadsBack…`,
   `aFlagSetWrongFails…`) and the golden comparison of `bin/achates fixtures golden`.
3. `tools/Names.java`, adversarial field names through the real writer (the emitter's package-private `ObjectTypes`, compiled against
   the installed jars): a quote, a backslash, a literal `\x41`, the four forbidden words in any case and overlapping, a non-BMP
   letter, `ü`, `#`, `##T`, `T`, `mk`, the macro's own binder names (`doc`, `heap`, `fs`, `value`, `isCtor`), `_root_`, `_hyg`, `x'`,
   `a$b`, `v0`, `zero`, and a nullable class field. The text plus `tools/names-check.lean` is elaborated by `lake env lean`: the zero
   object (spelled by the writer's `ObjectTypes.field`) type-checks against the macro's structure (spelled by `Sem.leanField`), and the
   abstraction's `descr` lists the original IR names with the flags; pinned in `expected/names-probe.txt`. Names the writer refuses
   (`«`, `»`, U+0130, a space, a newline) are refused before any text is written (`LeanNames.writable`).

Not a fixture: `build/rv1/convert.py` of round 1 (the converter of check 1 as a batch over `git diff --name-only main...HEAD`).
