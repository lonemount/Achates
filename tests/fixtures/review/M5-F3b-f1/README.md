# Reviewer fixtures for M5-F3b-f1 (the CLI's document derivations)

The reviewer step of M5-F3b-f1, the follow-up that `plan/M5-tasks.md` (M5-T6a, steps 1 and 2) names for a stop on a harness error: M5-T6a
stopped at step 2's first line on 2026-10-10 because `IrRewrites` rebuilt each rewritten document without its constants, so all six
`ir-rewrite` entries ended as harness errors (45 documents refused, V-STATIC-1, before any run). The diff adds `DocumentDerivation`
(`withMethods`, `merge`), uses it at both sites of `IrRewrites` and in `PackagePlan.mergedDocument`, and adds it to `ExtractionMemo`'s
own classes. Verdict: `docs/reviews/M5-F3b-f1.md`.

**The property.** The document that an IR rewrite hands to the run is a valid document that differs from the lifter's by the places
applied and nothing else: its classes and its constants (and so its `Consts.lean`) are the lifter's, so the candidate check and the run
see the same tables and a mutant's verdict is its rewrite's (`docs/notes/mutation.md`, "IR rewrites"; a refused rewritten document is
"N error(s) before any run", which RunCatalog judges a harness error). A pack holds every member's constants in the order of
`docs/ir-spec.md` 2.7 (UTF-8 bytes of class, name, descriptor), and two members that disagree on a constant make no pack (each member
is then its own package, as before).

| File | What it is |
|---|---|
| `run.sh` | The driver the gate runs (no header: drivers carry none). One JVM, about 5 CPU s alone. `DERIVE_FIRST=<class dir>` puts planted CLI classes first (how the plants below were run). |
| `reads` | The declaration (`docs/testing.md` section 7): `cli`, `versions.toml`, `tests/fixtures/expected/ir`. |
| `tools/Tables.java` | A helper program (no marker): a static table `T`, an object class `Box`, and a place of each of the six rewrites (`loops` break-outer, `cont` continue-as-break, `arms` drop-else, `fall` fallthrough-break, swap-arms and cmp-strict in most); `f` and `g` read `T` only in the IR's `else`, `h` in both arms. |
| `tools/Derive.java` | The checks, in the CLI's package against the install's jars, run with `java -cp` (constant extraction refuses a `-D` and the source launcher's `--add-modules`): (1) `Tables` through `GoldenIr.generated` (lift, `Rewrites.ir`, write, `OwnChecker.check` of the bytes, emit: the order of `achates diff`'s extraction) under each rewrite, for every method (each rewrite plants at least one place), for {f, g} and for {f, g, h}: valid, classes and constants kept; (2) every golden IR document with constants (45 today, the ones that stopped M5-T6a) through each rewrite, then write, check and emit: valid, classes and constants kept, `Consts.lean` byte for byte where a place applied; (3) the merge: class names whose UTF-16 order is not their UTF-8 order, two keys that differ in the descriptor alone, both member orders, a valid merged document, `mergedModules` not null, and two values of one key giving no pack. |

**Planted and caught** (2026-10-11, `DERIVE_FIRST`, each compiled against the install's jars): `main`'s `IrRewrites` and `PackagePlan`
(the stop of M5-T6a: 23 FAIL, 270 golden failures = 45 documents × 6 rewrites, all V-STATIC-1); `withMethods` without constants (19);
without classes (6: `Box`'s record, V-CLS-2); the merge ordered by `String.compareTo` (3: V-CST-1 order); keyed without the descriptor
(3: `N:I` and `N:J` taken as one key with two values); without the conflict check (1).

**What the set does not judge.** `{f, g}` under drop-else passes today because the lifter reads each `getstatic` into a temp of its own,
assigned at that one site: dropping the arm leaves the temp never assigned (V-LOC-1) and the place is skipped. The candidate check
replaces one method at a time while V-CST-1 is a rule of the whole document, so a document whose static read goes straight into a local
that is assigned elsewhere too (hand-written IR; no lifter path writes it) has two places each valid alone and a rewritten document with a
constant no method reads. If the lifter ever writes that shape, `drop-else on f, g` here fails. Note N1 of the verdict.
