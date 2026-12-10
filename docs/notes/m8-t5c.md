# M8-T5c: checked holes and schema elaboration

Implementation of `M8-T5` `05916ac4b`'s
`docs/notes/m8-t5b-binding.md`, steps 1–8, and its draft
`docs/promise/proof-templates.md`, sections 1, 2 and 4 (decision M8-T5b).
No promise file is changed on this branch.

1. **Template.** `achates_theorem` is a command elaborator with the existing
   syntax. Each template requires exactly its own optional holes. The marker
   copies in `schemas` are byte-for-byte the draft's four fenced blocks;
   `loopInv` has fingerprint
   `6bbb547abbd6bd9701ed0748006f19303c2071bcf3d0100b37c5416d4e2818b9`.
2. **Model.** Resolve the rooted name to a constant; inspect its declaring
   module, not its namespace. Require the strict `<option>.` module prefix,
   reject a current-module constant and the three auxiliary name forms, and
   inspect the written function signature without unfolding it. The result's
   head must be `JResult`.
3. **Binders.** Check arity, distinct names, the two reserved schema names and
   the `achates` placeholder prefix. Elaborate each type without parameters
   or section variables, instantiate metavariables, and compare `Expr`s with
   equality, never definitional equality. Synonyms, subtypes and `Fin 1` fail.
4. **Holes.** Elaborate each against its prescribed type in an empty local
   context. Synthesize and instantiate; reject remaining variables,
   metavariables, loose bound variables and admitted terms. Check Lean's
   coercion insertion traces with info collection enabled even in a batch
   build. A consumer function must additionally be a constant, outside the
   model prefix and six excluded library module roots; a constant of the
   current module is permitted as specified.
5. **Reach.** Walk every hole's constants, then each constant's type and its
   definition, opaque body or theorem proof; include inductive constructors
   as `CollectAxioms` does. Use the non-exporting environment and a visited
   set shared by this command's holes. Check the forbidden name prefix before
   consulting the set. Imported axiom summaries cannot be reused: they omit
   ordinary model dependencies. A refusal names the actual reached constant.
6. **Schema.** Split only the schema at `$` and replace its tokens; inserted
   source text is never substituted again. Preserve theorem/binder/argument
   spellings using `Syntax.reprint`; use quoted placeholder identifiers for
   the closed expressions. Parse the complete theorem, extract its signature,
   replace placeholders with `exprToSyntax` nodes and elaborate its binders
   and type. Those nodes and their assigned metavariables remain in one
   `TermElabM` run. There is no per-template rendering of the statement.
7. **Declaration.** Elaborate the proof against that type, using the bounded
   telescope for the three binder templates, and the whole type for `loopInv`.
   Abstract the proof's locals, reject unclosed/admitted terms, call `addDecl`
   for a theorem with no universe parameters, set its template attribute, and
   retain declaration ranges and theorem-name term info. The proof's term
   elaboration supplies goal information with the parameters and `hpre` in
   scope. Imported metadata checks still verify all 13 older statements and
   their 15 witnesses. The four new honest instances have exact type checks,
   `#check` output and `#print axioms` (no axioms).
8. **Witness.** Its implementation is unchanged. The older array, namespace,
   round-trip and failed-witness checks remain; the module checks now use
   imported model stand-ins and closed posts over inputs and result.

## Details the design did not foresee

- Its test-module name equals its option prefix, but step 2 requires a module
  strictly below that prefix. `STATUS.md`, Blockers, records the clause. Models
  live in `AchatesProof.TemplatesTest.Models.Funs`; the option stays as written.
- Step 6's placeholder enumeration omits `$model`. It is inserted as another
  closed expression placeholder for the resolved constant, following the
  draft's rule for every other hole. The substitution is still one rule.
- In pinned Lean v4.34.1, `String.drop` returns a slice; the marker copies use
  `.toString` after `.drop 1` without changing their bytes.
- `Command.runTermElabM` elaborates section variables before its callback;
  explicitly clear the local context and local instances in that callback.
- `elabTermEnsuringType` can insert coercions. Its `CoeExpansionTrace` info,
  including assigned info-tree holes, is checked rather than assuming that
  expected-type elaboration refuses them. Tests pin a coercion refusal.
- Earlier reviewer fixtures for M8-T1b declare models in their statement
  modules. The new model-module rule intentionally refuses them; their owner
  must adapt their model setup. They are not edited here.

API inspection: pinned toolchain's `Lean/Elab/Command.lean:980`,
`Lean/Elab/Term/TermElabM.lean` (`elabTermEnsuringType`, `exprToSyntax`,
`CoeExpansionTrace`), `Lean/Meta/Basic.lean` (`forallBoundedTelescope`, whose
bound is `Option Nat`), `Lean/Util/CollectAxioms.lean`,
`Lean/Elab/Declaration.lean`, `Lean/Elab/DeclarationRange.lean` and
`Lean/Attributes.lean`. These are the implementation/reference sources used
for the construction; no delaboration of hole expressions is involved.
