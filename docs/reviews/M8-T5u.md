status: approved

Diff range: `main...M8-T5u` (base `8110adfb8`; implementation `8a506a294`,
census import repair `2f17d7651`). Role: builder-trusted.
Review before merge: `ops/finish -r M8-T5u`.

Implements `M8-T5:plan/M8-tasks.md`, M8-T5u, and decision "M8-T5b",
round 10, items 97, 98 (i), 99 and 104, at `055cd0ab65`.
Design: `M8-T5:docs/notes/m8-t5b-binding.md`, "The verdict in Lean and the
encoded listing (round 10)". PLAN.md §4 D7 and §8 place this proof support
in `AchatesProof`; `plan/M8.md` tasks 1, 2 and 4 give its scope.

`Templates.moduleOf` returns the declaring module by Lean's imported module
index, or `env.mainModule` for local declarations. Pure `checkBindings`
checks only the supplied names, which the caller must have accepted with
`verify` in the same environment. Each statement needs a verified witness
with exactly its stored `Name` and declaring module; each witness needs its
verified statement in that module. Failures follow input order, with the
specified reasons. Printing names affects explanations only.

Per-declaration verification, commands, schemas, fingerprints and scripts are
unchanged. The listing integration belongs to M8-T5v. The tests call `verify`
on every supplied declaration and cover missing witnesses, two witnesses,
absent targets, exact target identity, quoted names containing tabs/newlines,
module lookup, and both orders of cross-module failures. The second module
reuses the statement's namespace to distinguish namespace from declaring
module. Both test modules are imported by `ScanTest` for its existing census.

Validation:

- Library build: exit 0, 68 jobs, both guarded test modules passed.
- Branch `make proofs`: exit 0 (main's suite is still an empty root).
- Three-prover snapshot `make proofs`: exit 0; 39 files admitted, 12 statements,
  12 witnesses, 24 verified, 0 refused. Direct snapshot call to the new API:
  12 statements, 12 witnesses, 0 binding failures. Probes have no file/process IO.
- Full gate on `8a506a294`: failed at M8-T5n's import census, which exposed
  the missing imports of the two new test modules in `ScanTest`. Wall 231.2 s,
  judged CPU 888.8 of 2400 s; Gradle, M3-T13a and generated-code build cancelled.
- After the two-import repair, the full unchanged M8-T5n reviewer set passes
  (Leaf, Census, collide, BuildConfig, overall ok). No fixture or comparison
  was edited.
- Repaired-tree acceptance rechecked on `fe49d48ba`: library and branch proofs
  pass; the same three-prover snapshot has 12 statements, 12 witnesses,
  24 verified, 0 refused, and 0 binding failures.
- Resumed foreground lane-T gate: **over budget only, counted**. All 178 step
  rows ok (72 memoized), all 152 review sets passed; no cap, cancellation or
  wall-limit stop. Wall 1577.4 s, judged CPU 5838.3 of 2400 s; proofs, M8-T5n,
  Gradle and the generated-code build all passed. The gate is not rerun.
- Completion `make t0`: exit 0, wall 5.7 s, judged CPU 7.0 of 240 s.

Builder acceptance is complete; M8-T5u is under "Done this milestone".
Review is requested before merge. Full evidence, reproduction commands,
revisions and raw-log hashes: `docs/notes/m8-t5u.md`; tables:
`docs/notes/m8-t5u/gate-first-table.txt` and
`docs/notes/m8-t5u/gate-resumed-table.txt`.

## Round 1 (reviewer, 2026-10-28, on `fbe83396d`; implementation `8a506a294`, census repair `2f17d7651`): approved

**Property.** From branch M8-T5's `plan/M8-tasks.md`, M8-T5u, item 1, and decision "M8-T5b", round 10, item 98 (i).
`checkBindings env verified`, over declarations `verify` accepted in `env`, returns one pair per failing entry, in the
order of `verified`:
- a statement fails unless an entry carries `achates_witness_of` whose `theoremName` is that statement (`Name`
  equality) and is declared in the statement's module;
- a witness fails unless its `theoremName` is an entry that carries the template tag and is declared in the witness's
  module.

The module is `moduleOf`: the name at `env.getModuleIdxFor?`'s index, or `env.mainModule` for none. The two sentences
are the task's, with names by `Name.toString`. No printed name, namespace or prefix of a module's name decides anything.

**Verdict.** The diff does what item 1 says. Both halves of `checkBindings` read only the two tags, `Name` equality and
`moduleOf`, and the text appears only in the reasons. The `else if` gives a declaration carrying both tags one half
only, but `verify` refuses such a declaration (`Templates.lean` 394), so no verified list holds one. `moduleOf` is the
listing program's own function (`scripts/check_statements.lean` 103), made public in the library. The tests cover item
2's cases.
- No filed fixture fails on the branch.
- The diff touches no golden, no `docs/promise/**` and no `assumes` word.
- The builder's gate counts under CLAUDE.md: all 178 rows ok, all 152 sets passed, over budget only, nothing cancelled
  or stopped at the limit (`docs/notes/m8-t5u/gate-resumed-table.txt`, checked row by row).
- Since `fe49d48ba`, the gated tree, only STATUS, the note, the table and this file changed.
- `git merge-tree` of `main` (now `01334942e`, `Merge M8-T5w`) and the branch is clean.

**Fixtures filed** (all pass on `fbe83396d`): a new set, **`tests/fixtures/review/M8-T5u/`**. `run.sh` takes about 5 s
and 5 CPU s. It has no wall-clock limit, so it is not a timed set. `reads`: `lean`, `scripts/lake.sh`.
- `run.sh` starts with the check line, builds `AchatesProof` and compiles the set's modules through `scripts/lake.sh env
  lean`. Any message fails the set.
- `lean/ReviewM8T5u/A.lean` holds the statements.
  - The pair `s`.
  - Twins that print alike: `«x.y»` (witnessed) and `x.y` are one text under `Name.toString (escape := false)`; `«p q»`
    (witnessed), `«p<TAB>q»` and `«p<LF>q»` are one text after the old listing's `oneLine`.
  - `onlyB`, witnessed only in other modules.
- `B.lean` is a second module.
  - It holds witnesses of `A.s` and `A.onlyB`, declared in `A`'s namespace, and its own pair `t`.
  - While it is elaborated, its guard checks the local path: `moduleOf` gives the main module, a local witness of an
    imported statement gives both pairs, and the local pair gives none.
- `A/Sub.lean` is a module named under `ReviewM8T5u.A`, with witnesses of `A.s` and `A.onlyB`.
- `Check.lean` checks the following.
  - `moduleOf` for imported, private and core names, and for an absent name.
  - 15 named cases, with the pairs written from the task's sentences.
  - 1400 generated lists: every list of one to three of 16 names, in order and reversed; the 16 without each one; eight
    strides. Each is compared with a reference reading that takes modules by `getModuleIdxFor?` alone.
- `tools/plants.sh` (not run by `run.sh`) plants 15 mutants of `Templates.lean`; all 15 rows ok (104 s).
  - The null edit passes everywhere.
  - Three mutants pass the builder's `TemplateBindingChecks` and `TemplateBindingModuleChecks` and fail this set:
    - names compared by `toString (escape := false)`;
    - names compared after blanking tabs and line breaks;
    - modules compared by `isPrefixOf`.
  - Ten fail both the builder's modules and this set. They drop either module test, compare by `getRoot` or by
    namespace, use `.anonymous` for the main module, put statements first, take witnesses from the whole environment,
    let a witness of an absent statement through, unescape the reason, or keep the first pair only.
  - One mutant gives a repeated entry a single pair (`dedupPairs`, O1). It passes everywhere: nothing pins that case.

  These are gaps in the builder's tests, not defects: the code under review compares `Name`s and module names exactly.
  The set closes the gaps.
- `tools/snapshot.sh <repo root> <snapshot>` (not run by `run.sh`) was run on the builder's
  `build/m8-t5u-resumed-snapshot` (the three provers at `9d034924e`, `132a3b71e` and `c8f261e6e`, and this branch's
  `Templates.lean`, byte-equal). It adds a second witness of each of the twelve statements in a module of its own,
  `RvSnap.Cross`. All 63 lists agree with the reference reading:
  - the suite alone gives no pair;
  - the suite plus the cross witnesses gives 12 pairs;
  - the statements with only the cross witnesses give 24.
- `scripts/gate.sh --prove-reads M8-T5u`: passes with only what it declares (51 s).

### What I tried that did not break it

- **Name identity.** The tests above use distinct declarations that print as one text, unescaped or blanked. In each
  case the witness of one name never supplies its twin. `achates_theorem` refuses names whose `toString` does not
  round-trip (`nameText`), so on statement names `Name.toString` is injective. A comparison by the escaped text would
  therefore be equivalent to the code on every input `verify` admits; only the lossy forms differ.
- **Module identity.** The cases include:
  - a witness in the statement's namespace in another module;
  - a module named under the statement's module (`A.Sub`);
  - a module sharing the root (`B`);
  - private names, and `Init` names;
  - the local path while a module is elaborated.

  All agree with the module index.
- **The precondition.** Every list in the named cases, and the 16-name universe of the generated lists, is accepted by
  `verify` first. The builder's tests do the same (`expectBindings`).
- **Order and multiplicity.** Interleavings and strides. Each failing entry gets exactly one pair, in list order.
- **The listing in the meantime.** The new test modules are in the library that `make proofs` audits. They add `axiom`
  records for `expectBindings`, `witnessesOf`, `missingWitness` and `missingStatement`. Their tab and newline names use
  no axiom, so no record carries a raw tab or newline. Every record of the branch's `build/proofs/listing.txt` has its
  three fields (checked with awk). This matters until M8-T5v encodes the fields.
- **The builder's acceptance.**
  - `scripts/lake.sh build AchatesProof` ok (68 jobs).
  - The builder's `SnapshotBindings.lean` result is consistent with `tools/snapshot.sh`.
- **The gate.** I did not run `make gate`. The builder's gate is complete and counts, as above. This round adds a 5 s
  plain set whose declaration is proven alone.

### Observations (not findings)

- **O1. A name listed twice.** `checkBindings env #[d, d]` gives two pairs for a failing `d`, one per entry. The task
  says "one pair per failing declaration". The listing passes each constant once (one fold over `env.constants`), so
  the case does not arise there. If it did, M8-T5v's reader would refuse the second `refused` record of one
  declaration (exit 2), which still refuses. Neither reading is pinned (`tools/plants.py`, `dedupPairs`).
- **O2. Lean merges same-name theorems on import** (`Lean/Environment.lean`, `subsumesInfo` and `finalizeImport`, lines
  2268 to 2343 of v4.34.1). When two imported modules declare a theorem with one name and one type, there is no import
  error. The later module's `ConstantInfo` replaces the earlier one, while `const2ModIdx` keeps the first module, so
  both tags and `moduleOf` answer for the first module.
  - Generated witness names (`achatesWitness_<n>` from `mkUnusedBaseName`) are numbered by each module's own
    environment. Two sibling modules that write witnesses in one namespace can therefore produce the same name with
    the same type.
  - Measured here: `B` and `A.Sub`, both in `ReviewM8T5u.A`, both wrote `ReviewM8T5u.A.achatesWitness_3` and `_4`.
    An importer of both saw only `B`'s witnesses; `A.Sub`'s two tags vanished silently. The set therefore gives
    `A.Sub` a namespace of its own.
  - For `checkBindings` this can only remove a witness, so it fails closed: the other module's statement reads "has no
    witness". It is not this diff's. It may deserve a sentence where the listing's counts are stated (M8-T5v, or the
    promise text).
- **O3. `moduleOf`'s none branch, as the task defines it.** Plain `lean -R` will elaborate a file whose main module has
  the name of a module the file imports; Lean 4.34 does not refuse it. A local witness there binds to the imported
  statement of that name (measured: `checkBindings` gave `#[]`). This cannot happen in the listing: every suite
  declaration is imported there, and Lake gives each module one name and refuses an import cycle. Only a caller inside
  elaboration, such as the tests, sees the branch. It is the spec's definition, not a defect of the diff.
