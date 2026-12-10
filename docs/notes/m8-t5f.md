# M8-T5f: the listing by provenance; the check reads the schemas' values

Builder, 2026-10-26, lane S1 for the work. From `main` `b7f3cff5e` (`Merge M8-T5e`). Implements `M8-T5:plan/M8-tasks.md`, "M8-T5f", items 1 to 3, by
`M8-T5:docs/notes/m8-t5b-binding.md`, "The check" and "The schemas" as amended at round 2 (decision "M8-T5b", round 2, items 20, 21 and 25). No trusted file
is changed (`lean/AchatesProof/Templates.lean` is read as it is); the files are `scripts/check_statements.lean`, `scripts/check-proof-statements.sh`,
`scripts/proofs-plant.sh` with its stand-in `scripts/proofs-plant/Templates.lean`, `docs/proof-regression.md` and one line of `scripts/gate.sh`'s self-test label.

## 1. The listing by provenance (`scripts/check_statements.lean`)

For every declaration of the named modules, in this order:

1. **A tag decides, whatever the name.** `AchatesProof.templateOf?` is some: a `statement<TAB>name<TAB>template<TAB>fingerprint` line (a proposition or not);
   `AchatesProof.witnessOf?` is some: a `witness<TAB>name<TAB>theorem` line. A declaration with both tags has both lines. A `module` line follows (one per declaration).
2. **An untagged declaration is judged by `Lean.declRangeExt.find? env n`.** None: Lean made it, a `# left out:` line. Some, and `Meta.isProp` of its type:
   `statement<TAB>name<TAB>-<TAB>-` (the shell refuses it for want of a template). Some, and not a proposition: nothing.

`isElaboratorName`, `isRealized`, `isMatcher`, `isMatcherEqName`, `importClosures` and the `eq_<n>` clause are gone: one rule, no name in it. The header line is now
`# check_statements: <n> modules, <m> declarations, <k> without a source range left out`; the shell reads only the prefix `# check_statements: `. The `statement`,
`witness` and `module` lines keep their form (`tests/fixtures/review/M8-T1b/run.sh` reads them whole: ok).

**Measured on Lean v4.34.1** (scratch modules under `build/t5f/`, imported by the listing; reproduced by the plant, below). A command wrote every declaration with a range;
Lean made every declaration without one:

| Written by a command (a range) | Made by Lean (no range, `# left out:`) |
|---|---|
| `theorem`s of any name, `_hidden`, `proof_123`, `match_123`, `eq_5` included; a tagged `achates_theorem` of any name | `f.eq_1`, `f.eq_2`, `f.eq_def`, `f.eq_unfold`, `f.match_1`, `f.match_1.eq_<n>`, `f.match_1.splitter` |
| a structure's projection `S.h` (a proposition when the field is one), an inductive proposition's constructors `P.z`, `P.s` | `f._f`, `f._sunfold`, `f._unsafe_rec`, `_proof_<n>`, `f.induct`, `f.fixpoint_induct` (in the proof's own module too) |
| definitions, instances, abbreviations, structures (not propositions: not listed) | `S.mk.injEq`, `S.mk.inj`, `S.mk.sizeOf_spec`, `_sizeOf_1`, `casesOn`, `rec`, `recOn`, `noConfusion`, `ctorIdx`, `P.below`, `P.brecOn`, `T.ctorElim` |

A scratch module of 121 declarations (a structure with a proposition field, an inductive with six `deriving` handlers, an inductive proposition, a `mutual` pair, a
`termination_by` function, a `partial_fixpoint`, a class, an instance, four theorems) lists exactly the seven propositions a person wrote (`P.s`, `P.z`, `S.h`, `t3`,
`t4`, `thm`, `thm2`) and leaves out the other 83. The limit that `docs/proof-regression.md` recorded at M8-T4b (`f.induct` of a function of the proof's own module was
a statement) is gone: `g.induct` is left out (`build/t5f/src/ReviewM8T5f/Ind.lean`).

**The second opinion's scenario** (`M8-T5:tests/fixtures/review/M8-T7-r2/ReviewHidden.lean`: `_hidden`, `proof_123`, `match_123` by hand and `_vacuous` tagged with
`pre := fun _ => False` and no witness), in a scratch module `ReviewM8T5f.Hidden` under `build/t5f/` with its stand-in model module `ReviewM8T5f.Models.Hidden`.
The listing before this task hid the four; now it lists them, and `check-proof-statements.sh --doc <M8-T5's doc> --listing <it>` refuses each by name, exit 1:

```
REFUSED, statement ReviewM8T5f._hidden has no achates_template attribute: ...
REFUSED, theorem ReviewM8T5f._vacuous has no witness: no declaration has achates_witness_of ReviewM8T5f._vacuous
REFUSED, statement ReviewM8T5f.match_123 has no achates_template attribute: ...
REFUSED, statement ReviewM8T5f.proof_123 has no achates_template attribute: ...
```

(and `usesF`, `usesEq`, two propositions of the same scratch module). `scripts/proofs-plant.sh` has the same scenario as a step (`Hidden.lean` of the plant, with the
plant's own tag command), so the check is run on it every time the plant is.

## 2. The values rule (`scripts/check-proof-statements.sh`, `check_statements.lean --schemas`)

The marker rule of M8-T5d (`copies`) read the text of `Templates.lean`: its closing line was free (reviewer F11) and nothing tied the text to what the library holds.
The values rule reads what the built library holds:

- **The Lean step**, `lake env lean --run scripts/check_statements.lean --schemas <dir>`: imports `AchatesProof.Templates` and writes each entry of
  `AchatesProof.Templates.schemas` to `<dir>/<name>` with `IO.FS.writeBinFile … bytes.toUTF8` (the string's bytes as they are, no newline added) and
  `AchatesProof.Templates.fingerprints` to `<dir>/fingerprints.tsv` (`name<TAB>fingerprint`, one line each, in order). The value is what `elabTheorem` looks up
  (`schemas.lookup k`, `fingerprints.lookup k`), so the `.drop 1` after `r"` and the closing line are in it.
  - **Repeated names.** `schemas.lookup` takes the first entry, so a second entry of a name would be invisible to a reader that keeps one file per name. The step
    writes the k-th entry (k ≥ 2) of a name to `<name>.<k>`; a name has no `.`, so the file names cannot collide. The shell refuses a repeat by name.
  - **What the step refuses itself** (`check_statements: REFUSED, …` on stderr, exit 1, nothing written): a name of an entry that is not a letter followed by letters,
    digits and underscores (a file name or a table line that says something else: `../x`, a name with a tab or a newline), a fingerprint that is not 64 lowercase
    hexadecimal digits. The shell prints these with its own prefix and exits 1. Any other failure of the step is exit 2.
- **The shell** (`values <templates.tsv> <dir>`): for each template of the doc, the file of its name must exist and its `sha256sum` must be the doc's fingerprint; no
  `<name>.<k>` may exist; the table must have exactly one line of the name and it must be `<name><TAB><fingerprint>` of the doc. Every file other than
  `fingerprints.tsv` must be `<name>` or `<name>.<k>` for a name of the doc; every table line must be two fields and of a name of the doc. Refusals are named:
  `template <name>: the built library has no schema of this name`, `…has 2 schemas of this name`, `…the schema that the built library holds has other bytes: SHA-256 <got>,
  the doc's fingerprint is <fp>`, `…the built library's fingerprints has no entry / has 2 entries / entry is <x>, the doc's fingerprint is <fp>`, `schema <file> of the
  built library: the doc has no template of the name <base>`, `fingerprints entry <name> of the built library: the doc has no template of this name`, `<file>: a file of
  the schemas directory that is no schema`, `a line of the built library's fingerprints that is not <name><TAB><fingerprint>`. All are reported in one run.
- **The order** (the design note): the source scan of the suite's files, before any build (a refused tree is not built); `lake build AchatesProof`; the values (a
  refused tree does not build the suite); the suite's build and the listing. `build/proof-schemas/` is cleared before the Lean step so that no old file is read.
- **A doc with no template has no values to compare and the step is not run.** The doc on `main` is empty (`proof-templates.md`: "Empty in v1"), while the library
  already holds four schemas; the step run against that doc would refuse four "entries the doc lacks" and the gate's `proofs` step would be red on `main`. This is
  what the marker rule did too (`[ -s "$1" ] || return 0`), and it loses nothing: with no template in the doc every statement is refused for its template anyway. The
  acceptance command therefore names the branch's doc (`git show M8-T5:docs/promise/proof-templates.md`); on that doc the check on the checkout is exit 0.
- **`--schemas DIR`** reads a directory instead of running the Lean step, as `--listing` does for the listing (the self-test needs no Lake build). With `--listing`
  and no `--schemas` the step runs for real.
- **With no module under `lean/ProofRegression/`** the values step still runs (the doc's templates are held to the library whether or not a statement exists), and then
  the check ends "ok (no module …)". `lake build AchatesProof` in a gate's second run is a no-op (about 0.7 s for the whole check on the checkout, measured).

## 3. The plant (`scripts/proofs-plant.sh`)

The stand-in `scripts/proofs-plant/Templates.lean` now defines `AchatesProof.Templates.schemas` and `.fingerprints` (the real names), with `@FP@` for the fingerprint, which
the plant writes in with `sed` when it copies the file (`install_templates`; the copy is made after the doc's fingerprint is known). The M8-T5d steps (a changed byte
and a missing copy, refused before any build) are replaced by four faults made in the stand-in's source, each followed by the check, which builds the plant's library and
refuses by name before the suite is built (no `build/check-statements.log`): a trailing space in the schema; **`.drop 1` changed to `.drop 0` in the closing line of the
expression** (the byte the marker rule left free: refused naming `exnFree`, with the SHA-256 and the doc's fingerprint); the entry renamed `exnFreeX` (no schema of the
doc's name, one the doc lacks); the table's value changed. Then the library restored. The plant run on this branch: 33 steps ok and the final line, 4 m 19 s (the two hidden-names steps are
lines 25 and 26 of its log).

## 4. `--self-test`

The copies' cases are replaced by the values' (a changed byte in each schema alone and in both, a trailing newline missing, a leading newline, a missing schema, a directory
in its place, an extra schema, a repeated name, a repeat of a name the doc lacks, a file that is no schema, a hidden file; a table value that differs, a missing line, a
repeated line, a line the doc lacks, a line of one, three and no fields, carriage returns; all the faults of one set named; the set restored; no table; no schema
directory), the source-before-values order and the values-before-suite order (a tree with no lakefile reaches Lake, exit 2, only with good values), a doc with no template
reading no schemas, and the provenance cases (a tagged statement of an internal-looking name with and without its witness, three hand-written propositions under names
that look like Lean's, each refused by name). Each rule was run removed in a copy of the script (`build/mut/`, 12 mutations: the byte comparison, the missing-schema,
repeat, extra-file, table-value, table-repeat, table-missing, table-extra and table-field rules, the no-template skip, and the order of source and values): every
one fails the self-test.
