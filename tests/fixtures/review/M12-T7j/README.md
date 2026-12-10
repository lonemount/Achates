# M12-T7j review set

**Property.** The statement listing's preflight (`scripts/check_statements.lean`:
`admittedInputExtensions`, `refusedExtension?`, `inertInputPreflight`) admits a nonempty entry of
an input module only for an extension whose import folds inert data. M12-T7j admits the
eliminator tag `Lean.Elab.Term.elabAsElim`, which Lean writes for the eliminators of an emitted
`achates_node`. An entry of the tag must run nothing and change nothing the listing reads; only
the exact name is admitted; an entry of another kind beside it is still refused before stdout.

`run.sh [--deep] [<repo root>]` runs the cases. `M12T7J_LISTER=<a check_statements.lean>` lists
with another script (the power check: with the script before the admission the honest forms are
refused).

| file | what it is |
|---|---|
| `run.sh` | the driver; its header lists the cases (gate part: `node`, `suite`, `tag-initialize`; `--deep`: `tag-only`, `tag-syntax`, `near`, `flat`, `suite-apart`, `use`, `dup`) |
| `tools/tags.lean` | helper: the number of the tag's entries of each named module, read as the preflight reads them |
| `inputs/suite/Funs.lean.in`, `Stmt.lean.in` | the scratch suite: a model, a consumer function, a marker constant, an eliminator tagged through the attribute, an equivModel statement and its witness (`@ROOT@`, `@NS@` are filled by the driver) |
| `inputs/suite/Funs.forge.in`, `Stmt.forge.in` | the plant's lines, appended to the twin's sources: tag entries written without the attribute's validator |
| `inputs/suite/Use.lean.in` | the power check of the plant: an application of the statement's `fn` from source |
| `inputs/near/reg/Near.lean` | registers two tag extensions: one named `Lean.Elab.Term.elabAsElim'`, one whose name is a single component printing as the admitted name |
| `inputs/near/reg/NearUse.lean`, `FlatUse.lean` | one entry of each |
| `inputs/near/clean/Near.lean` | the empty module that stands in for `Near` at the listing |
| `inputs/dup/Dup.lean`, `DupUse.lean` | an input's own registration of the admitted name, and its import |

The emitter's package of `node` is generated at each run from the golden
`tests/fixtures/expected/ir/javac/review/M6-T4e/Round4eJ.ir.json` and its manifest (sealed nodes
of one, two and four variants). No file here is a judged fixture: none carries the fixture marker.
