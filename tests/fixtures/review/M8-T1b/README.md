# Review fixtures: M8-T1b

`lean/AchatesProof/Templates.lean` on branch `M8-T1b` (implementation `5adbd3590`): `achates_witness` writes a fresh
named theorem tagged `@[achates_witness_of <theorem>]`, the attribute stores the resolved full name, and
`AchatesProof.templateOf?` / `AchatesProof.witnessOf?` are the statement checker's interface
(`docs/notes/m8-t4.md`, "What M8-T1 must provide"; the M8-T5 draft of `docs/promise/proof-templates.md`, sections 1 and 4).

**Property.** The witness that `achates_witness <name> <theorem> <input>` writes carries the theorem the command
named: the one whose precondition `decide` checked at `<input>`. `witnessOf?`, and so `scripts/check_statements.lean`
and `scripts/check-proof-statements.sh`, report exactly that theorem. No statement gets a witness whose precondition
nothing checked.

`run.sh [<repo root>]` builds `AchatesProof`, compiles the modules below to oleans in a scratch directory
(`lake env lean -R … -o …`), and runs the checks. About 5 s, under 5 CPU s, no wall-clock limit (not a timed set).

| File | Finding | What it checks |
|---|---|---|
| `lean/ReviewM8T1b/Shadow.lean` | F1 (a) | root `rv1b_t` (pre `a = 7#32`) and `ReviewM8T1b.rv1b_t` (pre `False`, a vacuous `funCorrect` claim). Inside `namespace ReviewM8T1b`, `achates_witness funCorrect _root_.rv1b_t 7#32` is checked against `rv1b_t`'s precondition. Control: a witness of the namespace's own theorem is refused by `decide`. |
| `lean/ReviewM8T1b/CheckShadow.lean` | F1 (a) | through `witnessOf?`: `rv1b_t` has 2 witnesses, `ReviewM8T1b.rv1b_t` none. |
| `run.sh`, the listing step | F1 (a) | the real lister `scripts/check_statements.lean` on the module: no `witness` line names `ReviewM8T1b.rv1b_t`, so `check-proof-statements.sh` refuses it ("has no witness"). On the branch the line is there and the checker passes the vacuous statement. |
| `lean/ReviewM8T1b/ShadowDef.lean`, `CheckShadowDef.lean` | F1 (b) | the same, where the namespace's name is an ordinary `def`: the witness of `_root_.rv1b_d` must build and be tagged `rv1b_d`. On the branch it is refused ("witness target has no Achates template: ReviewM8T1b.D.rv1b_d"). |
| `lean/ReviewM8T1b/Models/Shadow.lean`, `Models/ShadowDef.lean` | — | the stand-in models `ReviewM8T1b.model` and `ReviewM8T1b.D.model`, in imported model modules: `achates_theorem` takes a `$model` only from a generated module of the statement's: a module under `<root>.Models`, `<root>` the first component of the statement's module name, here `ReviewM8T1b` (a constant of the current module is refused; no option is read). |

**The cause, on the branch.** `elabWitness` resolves the target (`realizeGlobalConstNoOverloadWithInfo`), then writes
`@[achates_witness_of $(mkIdent thm)]`: a plain identifier holding the full name. The attribute's `getParam` resolves it
again with `resolveGlobalConstNoOverload`, in the current namespace, where `NS ++ thm` comes before the root's `thm`.
A pre-resolved identifier (`mkCIdent thm`, honored by `preprocessSyntaxAndResolve`) or a `_root_`-prefixed one keeps the
name. With `mkCIdent` planted in a scratch copy of `Templates.lean`, every check here passes, and so do
`TemplateWitnessChecks`, `TemplateChecks` and `TemplateImportChecks`.

**Round 2.** Repaired at `32efa34d0` with `mkCIdent thm`; every check here passes on the branch.

**M8-T5c.** The models moved from `Shadow.lean` and `ShadowDef.lean` into `lean/ReviewM8T1b/Models/`, which `run.sh`
compiles first; the assertions and their expected outcomes are unchanged. With `mkIdent thm` planted again in a scratch
copy of the M8-T5c `Templates.lean`, F1 (a) and F1 (b) fail as on the M8-T1b branch.

**M8-T5e.** The option `achates.modelModules` is gone: the generated modules of a statement are those under
`<root>.Models`, `<root>` the first component of the statement's module name. The two `set_option` lines are removed
from `Shadow.lean` and `ShadowDef.lean`; the models stay under `ReviewM8T1b.Models`, which is what the rule gives for
`ReviewM8T1b.Shadow` and `ReviewM8T1b.ShadowDef`. The assertions and their expected outcomes are unchanged.
