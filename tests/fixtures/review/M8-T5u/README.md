# Review fixtures: M8-T5u

`lean/AchatesProof/Templates.lean` on branch `M8-T5u` (implementation `8a506a294`): `AchatesProof.Templates.moduleOf`
and `AchatesProof.Templates.checkBindings`, the witness binding decided in Lean over the declarations `verify` accepted
(branch M8-T5's `plan/M8-tasks.md`, M8-T5u, item 1; decision "M8-T5b", round 10, item 98 (i)).

**Property.** `checkBindings env verified`, over declarations `verify` accepted in `env`, gives one pair per failing
entry, in the order of `verified`:
- a statement fails unless an entry carries `achates_witness_of` with exactly its `Name` and is declared in its module;
- a witness fails unless its theorem is an entry carrying the template tag and declared in its module.

The pairs read `theorem <d> has no witness: no verified declaration of its module carries achates_witness_of <d>` and
`witness <w> names <t>, which is no verified statement of its module`, the names by `Name.toString`. A declaration's
module is `moduleOf`: the module index's name, or the main module when there is no index. A namespace, a printed name
or a prefix of a module's name never decides.

`run.sh [<repo root>]` checks the configuration (`scripts/lake.sh --check`) and builds `AchatesProof`. It compiles the
modules below to oleans in a scratch directory, `scripts/lake.sh env lean -R … -o …`. A module's `#guard_msgs` prints
nothing when it passes, and any message fails the set. About 5 s and 5 CPU s, with no wall-clock limit (not a timed set).
`reads`: `lean` and `scripts/lake.sh`.

| File | What it checks |
|---|---|
| `lean/ReviewM8T5u/Models/M.lean` | the stand-in model `ReviewM8T5u.Models.h` (statements take a model only from `<root>.Models`) |
| `lean/ReviewM8T5u/A.lean` | the statements. `s` with its witness. Twins that print alike: `«x.y»` (witnessed) and `x.y`, which are the same text under `Name.toString (escape := false)`; `«p q»` (witnessed), `«p<TAB>q»` and `«p<LF>q»`, which are the same text after the old listing's `oneLine`. `onlyB`, witnessed only in the two other modules. |
| `lean/ReviewM8T5u/B.lean` | a second module. Witnesses of `A.s` and `A.onlyB` declared in `A`'s namespace, and its own pair `t`. While it is elaborated: `moduleOf` of a local declaration is the main module; a local witness of an imported statement gives both pairs; the local pair gives none. |
| `lean/ReviewM8T5u/A/Sub.lean` | a module named under `ReviewM8T5u.A`, with witnesses of `A.s` and `A.onlyB`: another module. |
| `lean/ReviewM8T5u/Check.lean` | `moduleOf` by index for imported, private and core names, and the main module for an absent name. Then 15 named cases: pairs, other modules, the sub-module, the twins, order, the empty list. Then 1400 generated lists (every list of one to three entries of a 16-name universe, in order and reversed; the universe without each entry; eight strides), each compared with a reference reading that takes modules by `getModuleIdxFor?` alone. |

**What the set catches that the builder's tests do not.** Mutants of `checkBindings` planted in a scratch copy of
`Templates.lean` (round 1, 2026-10-28; `tools/plants.sh`, not run by `run.sh`). Three survive
`TemplateBindingChecks` and `TemplateBindingModuleChecks` but fail this set:
- names compared by `Name.toString (escape := false)`;
- names compared after blanking tabs and line breaks;
- modules compared by `isPrefixOf`.

Ten other mutants fail the builder's tests and this set. They drop either module test, compare by `getRoot` or by namespace, use `.anonymous`
for the main module, put statements first, take witnesses from the whole environment, let a witness of an absent
statement through, unescape the reason, or keep the first pair only. The null edit passes all three modules; a mutant that
gives a duplicated entry one pair passes all of them (below).

**Not pinned.** A name listed twice in `verified` gets one pair per entry; the text says "one pair per failing
declaration", and the listing passes each constant once.

**Tools (not run by `run.sh`).**
- `tools/plants.sh [<repo root>] [<row>...]`: the 15 rows of `tools/plants.py` (about 6 s a row). Each row is a mutant of
  `Templates.lean` with the expected outcome of the builder's two test modules and of this set; a row that does otherwise
  is WRONG.
- `tools/snapshot.sh <repo root> <snapshot>`: runs `checkBindings` over the three provers' twelve statements and twelve
  witnesses in a built snapshot (`docs/notes/m8-t5m/snapshot.sh`, then `make proofs` in it). It adds a second witness of
  each statement in a module of its own and compares 63 lists with the reference reading
  (`tools/snapshot/RvSnap/Check.lean`).
