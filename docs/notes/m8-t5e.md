# M8-T5e: model provenance and one term validator

Implements `M8-T5:docs/notes/m8-t5b-binding.md`, amended at round 2,
steps 2, 4, 5 and 8; `M8-T5:docs/promise/proof-templates.md`, sections
1, 2 and 4; decision M8-T5b, round 2, items 17–19 and 25.

2. **Model provenance, no option.** The statement command takes
   `(← getMainModule).getRoot`, appends the `Models` name component, and
   accepts imported modules strictly below that name. Both `$model` and
   `$fn` use that predicate. No option is registered or read. Starting at
   the resolved model name's proper parent, the command walks every
   proper prefix to the root, uses `env.find?` to check for a constant,
   and refuses a prefix declared in a generated module, naming it. The
   old auxiliary-name predicate is removed. The signature and rooted-name
   checks remain. Test models move to `AchatesProof.Models.Funs`; the
   test module and the existing template/witness checks use no option.
4. **One validator.** `elabHole` calls the existing closed/typed elaboration
   (including coercion info-tree checks), then the reach walk. Every
   `$pre`, `$spec`, `$post`, `$fn`, statement `witness :=` input and
   `achates_witness` input calls it. Both commands clear local contexts
   and local instances, disable automatic implicit binders and admitted
   error recovery. Only the validator calls the closed-term elaborator.
   `$fn` retains its additional constant and module checks.
5. **Reach.** The same dependency walk is used for every term: names in
   the term, then names in each reached constant's type and definition,
   theorem proof or opaque value, plus inductive constructors. Its
   visited set is shared within each command; the forbidden model stays
   fixed, and its name-prefix check precedes the visited-set check.
8. **Witness model.** The tag's parameter is `(kind, fingerprint, model)`;
   its syntax adds the model identifier, resolved to a full `Name`.
   `templateOf?` still returns the original pair; `modelOf?` returns the
   stored model. The witness reads that name from the theorem's tag and
   passes it to `elabHole` for every input. It retains the arity checks,
   invariant-witness comparison, proposition round trip, `decide` before
   declaration, fresh name and witness attribute. Imported-module tests
   check both metadata accessors and all existing named witnesses.

Steps 1, 3, 6 and 7, the schema bytes and fingerprints are unchanged.
Module tests cover the round-2 witness inputs, a real mutual
`partial_fixpoint` loop's `.mutual`, a real recursive definition's
`._unsafe_rec`, an arbitrary handwritten child of a generated constant,
an imported consumer used as a model, the removed option, and an honest
method named `loop1`, alongside all previous refusals and exact statement
types. The source of the term validator's checks is unchanged.

No design step was blocked. API inspection used the pinned v4.34.1
sources: `Init/Meta/Defs.lean` (`Name.getRoot`), `Lean/Data/Name.lean`
(`Name.isPrefixOf`, component comparison), `Lean/Environment.lean`
(`getMainModule`, `getModuleIdxFor?`, `find?`, `contains`),
`Lean/Attributes.lean` (`ParametricAttribute` persistence), and
`Lean/Util/CollectAxioms.lean` (type/value traversal and its cycle sentinel).
In particular `contains` defaults to skipping realizations whereas
`find?` does not; the implementation uses the design's `find?`.

## Repair after reviewer round 1

The person reopened M8-T5e on 2026-10-26 with an explicit instruction to
repair every fixture in `tests/fixtures/review/M8-T5e/`. The three findings
are in `docs/reviews/M8-T5e.md`, round 1. This repair follows that instruction
and the reviewer's class-level repairs. The original design did not foresee
these failures: step 6's reuse of binder source text invalidated step 3's
type check; step 5's single forbidden name missed a packed mutual definition;
and step 3's reserved names did not protect the schema's `_root_` identifier.
The schema bytes and fingerprints stay the same.

- **F1, steps 3 and 6.** After elaborating a parameter's type in the empty
  context and checking exact expression equality with the model's domain,
  keep that expression. Substitute a reserved `achates.T<i>` placeholder
  for the type in the binder text and replace it with `exprToSyntax` of
  the checked expression, in the same elaborator run as all other holes.
  The prover's type syntax is elaborated once. This applies both to the
  outer theorem binders and to the binders inside `loopInv`'s universal.
  Names and proof-local access remain the prover's.
- **F2, step 5.** `modelReachRoots` starts with the tagged model. It also
  includes every constant directly used by the model's value that is in
  a generated module and has a proper prefix declared in a generated
  module. The same `generatedParent?` provenance check is shared with
  the existing model-admission rule. Thus the packed implementation
  `A.even.mutual` used by `A.odd` becomes a forbidden root, without a list
  of Lean auxiliary suffixes. The transitive hole walk refuses each root
  and every name under it, before its visited-set check. Both statement
  and witness inputs take this validator with the tagged model. Missing
  module information or an uninspectable model value is an explicit
  `model reach rule` refusal.
- **F3, steps 3 and 6.** Refuse a binder whose first name component is
  `_root_`, the first component of the schemas' qualified constructor
  identifier. Otherwise Lean can resolve `_root_.JResult.ok` as field
  notation on that local. Existing reservations for `r`, `hpre` and the
  command's placeholder prefix remain in force.

This also settles reviewer observation O2: referring to the first function
of the same mutual block reaches its shared packed definition and is refused.
A hole may still use an independent model, including one in an independent
mutual block. Module tests check both cases and pin exact kernel types for
context-sensitive binder syntax in outer and inner schema binders. The
reviewer's controls check honest statements about a non-first mutual member.

Inspected pinned Lean v4.34.1 implementation sources:

- `Lean/Elab/Term/TermElabM.lean`, `exprToSyntax` (2250–2264): creates a
  fresh scoped metavariable and assigns the supplied expression. This
  embeds the checked type without parsing or resolving its source again.
- `Lean/Elab/PreDefinition/PartialFixpoint/Main.lean` (193–222): a packed
  mutual definition is named under the first predefinition; each public
  member's value projects that packed constant and applies its arguments.
  Inspecting each member's actual value therefore finds the shared root.
- `Lean/Declaration.lean`, `ConstantInfo.value?` (478–488): definitions
  expose their value; `allowOpaque := true` also exposes theorem and opaque
  values. An absent value is distinguishable from an empty dependency set.
- `Lean/Util/FoldConsts.lean` (51–68) and
  `Lean/Util/CollectAxioms.lean` (30–79): used constants are expression
  occurrences, including let values, and dependency walks need a cycle
  sentinel while inspecting both types and values. Imported axiom summaries
  discard the model names this check needs, so the existing full walk stays.
- `Lean/ResolveName.lean`, `resolveLocalName` (459 onward), and
  `docs/naming.md`, "Names", rule 4: local names participate in identifier
  resolution, including field notation; `_root_` is protected explicitly.

Round-2 validation and run accounting: `docs/notes/m8-t5e-r2-validation.md`.

## Repair after reviewer round 2

The person reopened M8-T5e to repair the unchanged review fixtures after
round 2. F4 showed that the extra roots described above were too broad:
the class constructor and projections used by a method live in `Types`,
under the class's declared structure. They hold data, not the method's code.
Section 2 of the draft explicitly allows the package's `Types` and `Consts`.

An extra reach root must now be a constant directly used by the model's
value **in the model's own module**, with a declared generated parent.
The model itself remains the first root. Neither the transitive walk of
hole types and values nor its prefix check changes; the same walk still
validates statement holes and witness inputs. No auxiliary-name list or
configurable module rule is introduced. This corrects the classification
of implementation roots to preserve the documented allowance for data;
it does not admit a hole that reaches method code.

Inspected pinned Lean v4.34.1 and the emitter:

- `Lean/Elab/PreDefinition/PartialFixpoint/Main.lean`, 193–222: the
  packed definition is created with the block's first predefinition;
  each public member directly projects it. They are declared together,
  so the model and its packed implementation have the same module.
- `Lean/Environment.lean`, `getModuleIdxFor?`, 1195–1198: provenance
  comes from the environment's constant-to-module index, not the name's
  namespace. Thus a constructor in a separate `Types` module remains
  separate even when its namespace is shared with the model.
- `frontend/emit/src/main/java/achates/emit/LeanEmitter.java`, `funs`,
  577–609, and `docs/naming.md`, "The package", "Recursion and the order
  of definitions", "The structures (`Types`)": the emitter writes all
  members of each recursive block together in `Funs`, importing the
  separate `Types` and `Consts` modules. A method's implementation block
  cannot span those imports. A future emitter that moves implementation
  code between modules must revisit this classification.

The library tests now import a separate stand-in `Types` module and prove
exception freedom of a setter and correctness of a getter whose spec
reads a field, with object witness inputs. Existing mutual-block refusal
and independent-model tests remain. Two new `#guard_msgs` cases pin the
`_root_` binder refusal for outer binders and `loopInv`'s inner universal,
answering reviewer O2. All four schema byte strings and fingerprints are
unchanged; no fixture is edited.

Reviewer O1's architect follow-up is recorded in `STATUS.md`: the draft
design and promise text must describe the checked binder types and shared
implementation root before promise round 3. Those paths are not in the
builder-trusted allowlist. Validation: `docs/notes/m8-t5e-r3-validation.md`.


## Repair after reviewer round 3

The person authorized round 4 on 2026-10-26. This implements decision
`M8-T5b`, round 3, item 27 and binding step 5 on `M8-T5`, exactly:
`modelReachRoots` starts at the model and adds `declNameNonRec` from
`Lean.Elab.PartialFixpoint.eqnInfoExt.find? env model` and
`Lean.Elab.WF.eqnInfoExt.find? env model` when present. It reads no module,
option, prefix or structural-recursion entry. `checkReach` excepts only
`Lean.Meta.isMatcherCore env c` from its roots' name test, then visits
that matcher's type and value through the existing dependency walk.

Inspected the pinned Lean v4.34.1 sources under
`Lean/Elab/PreDefinition/`:

- `PartialFixpoint/Eqns.lean`, lines 17–44: `EqnInfo` carries
  `declNameNonRec`; the map declaration extension records it for each
  block member and exports entries across imports.
- `PartialFixpoint/Main.lean`, lines 193–224: the packed fixed point is
  the first function's name with `mutual` appended, or the single
  function itself when fixed parameters form a prefix. Each member
  projects that definition, and registration records its name.
- `WF/Eqns.lean`, lines 15–47: the well-founded extension likewise records
  `declNameNonRec` under each member.
- `Structural/Main.lean`, lines 84–108: each member's own `_f` is its
  functional, with recursive calls abstracted. No packed definition is
  added to the reach roots; traversing a sibling still reaches the
  model's own functional under its name.

Inspected `Lean/Meta/Match/MatcherInfo.lean`, lines 156–163:
`isMatcherCore` queries `Match.Extension.getMatcherInfo?`, rather than
recognizing a suffix. `Lean/Meta/Match/Match.lean`, lines 1082–1119,
caches matchers by their closed values within a module, so a later
method can borrow a matcher named under an earlier method. Its arms are
parameters; the shared matcher does not hold either method's body.
The walk still visits it, preserving checks of every dependency.
