status: approved

# Review: M5-F3b-f1 — retain every document component in CLI derivations (the reviewer step)

**Branch** `M5-F3b-f1` at `3b92e0cf`, range `main...M5-F3b-f1` (base `ce3c3b6c`, which is still `main`; repair `e9352204`, planting record
`4cc7a134`). Under review: `frontend/cli` `DocumentDerivation` (new), its two uses in `IrRewrites`, `PackagePlan.mergedDocument`,
`ExtractionMemo.OWN_CLASSES`, and their tests. Spec: `plan/M5-tasks.md` M5-T6a (steps 1 and 2, the stop rule); `docs/notes/mutation.md`
("The entries and the hook", "IR rewrites"); `docs/ir-spec.md` 2.1, 2.6, 2.7 and 9a (V-CST-1, V-STATIC-1), V-LOC-1 and V-CLS-2;
PLAN 10.3 (content keys). The builder's request is kept below the verdict.

**Plainly, for M5-T6a: nothing here can stop its run or spoil a verdict in it.**
- The 45 documents that stopped step 2's first line now pass every rewrite: each of the six, applied to every golden IR document with
  constants and then written, checked and emitted as `achates diff` does, gives a valid document with its classes, constants and
  `Consts.lean` unchanged (0 failures of 270). Over all 1,869 golden documents, the six give 0 failures.
- No package of the run changes. On this tree no run of a directory is all-constant, and a run that mixes a member with constants and one
  without was refused before and is refused now. So every pack and every single is what it was, byte for byte. Only the pack memo's code
  identity moves, so a pack is computed once more, with the same result.
- No stored result made before this change is read: extraction and pack memo entries are keyed on the helper's bytes, rewrite runs keep
  no extraction memo, and the mutation verdict key moves with `frontend/cli`. Steps 1 and 2 will count "0 of 2" and "0 of 137" from the memo, as the plan
  expects.
- The builder's eight planting checks run RunCatalog's own `oneRewrite` functions at `diff:smoke`, the suite M5-T6a runs first.
- The structurer's list API fails closed, and no production path uses it.
- The one thing this review adds to the run is `review/M5-F3b-f1`, about 5 CPU s in a gate.

**The property.** The document that an IR rewrite hands to the run is valid, and it differs from the lifter's by the places applied and nothing else.
Its classes and constants, and so its `Consts.lean`, are the lifter's, so the candidate check and the run see the same tables and a
mutant's verdict is its rewrite's. A rewritten document that the validator refuses is "N error(s) before any run", which RunCatalog
judges a harness error, a stop of M5-T6a. A pack holds every member's constants in 2.7's order (UTF-8 bytes of class, name and descriptor). Two
members that disagree on a constant make no pack, and each is then its own package, as before.

## Fixtures filed

`tests/fixtures/review/M5-F3b-f1/` (`run.sh`, `reads`, `README.md`, `tools/Tables.java`, `tools/Derive.java`). **All ok on the branch:
25 checks, W 3.5 s, 4.9 CPU s alone (load 0.6); `scripts/gate.sh --prove-reads M5-F3b-f1` passes** with only what it declares (`cli`,
`versions.toml`, `tests/fixtures/expected/ir`).
- **The real path.** `Tables` (javac) goes through `GoldenIr.generated`, which is `achates diff`'s extraction order: lift, `Rewrites.ir`,
  `IrWriter.write`, `OwnChecker.check` of the bytes, `LeanEmitter.emit`. It has a static table `T`, an object class `Box` and a place of
  each rewrite, and runs under each of the six rewrites. Every rewrite plants at least one place (break-outer 2, continue-as-break 1,
  drop-else 1, swap-arms 10, cmp-strict 9, fallthrough-break 1), and every result is valid with its classes and constants kept. The documents {f, g} and {f, g, h} are the
  composition case of N1.
- **The 45 golden documents with constants**, each under each rewrite, then write, check and emit, keeping classes, constants and
  `Consts.lean`. Places today: swap-arms 39, cmp-strict 36, the other four 0.
- **The merge.** Class names whose UTF-16 order is not their UTF-8 order (U+FFFD and U+10000), two keys that differ in the descriptor
  alone (`N:I`, `N:J`), and both member orders give one valid document, three constants in byte order, and a pack (`mergedModules`
  not null). Two values of one key give no document and no pack.
- **Planted and caught** (`DERIVE_FIRST`, compiled against the install's jars): `main`'s `IrRewrites` and `PackagePlan`, which is the stop of
  M5-T6a, give 23 FAIL; that includes 270 golden failures, 45 × 6, all V-STATIC-1. `withMethods` without constants gives 19, without
  classes 6 (`Box`'s record, V-CLS-2). The merge ordered by `String.compareTo` gives 3, keyed without the descriptor 3, and without the
  conflict check 1.

No filed check fails on the branch. No golden changed, `docs/promise/**` is untouched, and no `assumes` word is new. No trusted source,
fixture, catalog entry or patch is in the diff (`git diff --stat main...M5-F3b-f1`).

## The five questions

**(1) A rewritten document is the rewrite and nothing else, and the candidate check sees the run's document.**
- Both sites now build the document from `doc.classes()` and `doc.constants()`. `extractWork` and `generated` validate the same
  in-memory document they emit, in `OwnChecker.check(bytes)` and in `LeanEmitter.emit`.
- The candidate check replaces one method at a time, while V-CST-1 ("a record no method reads") and V-CLS-2 are rules of the whole
  document. Of the six rewrites, only drop-else removes code. On a lifted document it cannot remove the last read of a constant without
  breaking the method alone. The lifter reads every `getstatic` into a temp of its own, assigned at that one site, so the drop leaves the
  temp never assigned (V-LOC-1). Rewrites never remove `locals`, so no class stops being named either.
  - I tried an else-only read in two methods, a ternary merge (`s0`, V-USE-2), and a read into a source local that is assigned before the
    `if` (the lifter still goes through `t<n>`). Each place is skipped, and the document stays valid. That is `drop-else on f, g` in the set.
  - A hand-written document can do it; that is N1.
- Through the real path, `Consts.lean` is unchanged wherever a place applies, so a catch is in `Funs.lean`, the rewrite's own text. The
  differential unit key (the member's own Lean and manifest) of a unit with no place equals the control's, so its result is the
  control's.

**(2) The merge.**
- Disagreement on a key (a value, or an array tree) gives `null`, and the members stay apart. A name with two descriptors is two keys,
  and the emitter's names (`«#constants».f_<hex class>_<hex name>_<hex descriptor>`) are distinct. Each member's constants are exactly
  its reads (V-CST-1), so the union is exactly the union of reads.
- The order is UTF-8 bytes by component; a `String.compareTo` order would be refused by the validator, and the set has that plant.
- Packs that were accepted before do not change:
  - A run with no member that has constants gives the identical document: the same methods, sort and classes, and empty constants.
  - A run with a member that has constants was refused before, by V-STATIC-1 in `OwnChecker.check` of the merged document. Now it is
    refused when it is mixed: the member without constants carries the line "Consts is empty in M1", which the merged `Consts.lean` does
    not have, so `sameText` fails.
  - Checked on goldens:
    - `StackPop` + `StaticClinitNullRow`: no pack, before and after.
    - `StaticClinitNullRow` + `StaticTableRead`, `StaticTableRead` + `StaticTableByte`, and `StaticTableByte` + `StaticTableLong`: no
      pack before, a pack now.
  - `achates fixtures lean` on the branch writes 46 packs, and none holds a constant. So the layout, names and modules are `main`'s.
    Goldens are per fixture and unchanged (the gate's golden step).
- An all-constant pack is new on a future tree. I elaborated one, the four `Static*` members above with 6 constants, with
  `lake env lean`: Types, Consts and Funs build. A planted duplicate definition fails.

**(3) ExtractionMemo.**
- `identity()` hashes the bytes of each class in `OWN_CLASSES` and its nest members. `DocumentDerivation` is listed (the lambdas are in
  its own bytes), and `PackagePlan`'s bytes changed too. So no extraction or `keptMerge` entry from before is read, and a later change
  to the helper moves the key.
- `IrRewrites` is not in `OWN_CLASSES`, and need not be: `ExtractionMemo.of` returns `null` when a rewrite is active, and
  `PackagePlan.plan` uses no memo then.
- The differential's unit key does not read the helper. The unit is the member's own Lean and manifest (decision M2-T9), and `sameText`
  holds that text in any pack.

**(4) The eight planting checks.**
- `PlantingProbe` sets `RunCatalog.root`, `scratch` and `keep`, parses the real catalog entry, and calls `copyLean`,
  `diff(dir, "smoke", 4, mutantDiff([--ir-rewrite|--lean-rewrite, name, --rewrite-report, report]))`, `matched` and `judge`. That is
  `oneRewrite`'s body for its first suite: every rewrite entry's `caught_by` is "diff:smoke, then diff:quick", and quick runs only when
  smoke survives.
- The differences are jobs 4 (M5-T6a: 2 and 1), a fresh scratch, and no control. None of them changes the extraction, and a caught entry
  never reaches quick.
- The child line is RunCatalog's (`ACHATES_NO_REBUILD=1`, `--built`, `--cache`, `--mutation-rows`, `--stop-at-first-mismatch`). It is
  the path, not a look-alike.
- My in-process sweep covers the same step before any run, for all six IR rewrites over every fixture document.

**(5) The structurer's list API** (`Structurer.java:56`).
- Confirmed: `structure(List, List)` builds a document without constants and validates it (`Structurer.validate`), so a static read is
  `StructureFailure` V-STATIC-1. It is a refusal, never an accepted document. The builder's probe prints exactly that.
- No production caller: `Lifting.document` calls `Lifter.liftDocument(…, Structurer::structure)`, which resolves to the single-method
  overload, and the lifter assembles `world.constants.records(methods)` itself (`Lifter.java:225`). The list API's only callers are
  module tests and `review/M4-T1a`.
- There are two more constantless constructions in trusted code; both fail closed and no production path uses either (N2).

## Notes for the architect

- **N1, V-CST-1 and the per-method candidate check.**
  - `IrRewrites.valid` replaces one method at a time, but "constant is read by no lifted method" is a rule of the whole document.
  - Hand-written IR shows the gap (`build/review-probes/m5f3bf1/p/N1.java`, not filed). Two methods each read `p.S.T` straight into a
    local `a` that is also assigned before the `if`, only in the `else`. drop-else: `f` alone, places 0 (the place would leave T
    unread); `f` and `g`, places 2, and the result fails `V-CST-1 /constants/0: constant is read by no lifted method`.
  - The lifter never writes that shape (each `getstatic` has its own temp; see (1)), so no run can meet it today. If the lifter ever
    starts reading a `getstatic` straight into a source local, the set's `drop-else on f, g` fails.
  - The fix that keeps mutation.md's rule ("nothing else of the document changes") is to validate each candidate against the document
    as rewritten so far (`out`), not `doc.methods()`.
- **N2, constantless documents in trusted code.** Besides `Structurer.java:56`:
  - `Lifter.java:117` (`lift`, the M1 straight-line API, which validates; no production caller).
  - `Lifter.java:538` (`culprit`, which builds one-method documents only to name the method in a `LiftFailure` that is thrown anyway).
    With a static read it can blame a method that reads a static instead of the true culprit. Message only.
- **N3, all-constant packs.** They are new territory for a later tree; none exists in this one. The gate's quick differential reads unit
  results keyed by the member's own text, so a new pack is first built and run by a cold cache (a mutation control, or `GATE_FRESH`).
  The elaboration above is the only run of one so far.

No gate (as the request says: the builder's gate is recorded and the operator's merge gate follows). The set alone and its reads proof
are above. Probes and scratch: `build/rv-f3bf1/`, `build/review-probes/m5f3bf1/`.

## The request (the builder's, as written)

Diff range: `main...M5-F3b-f1` (base `ce3c3b6c`; code repair `e9352204`,
planting acceptance `4cc7a134`; final record commit follows).

Implements `plan/M5-tasks.md`, M5-T6a steps 1 and 2's runner-harness-error
follow-up; the person's M5-F3b-f1 instructions; PLAN 10.3 items 1–3
(complete content-keyed caching); document members of `docs/ir-spec.md`
2.1, 2.6 and 2.7; the rewrite contract in `docs/notes/mutation.md`.

The six IR rewrites previously rebuilt documents without extracted
constants, causing static-table fixtures to fail V-STATIC-1 before any
run. `DocumentDerivation.withMethods` now carries the original classes
and constants in both candidate validation and the returned result.
PackagePlan's document merge uses the same helper class: union classes
and constants, compare duplicate definitions in full, reject conflicting
definitions via the existing separate-package fallback, and sort exact
constant triples by UTF-8 class/name/descriptor. ExtractionMemo's explicit
CLI code dependency list includes the helper, with its strict list test
updated, so future helper changes invalidate affected cached results.

New module coverage walks every Ir.Document record component and fails
for an unknown component even if a compatibility constructor supplies an
empty default; it checks copying and the PackagePlan merge with nonempty
original components. A static-table document passes through every IR
rewrite with an actual planted place, preserved constants/classes/static
read, and a valid result. Package tests exercise constant union, duplicate
agreement, two same-name fields of different types, canonical order,
valid emission and conflicting-value refusal.

The constructor audit and two reproducible Java programs are in
`docs/notes/m5-f3b-f1.md` and its sibling directory. The trusted structurer's
list API lacks a constants input and fails a static-read program; recorded
under STATUS's Needs a human. CLI production uses the single-method API
and the lifter assembles constants afterward. No trusted source, fixture,
expected file, catalog or mutation patch changes.

Validation: 27/27 focused regressions and 17/17 cache tests pass; all
eight smoke planting paths run sequentially through RunCatalog's actual
scratch/diff/matching/judgement code, each caught with zero differential
errors and no `error(s) before any run`. No controls, catalog mutate run
or mutation verdict memo writes. Runner self-test passes. One foreground
gate counts under the budget-only rule: all 100 checks and 78 reviews
pass, no cap/limit failure, W 756.8 s, C/f 2589.3/2400 CPU s, Q 4, f 1.00;
raw exit 2, not rerun. Differential 14,122/14,122, zero mismatches/errors;
evidence 12,168/12,168, all 1,869 stored results equal; conformance 125
operations pass. Full lines, counts, timings and gate table: docs/runs/M5.md,
section M5-F3b-f1. Normal T0/commit hook remains enabled.
