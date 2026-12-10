# Reviewer fixtures for M3-T3c (the checker in the pipeline)

The reviewer step of M3-T3c (`plan/M3-tasks.md`): the manifest goldens against `docs/ownership.md` sections 7 and 8 and against the
fixture headers (`docs/fixture-format.md` 3.2), and `achates lean`'s refusal of a manifest that is not its document's
(`docs/promise/soundness.md` section 1, decision "M3-T9c" item 9). Verdict: `docs/reviews/M3-T3c.md`.

**The property.** Every manifest golden is the manifest the text gives for the bytes of its IR golden; `achates lean` runs only with
the manifest of the very document it is given (its `ir_sha256` is the SHA-256 of the file as it is on disk, its entries are the
document's methods in the document's order, its `lean` names are the names the emitter writes); and no fixture header contradicts an entry.

| File | What it is |
|---|---|
| `run.sh` | The driver the gate runs (no header: drivers carry none). Six checks, about 24 CPU s alone on the gate's C1 JVMs; `--deep` runs every IR golden through `achates check` and through `achates lean --manifest` (about 600 CPU s more). |
| `tools/Manifests3c.java` | The judge of the goldens, compiled with the kit's `Json.java` (`docs/notes/ir-spec-check-m3`) and the prototype checker `OwnCheck.java` (`docs/notes/ownership-v1`, the M3-T3a author's reading of the text) and nothing of the product: it writes every manifest again from the IR golden (the prototype's verdicts and closure, `reads`, `writes`, `returns`, `assumes`, `externals`, `callees` by the bytes of the ids, `hazards` from every statement, the reasons of a refused method copied, the `lean` name from the Lean golden's own `def` lines and `docs/naming.md`'s plain-name rule with Lean's tokens skipped, the digest of the file's bytes, the form of section 8) and compares the bytes. Since C2-T1x's reviewer step it reads the mutual-block bound of `docs/ownership.md` section 7 (`FIXPOINT_BLOCK`): its own count of every `mutual` command of the emitter's text, the refusal of a block above the bound, and the callers' `UNKNOWN_EXTERNAL` (the last section below). |
| `tools/headers.py` | The header check, written again from `docs/fixture-format.md` sections 2, 3.2, 4 and 8: every header with a golden is parsed here, its parts resolved to the manifest's ids here (selectors with descriptor and the `-*`/`$*` wildcard, the implicit entry without `<init>`, `<clinit>`, `gen(I)` and the witnesses), verdict against status, the set of codes, the details of a code listed with one; where the fixture is built, the ids and verdicts must equal the harness's (`achates fixtures list --json`). |
| `reads` | What the set reads (`docs/testing.md` section 7): the CLI, the active set (`status waiting`), the fixture sources, the three golden trees, the emitter's token list, the two scratch files it compiles with, `lean/lean-toolchain`; since C2-T1x's reviewer step the two product sources the writer is compiled from (`OwnChecker.java`, `BlockCounts.java`). |

## The checks

1. Every IR golden has a manifest golden and the other way round; each manifest's `ir_sha256` is `sha256sum` of its document; each has a Lean golden.
2. `tools/Manifests3c.java` on every golden: 532 documents, 4,150 entries (3,887 accepted, 263 rejected) at this review, byte for byte.
3. `tools/headers.py` on every golden: 4,078 entries judged (3,846 `ACCEPT`, 232 `REJECT`), the test writer's count, 0 contradictions; 532 (fixture, compiler) pairs agree with the harness's resolution.
4. Power: twelve planted faults in copies of manifests (an `assumes` word dropped, a hazard dropped, a callee dropped, `updated` unlike `writes`, a refused reason's line changed, the compact form broken, a `lean` name changed, a status flipped, the digest changed, a read invented; since M4-T2a step 5 a hazard invented in `RefArgument#plain(I)I`, the one M3 entry of a document of M4 entries, and RefJoin's M4 entry `useThing` dropped) are each reported by check 2; a bare `spec.NamesOverloadVoid.clear_[I_V` in the manifest and in `Funs.lean` is reported by check 2's naming rule alone, against an unplanted control (it waits for that golden, which M4-T2a's activation writes); a flipped header verdict is reported by check 3, and so is a verdict against the entry on `Box#<init>(I)V` of a scratch listing whose first class is `review/Pk` (with the entry's verdict both parts are judged and no selector is unmatched).
5. The CLI: `achates check <IR golden>` writes the manifest golden byte for byte, and `achates lean --manifest <manifest golden>` on the same document writes the Lean golden byte for byte, so the checker's `lean` name and the emitter's agree on every accepted entry (round 2; six documents across the four compilers; every golden with `--deep`: 532 of 532 at round 2), exit 1 and no file for an invalid document, exit 2 for a missing one; `achates lean` without `--manifest` is a usage error that writes nothing; a manifest of the same fixture under another compiler (same ids, other bytes), a document that gained one byte or was reformatted, a manifest with the methods reversed, one dropped or one repeated, another schema, the IR file as the manifest, a text that is not JSON, the digest in upper case: each exit 2 with no module written; `check` then `lean` gives the Lean golden.
6. `docs/ownership.md` section 8, `lean`: "It is the name the emitter writes, and `achates lean` fails when they differ (M3-T3c)". A manifest with the right digest and ids whose accepted entry has another `lean` name, or no `lean` member, or a `lean` that is not a string, must be refused with no module written; so must one whose lifter-refused method is flipped to `ACCEPTED` with a `lean` name, since the emitter writes no model of it (round 2). **Round 1: fails on the branch** (`achates lean` reads `schema`, `ir_sha256` and the ids only; `docs/notes/m3-t3c.md` says so). **Round 2: passes** (`Manifests.requireLeanNames` after the emitter, before any file is written).

## What was tried that did not break the change

The digest is of the file's bytes as read, not of a rewrite: a document that gained one trailing byte, the same JSON re-indented, and the same fixture's document under the other compiler (equal ids, other bytes) are each refused. The ids are compared as a list in order: reversed, dropped and repeated entries are refused; a manifest for a document with the same ids and the same bytes is the same manifest. The schema is compared exactly; an IR file or a non-JSON text given as the manifest is refused before the digest is read. The upper-case digest is refused (section 8 says lower-case digits). `achates check` on the golden files gives the committed bytes (the golden step computes the manifest in memory from the bytes it writes; this runs the command on the file), twice the same, and makes the `--out` directory. The 532 manifests agree with the prototype checker on every verdict and every member, and with the emitter's text on every `lean` name, including the quoted (`«end»`, `«Outer$In»`), rewritten (`So_rry`) and overloaded (`f_I_I`) ones; no header contradicts an entry. Round 2: the fixed `achates lean` takes every one of the 532 manifest goldens and writes the Lean golden (the name the checker's `frontend/own` rule gives and the name the emitter writes agree on all 3,887 accepted entries), and refuses a null `lean`, a quoted variant of the right name (`«spec».Arith.add`), and a lifter-refused method flipped to `ACCEPTED`. A `status` that is neither `ACCEPTED` nor `REJECTED` (`"accepted"`) is skipped by the name check and the document is emitted: section 8 gives no rule for a reader meeting a third word, and `lean` reads no verdict (note N1 of the verdict, for M3-T4b's reviewer).

**M4-T2a reviewer step (2026-10-07).** `tools/Manifests3c.java` is the M3 text's reading (the prototype of docs/notes/ownership-v1): the
entries of M4 (a record with a class type, a node of M4, or a call whose target M3 gave no model, and the callers of one up the calls) are
taken from the golden as they stand and counted (`m4Ids`); they are the M4 readers' (review/M4-T1d, M4-T2b, M4-T16d, M4-T3a). The header
check (`headers.py`) is red on `RefArgument#subToBase` until the checker reports the class flow of ownership 5.1 rule 2 (finding F1 of
the M4-T2a reviewer step, docs/reviews/M4-T2a.md).

**M5-T1d dry run (reviewer, 2026-10-10).** The prototype of docs/notes/ownership-v1 stops on a `static` place (the NullPointerException
of 42 documents on the scratch activation). `Manifests3c.m4Ids` takes such an entry, and its callers', as it stands, as it takes M4's: they
are the M5 readers' (review/M4-T2a's goldens4.py over tools/own5.py, docs/ownership.md's M5 constants). A planted manifest that drops
OwnStaticArrayRead#sumTo's entry is reported against an unplanted control (it waits for the activation's golden).

**M4-T2a step 5, findings A9 and A10 of the third activation attempt (2026-10-08).** The activation (1,409 pairs) failed check 2 on 256
documents and check 3 on 13 selectors; both were this set's readers, not the product (docs/notes/m4-t2a-step5-third.md). A9: `judge`
gave the prototype every method, and it has no rule for M4's forms (`OwnCheck.store` reads `place.array` of a field place: 213
NullPointerExceptions; `statement throw`: 37). It now judges the document without the methods of `m4Ids`: its rules are per method and
its closure follows the callees, and every caller of an M4 method is one (m4Ids), so each entry it gives is the one it gave on the whole
document (the 992 goldens of HEAD: the same 0 failures, every line but two documents' accepted counts, which are now the golden's
status for M4 entries). An M4 method with no entry in the golden is a failure of its own. Behind the crashes, six documents
(NamesOverloadArray and NamesOverloadVoid, three compilers) showed that the plain-name check wrote `clear_[I_V` bare: docs/naming.md
"Overloads" puts a component that the suffix makes other than `[A-Za-z][A-Za-z0-9_]*` between guillemets (`r.O.«f_[IJ_V»`), and counts a
constructor under the name `new`; the check now does both. A10: `primary_class` gave a listing no package, so `Box#<init>(I)V` was
sought as `Box#…`; a listing's package is its first `.class`'s (fixture-format 8 and 12), used by selectors and witnesses. On the
activation built in a scratch copy: 1,409 documents, 10,020 entries (1,809 of M4 from the golden), 0 failures; 9,866 header entries judged
(the evidence count), 0 selectors unmatched, 1,409 pairs equal to the harness's; about 29 CPU s alone. The old readers fail the new
naming and listing plants; the new ones pass them.

**M5-T2c reviewer step (2026-10-09).** tools/Manifests3c.java reads ownership.md 5.2: a scalar row's call (the array rows make a method M4's, `m4Ids`) is a terminal of the closure (a stub record with no read, write or reason for the prototype checker, written in no entry), `callees` lists the lifted targets only, and `externals` the admitted rows called by the method or its transitive lifted callees, reachable or not, with each row's E3 body closure, by UTF-8 bytes. Two plants: a transitive external dropped (Calls2's viaVia), a row listed among the callees (Nops' usesMaxOf).

**What the gate reads, and what `--deep` reads (M5-t0cost-f2, 2026-10-11; `docs/reviews/M5-t0cost-f2.md`).** Checks 1 and 2 read every
manifest golden and its IR document, and the goldens grow with every fixture (1,869 at M5's end): check 1's digests cost 6.6 CPU s (two
processes per manifest), check 2's judge 2.6. Since M5-t0cost-f2 the gate reads, in those two checks, a list whose size does not grow with
the corpus:
- *Check 1:* the pairs by name over the whole tree, as before (every manifest has its IR document and Lean golden, every IR golden its
  manifest, at least 532 manifests). The digests of `GATE_DOCS` (500, in `run.sh`) manifests, picked by `tools/pick.py`: the 500 whose
  SHA-256 of `M3-T3c:digest:` followed by the path under `tests/fixtures/expected/manifest` (without `.manifest.json`; UTF-8) is the smallest,
  in unsigned byte order; all of them when there are no more than 500. One `python3` process computes them (`hashlib`, the SHA-256 of the
  file's bytes) and looks for `"ir_sha256": "<digest>"` in the manifest, as `sha256sum` and `grep -qF` did; it prints `digests N checked, F
  failed`, and `run.sh` requires N to be the bound and F 0.
- *Check 2:* `Manifests3c` with `-Dpick=500` judges the 500 manifests whose SHA-256 of `M3-T3c:manifests:` and the path is the smallest; it
  prints `manifests listed N, picked K by the gate's rule`, and `run.sh` requires N to be the count of check 1, at least 532, and K the
  bound. "An IR document with no manifest golden" is still read over the whole tree. The guard of at least 4,150 entries is the whole walk's
  and stays under `--deep`; the gate's guard is the listing's 532. The plants (`--partial`) take no pick.
- *Check 3* (`headers.py` over every header and manifest, and `achates fixtures list --json`) reads the whole tree in both modes: about 0.5
  CPU s of Python and the CLI's list. review/M3-T6 and M4-T2a run `headers.py` too.

`--deep` (`make deep`, no cap) reads every digest and judges every manifest, with check 5 on every golden, as before. Every check, comparison
and verdict runs in both modes, and `reads` is unchanged.

**M6-T1e reviewer step (2026-10-20).** `Manifests3c.m6Ids`: a method whose v1 reading has NULL_ELEMENTS on the line of a null test or a check.nonnull (KN4's two refinements, docs/ownership.md section 4), and its callers up the calls, are taken as they stand, as `m4Ids` takes M4's; their readers are review/M4-T2a's goldens4 over review/M4-T2b's own6.py (the M4 prototype with KN4) and the gate's evidence. The summary counts them.

**M6-T1c owner update (2026-10-21).** `Manifests3c.m6Ids` also hands over a lifted method outside `m4Ids` whose own parameter or return carries a true `nullable` and whose v1 reading has NULL_ELEMENTS, the code 5.0's boundary removes (the v1 text has no flag), and its callers: `OwnNullReturn`'s `maybe` and `nothing` (145 entries taken as they stand, 143 before); their reader is review/M4-T2a's goldens4 over own6.py, which reads the flags since this update. With every manifest judged (`--deep`'s reading of check 2) the text gives all 1,956 byte for byte. Check 3 reads the headers: `KRejects.kt`'s (this reviewer's) is brought; the test writer's `OwnNullReturn`, `OwnKtNullableField`, `FieldDefaults` and `OwnNullFieldSetter` headers still say the flagless verdicts, and the check fails on them until they are derived again (6.2; not this set's to change).

## Since M6-G4's reviewer step on the review sets (2026-10-20)

A document fixture's records (`docs/fixture-format.md` section 15) are an IR and a manifest golden under `document/`, with no Lean golden.
Check 1 asks of each its `.ir` source and no Lean golden (at least 8). Check 2's `Manifests3c` gives the `lean` member of every accepted
entry of a document by docs/naming.md's plain-name rule, since no emitter's text exists: the entries the prototype writes, and also those
it takes as they stand (`m4Ids`). A Lean golden at a document's path fails. Check 3's `headers.py` reads the `.ir`'s header (section 15:
`source: ir-document`, `compilers: document`, method parts only, no `evidence`, `witness`, `covers` or `bound`). The primary class is the
first method's class. `--flip` flips the first judged part, which is the file part for a file without method parts, as before. New plants:
two `lean` names changed in document manifests; a Lean golden planted at a document's path, with the unplanted document as control;
a flipped part in `DocStaticRead.ir`. Before this, check 1 failed with "has no Lean golden", check 2 with "no Funs.lean golden", and
check 3 with "0 fixture sources", once for each of the 8 documents. `docs/reviews/M6-G4.md`, "Step 6".

## M6-F1b's reviewer step on the new goldens (2026-10-23; STATUS.md, "M6-F1b reviewer")

On M6-F1b's goldens check 2 failed once in the gate's pick: `KtUnsignedShift#andL-PWzV0Is` calls `ULong.constructor-impl`, which the
prototype does not know, so the reading gave `REJECTED` where the golden accepts it. `tools/Manifests3c.java` now reads
`docs/ownership.md` 5.3: the fourteen rows of `docs/ir-spec.md` 7.2's M6 table are admitted JDK targets with an empty summary (a stub
record for the prototype, as M5's scalar rows), listed in `externals` with section 8's propagation, and with 5.2's "admitted E1 methods
in each such root row's fixed E3 body closure", read from the pinned bodies (`javap -c`, JDK 21.0.12.1, kotlin-stdlib 2.4.20):
Integer's `divideUnsigned` and `remainderUnsigned` reach `toUnsignedLong(I)J`, `uintCompare` reaches `Intrinsics.compare(II)I`; the
other edges (`Integer.compare`, `Long.compare`, `Intrinsics.compare(JJ)I`) are no rows. With the rows alone the reading still failed on
six documents (the closures); with them every manifest golden is the text's (2,088 documents, 14,300 entries, 0 failures: the `--deep`
form of check 2). Check 4 has three plants more (19): an M6 row dropped from a caller's `externals`, a closure's row dropped, a
closure edge that is no row listed. Alone: all ok, W18 s, about 27 CPU s; `scripts/gate.sh --prove-reads M3-T3c` passes.

**M12-S4 (reviewer, 2026-11-12; the operator's word of 2026-11-11 for the reviewer's comparisons, pins, judges and power checks).** `--deep` failed on `main` on the eight document goldens (`document/java/document/DocStatic*`, M6-G4): check 5(a) compared the `Funs.lean` that `achates lean` writes with a Lean golden, and a document fixture has none (docs/fixture-format.md section 15; check 1 fails on a file at its path). For a stem under `document/` the module is judged from the manifest golden instead (`tools/doclean.py`): exit 0, the manifest named, the summary's two counts, every ACCEPTED entry's `lean` name a `def` of the module, and no `def` that is not an ACCEPTED entry's or a helper under one. The byte comparison stays for every other stem. The gate part has a seventh sample, `DocStaticRefused` (one modeled, two not emitted), so the reading does not go stale behind `--deep`; a power line runs the judge with another document's manifest and wants its three faults reported.

## The mutual-block bound (C2-T1x reviewer step, 2026-11-27; STATUS.md, "C2-T1x reviewer")

**What failed.** On C2-T1x's goldens check 2 failed on 21 manifests (seven `MutualBound…Past` fixtures under three compilers; two of them in the gate's pick): `line 7: the text gives "lean": "?", the golden has "status": "REJECTED"`. The reading had no rule for the bound of a `mutual` block.

**The texts.** `docs/ownership.md` section 7, "Mutual-block bound (`FIXPOINT_BLOCK`, C2-T1w)"; decisions "C2-T1v", item 2 (b), "C2-T1y", "C2-T1z" and "C2-T1za", item 1: "A method with a function in a block above the bound is rejected with `FIXPOINT_BLOCK`; its detail names the first function and gives n, R, N, Q, P and A. S* is computed again without it, and callers leave by `UNKNOWN_EXTERNAL`." The block is within the bound exactly when J / 16,384 + N / 16,384 + Q / 8,388,608 + P / 1,048,576 + A / 131,072 ≤ 1 (in integers 512 J + 512 N + Q + 8 P + 64 A ≤ 8,388,608, J = nR; equality is accepted). **The goldens follow the texts:** counted from the texts on the writer's text of each of the 45 manifests with the code, every refused block is above the bound with exactly the detail's counts, each of the 465 `mutual` commands the Lean goldens hold is within it, and with the rule the reading gives all 2,328 manifests byte for byte (16,179 entries, 276 of them `REJECTED` with the code).

**What the model reads now** (`tools/Manifests3c.java`, `blocksOf` and `judge`).
- *The count.* The measures are of a block's functions "as the emitter writes them", so the judge counts the emitter's text: for each `mutual … end` command, n, R, s_f, b_f, N_f, a_f and w_f as the paragraph gives them (a step is a body line that is no comment, `else` or `partial_fixpoint`; a pure step is a `let … := …` with no `←`; a qualified or quoted name, a literal and a logical operator are one token), then N, Q, P, A and the comparison in integers. It is the reading of review/C2-T1w's `tools/count.py` (this reviewer's, from the same paragraph), written again in Java. A function's method is the comment over its `def` (`-- <id> (<compiler>)`, or `-- <id> loop|join|outline <n>`). The detail's form (`<first function>: n=…, R=…, N=…, Q=…, P=…, A=…`) is the one the goldens show: the text says what it names and gives, not how it is spelled.
- *The text of a refused block.* The Lean golden holds the blocks of the methods the golden accepts. A block the checker refused is written nowhere, so `run.sh` makes **the writer**: the install with two classes in front of it, compiled from the checkout's `OwnChecker.java` and `BlockCounts.java` with one line changed in each (the refusal left out; the emitter's comparison of a block with the checker's allowance left out), by review/C2-T1w's `tools/plant.py` and that set's two edits. For every manifest the judge reads that carries the code, and for the plants' documents, the writer's `check` and `lean` write the document's model to `-Dwriter=<dir>/<stem>/Funs.lean`. The judge reads no count of the checker; a manifest with the code and no writer's text fails.
- *The rule.* A method with a function in a block above the bound, in either text, is `REJECTED` with `FIXPOINT_BLOCK` and the block's counts (no `at`, no `line`). The prototype then reads the document again with those methods as records outside S*, and its closure gives each caller `UNKNOWN_EXTERNAL` with the callee's id at the call's line. One round, as the text says. A method the reading rejects before the bound whose function is in a written block is a failure.
- *Entries taken as they stand* (`m4Ids`, `m6Ids`: the refused methods of 24 of the 45 documents, those the old reading did not fail on) are still the M4 readers' for everything else, and are judged here for the code: such an entry carries `FIXPOINT_BLOCK` exactly for the blocks above the bound that hold a function of its method, with the count's details, and is then `REJECTED`.
- *What it does not read.* A document fixture (section 15) has no Lean golden, so its accepted blocks are counted only when a writer's text is given for it (none carries the code today). The callers' entries in documents of M4 are review/M4-T2a's (`goldens4.py`, which reads the rule around the count since this step).

**The gate and `--deep`.** The gate judges 500 manifests; the writer runs for those among them with the code (5 today) and for the four documents of the plants (all four among the 5 today). `--deep` runs it for every manifest with the code (45) and asks at least 45 writer's texts, 45 blocks above the bound and 276 refused entries. The judge prints its own line (`blocks: …`) before the summary, and `run.sh` requires the writer's texts read to be exactly those of the manifests with the code among the ones judged, each with a block above the bound.

**Power** (check 4; 23 planted manifests instead of 19, and one check of three documents against a control). A count changed in a refused block's detail, in an entry the reading writes (`MutualBoundWidePast#f0`, ecj) and in one taken as it stands (`MutualBoundCheckedArrPast#a`, javac); a caller's `UNKNOWN_EXTERNAL` naming another callee (`MutualBoundWidePast`, kotlinc); the code in place of a caller's own reason (`MutualBoundExprsOnePast#entry`, javac). Then, three documents judged with their own texts (control: all pass) and with planted ones: no writer's text for a manifest with the code; a writer's text whose `mutual` and `end` lines are gone, so no block is left and the reading accepts the ring's methods where the golden refuses them; and `MutualBoundWideAt`, whose golden accepts a block at the bound, with a Lean text in which each function's call step stands twice, so the reading refuses the methods the golden accepts. The last two show that the verdict is the count's, in both directions, and not the golden's.

**If a later change moves this.** A change of the bound's form, constants or counting rule: `blocksOf` and its comment first, then review/C2-T1w's `count.py` and review/M12-T4's `bound4.py` (the validation's bound, another rule). A change of the two lines the writer's edits replace: the edits here and in review/C2-T1w's `run.sh` (the set fails with "the writer was not made"). A renamed or resized `MutualBoundWide{At,Past}`, `MutualBoundCheckedArrPast` or `MutualBoundExprsOnePast`: the plants' patterns ("the pattern is gone").

**Cost.** Alone in the gate's mode: 55 `ok`, about 40 CPU seconds (about 27 before: the writer's two classes and ten runs).
