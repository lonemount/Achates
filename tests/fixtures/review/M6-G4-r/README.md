# review/M6-G4-r: rounds 2 and 3 on the code of M6-G4, replayed by role onto `main`

The reviewer's set for M6-G4-r's rounds 2 and 3 on the code (`docs/reviews/M6-G4-r.md`, "Round 2 on the code" and "Round 3 on the
code"; decision "M6-G4-merge";
`plan/M6-tasks.md`, "M6-G4 · merged by replay", R6). It sits beside `review/M6-G4`, round 1's set, which stays as it is and passes on
this branch. No file here carries the fixture marker: the plants, the probes and the expected lint lines are the reviewer's own.

**The property.** A document fixture's document is read by DF2's reader, `DocumentInput.read`, only in the build and inside the
extraction unit (`GoldenIr.unit`'s catch). Under a planted component, every refusal of that reader inside the unit is a decided failure
of the unit: `manifest-failed` for DF2 (a) to (d) and (f), `document-mismatch` for (e), never an internal error. That is round 1's F1
(`docs/reviews/M6-G4.md`), the M6-G4 note's DF5 item 2 ("whatever reader refuses: the build's, or a planted one"), and
`docs/fixture-format.md` section 15 ("A document refusal or checker limit is `manifest-failed`"). The format cites the document kind's
own section, which is 15 on `main`: section 14 is M6-G3's stop fixtures.

## The checks (`run.sh [<repo root>]`, about 42 CPU s alone, no wall-clock limit)

1. **F1 (round 2): a method id with no class.** The control CLI builds `tests/fixtures/java/document/DocStaticAlias.ir` into a scratch
   directory, and its dump must be the two goldens. Four planted IR readers, each a copy of `IrReader` with one exact text replaced
   (`tools/plants.py`) and put first on the install's class path, then dump that build:
   - P6 `p6-id-no-class` reads each method id without its class (`document.S#f()V` as `f()V`);
   - P6b `p6b-id-hash-dot` reads the id's `#` as `.` (`document.S#f()V` as `document.S.f()V`);
   - P6c `p6c-id-null` gives each method a null id;
   - P6d `p6d-holder-null` gives each field key, a constant's holder among them, a null class.

   The compiler stays `javac`, so DF2 (c), "the class of every method id and of every constant record is in the directory's package,
   `document`", is the first check that meets them. Each unit's part must be `manifest-failed` (or `document-mismatch`); on P6,
   `evidence --mutation-rows` must also close `fail` (evidence reads the same unit's outcome, so it runs once). These are
   `review/M6-G4`'s P1 and P2 kind: a reader below the real `DocumentInput.read`, whose output DF2's own checks must refuse.
2. **F2 (round 2): the format's citations.** In `docs/fixture-format.md`, every line before section 14's heading that names the
   document kind (a document fixture or part, or the checker documents) and cites section 14 or 15 cites 15.
3. **M6-G3's `stop` and `entry` on a `.ir` file** (`tools/probes.py`, a scratch root of four `.ir` files): `stop` with no method part
   is `stop-extension` at its line; `stop` with a method part is that and `stop-method`; `entry` without `stop` is
   `entry-without-stop`; the control lints. Pinned in `expected/lint.txt`. This one passes on the branch: the two kinds share no header
   field (the M6-G4 note, section 11), and `Fixture.kind()` never reads a `.ir` file as a stop.
4. **F1 (round 3): a constant with no key, or no document.** Round 2's F1 one step earlier, after the repair `ac2f315e3`. The control
   CLI also builds `DocStaticTypes.ir`, which holds the documents' only two scalar constants. Three more planted readers dump:
   - P9 `p9-array-key-null` gives each array constant no key (null), on `DocStaticAlias.ir`;
   - P9s `p9s-scalar-key-null` gives each scalar constant no key, on `DocStaticTypes.ir`;
   - P10 `p10-document-null` returns no document (null), the usual `return null` mutant, on `DocStaticAlias.ir`.

   A constant with no key has no holder, so none in package `document` (DF2 (c)), and with no document no check has anything to
   accept. Each unit's part must be `manifest-failed` (or `document-mismatch`). On P10, evidence must close `fail`, and a
   `fixtures build` with the planted reader first must report the fixture's `document` build error (`<file>:1: document: ...`,
   `1 error(s)`), not end on an uncaught exception: at the build, too, a DF2 refusal is a build error.

## The files

| File | What |
|---|---|
| `run.sh` | the four checks; exit 0 when each passes |
| `reads` | what the set reads (`scripts/gate.sh --prove-reads M6-G4-r`) |
| `tools/plants.py` | P6 to P6d (round 2), P9, P9s and P10 (round 3): exact-text plants of `frontend/ir/.../IrReader.java`; a text that does not occur once fails the set |
| `tools/probes.py` | check 3's scratch root and the normalizer of the lint's error lines |
| `expected/lint.txt` | check 3's four error lines |

## On the branch at round 2

Checks 1 and 2 are red on `M6-G4-r` at `2f59c0b02` (the findings). P6 and P6b give
`internal-error: document: java.lang.StringIndexOutOfBoundsException at achates.cli.DocumentInput.read: Range [0, -1) ...`, P6c a
`NullPointerException` at `achates.cli.DocumentInput.read` and P6d one at `achates.cli.DocumentInput.inPackage`; on P6 evidence closes
`error` (a frame of no trusted component: `PartFailures` reads `error`, `RunCatalog` F4). Lines 42 and 364 of
`docs/fixture-format.md` cite section 14 for the document kind. With a scratch copy of `DocumentInput` first on the class path, whose
(c) refuses a null id, an id with no `#` and a null holder, each plant gives `manifest-failed: document: document fixture: every class
belongs to package document`, evidence closes `fail` on P6, and the control's two files are still its goldens. With the two citations
read as 15, check 2 passes.

## On the branch at round 3

Checks 1 to 3 pass on `M6-G4-r` at `a39960ce9` (the request `1c9814a3f` with `main` `32b473402` merged): the repair `ac2f315e3`
closes P6 to P6d and the two citations. Check 4 is red (5 FAIL lines). P9 and P9s give `internal-error: document:
java.lang.NullPointerException at achates.cli.DocumentInput.read: Cannot invoke "achates.ir.Ir$FieldKey.className()" because the
return value of "achates.ir.Ir$Constant.key()" is null`; P10 gives one where `"doc" is null`, and on P10 evidence closes `error` and
the build ends on the uncaught `NullPointerException` (exit 1, no build error line). On `tests/fixtures/java/spec/Arith.java` the same
P10 reader ends inside `achates.own.OwnChecker.run`, a trusted frame, and evidence closes `fail`. With a scratch copy of
`DocumentInput` first on the class path that refuses a null document and reads a null key as no holder, P9, P9s and P10 give
`manifest-failed: document: document fixture: every class belongs to package document`, evidence closes `fail` on each, the build
with P10 reports `DocStaticAlias.ir:1: document: ...` with `1 error(s)`, and both controls' dumps are still their goldens.
