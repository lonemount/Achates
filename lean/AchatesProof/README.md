# AchatesProof

`import AchatesProof` supplies specifications, stepping, bit-vector automation
and the four theorem templates. Nothing here is imported by `AchatesExec`.
Build all checks with `env -C lean lake build AchatesProof`.

`Spec computation normal exceptional` is total correctness: a normal result
satisfies `normal`, an exception satisfies `exceptional`, and divergence never
satisfies it. The default exceptional postcondition is `False`.

After unfolding a method (or rewriting a loop's generated equation), use
`jstep*`, optionally `jstep* [extra_spec] (disch := omega)`. `jstep` performs one
step. Unknown calls and undischarged premises remain goals. Specs use
`@[jspec]`, or `@[jspec 2000]` to set a priority; ties prefer more specific keys,
then ascending full declaration names. Explicit lemmas and local hypotheses
come before registered lemmas. Local registrations are scoped.

`OperationSpecs.lean` generates a `_spec` theorem for every sealed operation
from its `_def` equation, proves finite normal/exceptional outcomes, and checks
coverage and dependencies. `CommonSpecs.lean` adds convenient normal-return
rules. The `java_bv` simp set contains the proved sealed equations:
`simp only [java_bv]` exposes them for `bv_decide`, or use `java_bv_decide`.
`BV.lean` provides explicit signed/unsigned and non-wrapping arithmetic bridges.

The template syntax is:

```lean
achates_theorem funCorrect theorem_name (a : JInt) where
  (pre := fun a => a = 0#32) (model := _root_.package.Class.method)
  spec := (specification) := by
  -- proof
achates_witness funCorrect theorem_name 0#32
```

Use `exnFree` with no further hole, `equivModel` with `fn := (consumer)`, or
`loopInv` with `post := (postcondition) witness := (input1, input2)`.
The command elaborates the copied schema bytes with checked, closed hole
expressions inserted. The model must come from an imported module below
`achates.modelModules` (default `ProofRegression.Models`). Each parameter has
its own `(name : type)` binder, with exactly the model's type expression;
names are distinct, and `r`, `hpre` and names starting with `achates` are reserved.
The postcondition takes every input followed by the result. Every hole's
transitive constant dependencies must avoid the selected model and names
under it; `fn` must be a consumer constant outside model and library modules. Witness inputs are comma
separated closed terms, with none for a parameterless model. Every witness is
checked by `decide`; a loop witness must agree with the statement's witness.
`Templates.lean` exposes `AchatesProof.templateOf?` and `AchatesProof.witnessOf?`
for the statement checker. Each witness is a fresh named theorem whose attribute
persists on import and stores its target's full name. Inline array literals
(`some ⟨[1#32, 3#32, 5#32], by decide⟩`) and named array constants are supported.

`StepShapes`, `RegistryChecks`, `TemplateChecks`, `TemplateWitnessChecks`,
`TemplateImportChecks`, `TemplatesTest` and `ProofSupportAudit` are
build checks. The audit prints every new theorem's dependencies and restricts
native dependencies to the bit-level examples. `docs/notes/m8-t1.md` records
the schema source and the proof ergonomics evidence.
