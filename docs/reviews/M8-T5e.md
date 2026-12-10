status: approved

Diff range: `main...M8-T5e`.

Implements `M8-T5:docs/notes/m8-t5b-binding.md`, amended at round 2:
"The command", steps 2, 4, 5 and 8; "No option"; and the round-2 cases
under "Tests". The corresponding draft text is
`M8-T5:docs/promise/proof-templates.md`, sections 1, 2 and 4 (with the
review obligation in section 5). Context: PLAN.md §4 D7, §6.3, §8 and
§13, and `docs/naming.md`, "Functions under functions" and
"Functions of a method". No schema bytes or fingerprints changed.

The command derives generated modules from the statement module's root,
refuses generated constant prefixes, and reads no configurable prefix.
One closed, typed, coercion-free reach validator checks every statement
term and witness input. The statement tag persists its resolved model;
`achates_witness` reads that model, including across imports.
`docs/notes/m8-t5e.md` maps these changes to the design and the inspected
Lean APIs. Tests cover each round-2 refusal, honest schema types, imported
metadata, generated auxiliaries and an emitted method named `loop1`.

Implementation: `ae9cf6ebf`. Reviewer fixture repair: `e51513cd2` removes
the two obsolete `set_option achates.modelModules` lines and updates the
M8-T1b set's comments; its layout and assertions are unchanged. This
request covers the full diff, including that already-completed fixture
part, and the remaining review of the command against the amended design.

Validation on `e51513cd2`: `env -C lean lake build AchatesProof`, `make
proofs`, and the checkout and draft-doc statement checks all pass. The
three-prover snapshot accepts 12 statements and 12 witnesses without a
refusal on any branch. The single resumed foreground lane-T `make gate`
is accepted **over budget only**: all 169 step rows ok, 145 review sets,
65 memoized rows, no set over its cap, no cancellation or wall-limit stop;
wall 1266.0 s, judged CPU 4694.4 s against share 2400.0 s. All 42 applicable
Gradle test tasks executed; two others have no source. Final explicit
`make t0` passes (wall 5.6 s, judged CPU 6.9 s). No M6-flake3
occurrence. Complete table, commands, load and evidence checksums:
`docs/notes/m8-t5e-validation.md`.

Required reviewer step, Order 6f on M8-T5, word for word:

```markdown
   - 6f. **M8-T5e** (builder-trusted, S2, from `main`); its gate read as its entry says (`review/M8-T1b` red by rule, nothing else); then the **reviewer's round on `M8-T5e`** (`ops/finish -r M8-T5e`: the diff against `docs/notes/m8-t5b-binding.md` as amended; the two `set_option achates.modelModules` lines of `tests/fixtures/review/M8-T1b` removed and its comment amended, the set's layout being what the rule gives; fixtures under `tests/fixtures/review/M8-T5e/` as the reviewer will); then `ops/finish M8-T5e` (the merge gate green).
```

## Round 1 (reviewer, 2026-10-26, on `93c91eedb`): rejected

**Property** (`M8-T5:docs/promise/proof-templates.md` sections 1 and 2; design steps 2 to 6). The type of a theorem that
`achates_theorem` declares and tags is its schema's elaboration. Each binder's type is exactly the model's parameter type, every
other hole is the closed term the command checked, and nothing else contributes. No hole reaches the model, by name or "under
another name".

**Fixtures filed:** `tests/fixtures/review/M8-T5e/` (`run.sh`, `README.md`, `lean/ReviewM8T5e/{Models/Funs,Controls,F1Exn,F1Inv,
F2Fn,F2Spec,F3Exn,F3Inv}.lean`). About 4 s and 4 CPU s; not a timed set. On the branch, `run.sh` fails all six attack modules and
passes Controls. Each attack is a statement the command declares and tags, which `run.sh` requires it to refuse.

- **F1: binder types are checked in one context and elaborated in another** (`F1Exn`, `F1Inv`). Step 3 elaborates each binder's
  type alone, with no binder in scope, and compares it with the model's domain. Step 6 then writes the binder's *source text* into
  the schema, where the earlier binders are in scope. A binder typed `by first | (guard_hyp a; exact {v : JInt // v ≠ 0#32}) | exact JInt`
  is `JInt` to the rule and the subtype to the schema. The model's call then takes `b.val` by a coercion that no rule sees (the
  coercion check covers holes only). On the branch, `attack : ∀ (a : JInt) (b : { v // v ≠ 0#32 }), True → ∃ r, quot a b.val =
  JResult.ok r` is tagged exnFree with the doc's fingerprint and has a witness. The claimed instance `∀ a b, True → ∃ r, quot a b =
  .ok r` is false (Controls proves it). The listing and `check-proof-statements.sh` accept it, and the source scan passes the file.
  loopInv's `∀ $binders*` behaves the same way. Repair, for the class: the binder types that enter the schema are the
  checked expressions (as the holes are), or the elaborated statement's binder domains are held to the model's; a check of the
  outer binders alone misses loopInv.
- **F2: the reach walk misses the model's own definition in a `mutual` block** (`F2Fn`, `F2Spec`). For methods that call each
  other, the emitter writes one `mutual … partial_fixpoint` block (`docs/naming.md`, "Recursion and the order of definitions").
  Lean packs it as `<first>.mutual`, and each other function is a projection of it (`A.odd := A.even.mutual.2`). Step 5 forbids only
  `$model` and names under it. `A.even.mutual` holds `A.odd`'s body without naming `A.odd`, and lies under `A.even`. So
  `fn := (mine)` with `mine := fun x => A.even.mutual.2 x` is accepted: `∀ x, True → mine x = A.odd x`, by
  `with_unfolding_all rfl`. So is `spec := fun x => okVal (A.even.mutual.2 x)`. Section 2 says "a `post` or `fn` that quotes
  the model under another name … [is] refused". This hits every function of a block but the first. Repair, for the class: the reach
  rule also forbids the constants the model's own definition is built from that are not functions of methods (here `A.even.mutual`,
  a constant of a generated module under another of its constants).
- **F3: a binder named `«_root_»` rewrites the schema's own identifiers** (`F3Exn`, `F3Inv`). Step 3 refuses `r`, `hpre` and
  `achates…`, but not `_root_`. With a local `«_root_»`, the schema's `_root_.JResult.ok r` resolves as field notation on that
  binder (`docs/naming.md`, "Names", rule 4). It reaches the prover's `def _root_.JInt.JResult` and `def Anything.ok`. On the
  branch: `∀ (_root_ b : JInt), True → ∃ r, quot _root_ b = Anything.ok (JInt.JResult _root_) r`, true of any model, tagged
  exnFree, with a witness, accepted by the listing and the shell check. In loopInv the first conjunct's `.ok` becomes `.div`, so
  `post := fun _ _ _ => False` is "proved" next to a second conjunct that says the model returns. This breaks section 1's "no code
  outside the schema's bytes contributes to it". exnFree, funCorrect and loopInv write `_root_.JResult.ok`, and equivModel writes
  no `_root_`. Repair, for the class: a binder name cannot change how an identifier of the schema's bytes resolves. Either refuse
  a binder name that is the first component of one, or elaborate under placeholder binder names and rename afterwards.

The three are consistent with each other. A plant with all three repairs passes the set, Controls included. A plant without any
one of them fails exactly that finding's two modules (README, "Plants"). F1 and F3 follow design steps 3 and 6 as written, and F2
follows step 5, so each repair needs the architect's rule first and builder-trusted work after.

**What held** (tried, not broken). The prefix rule refuses `A.even.mutual` as `$model`, naming `A.even`. The module rule refuses
a model of `<root>.Other.Models`. A function of a block that is not its first is admitted as a model (Controls). The reach walk
follows a structure field's default value to the model. A single binder typed by a tactic elaborates to the same type in both
contexts (there is no earlier binder to see). A binder `«_hyg»` is refused (with Lean's `unreachable` panic printed). The witness's
inputs take `elabHole` with the tag's model, and an imported theorem's tag gives `modelOf?`. The repaired `review/M8-T1b` passes on
the branch (6 s), as do the 11 other review sets that build against `AchatesProof` (M1-T3, M1-T4b, M2-T3a, M2-T3b, M3-D2spike,
M3-S1, M3-T13a, M3-T16b, M5-cpubudget, M5-T2b, M6-T2c). The M8-T1b fixture part (`e51513cd2`) is approved: the set's layout is what
the rule gives, and its assertions are unchanged.

**Observations** (no fixture):
- O1. The statement's root comes from `getMainModule`, which a file changes only by running code (`modifyEnv`). The suite's
  source scan denies that (`run_cmd`, `#eval`, `elab`, …), so "nothing a file writes changes the set" holds as far as that deny
  list holds.
- O2. A neighbour of F2, not filed: a `spec` built on the block's *first* function (`A.even (x + 1)`, which calls `A.odd` inside
  the block) passes the walk. Section 5 admits "a spec … that takes its value from another model". But a caller outside a block
  names `$model` and is refused, so whether "another model that calls the model" is admitted depends on whether the two share a
  block. A repair of F2 may want to settle this too.


## Round 2 (builder-trusted, 2026-10-26): requested

F1: binder types are inserted as their checked expressions, including inside
`loopInv`. F2: the reach walk also forbids generated implementation constants
used by the model's value; this catches the shared mutual definition and O2's
first-member reference. F3: `_root_` is reserved as a binder name. Schema
bytes and fingerprints are unchanged; no fixture was edited.

All six reviewer attacks are refused and Controls builds. Module tests,
`make proofs`, statement checks and the three-prover snapshot (12 statements,
12 witnesses, no refusal) pass. One foreground gate is accepted over budget
only: all 170 rows ok, 146 review sets, no set over cap or limit stop; wall
1682.3 s, judged CPU 3286.1 s against the existing two-core share 1200.0 s.
Complete table, allocation, commands and evidence:
`docs/notes/m8-t5e-r2-validation.md`. API inspection and design repair:
`docs/notes/m8-t5e.md`, "Repair after reviewer round 1".

Final explicit `make t0`: pass (wall 6.4 s, judged CPU 7.6 s).


## Round 2 (reviewer, 2026-10-26, on `989082c1a`): rejected

**Property** (`M8-T5:docs/promise/proof-templates.md` sections 1 and 2; design steps 2 to 6). Round 1's property still holds:
the type of a theorem that `achates_theorem` declares and tags is its schema's elaboration. Each binder's type is exactly the
model's parameter type, every other hole is the closed term the command checked, and no hole reaches the model or its code under
another name. Round 2 adds the other half of section 2's reach rule, which the repair touches: "Other models of the package, the
package's `Types` and `Consts`, the library and Lean's own constants are allowed". `$binders*` admits "an object type of the
package".

**Fixtures filed:** `tests/fixtures/review/M8-T5e/`, extended. New files: `lean/ReviewM8T5e/Models/Types.lean` and
`lean/ReviewM8T5e/Models/Objects.lean`, stand-ins copied from the emitter's golden for `spec.FieldSameNameTypes`, and
`lean/ReviewM8T5e/F4Objects.lean`, which must build as `Controls.lean` must. `run.sh` builds the two new model modules and
checks `F4Objects`. The round-1 checks are unchanged. About 5 s; not a timed set. On `989082c1a`, `run.sh` fails at `F4Objects`
only. The six round-1 attacks are refused, and Controls builds.

- **F4: the F2 repair forbids the package's `Types`** (`F4Objects`). `modelReachRoots` adds a root for every constant that the
  model's value uses, if that constant is in a generated module and lies under another constant of a generated module. A class's
  structure `C.«#T»` is such a constant in `Types` (`docs/naming.md`, "Objects, calls and exceptions (M4)"). So its constructor
  `C.«#T».mk` becomes a root whenever the model stores a field, and its projections `C.«#T».«#f»` whenever it reads one: the
  emitter writes `Java.putfield o (fun c v => { c with «#x» := v })` and `Java.getfield o (fun c => c.«#x»)`. The walk of an
  inductive type visits its constructors. For a setter, then, every hole that names the class is refused: a `pre` over
  `Option C.«#T»` (even `fun _ _ => True`) and the witness `some C.«#zero»`. The error is "hole reach rule: reaches model
  declaration spec.FsOne.«#T».mk". For a getter, a `spec` that reads a field is refused: "… spec.FsOne.«#T».«#x»". The two
  statements in `F4Objects` are honest:
  - exnFree of `writeOne` under `p0 ≠ none`;
  - funCorrect of `readOne`, with the spec reading the two fields.

  Each has a real proof and a witness, and neither reaches a method's code. The round-1 command (`93c91eedb`) accepts both, so
  this is a regression of round 2. The current suite has no object method, which is why the three-prover snapshot did not show it.
  Repair, for the class: the extra roots are the constants that hold the code of a function of a method, here Lean's packed
  definition of a block. A class's structure, its constructors and its fields hold no method's code.
  `build/rv5e2/plant2` (not committed) shows that this repair fits: it is the branch's `Templates.lean` with one comparison changed,
  `moduleOf? env d == some modelModule` (the model's own module) in place of "any generated module". With it, `run.sh` passes
  whole, and the builder's `AchatesProof.TemplatesTest` builds with every `#guard_msgs` case. The builder chooses the rule.

**What held** (tried on the repair, not broken):
- F1. Binder types are now the checked expressions, both in the outer binders and inside loopInv's `∀`. `F1Exn` and `F1Inv` now
  get `b : JInt`, and their proofs, written for the subtype, fail inside the attack lines. The only prover text left in the
  schema text is the theorem name and the binder names. Their reprints add only whitespace and comments, which parse the same in
  their new place.
- F3. A binder named `«_root_»` is refused by name. Lean itself refuses a dotted binder name such as `(a.b : JInt)` ("invalid
  binder name `a.b`, it must be atomic"). Its message points into the generated text (1:13), not at the prover's binder, but it
  is a refusal. An `export Foo (ok)` inside `namespace JResult` makes an alias `JResult.ok` with the same type. The scan does not
  deny `export`. `_root_.JResult.ok` still resolves to the constructor, and `#check` gives the honest instance.
- F2. Both `fn := (mine)` and `spec := …` through `A.even.mutual.2` are refused at `A.even.mutual`. The roots come from the
  model's own value, and each member of a `partial_fixpoint` block projects the packed constant directly. A loop, an outline or a
  join of a block member therefore reaches the root, as does a theorem about the first member (its proof or its type names
  `A.even.mutual` or `A.odd`). A block that holds a loop of a method also holds the method itself, because only the method calls
  into its own functions. So the method's code is never in a block it is not part of.
- The repaired `review/M8-T1b` passes (6 s), and so do the 11 other sets that build against `AchatesProof`: M1-T3, M1-T4b,
  M2-T3a, M2-T3b, M3-D2spike, M3-S1, M3-T13a, M3-T16b, M5-cpubudget, M5-T2b and M6-T2c (5 to 45 s each, load 0.5).

**Observations** (no fixture):
- O1. The repair departs from the design as written in two places. Both are what round 1 asked for, but the texts do not say so
  yet:
  - Design step 6 says `$binders*` is "the binders' source text, as written". Now it is `(x : «achates.T<i>»)` with the
    checked type inserted.
  - Design step 5 forbids `$model` and the names under it. Now it also forbids the block's packed constant. A hole that uses
    another model of the *same* block is therefore refused, through the packed constant (round-1 O2). Section 5 of the doc says
    "a spec or post that takes its value from another model of the package" is admitted.

  `docs/notes/m8-t5e.md` says the repair was made on the person's instruction. Neither `M8-T5:docs/notes/m8-t5b-binding.md` nor
  sections 1, 2 and 5 of the doc say it yet. Round 3 of the promise reviews reads the command on `main`. Before then, the
  architect's text should say what runs:
  - the reach rule names the constants that hold the model's code;
  - section 5's "another model" excludes the model's own block;
  - `$binders*` is written in as the checked types.
- O2. `AchatesProof.TemplatesTest` has no case for the `_root_` binder rule (F3); only `review/M8-T5e` holds it. The request
  says the module tests cover each round-2 refusal.
- O3. Round-1 O1 stands unchanged: the statement's root comes from `getMainModule`, which a file changes only by running code,
  and the scan denies that.


## Round 3 (builder-trusted, 2026-10-26): requested

F4: extra reach roots must belong to the model's own implementation module;
constructors and fields imported from `Types` remain available. The model's
shared mutual implementation is still forbidden. Added setter/getter module
tests over a separate `Types` import and `_root_` binder refusals for exnFree
and loopInv (O2). No fixture, schema bytes or fingerprint changed.

All reviewer fixtures pass; module tests, `make proofs`, the statement check
and the three-prover snapshot (12 statements, 12 witnesses) pass. One
foreground gate is accepted over budget only: all 170 rows ok, 146 reviewer
sets, no cap or limit stop; wall 1593.2 s, judged CPU 3071.6 s against the
existing two-core share 1200.0 s. Complete table and evidence:
`docs/notes/m8-t5e-r3-validation.md`. API/design note:
`docs/notes/m8-t5e.md`, "Repair after reviewer round 2". O1's architect text
follow-up is recorded in `STATUS.md` for the promise review on `M8-T5`.

Final explicit `make t0`: pass (wall 6.5 s, judged CPU 7.7 s).


## Round 3 (reviewer, 2026-10-26, on `8d2eec471`): rejected (three rounds)

**Property** (`M8-T5:docs/promise/proof-templates.md` sections 1, 2 and 3.4; design steps 2 to 6). It is the property of
round 2. The type of a theorem that `achates_theorem` declares and tags is its schema's elaboration. Each binder's type is
exactly the model's parameter type, and every other hole is the closed term the command checked. No hole reaches the model or
its code under another name. The other half of section 2's reach rule holds too: "Other models of the package, the package's
`Types` and `Consts`, the library and Lean's own constants are allowed". Section 3.4 says the consumer's `$fn` "may call other
models of the same package, which is how a consumer relates two methods".

**Fixtures filed:** `tests/fixtures/review/M8-T5e/`, extended. New files:
- `lean/ReviewM8T5e/Models/Sealed/{Types,Consts,Funs}.lean`: the emitter's golden for `spec.ObjSealedResult` (javac), byte for
  byte except the imports;
- `lean/ReviewM8T5e/F5Shared.lean`, which must build, as `Controls.lean` and `F4Objects.lean` must.

`run.sh` builds the three model modules and checks `F5Shared`. The round-1 and round-2 checks are unchanged. About 5 s; not a
timed set. On `8d2eec471`, `run.sh` fails at `F5Shared` only. F4Objects and Controls build, and the six round-1 attacks are
refused.

- **F5: a matcher that Lean shares between two methods becomes a forbidden root** (`F5Shared`). The round-3 rule keeps a
  constant `d` of the model's value as an extra root when `d` is in the model's own module and lies under a declared generated
  constant. Lean's match compiler caches matchers by value, per module (`Lean.Meta.Match.mkMatcherAuxDefinition`, `matcherExt`).
  So when two methods of one `Funs` have a `match` of the same shape, the later one's value uses the matcher made for the
  earlier one. That matcher is named under the earlier method, so it passes the rule.
  - The example. In the golden for `spec.ObjSealedResult`, `makeLocal`'s value uses `spec.ObjSealedResult.makeCircle.match_1`.
    That constant is in the model's module and under `makeCircle`, so it becomes a root for the model `makeLocal`. A matcher is
    a `casesOn` with the arms as parameters, so it holds no method's code.
  - What gets refused. Every hole that calls `makeCircle`, or a model that calls it, reaches that root. One such hole is the
    consumer's `throughCallee n := viaCallee (Java.isub n 1#32)`, in an equivModel of `makeLocal`. It has a real proof and a
    witness, and it reaches neither `makeLocal` nor a name under it. The error is "hole reach rule: reaches model declaration
    spec.ObjSealedResult.makeCircle.match_1".
  - How common it is. I surveyed 80 javac goldens: those whose `Funs` has a `match`, a tuple bind `let (…) ←` or a `mutual`
    block. The branch's rule gives 67 extra roots outside the model's own names, and every one is such a matcher. Two examples:
    `tricky.AlgoBinSearch.searchSafe` and `searchLong` borrow `search.match_1`, from the bind `let (lo, mid, tag1) ←` of a loop
    result. `tricky.AlgoAdler.adler32Signed`, `fletcher16` and `adler32Range` borrow `adler32.match_1`. In such packages,
    whether a hole may use another model depends on which method Lean elaborated first.
  - Which statements it affects. Soundness is not affected: the command refuses more than it should. The 12 statements of the
    three-prover snapshot do not use other models, so the snapshot shows nothing. F5 is a refusal of the class that section 2
    allows, as F4 was.
  - Repair, for the class: the extra roots are the constants that hold a method's code, never a matcher. `build/rv5e3/plant3`
    (not committed) fits. It is the branch's `Templates.lean` with one more condition in `modelReachRoots`,
    `!(Meta.isMatcherCore env d)`. With it:
    - `run.sh` passes whole;
    - F2Fn and F2Spec are still refused at `ReviewM8T5e.Models.A.even.mutual`;
    - the builder's `AchatesProof.TemplatesTest` builds with every `#guard_msgs` case. Its imports `TemplateChecks`,
      `TemplateWitnessChecks` and `TemplateImportChecks` are compiled against the plant too.

    A shape rule fits as well: the extra roots are only the constants that the model's value projects (a block's packed
    definition) or, in the fuel option, the `_f` functional of another function of the block. The builder chooses the rule.
  - My miss in round 2. Round 2 said plant2 fits, and round 3 is exactly plant2. My check of plant2 covered the set and
    `TemplatesTest`, and neither has a model that borrows a matcher. Round 2 named the class correctly ("the constants that hold
    the code of a function of a method"), but plant2 does not meet it.

**What held** (tried on `8d2eec471`, not broken):
- **F4 repaired.** `F4Objects` builds: a setter's `pre` over `Option C.«#T»`, its witness `some C.«#zero»`, and a getter's spec
  that reads fields. The builder's new `Types` stand-in and its setter and getter cases build too. Both `_root_` cases answer
  round-2 O2.
- **F1 to F3 still refused**, each by its rule. F2Fn and F2Spec are refused at `A.even.mutual`. The packed definition lies in the
  model's module, under the block's first function. Lean declares it with the block (`PartialFixpoint/Main.lean`). The emitter
  writes every block in `Funs`, which imports `Types` and `Consts` (`docs/naming.md`, "The package"), so no block spans modules.
- **No method code is left outside the roots.** Over the 80 goldens, every extra root the rule gives outside the model's names
  is a matcher. Nothing that holds code is in another module.
- **The fuel option** (`Recursion.FUEL`, which `achates lean` does not offer; mutual structural recursion on `fuel`) gives
  `A.even._f` and `A.odd._f`. `A.odd`'s value uses `A.even._f`, which lies under a declared generated constant. So `A.even._f` is
  a root on the branch and on plant3, and a hole through `A.even` is refused.
- **A model that owns a matcher.** Model `makeCircle` with a consumer function that calls `makeLocal` is refused at
  `makeCircle.match_1`, on the branch and on plant3. That refusal is by section 2's own rule ("any constant whose name lies
  under `$model`'s"); see O1.
- **The source scan closes the schema-text attacks.** It denies `macro_rules`, `notation`, `infix`, `syntax` and `elab`, so a
  file cannot change how the schema's `∃`, `=`, `∧` or `→` expand. Those notations' own identifiers are hygienic: a binder named
  `Exists` or `Eq` does not capture them.
- **The other sets pass.** `review/M8-T1b` passes (6 s), and so do the 11 other sets that build against `AchatesProof`. Times at
  load 0.3 to 2.0: M1-T3 5 s, M1-T4b 13 s, M2-T3a 7 s, M2-T3b 13 s, M3-D2spike 17 s, M3-S1 7 s, M3-T13a 31 s, M3-T16b 10 s,
  M5-cpubudget 44 s, M5-T2b 6 s, M6-T2c 12 s.

**Observations** (no fixture):
- O1. The owner's side of F5 is in the text. Take a model that owns a matcher another model uses (`search`, or `makeCircle`). A
  hole that uses that other model reaches `search.match_1`, which lies under `$model`'s name, so section 2's walk refuses it as
  written. Section 2's examples of names under the model are `.loop<n>`, `.outline<n>`, `.join<n>`, `.eq_def` and "a theorem
  stated about `$model`". Section 3.4 says a consumer relates two methods by calling another model. If the architect wants
  that for every pair of methods, the walk's name rule needs a word on Lean's matchers. The text owns this, not the code. It
  belongs with round-2 O1's text follow-up, which is in `STATUS.md` ("Findings").
- O2. Round-2 O1 stands until the architect's text lands. The text should say that `$binders*` is written in as the checked
  types, that `_root_` is reserved, and that the reach roots are the model's code. With F5 repaired, the last of these would be
  the block's packed definition and not a matcher.
- O3. Round-1 O1 is unchanged: the statement's root comes from `getMainModule`.

**Three rounds.** This is the third reviewer round on M8-T5e without agreement, so `ops/finish` stops here and the person decides
(`agents/reviewer.md`; RUNBOOK §6). The current version stays. The repair F5 asks for is one condition in `modelReachRoots`,
with no schema, fingerprint or fixture change. `run.sh` with `REVIEW_M8T5E_PLANT=<dir>` checks any plant of it.


## Round 4 (builder-trusted, 2026-10-26): requested

The person allowed this fourth round on 2026-10-26 about 08:32 -0700
(“4th rounds”). Full diff range: `main...M8-T5e`; round-4 diff since the
reviewed implementation: `8d2eec471..M8-T5e`.

Implements exactly decision `M8-T5b`, round 3, item 27 on branch M8-T5,
`docs/notes/m8-t5b-binding.md`, step 5 as amended at round 3, and the
M8-T5e entry's “A fourth round” paragraph in `plan/M8-tasks.md`.
Corresponding text: `M8-T5:docs/promise/proof-templates.md`, sections 2
and 5; PLAN.md §4 D2/D7, §6.3 and §8; `docs/naming.md`, “Recursion and
the order of definitions”.

- `modelReachRoots` now starts with the model and adds only
  `declNameNonRec` from Lean's PartialFixpoint and WF equation records.
  It reads no module, prefix, option or Structural entry.
- `checkReach` excepts exactly Lean's registered matchers from the name
  test, then walks their types and values as before.
- The test module checks actual matcher sharing across an import,
  both owner/borrower statements with exact schema types and witnesses,
  fuel recursion refused at the model's own `fuelOdd._f`, a consumer
  alias of a mutual sibling refused at `even.mutual`, and a binder whose
  first component is `_root_`. The getter/setter and earlier refusals
  remain. No schema bytes, fingerprints or fixtures changed.

Acceptance: `lake build AchatesProof`, the whole unchanged reviewer set,
`make proofs`, checkout statement check and keyword check pass. The
three-prover snapshot builds and passes the statement check (12 statements,
12 witnesses) and axiom audit; **no refusal on M8-T3a, M8-T3b or M8-T3c**.
Inspected APIs: `docs/notes/m8-t5e.md`, “Repair after reviewer round 3”.
Commands, source refs, timings and raw evidence sizes/checksums:
`docs/notes/m8-t5e-r4-validation.md` (operator/triage hand-off to
`docs/runs/M8.md`).

**One foreground lane-T gate accepted over budget only:** all 170 step
rows ok, 146 reviewer sets, 65 memoized; 42 applicable Gradle Test tasks
executed, 2 no-source; no cap, cancellation or wall-clock limit stop.
No M6-flake3 occurrence. Affinity `0,2,4,6`, `cpu.max = 400000 100000`;
no budget, share, limit or probe change. Wall 864.2 s, judged CPU 3233.9 s
against share 2400.0 s (lowest factor 1.00); the sole failure is the total
budget and counts under the task's rule. No rerun.

Complete gate table, accounting, probe readings and deciding total:

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  1.6   1798.1      1.7
achates fixtures lint                        ok                  0.3   1796.5      0.5
achates fixtures build                       ok                  1.1   1796.1      2.1
achates fixtures list                        ok                  0.5   1794.9      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.0   1794.3      0.0
mutation runner self-test                    ok                 46.6   1794.2     53.8
deep verdict judge self-test                 ok                  1.0   1747.6      1.2
make check-promise                           ok                  0.0   1746.5      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1798.6      0.0
gradle build                                 ok                733.6   1796.5      3.1
golden IR and Lean of the fixtures           ok                  3.0   1109.3      2.6
JDK/Kotlin model closure (49 roots)          ok                  3.3   1096.8      2.2
make check-roles                             ok                  0.4   1172.3      0.2
proofs                                       ok                  0.3   1591.2      0.1
review fixtures: C1-codecache-f1             ok (memoized)       0.0        -        -
review fixtures: C1-N1                       ok (memoized)       0.0        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok (memoized)       0.0        -        -
review fixtures: C1-S5-f1                    ok                 27.2   1332.5     19.8     1.07     18.5       48/13ms
review fixtures: M0-T3b                      ok                  3.8   1129.1      1.8     1.10      1.6         6/0ms
review fixtures: M0-T4                       ok                  6.3   1171.6      4.5     none      4.5         7/1ms
review fixtures: M0-T5                       ok                 18.1   1590.8      9.5     1.09      8.7        40/8ms
review fixtures: M0-T6                       ok                 22.1   1613.5     11.7     1.14     10.2        32/8ms
review fixtures: M1-S1                       ok                 29.7   1572.5     14.8     1.11     13.2       54/15ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.3   1614.0      0.1
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok                 12.1   1493.2      6.7     1.13      5.9        11/2ms
review fixtures: M1-T6                       ok                 23.8   1062.6     19.4     1.10     17.5        33/5ms
review fixtures: M2-S1                       ok                 23.6   1263.5     21.9
review fixtures: M2-T1a                      ok                  0.1   1062.6      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.3   1641.5      0.1
review fixtures: M2-T1e                      ok                  0.2   1647.1      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok                 16.1   1509.5      8.9     1.13      7.8        29/9ms
review fixtures: M2-T3b                      ok                 33.0   1647.2     22.1     1.12     19.6       68/31ms
review fixtures: M2-T6a                      ok                 19.9   1231.4     17.2     1.11     15.5       33/10ms
review fixtures: M3-D2spike                  ok                 30.5   1388.5     23.8     1.11     21.4       41/10ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                 11.7   1133.7     11.0     1.10      9.9        14/1ms
review fixtures: M3-T11                      ok                 16.4   1150.3     10.4     none     10.4        21/5ms
review fixtures: M3-T12                      ok                 45.7   1062.3     11.4     1.10     10.3       60/14ms
review fixtures: M3-T13a                     ok                 71.2   1641.1     30.5     1.09     27.9      132/43ms
review fixtures: M3-T16b                     ok                 17.2   1184.4     13.4     1.11     12.0        21/6ms
review fixtures: M3-T18                      ok                  0.3   1086.5      0.2     1.10      0.1         0/0ms
review fixtures: M3-T1a                      ok                  0.1   1005.8      0.1
review fixtures: M3-T1c                      ok                 10.2   1016.4     14.0     none     14.0        31/6ms
review fixtures: M3-T3a                      ok                  0.1   1006.1      0.1
review fixtures: M3-T3b                      ok                 43.8   1062.5     35.2     1.10     31.8       58/14ms
review fixtures: M3-T3c                      ok                 36.2   1424.8     25.6
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok                 30.9   1377.2     23.8     1.11     21.4        39/8ms
review fixtures: M4-F2                       ok                  0.5   1086.7      0.3
review fixtures: M4-F4                       ok                 15.0   1157.2     10.5
review fixtures: M4                          ok                  0.3   1087.0      0.1
review fixtures: M4-T15a                     ok                  0.2   1087.1      0.1
review fixtures: M4-T15b                     ok                  0.2   1087.5      0.1
review fixtures: M4-T16b                     ok                  0.2   1087.5      0.1
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  0.1   1087.8      0.1
review fixtures: M4-T1c                      ok                  0.2   1087.8      0.1
review fixtures: M4-T1d                      ok                  0.2   1088.3      0.1
review fixtures: M4-T1e                      ok                  6.0   1103.0      4.4     none      4.4        13/4ms
review fixtures: M4-T2a                      ok                  0.5   1088.5      0.5
review fixtures: M4-T2b                      ok                  0.2   1088.8      0.1
review fixtures: M4-T3a                      ok                 21.0   1193.4     13.9     1.11     12.5       34/11ms
review fixtures: M4-T3b                      ok                  4.9   1097.0      3.3     none      3.3         6/3ms
review fixtures: M4-T4a                      ok                 24.5   1278.3     18.3     1.14     16.0       52/19ms
review fixtures: M4-T4b                      ok                 30.3   1407.7     23.6     1.11     21.1       34/13ms
review fixtures: M4-T6                       ok                  0.1   1088.8      0.1
review fixtures: M4-T8e                      ok                  0.1   1089.0      0.1
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok                 18.9   1239.6     13.8     1.07     12.8       39/10ms
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                  2.0   1092.0      1.3
review fixtures: M5-t0warm                   ok                  3.4   1006.3      1.3     none      1.3         4/2ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok                 12.5   1121.9      8.7     none      8.7        19/7ms
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok                 17.3   1201.8     13.7     1.12     12.1        29/8ms
review fixtures: M5-T1d-d3                   ok                 12.5   1141.9      9.4     1.10      8.5        12/1ms
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  0.2   1089.1      0.1
review fixtures: M5-T2a                      ok                  0.2   1089.5      0.1
review fixtures: M5-T2b                      ok                  9.9   1113.2      6.1     1.10      5.5        12/3ms
review fixtures: M5-T2c                      ok                 27.4   1452.3     25.6     1.00     25.6         0/0ms
review fixtures: M5-T2d                      ok                  0.2   1089.6      0.1
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok                  0.0   1089.8      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  2.8   1093.2      2.1     none      2.1         7/2ms
review fixtures: M6-F1b                      ok (memoized)       0.0        -        -
review fixtures: M6-F1                       ok (memoized)       0.0        -        -
review fixtures: M6-F2                       ok (memoized)       0.0        -        -
review fixtures: M6-F4                       ok (memoized)       0.0        -        -
review fixtures: M6-F5                       ok (memoized)       0.0        -        -
review fixtures: M6-F6b                      ok (memoized)       0.0        -        -
review fixtures: M6-F6                       ok (memoized)       0.0        -        -
review fixtures: M6-F7                       ok (memoized)       0.0        -        -
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok (memoized)       0.0        -        -
review fixtures: M6-flake7                   ok (memoized)       0.0        -        -
review fixtures: M6-flake8                   ok                 26.5   1018.5     19.4     1.10     17.5       80/27ms
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok (memoized)       0.0        -        -
review fixtures: M6-G4-r                     ok (memoized)       0.0        -        -
review fixtures: M6-G4                       ok (memoized)       0.0        -        -
review fixtures: M6-G5                       ok (memoized)       0.0        -        -
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-p7                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1                    ok (memoized)       0.0        -        -
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-S1-f2                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f4                    ok                 32.2   1038.6     13.2     1.13     11.6       58/14ms
review fixtures: M6-T1a                      ok                  0.3   1090.1      0.2
review fixtures: M6-T1b                      ok (memoized)       0.0        -        -
review fixtures: M6-T1c                      ok (memoized)       0.0        -        -
review fixtures: M6-T1d                      ok                 37.8   1445.8     23.9     1.00     23.9         0/0ms
review fixtures: M6-T1e                      ok                 11.9   1125.2      9.0     none      9.0        18/5ms
review fixtures: M6-T2a                      ok                 34.9   1480.9     26.9     1.04     25.9       55/16ms
review fixtures: M6-T2b                      ok                 17.6   1211.3     11.9     1.12     10.6        22/6ms
review fixtures: M6-T2c                      ok                 25.5   1289.2     17.2     1.12     15.3       50/18ms
review fixtures: M6-T2d-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T2d                      ok (memoized)       0.0        -        -
review fixtures: M6-T2f                      ok                 28.7   1346.3     19.9     1.07     18.6        37/7ms
review fixtures: M6-T2g                      ok                 14.6   1165.2     10.8     1.10      9.8        15/3ms
review fixtures: M6-T2h                      ok (memoized)       0.0        -        -
review fixtures: M6-T3a                      ok                 18.6   1220.5     15.2     1.11     13.7       28/10ms
review fixtures: M6-T3b                      ok (memoized)       0.0        -        -
review fixtures: M6-T4a                      ok (memoized)       0.0        -        -
review fixtures: M6-T4b-f1                   ok                 26.7   1305.2     19.1     1.12     17.1        40/7ms
review fixtures: M6-T4b                      ok                 59.8   1569.6     36.3     1.10     32.8       85/23ms
review fixtures: M6-T4c                      ok                 21.9   1253.6     13.9     1.07     12.9       57/16ms
review fixtures: M6-T4e                      ok                 25.1   1357.7     16.4     1.11     14.7        28/6ms
review fixtures: M6-T5                       ok (memoized)       0.0        -        -
review fixtures: M6-T6-act                   ok                 27.9   1317.4     17.9     1.14     15.7        49/9ms
review fixtures: M6-T6                       ok                 45.3   1497.8     28.8     1.10     26.1       76/22ms
review fixtures: M7-T1b                      ok (memoized)       0.0        -        -
review fixtures: M7-T8                       ok (memoized)       0.0        -        -
review fixtures: M8-F1                       ok                  0.0   1090.3      0.0     none      0.0         0/0ms
review fixtures: M8-T1b                      ok                  9.6   1167.1      6.3     none      6.3         9/0ms
review fixtures: M8-T5e                      ok                  8.8   1106.1      5.8     none      5.8        17/5ms
build of generated code                      ok                636.8   1647.2    869.0
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  4.9   1646.7      3.9
determinism check (extract, lean twice, cmp) ok                 44.8   1542.7     21.5
near-miss quick (11 programs, all compilers) ok                  0.9   1086.0      0.8
diff --profile quick, fixtures + generated   ok                 32.7   1010.1     96.4
evidence --all                               ok                 21.4    977.1     76.7
coverage rule (achates coverage)             ok                  1.1   1794.3      0.9
licenses of the public fixtures (achates licenses check) ok                  3.6   1794.3      2.3
review fixtures: M1-T4b                      ok                 13.4    951.9     15.5     none     15.5         0/0ms
review fixtures: M3-T2                       ok                  3.9    952.4      4.1     none      4.1         0/0ms
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -   1062.6
the gate's own shell                         accounting            -        -    178.5
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    152.7  took   1.3  cpu   0.9  factor 1.12
  at    174.1  took   2.2  cpu   0.9  factor 1.15
  at    196.3  took   1.8  cpu   0.9  factor 1.14
  at    218.2  took   1.6  cpu   0.9  factor 1.09
  at    239.9  took   1.7  cpu   0.9  factor 1.11
  at    261.7  took   1.9  cpu   0.9  factor 1.14
  at    283.7  took   1.6  cpu   0.9  factor 1.10
  at    305.4  took   1.6  cpu   0.9  factor 1.13
  at    327.1  took   1.4  cpu   0.9  factor 1.10
  at    348.5  took   1.3  cpu   0.8  factor 1.04
  at    369.9  took   1.0  cpu   0.8  factor 1.00
  at    390.9  took   1.1  cpu   0.8  factor 1.01
  at    412.1  took   1.3  cpu   0.9  factor 1.11
  at    433.4  took   1.3  cpu   0.9  factor 1.11
  at    454.8  took   1.5  cpu   0.9  factor 1.11
  at    476.4  took   1.2  cpu   0.9  factor 1.07
  at    497.7  took   1.6  cpu   0.9  factor 1.14
  at    519.4  took   1.6  cpu   0.9  factor 1.12
  at    541.0  took   1.6  cpu   0.9  factor 1.14
  at    562.7  took   1.1  cpu   0.9  factor 1.07
  at    583.9  took   1.2  cpu   0.9  factor 1.11
  at    605.1  took   1.4  cpu   0.9  factor 1.12
  at    626.5  took   1.4  cpu   0.9  factor 1.11
  at    648.0  took   1.5  cpu   0.9  factor 1.10
  at    669.6  took   1.3  cpu   0.9  factor 1.10
  at    690.9  took   1.4  cpu   0.9  factor 1.10
  at    712.4  took   1.2  cpu   0.9  factor 1.10
  at    733.7  took   0.9  cpu   0.9  factor 1.10
  at    754.6  took   1.3  cpu   0.9  factor 1.10
  at    776.0  took   1.5  cpu   0.9  factor 1.13
  at    797.5  took   1.2  cpu   0.9  factor 1.10
  at    818.8  took   0.8  cpu   0.9  factor 1.09
  at    839.7  took   1.2  cpu   0.9  factor 1.08
  at    864.2  took   0.5  cpu   0.8  factor 1.00
total FAILED, over budget wall=864.2 budget=600 limit=1800.0 C=3233.9 f=1.00 judged=3233.9 Q=4/1 S=2400.0 (wall over the budget)
```

Final explicit `make t0`: exit 0 (wrapper wall 9.22 s).

## Round 4 (reviewer, 2026-10-26, on `97efcbc2d`): approved

The scope is the M8-T5e entry's "A fourth round" (`M8-T5:plan/M8-tasks.md`): item 27 only. I ran
`tests/fixtures/review/M8-T5e/run.sh` whole, checked the cases of (c), and read the diff since `8d2eec471` against item 27 and
`M8-T5:docs/notes/m8-t5b-binding.md` step 5 as amended at round 3.

**Property** (step 5, round 3; `M8-T5:docs/promise/proof-templates.md` sections 2 and 5): no term the prover writes reaches a
root, or a constant under a root's name, unless that constant is one of Lean's registered matchers. The roots are only `$model`
and the `declNameNonRec` that the PartialFixpoint or WF record of `$model`'s block gives. The command reads no module, prefix,
option or `Structural` entry. The walk continues into a matcher as into any other constant.

**Fixtures filed:** none new. `tests/fixtures/review/M8-T5e/tools/survey4.sh` is the survey below; `run.sh` does not run it.
The set's README has a round-4 paragraph.

**What ran:**
- `run.sh` on the branch: ok (5.5 s). Controls, F4Objects and F5Shared build. The six round-1 attacks are each refused by their
  own rule. F1Exn and F1Inv get `b : JInt`, so their proofs, written for the subtype, fail inside the attack lines. F2Fn and
  F2Spec are refused with "hole reach rule: reaches model declaration ReviewM8T5e.Models.A.even.mutual". F3Exn and F3Inv are
  refused with "binders names rule: _root_ is reserved by the schema".
- The 12 sets that build against `AchatesProof` pass: M1-T3, M1-T4b, M2-T3a, M2-T3b, M3-D2spike, M3-S1, M3-T13a, M3-T16b,
  M5-cpubudget, M5-T2b, M6-T2c and M8-T1b.
- The cases of (c) are all in `AchatesProof.TemplatesTest`, and `lake build AchatesProof` builds it with every `#guard_msgs`:
  - F4: `objectWrite` and `objectRead`.
  - F5: a `run_meta` that pins `matcherBorrower`'s use of the registered `matcherOwner.match_1`, plus both statements,
    `sharedMatcherBorrower` and `sharedMatcherOwner`, admitted, with `#check` equal to the schema instance. Round 3's O1 (the
    owner's side) is therefore settled.
  - Fuel: refused at `fuelOdd._f`.
  - The block case: refused at `even.mutual`, through the consumer alias `throughMutualSibling`. A bare `fn := even` would stop
    earlier, at step 4's module rule.
  - `(«_root_».x : JInt)`: refused.
- The diff: `lean/AchatesProof/Templates.lean` has two hunks, and they are (a) and (b) as item 27 words them.
  `modelReachRoots` returns `#[model]` plus each record's `declNameNonRec`. `checkReach` guards the name test with
  `!Meta.isMatcherCore env c` and then walks the matcher's type and value as before. Nothing else in the command changed.
  `moduleOf?` and `generatedParent?` are now used only by step 2.

**What I tried that did not break it:**
- **Wrong refusals over the goldens.** The survey takes every golden package whose `Funs.lean` has a `partial_fixpoint` or a
  `match`: 579 packages, 94,726 pairs of a model A and another definition B of `Funs`, with loops included. For each pair it
  asks whether a hole naming B is refused under the branch's roots and matcher exception, and whether B calls A, is in A's
  block, or lies under A's name. Results:
  - Refusals with none of these: 0.
  - Refusals of those kinds: 4,783.
  - Pairs where B's reach crosses a matcher named under A, admitted: 879, in 161 packages.
  - Holes naming A's own matcher, admitted: 399. A matcher has the arms as parameters, so it holds no code of A.

  Command: the header of `tools/survey4.sh`, 2 jobs, about 6 min. Output: 180,329 bytes, sha256 `38c49e6f5661f858…`, not
  committed.
- **Lean's other per-module cache.** `Lean.Meta.mkAuxLemma` (`Meta/Tactic/AuxLemma.lean`, `auxLemmasExt`) caches nested-proof
  lemmas by type and names each one `<decl>._proof_<n>`, after the first declaration that needed it, the same pattern as
  matchers. A stand-in with two methods whose loops have the same code gives each loop its own `_proof_1`: the two types differ
  beyond the hygiene names. The survey also finds no use of another method's `_proof` (it would show as FALSE). See O1.
- **Blocks of three.** In the fuel form, E→O→T→E, a hole through E for model T, through T for E, through E for O and through
  O for E is refused each time, at the model's own `_f`. In a `partial_fixpoint` block P→Q→S→P, a hole through P for model S,
  and through Q for P, is refused at `P.mutual`. (Scratch modules under `build/rv5e4/exp`.)
- **Plant.** I removed the two record lines from `modelReachRoots` (`build/rv5e4/plantA`, compiled as the set's
  `REVIEW_M8T5E_PLANT` reads it). Against the plant, `run.sh` fails exactly F2Fn and F2Spec, which then declare their
  statements. The set pins (a). Round 3's plant3, without the matcher exception, failed F5Shared, so the set pins (b) too.
- **The matcher exception's soundness.** Only the name test is skipped. The walk continues into the matcher's type and value,
  so a matcher that names the model, or a constant under it (for instance through a discriminant's type), still reaches it.
  Only Lean's match compiler fills the registry, and it names a matcher after the declaration being elaborated. A prover's
  matcher under the model's name therefore comes from a declaration of their own under that name, and that declaration is
  refused when reached.

**Observation** (no fixture, for the architect):
- O1. Step 5 excepts only matchers. If the emitter ever wrote two definitions whose nested proofs have the same type, Lean
  would share one `<first>._proof_<n>` between them. A hole calling the second would then be refused for the model of the
  first. That would be the F5 class with a theorem: a wrong refusal, not an unsound one. No golden does this today, and the
  generated code has no written proofs (`docs/naming.md`: `achates lean` writes no proof). The text would need the
  architect; this diff does not.
