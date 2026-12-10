status: approved

Diff range: `main...M8-T5j` (base `122b00f3c`, `Merge M8-T5h`;
implementation `ebd4f0379`).

Implements `M8-T5:docs/promise/proof-templates.md` sections 1, 2 and 5 at
`32ad3a4be01660137ff3deb4e90e36238bbeb094`; decision "M8-T5b", round 5,
item 42; `M8-T5:docs/notes/m8-t5b-binding.md`, steps 7 and 8, "The check"
and the round-5 tests. Also PLAN §4 D3/D7, §6.3, §8 and §13 check 6.
Schemas and fingerprints are unchanged.

The tag now records the resolved model, binder names/types and closed hole
expressions. `AchatesProof.Templates.verify` recomputes the term/environment
rules and exact schema type from that data. The statement and witness
commands call it on their own declarations; the external listing will call
it in M8-T5k. Shared helpers serve elaboration and recomputation, including
the schema parser/substitution. The public projection signatures stay stable.

Please read the common validation path, strict `Expr.equal` comparison,
imported declaration's module used for model provenance, witness kernel
defeq, and identifier round trip. The source-only rules still belong to
elaboration: the written root spelling, coercion insertion trace and written
hole set. The note explains this boundary and the inspected pinned Lean APIs.

Validation: `env -C lean lake build AchatesProof`, `make proofs`, statement
checker/self-test with the branch's draft `--doc`, M8-T1b and M8-T5i review
sets, keyword check and axiom audit all passed. `TemplatesTest` directly
sets forged records, pins the refusals with `#guard_msgs`, and rechecks all
existing instances. The snapshot passes: twelve byte-identical `#check`
results against the base command, twelve imported statements and twelve
witnesses explicitly reverified, current model regeneration, statement check
and axiom audit. No prover refusal or session 5.

Reproduce: `python3 docs/notes/m8-t5j/snapshot.py` (reads prover branches
with `git ls-tree` and `git show`, builds only under this worktree's `build/`).
Implementation, test outcomes and revisions: `docs/notes/m8-t5j.md`.
The single foreground gate finished over budget only: all 171 steps ok,
no set over its cap, no step ended by the limit (1,380.4 s wall; 5,120.8
judged CPU s of a 2,400 s share). This counts and is not rerun.
Gate result and full timing table: `docs/notes/m8-t5j/gate.md`.

## Round 1 (reviewer, 2026-10-27, on `ce813ba30`; implementation `ebd4f0379`): approved

No finding against the diff. I read `git diff main...M8-T5j -- lean/` against
`M8-T5:docs/promise/proof-templates.md` at `32ad3a4be`, sections 1, 2 and 5. I also read decision "M8-T5b", round 5,
item 42, the M8-T5j entry of `plan/M8-tasks.md`, and `m8-t5b-binding.md` steps 7 and 8, "The check" and test 11.
The diff has four parts:
- the records `Instance` and `Witness` replace the tag triples;
- the code of steps 2 to 6 is factored into shared functions: `modelSignature`, `checkBinderName`/`checkBinderType`,
  `checkHole` (now under `elabHole`), `checkFn`, `schemaType` and `checkedType`;
- `verify` reads a tag and recomputes from it;
- both commands call `verify` after they tag.

`schemaType` builds the binder text from the recorded `Name` (`nameText`, with a round-trip check) instead of the
source. Coercion insertion, the `_root_` spelling and the holes written in the syntax stay command-only, as item 42
says.

**Property.** A declaration with a tag passes `verify`, whatever route the tag came by, only when two things hold.
First, every rule of section 2 that is a property of its recorded terms or of the environment holds:
- the model by provenance, judged from the statement's own module;
- the binders' count, names and exact types;
- each hole closed, typed and reaching no root;
- `fn`'s module, the template's holes, and the fingerprint.

Second, its type is the schema at the recorded holes, as the same expression (`Expr.equal`).
A witness passes when its target is such a statement, its inputs pass the same rules, and its type is kernel-defeq to
`pre` at the inputs (for `loopInv`, the inputs are the statement's own). Both commands run `verify` on what they
declared.

**Fixtures filed:** `tests/fixtures/review/M8-T5j/` (`run.sh`, 3.5 s wall, 2.5 CPU s; `reads`: `path lean`).
`scripts/gate.sh --prove-reads M8-T5j` passes in a copy holding only what the set declares (28 s). Every module must
build with no message.
- `Honest.lean`: statements and witnesses written by the commands, covering the four templates at zero to two
  parameters. The binder names are `Exists`, `Eq`, `And` and `JResult` (names the schemas' notation uses) and the
  keyword `«end»`. `#check` pins show that the arguments are the binders and that `r` is the schema's own.
- `Planted.lean`: tags set with the public `setParam` on real, proved theorems, and never verified there. Each record
  breaks one rule, and each type is an honest statement's type with one constant or subterm changed. So the type is
  the schema at the record's holes, and only the named rule stands in the way. The plants:
  - p1: the type.
  - p2: the model prefix (`k.loop0` under `k`).
  - p3: the model module (a model of the statement's own module).
  - p4: the binder type (`BitVec 32`, which is `JInt` unfolded).
  - p5: reach (a `pre` reading the model).
  - p6 and p7: `fn`'s module (another model; `AchatesProof.Models.k`).
  - p8: the holes (a well-typed `spec` on `loopInv`).
  - p9: the fingerprint.
  - p10: a model from another root's `Models`.
  - w1: an input that reaches the model.
  - w2: a `loopInv` input that is not the statement's.
  - w3: a witness type that is not `pre` at the input.
  - w4: an untagged target.
  - w5: the input count.
  - w6: a `JLong` input under a `pre` that ignores its inputs.
  - b1: both tags on one declaration.
- `AchatesProof/ReviewM8T5jImport.lean`: calls `verify` on the imported records, from a module whose root is
  `AchatesProof`, so `getMainModule` would name the wrong `Models`. The 7 honest statements and 7 witnesses pass, and
  each plant is refused with its rule's message (`#guard_msgs`).
- `Command.lean`:
  - An `include`d section variable turns the declared witness into `False → 0#32 = 0#32`. Only the witness command's
    own `verify` refuses it, and nothing is left behind.
  - The statement command's `addDecl` never sees section variables.
  - A hygienic binder `r` (M8-T5i's O1) is now refused by the `nameText` round trip. The fixture requires only that
    the statement is refused or declared without capture, and its proof term proves both readings.

**Plants** (`tools/plants.sh <root> <fresh dir>`, committed, not run by `run.sh`; 74 s). Each plant compiles a copy of
`Templates.lean` with one rule removed and runs the set on it. The null copy passes. Each of these fails the set at its
fixtures:
- `getMainModule` for the statement's module: the honest statements are refused and p10 is admitted;
- `isDefEq` for binder types: p4;
- no reach in `checkHole`: p5 and w1;
- no `checkFn` in `checkedType`: p6 and p7;
- no holes rule: p8;
- no fingerprint check: p9;
- no `checkWitnessInputs` in `verify`: w1, w2 and w6;
- no kernel witness-type check: w3 and the included variable;
- no prefix rule: p2;
- no module rule: p3;
- no type comparison: p1;
- no `verify` in the witness command: the included variable;
- both tags read as a statement: b1;
- macro scopes erased in `nameText`: the captured `r` (`∀ r, True → ∃ r, h r = ok r`).

**What ran:**
- `env -C lean lake build AchatesProof` passes, including `TemplatesTest`.
- The builder's snapshot passes, run as a copy pointed at a fresh directory (`build/rv5j/snapshot.py`, 66 s):
  - all twelve `#check` outputs are byte-identical to the base command's;
  - all 12 imported statements and 12 witnesses are reverified;
  - `make proofs` passes, with the audit ok over 1,614 declarations;
  - the statement check with the branch's draft passes (12, 12, 4 templates);
  - the keyword check passes.
- The prover branches' own review sets `M8-T3a`, `M8-T3b` and `M8-T3c` pass against that snapshot.
- The 14 sets on this checkout that read `AchatesProof` or the check pass: M1-T3, M1-T4b, M2-T3a, M2-T3b,
  M3-D2spike, M3-S1, M3-T13a, M3-T16b, M5-cpubudget, M5-T2b, M6-T2c, M8-T1b, M8-T5e and M8-T5i.

**What I tried that did not break it:**
- Every rule of item 42, through records forged on real theorems (above): each is refused by its rule. The same
  happens in-module (`TemplatesTest`) and on import.
- Recorded binder names that the source could not have written, all refused (probe `build/rv5j/p1/Probe3.lean`):
  - by the round trip: a macro-scoped `r`, `_`, `?x` and `x.1` (`toStringWithToken` prints the first three unescaped);
  - by the parse of the schema text: `x✝` and `#x`;
  - by Lean's atomic-binder rule: `x.y` and `x._inaccessible`.

  The empty name `«»` reads back and is an ordinary binder, with no capture.
- Binder names that match the notation's globals: all admitted, with correct types. The schemas' `∃`, `=` and `∧`
  expand to pre-resolved constants.
- Strictness. Three types are refused by the type rule:
  - renamed binders (`TemplatesTest`);
  - an implicit binder `{x : JInt}`;
  - `(fun y => True) x` left unreduced. I built it as an `Expr`, because Lean's `theorem` header reduces a written
    redex itself.

  The probe is `build/rv5j/p1/Probe4.lean`. `instantiateMVars` beta-reduces the inserted holes the same way on both
  paths.
- Ill-typed record terms. A statement's hole terms are inside its type, which the kernel checked with the
  declaration. A witness input lies in no checked type, but it passes `inferType` against the binder's type. It can be
  ill-typed only where `pre` erases it, so it weakens nothing.
- Changing the schema's elaboration from the file:
  - the scan denies `notation`, `macro`, `macro_rules`, `syntax` and `elab`;
  - `open` and namespaces reach nothing, because the schema text has no unqualified global name;
  - a `local` or `scoped` change would make the check's own later `verify` differ, which errs on the refusing side.
- The command at check time and at command time. The only difference is a model or `fn` of the statement's own
  module. For the suite that needs a statement inside a generated module, and `proof-models.sh --check` owns
  `Models/`.

**Observations** (not this diff; for the architect and M8-T5k):
- **O1. The axiom audit skips a tagged statement whose name is an internal detail, and `verify` does not judge the
  declaration's kind.**
  - `scripts/print_axioms.lean` (`isAudited`) audits no `Name.isInternalDetail` name. The listing, however, reads tags
    first whatever the name (round 2, item 20).
  - (a) No code needs to run for this. `achates_theorem funCorrect _nd …` is M8-T3b's Crc32Step proof plus one step,
    `have _h : 2 + 2 = 4 := by native_decide`. On the snapshot, `make proofs` passes with the audit ok, and the
    statement check reports `ok (13 statements, 13 witnesses …)`.
  - `#print axioms _nd` shows `…_nd._native.native_decide.ax_1`, which section 5 says the audit refuses. The same file
    with the name `nd` is refused, as `REFUSED, ProofRegression.ProbeNd.nd uses the axiom …native_decide.ax_1`.
    `namespace _x` reaches the same skip through `isInternalDetail`'s prefix clause (reasoned, not run).
  - Reproduction: `tests/fixtures/review/M8-T5j/tools/audit-internal-name.sh <snapshot> <fresh dir>`. It exits 1 while
    O1 is open.
  - (b) `verify` passes a tagged `axiom` as a statement whose `spec` is false (`k a b = ok (a - b)`). It also passes a
    tagged axiom as the witness of the unsatisfiable `pre := fun x => x ≠ x` (probe `build/rv5j/p1/Probe1.lean`). With
    an ordinary name the audit refuses both; with an internal-detail name nothing does.
  - Item 42's premise is that a tag can reach a declaration by any route that runs code. Under it, (a) and (b) together
    let an unproved statement or an empty `pre` pass check 6.
  - Section 2's rules, which are the ones `verify` recomputes, say nothing of the declaration's kind or proof, so this
    is not M8-T5j's.
  - Possible repairs, for the owner to choose: audit every declaration that carries a tag, whatever its name, together
    with every axiom of the suite's modules; or have `verify` require a theorem.
  - This is the case `STATUS.md`'s M8-T4b finding ("skips names a person can write") left for "unless a reviewer finds
    the hole used".
