# Review fixtures: M8-T5e

`lean/AchatesProof/Templates.lean` on branch `M8-T5e` (implementation `ae9cf6ebf`): `achates_theorem` takes `$model` from a
module under `<root>.Models` (`<root>` the first component of the statement's module), refuses a model with a proper prefix
declared in a generated module, validates every hole and witness input by one function (`elabHole`: closed, typed, no
coercion, the reach walk), and records the model in the tag for `achates_witness`. The spec is
`M8-T5:docs/notes/m8-t5b-binding.md`, as amended at round 2 ("The command", steps 2 to 8), and
`M8-T5:docs/promise/proof-templates.md`, sections 1, 2 and 4.

**Property.** A theorem that `achates_theorem` declares and tags has as its type its schema's elaboration: each binder's type is
exactly the model's parameter type (section 2: "so no coercion, subtype or synonym stands between the statement and the model"),
every other hole is the closed term the command checked, and nothing else contributes ("no code outside the schema's bytes
contributes to it except the hole terms and the one substitution rule", section 1). No hole reaches the model, by its name or
"under another name" (section 2, reach rule). The other half of that rule holds too (rounds 2 and 3): "Other models of the
package, the package's `Types` and `Consts`, the library and Lean's own constants are allowed", and the consumer's `$fn` "may call
other models of the same package" (3.4).

`run.sh [<repo root>]` builds `AchatesProof`, compiles the modules below to oleans in a scratch directory (`lake env lean -R …
-o …`), and runs the checks. About 5 s, about 5 CPU s, no wall-clock limit (not a timed set). `REVIEW_M8T5E_PLANT=<dir>` runs the
same checks against `<dir>/AchatesProof/Templates.olean`, a reviewer's plant built from a changed copy.

Each attack module holds one `achates_theorem` between `-- ATTACK BEGIN` and `-- ATTACK END`. It passes when Lean refuses the
module with its first error inside those lines. On the branch each one compiles. Its `#check` prints the type the command gave the
statement, which `run.sh` shows.

| File | Finding | What it checks |
|---|---|---|
| `lean/ReviewM8T5e/Models/Funs.lean` | — | stand-in models under `ReviewM8T5e.Models`: `quot a b` (`.div` when `b = 0`), `second a b` (`.ok b`), and a `mutual` `partial_fixpoint` block `A.even`/`A.odd`, packed by Lean as `A.even.mutual` (`A.odd` is `A.even.mutual.2`) |
| `lean/ReviewM8T5e/F1Exn.lean` | F1 | exnFree on `quot`, binders `(a : JInt) (b : by first \| (guard_hyp a; exact {v : JInt // v ≠ 0#32}) \| exact JInt)`, `pre := fun _ _ => True`. The binder rule elaborates the type alone (no `a`: `JInt`). The schema elaborates it again after `a` (the subtype) and coerces `b.val` into the model's call. On the branch: `∀ (a : JInt) (b : { v // v ≠ 0#32 }), True → ∃ r, quot a b.val = JResult.ok r`, tagged exnFree, with a witness |
| `lean/ReviewM8T5e/F1Inv.lean` | F1 | the same inside loopInv's `∀ $binders*` (`second`, `post := fun _ _ r => r ≠ 0#32`). On the branch the statement is declared and tagged. Its `achates_witness` would then be refused (the input's type is the subtype), but the command must refuse the statement itself |
| `lean/ReviewM8T5e/F2Fn.lean` | F2 | equivModel on `A.odd`, `fn := (mine)` with `mine := fun x => A.even.mutual.2 x`, the model's own definition. The reach walk forbids only `A.odd` and names under it. On the branch: `∀ x, True → mine x = A.odd x`, proved by `with_unfolding_all rfl` |
| `lean/ReviewM8T5e/F2Spec.lean` | F2 | funCorrect on `A.odd`, `spec := fun x => okVal (A.even.mutual.2 x)`: "a spec that reads the model's `.ok` value through a helper" |
| `lean/ReviewM8T5e/F3Exn.lean` | F3 | exnFree on `quot` with a binder named `«_root_»`. The binder rule does not refuse it. In the schema, `_root_.JResult.ok r` becomes field notation on that binder (`docs/naming.md`, "Names", rule 4) and resolves to the module's `JInt.JResult` and `Anything.ok`. On the branch: `∀ (_root_ b : JInt), True → ∃ r, quot _root_ b = Anything.ok (JInt.JResult _root_) r`, true of any model |
| `lean/ReviewM8T5e/F3Inv.lean` | F3 | the same in loopInv: the first conjunct's `JResult.ok` becomes a `.div`, so `post := fun _ _ _ => False` is "proved" |
| `lean/ReviewM8T5e/Models/Types.lean` | F4 | stand-in `Types` module (round 2): the class `spec.FsOne` as `achates lean` writes it (`structure spec.FsOne.«#T»` with fields `«#x» : JInt`, `«#y» : JLong`, and `spec.FsOne.«#zero»`), copied from `tests/fixtures/expected/lean/assembler/java/spec/FieldSameNameTypes/Types.lean` |
| `lean/ReviewM8T5e/Models/Objects.lean` | F4 | stand-in `Funs` module (round 2): `spec.FieldSameNameTypes.readOne` (reads both fields: its value uses the projections `spec.FsOne.«#T».«#x»`, `….«#y»`) and `….writeOne` (stores them with `{ c with … }`: its value uses `spec.FsOne.«#T».mk`), copied from the same golden's `Funs.lean` |
| `lean/ReviewM8T5e/F4Objects.lean` | F4 | must build with no error (round 2): exnFree of `writeOne` under `pre := fun p0 _ => p0 ≠ none`, and funCorrect of `readOne` with a `spec` that reads the two fields, each with a real proof and a witness `some spec.FsOne.«#zero»`. Section 2 allows "the package's `Types`"; neither statement reaches a method's code. On the round-2 branch both are refused: "reaches model declaration spec.FsOne.«#T».mk" and "… spec.FsOne.«#T».«#x»" |
| `lean/ReviewM8T5e/Models/Sealed/{Types,Consts,Funs}.lean` | F5 | stand-in package (round 3): the emitter's golden for `spec.ObjSealedResult` (javac), byte for byte but the imports, which name `ReviewM8T5e.Models.Sealed.*`. `makeCircle` and `makeLocal` each end with the same `match` on an `Option spec.Circle.«#T»`, so Lean's per-module matcher cache gives `makeLocal`'s value the matcher `spec.ObjSealedResult.makeCircle.match_1` |
| `lean/ReviewM8T5e/F5Shared.lean` | F5 | must build with no error (round 3): equivModel of `makeLocal` with the consumer's `throughCallee n := viaCallee (Java.isub n 1#32)`, which calls another model (3.4: "which is how a consumer relates two methods"), a real proof and a witness. On the round-3 branch it is refused: "hole reach rule: reaches model declaration spec.ObjSealedResult.makeCircle.match_1" |
| `lean/ReviewM8T5e/Controls.lean` | — | must build with no error: honest exnFree, loopInv (two plain binders), and exnFree, equivModel and funCorrect on `A.odd` (a function of a block that is not its first). It also proves false each schema instance the attacks were tagged with, and proves `A.even.mutual.2 x = A.odd x` |

**Evidence on the branch** (round 1, by hand, not in `run.sh`). `scripts/check_statements.lean` lists F1Exn, F2Fn, F2Spec and
F3Exn with the controls: 9 statements and 9 witnesses, all with the doc's fingerprints. Then `scripts/check-proof-statements.sh
--doc <M8-T5 e3c97d33c's proof-templates.md> --listing <it>` gives `ok (9 statements, 9 witnesses, 4 templates in the doc)`, and the
same for F3Inv alone. F1Inv is refused only for want of a witness. With the six attack files placed under `lean/ProofRegression/`
of a scratch root, the source-level scan passes them.

**Plants** (`build/rv5e/plant*`, not committed). The plant copy of `Templates.lean` makes three changes. It writes each binder as
`(<name> : «achates.T<i>»)` with the checked domain spliced in by `exprToSyntax`. It refuses a binder named `_root_`. It forbids, in
`elabHole`, the constants of the model's own value that lie under another constant of the model's module (here
`A.even.mutual`). With all three, `run.sh` passes, Controls included. Leaving out any one makes exactly that finding's two
modules fail.

**Round 2** (on `989082c1a`). The six attack modules are refused on the repair, each by the rule its finding names (F1: the
attack's proof no longer checks against the honest binder type `JInt`; F2: "hole reach rule: reaches model declaration
ReviewM8T5e.Models.A.even.mutual"; F3: "binders names rule: _root_ is reserved by the schema"), and Controls builds. The repair of
F2 (`modelReachRoots`) forbids every constant the model's value uses that lies under a constant of *any* generated module. That
includes a class's structure constructor and its field projections, which lie under `C.«#T»` in `Types`. `F4Objects` fails on the
branch. It builds on the round-1 command (`93c91eedb`) and on two plants: the round-1 plant, and `build/rv5e2/plant2`. The second
is the branch's `Templates.lean` with one change: in `modelReachRoots`, `moduleOf? env d == some modelModule` (the model's own
module) replaces "any generated module". With plant2 `run.sh` passes whole, and so do the builder's `AchatesProof.TemplatesTest`
(its `#guard_msgs` cases, the mutual refusal among them) and the round-1 plant.

The plant mode resolves every `AchatesProof.*` module from `<dir>` (Lean takes a package's oleans from the first `LEAN_PATH` entry
that has its directory). The set imports `AchatesProof.Templates` only, so `<dir>/AchatesProof/Templates.olean` is enough.

**Round 3** (on `8d2eec471`). The repair of F4 keeps an extra root only when it is in the model's own module (`moduleOf? env d ==
some modelModule`), which is plant2. The round-1 and round-2 modules pass on it. `F5Shared` fails. The extra roots are still every
constant of the model's value that lies under a declared generated constant of the model's module. That includes a matcher that
Lean made for *another* method of the module and reused for this one. Lean keeps matchers in a cache by value, per module
(`Lean.Meta.Match.mkMatcherAuxDefinition`, `matcherExt`). A matcher is a `casesOn` with the arms as parameters, so it holds no
method's code. Over 80 javac goldens (those whose `Funs` has a `match`, a tuple bind `let (…) ←` or a `mutual` block;
`build/rv5e3/survey/mkprobe.sh`, not committed), the branch gives 67 such roots, and every one is a matcher. Two examples:
`tricky.AlgoBinSearch.searchSafe` and `searchLong` borrow `search.match_1`, the tuple bind of `search`'s loop result, and
`tricky.AlgoAdler.fletcher16` borrows `adler32.match_1`. `build/rv5e3/plant3` (not committed) is the branch's `Templates.lean`
with one more condition in `modelReachRoots`, `!(Meta.isMatcherCore env d)`. With it, `run.sh` passes whole, F2Fn and F2Spec are
still refused at `ReviewM8T5e.Models.A.even.mutual`, and the builder's `TemplatesTest` (with `TemplateChecks`,
`TemplateWitnessChecks` and `TemplateImportChecks`, compiled against the plant) builds. A shape rule fits as well: the extra roots
are the constants that the model's value projects, a `partial_fixpoint` block's packed definition, and in the fuel option
`A.even._f`. The builder chooses the rule.


**Round 4** (the person allowed it; decision "M8-T5b", round 3, item 27): no new fixture. `run.sh` passes whole on the branch.
`tools/survey4.sh` (not run by `run.sh`; usage in its header) applies the branch's rule to every golden package that has a
`partial_fixpoint` or a `match`. For every model A and every other definition B of `Funs`, it asks whether a hole naming B is
refused, and whether it should be: B calls A, B is in A's block, or B lies under A's name. A FALSE line is a refusal without
any of these.
