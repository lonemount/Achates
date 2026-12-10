# Reviewer fixtures for M3-R2: all of `frontend/ir`, reviewed as trusted code

Filed by the reviewer on 2026-10-03 (round 1) on branch `M3-R2`, against `frontend/ir` as it stands on `main` (the whole module:
`git diff 4b825dc642cb6eb9a060e54bf8d69288fbee4904 main -- frontend/ir`). The request is `plan/M3-tasks.md`, M3-R2; the verdict
is `docs/reviews/M3-R2.md`.

**Property.** `frontend/ir` is what each stage hands the IR through, and it is trusted for exactly this (`docs/promise/soundness.md`
6.4, `docs/ir-spec.md` sections 0, 2, 3, 9 and 10 to 10b): the reader accepts a text exactly when it is one JSON value under
V-SYN-1 (UTF-8 without a mark, integers only, no member twice, nested at most 256 levels) and reads it to the tree the text
spells, whatever its white space, member order or escapes; the validator accepts a tree exactly when no rule of sections 10,
10a and 10b is violated, and names the rule otherwise; the records hold the reading of a valid document; and the writer gives
a valid document the bytes of section 9, the same bytes for equal documents, which read back to equal records. In one line:
*valid ⇔ accepted, and write ∘ read is the identity on canonical bytes.*

**Run.** `tests/fixtures/review/M3-R2/run.sh [--deep] [<repo root>]`; the gate runs it without `--deep` (about 21 CPU s alone;
400 of the IR goldens, "What the gate reads" below), `make deep` with it (every golden, the fuzz at 40 rewrites per seed and the
chain of outlines at its full length of 65,536; about 3 min). It
needs `java`, `javac` (the pinned JDK 21) and the CLI's install (`bin/achates --version` builds it), whose `ir` and `jackson-core`
jars the tools compile against. The tools are the text read a second time, by this reviewer, with no code of `frontend/ir`
in them:

| Tool | What it is |
|---|---|
| `tools/Json2.java` | A reader of the text from RFC 8259 and RFC 3629 under V-SYN-1 and the nesting limit of section 9: strict UTF-8 (no overlong form, no encoded surrogate, nothing above U+10FFFF), one value and white space, no member twice (after unescaping), JSON integers only (no fraction, exponent, leading zero or `-0`), the eight escapes and `\uXXXX` with paired surrogates, V-SYN-4 at level 257 before anything of that level is read. |
| `tools/Canon2.java` | A canonical writer from section 9 (rules 1 to 5) over Json2's tree: the member order table, the expanded set (the document, `methods`, each method, the five arrays when not empty, each outline, `if`/`switch`/`loop`/`block` with their statement arrays, `cases` and each case) and the compact rest, two spaces per expanded container, the three escapes. |
| `tools/Probes.java` | 461 hand-written texts (427 of round 1, 32 of round 2, one of M4-T1a's reviewer step, one of M5-T1b's; eight of them say what M4 says since then, and one what M5 says), each with the verdict the rules give it (valid; a rule among the errors; exactly one error of a rule; refused): the bytes (marks, encodings, escapes, numbers, duplicates, the nesting bound), ids and names and types at their edges, every rule of 10, 10a and 10b that depends on the path or the text (guards, outlines, labels, the flow of V-USE-2 and V-BODY-1, the copies of narrow parameters, calls, switches, reasons), the depth of each expression member at 63/64/65, the deepest valid document (197 levels of JSON). |
| `tools/Fuzz.java` | Rewrites (shuffled members, random white space, random escapes), byte edits and tree edits of every valid document of the repository; for each text both readers agree (accept with the same tree, or refuse with the same rule), the validator says the same on the bytes and on the tree, a valid text reads to records whose bytes under `IrWriter` are Canon2's and read back equal and stable. |
| `tools/Review.java` | The driver: 1 probes, 2 the corpus (614 valid documents: the goldens of `tests/fixtures/expected/ir`, the spec's examples in `frontend/ir/src/test/resources/ir/valid`, the expected documents of the M1-T1a, M2-T1a and M3-T1a sets; the 156 invalid documents of `frontend/ir/src/test/resources/ir/invalid`), 3 fuzz, 4 records (twelve values the constructors let through: written and refused by the rule; the unpaired surrogate), 5 the chain of outlines (the longest the rules allow). |
| `findings/line-without-at.ir.json` | Finding 2 as a file: a reason with a `line` and no `at`; `achates validate-ir` must refuse it (section 7), and accepts it. |

**Findings of round 1** (each a `FAIL FINDING` line of `run.sh` until it is fixed; the verdict has the detail):

1. **The chain of outlines.** A method with 32,768 outlines (ids 0 to 32,767, within V-SYN-3's 65,535), each a nest of 31 `switch`es with the `outlined` statement to the next at level 32 (within V-NEST-1), is valid under every rule of 10, 10a and 10b, and the validator reports `V-NEST-1 ... the outlines of this method reach deeper than this validator follows`: its second pass and its `writes` walk recurse along the chain, the 256 MiB thread overflows at about 0.8 to 1.0 million statement levels, and the catch turns the overflow into a rule violation that is not one. The longest document the rules allow (65,536 × 31) fails the same way (`--deep`). `validate(byte[])` and `validate(Node)` share the walk; the set builds the tree in memory with shared leaves because the text would be 200 MB.
2. **A reason with `line` and no `at`.** Section 7: `line` "is absent when `at` is absent". `{"code":"MONITOR","line":5}` passes every check of the validator (no rule's code looks at the pair), where V-SYN-2 ("exactly the members that section ... 7 lists for its kind") says it is not a reason of the IR.
3. **An unpaired surrogate is written as `?`.** Section 9 rule 3: "A string with an unpaired surrogate cannot be written". `IrWriter.write` of a record whose id or detail holds a lone surrogate (a class file's modified UTF-8 can spell one, and the lifter writes descriptors into `UNSUPPORTED_TYPE` details as they are) silently gives the bytes of another string (`String.getBytes(UTF_8)` substitutes `?`), which read back to other records: a document that reads back otherwise than it was written. `MethodIds.validPart` in the lifter refuses such an *entry*, so an id of this shape does not reach the writer today; a detail can.

**Round 2** (the fix `3490017`, judged 2026-10-03): the set is unchanged except for 32 probes in `Probes.round2` and a twelfth record
value, aimed at what the fix rewrote: the second pass (`Flow`) and `writes`, now on stacks of their own, and the reason's `line`.
The probes: a `break` of a block through three outlines (the state at the break, on one or two breaking paths); a `continue` of a
loop from an outline inside a block inside another outline; `completes` through a chain of three outlines (a return or a break at
its end, a statement after); the meet of the arms of an `if` and of the cases of a `switch` when the arms are outlines (an empty
case, a case that assigns another local, a default that does not assign); a block in an outline left from a deeper outline, and
one out of scope; the empty `loop` of 3.3; V-OUT-1 through a chain hung from an outline nothing runs; the writes of a chain of
three outlines between a check and its division (at the end, in a switch case, of another local, two chains in two arms); the
reason's `line` with and without an `at` (`ONLY V-SYN-2`, in the second of three reasons, with a `line` of 0, with `NULL_ELEMENTS`
so that V-RSN-4 and V-SYN-2 both fire, with `null`). All 459 as the text says; 0 `FAIL` lines, 12 `ok` (13 under `--deep`).

Not findings, recorded in the verdict: Jackson's number-length limit (1,000 digits) makes the product say V-SYN-1 for a 2,000-digit
integer where the text says V-SYN-3 (a JSON integer out of range); no valid document has such a number, and the document is
refused either way.

**What the set reads** (the declaration M3-T13b asks of a set, in the words available before its form exists): this directory;
`bin/achates` and the CLI's install under `frontend/cli/build/install/achates/lib` (the `ir` and `jackson-core` jars, so
`frontend/ir/**` and `gradle/libs.versions.toml` through the build); `tests/fixtures/expected/ir/**`;
`frontend/ir/src/test/resources/ir/{valid,invalid}/*.json`; `tests/fixtures/review/M1-T1a/expected/**`,
`tests/fixtures/review/M2-T1a/expected/**`, `tests/fixtures/review/M3-T1a/expected/**`. Nothing of `STATUS.md`, `docs/` or `plan/`.

**Brought to M4 (the reviewer step of M4-T1a, 2026-10-05; `docs/reviews/M4-T1a.md`).** `Canon2` writes the document member
`classes` and its records (section 9, rules 4 and 5) and has the member order of `field`, `new`, `throw` and `dispatch`. Eight
probes that pinned the rules of M3 say what sections 0 and 10c say under M4: `field`, `new` and `throw` are kinds (a field place
without its `class` is V-SYN-2, a `new` as the value of a return is V-HEAP-1, a `throw` with a `value` is V-SYN-2), a call of a
callee with a `Z`, an array, a `void` or a `B` in its descriptor is valid (V-CALL-1 amended), and `IDENTITY` is one of the
thirteen codes (the probe of an unknown code uses `IDENTITYX`; a new one has `IDENTITY` with an `at` valid). The corpus has the
five `m4-*` examples and the 44 patch files of 10c (1079 valid documents, 197 invalid). The rest of the set is unchanged; the
documents of M4 at their edges are the M4-T1a set's (`../M4-T1a`, which compiles these tools with its own).

**Since M5-T1b's reviewer step (2026-10-09; `docs/reviews/M5-T1b.md`, "Reviewer step").** `static` is a place kind since M5
(`docs/ir-spec.md` 2.7, 3.1, 9a; 10c's unknown-place patch is `global` since M5-T1b). The probe that pinned the reserved place
`static` as V-KIND-1 now says what M5 says of the same document (a static place with no `type` member: V-SYN-2), and a new probe keeps
V-KIND-1 for an unknown place kind (`global`) in the same place. `Canon2` writes the document member `constants` (compact, after
`classes`), its scalar and array records and their nodes, and the member order of the `static` place (section 9, rules 4 and 5). The
corpus holds no document with constants yet; the M5 documents at their edges are the M5-T1b set's (`../M5-T1b`, which compiles these
tools with its own). Every other probe and check unchanged.

**What the gate reads, and what `--deep` reads (M5-t0cost-f2, 2026-10-11; `docs/reviews/M5-t0cost-f2.md`).** Checks 2 and 3 read
every IR golden, and the goldens grow with every fixture: the gate portion was about 25 CPU s at M3 and 56 of the 60 of the cap
at M5's end (1,869 goldens). Since M5-t0cost-f2 the gate reads a list whose size does not grow with the corpus:
- *The goldens:* 400 of `tests/fixtures/expected/ir`, picked by `Review.gatePick`: the 400 whose SHA-256 of `M3-R2:` followed by
  the path under that directory (UTF-8, `/` between names) is the smallest, in unsigned byte order; all of them when there are no
  more than 400. The walk lists the names (and must list at least 500, the guard that the corpus is the one this set expects); it
  reads the 400. The set's name in the hash makes another set that samples the tree by the same rule read other documents.
- *Read whole, as before:* the spec's examples (`frontend/ir/src/test/resources/ir/valid` and `invalid`) and the expected
  documents of the M1-T1a, M2-T1a and M3-T1a sets. They grow with the spec and with those sets, not with the fixtures.
- *Check 3* fuzzes the valid documents the gate read, 4 rewrites per seed.

`--deep` (`make deep`, no cap) reads every golden, with check 2's guard of at least 500 valid documents, the fuzz at 40 rewrites per
seed, and the chain at 65,536 outlines. Every check, comparison and verdict runs in both modes, and `reads` is unchanged.

**M6's marker parameter (the reviewer's step after M6-T3b's dry run, 2026-10-21; `docs/reviews/M6-T3b.md`, "Step after the dry
run", mismatch 2).** `docs/ir-spec.md` 2.3 gives a param the optional member `kind`, absent on an ordinary parameter and otherwise
exactly `"marker"`, and section 9's rule 4 puts it after `unsigned`. `Canon2` had no `kind` in its param order, so it stopped on the
first document with one (`a member the order table does not have: kind`). M6-T3b's activation adds 13 IR goldens, and they move the
gate's 400 onto `kotlinc/kotlin/ownership/OwnKtDataCopyArray` (`copy$default`'s `p3`). The stored `review/M4/KRejects` had a marker too,
but it was never sampled. `Canon2` now writes `kind` last and throws on a `kind` that is not the string `"marker"`. Fifteen probes
(`Probes.m6`, 476 in all) check the member whatever the gate samples: 10e's example `m6-default` as a valid probe (the writer's
bytes are section 9's, `kind` last), the same example with `kind` written first (valid, written back last), 10e's nine violation
patches with the rule of their row, and four texts the member forbids (`"Marker"`, `true`, the member twice, a `kind` on a `ret`).
Caught when planted: on the activated tree, the sampled golden with `kind` first, with `kind` before `nullable`, with `"Marker"`,
without `kind`, with `kind` on the ordinary `p2`, and with a `nullable` marker; in this set, `Canon2` without `kind` (the old
table) and with `kind` first (caught by the probes alone on the branch, whose sample has no marker). The four sets that compile
these tools (`M4-T1a`, `M4-T16b`, `M5-T1b`, `M6-T4b`) pass with them. `reads` is unchanged.

## Sizes (C2-T1zc, reviewer, 2026-11-22)

**The instruction.** The person to the operator, 2026-11-21 about 18:02 -0800: "make sure all the generated test cases are closer to real life code and don't go too extreme which wastes resources". Decision "C2-T1zb" makes it a rule (every generated test input within the sizes real code reaches, a method of at most about 800 statements; a boundary that no input within those sizes reaches is tested at the smallest shape past them that reaches it) and names this set's chains of outlines for a cut by its reviewer where a shape is larger than its boundary needs. No comparison, rule of a result or verdict changed.

**What changed** (check 5, `tools/Review.java`, `chain`): the chains read as text through the whole reader and compared with the canonical bytes were 3 × 31, 300 × 31 and 3,000 × 1 (outlines × levels of `switch`); they are 3 × 31, 25 × 31 and 400 × 1, methods of about 800 statements. They reach no boundary: they show the reader, the validator and the writer agreeing on a chain, which a chain of real size shows as well.

**What stays above the envelope, and why.** The purpose of the two long chains is the walk of the longest chain of outlines the rules allow (finding 1: the validator's second pass and its `writes` walk recursed along the chain and overflowed their thread). That needs the size:
- 32,768 outlines of 31 switches (the gate and `--deep`): about one million statement levels, the smallest chain of full outlines past the depth at which round 1's walk overflowed (0.8 to 1.0 million);
- 65,536 outlines of 31 switches (`--deep`): the longest chain the outline ids (V-SYN-3) and the nesting (V-NEST-1) allow, the rule's own boundary.

No real method reaches either; a jar can hold neither, and a document can. Each is built in memory with shared leaves and validated in under a second.

