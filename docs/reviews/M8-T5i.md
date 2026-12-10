status: approved

Diff range: `main...M8-T5i` (base `4d55f602e`, implementation `d20b16aea`).

Implements branch `M8-T5`'s `docs/promise/proof-templates.md`, sections
1, 2, 3.2, 5 and 6, at `b4d51dc379cd52b31f1859856190adc1a6c3a7a1`;
decision `M8-T5b`, round 4, items 33 and 34; design
`docs/notes/m8-t5b-binding.md`, steps 3 and 6 as amended in round 4.
Relevant PLAN sections: §4 D3/D7, §6.3 and §13 check 6.

`loopInv` binds `hpre` in its first conjunct, making the schema parse at
zero parameters. Its bytes and fingerprint match the draft. One placeholder
table supplies both substitutions and reserved binder names; `achatesInput`
is admitted, the actual placeholder spellings refused. Model provenance,
hole validation and the witness command are unchanged.

Review the table-derived set, the schema bytes, all four zero- and
two-parameter instances in `AchatesProof.TemplatesTest`, the actual guarded
`#check` output and the unchanged introduction order. The zero-parameter
`loopInv` witness supplies no input. The model stand-in is under
`AchatesProof.Models`.

Validation:

- `env -C lean lake build AchatesProof`: passes, including the test module.
- `make proofs`, `scripts/check-proof-statements.sh --self-test`, the
  checkout's statement check with the branch doc as `--doc`, and the
  forbidden-keyword check: pass.
- The snapshot with all three prover branches builds; its `make proofs`
  passes, including regenerated models and the axiom audit. Both M8-T3c
  `loopInv` proofs build unchanged. No prover statement or proof is refused.
- Snapshot statement check: exactly the four expected M8-T5h `bv_decide`
  certificate-axiom listing refusals, named with files and rule in
  `STATUS.md` and [the implementation note](../notes/m8-t5i.md).
- One lane-T gate: all 170 steps OK, over budget only; no set over cap,
  nothing ended by the limit. Counts under the task rule; no rerun.
  [Full table and probe readings](../notes/m8-t5i-gate.md).

The implementation note records source refs and snapshot reconstruction.
The reviewer should build the test module and rerun the snapshot check
against the branch doc; its four listing refusals remain M8-T5h's work.

## Round 1 (reviewer, 2026-10-26, on `d20b16aea`): approved

No finding. I read the diff (`git diff main...M8-T5i -- lean/`) against `M8-T5:docs/promise/proof-templates.md` at
`b4d51dc37` (sections 1, 2, 3.2, 5 and 6), decision "M8-T5b", round 4, items 33 and 34, and the binding design's steps 3
and 6 as amended in round 4. The diff has three parts: `loopInv`'s bytes and fingerprint; one placeholder table that
supplies the text substitution, the expression replacement and the reserved binder names; and the stand-in `seven`
with the test cases. Model provenance, `elabHole`, the reach walk and `achates_witness` are unchanged.

**Property.** Each of the four schemas the command holds is the doc's block byte for byte, with the doc's fingerprint.
Each is well-formed at every arity, zero included: its instance is exactly the schema with the holes filled, with the
inputs and `hpre` bound as binders in that order. The binder names the command refuses are exactly the placeholders it
writes into the schema's text at that arity, plus `r`, `hpre`, a `_root_` head and duplicates. Each refusal names the
placeholder. Any other name, `achates`-prefixed or not, is an ordinary binder.

**Fixtures filed:** `tests/fixtures/review/M8-T5i/` (`run.sh`, about 2 s and 2 CPU s; `reads`: `path lean`).
- `expected/`: the doc's four blocks and their SHA-256, written by section 6's recipe. `run.sh` compares them with the
  library's own `schemas` and `fingerprints` values (`tools/Schemas.lean`): the same names in the same order, the
  same bytes, the same table.
- `Controls.lean` must build with no message. It holds the four schemas at zero parameters (`pre := True`, a decidable
  equation, a `Unit` result) and at two. Each statement is checked against my own instance of its schema (alpha-equivalent
  after beta reduction), by its leading binder names (`[hpre, r]`, `[a, b, hpre, r]`) and by its `#check` line. Its
  proofs introduce the inputs, `hpre`, `r` and the equation by name and type, in that order. Its witnesses take no
  input at zero parameters. Ordinary names are admitted and kept: `achatesInput`, `achates`, `«achates.T3»`,
  `«achates.w0»`, `«achates.T0»`, `«achates.Pre»`, `«achates.w1x»`, `«achates.model2»`, and `«achates.T2»` at arity 1.
- `Refusals.lean` must build with no message. Each refusal's text is held by `#guard_msgs`, and a final `run_meta` shows
  that no refused statement or witness exists.
  - At zero parameters: a witness term, a missing witness hole, a binder, a function as `pre`, holes that name the model
    (`pre := (∃ r, stuck = .ok r)`, a `spec` matching on it, an `fn` alias, `post := fun r => seven = .ok r`), an input
    to a zero-parameter `achates_witness`, and a `False` pre's witness.
  - Each placeholder as a binder name, in every template and both positions: `T2`, `w2`, `pre`, `spec`, `post`, `fn`,
    `model` and `proof`; `w1` in `exnFree`, which has no witness hole; unquoted `achates.T1` and `achates.w1`; one name in
    two spellings; and `hpre` in `loopInv`.

The set passes on the branch. `scripts/gate.sh --prove-reads M8-T5i` passes in a copy holding only `lean/`.

**What ran:**
- `lake build AchatesProof`, including `TemplatesTest`, passes. So do `check-proof-statements.sh --self-test`,
  `exec-keywords.sh`, and the checkout's check with the branch doc as `--doc`. In that check the values step wrote
  `build/proof-schemas/`, and its `loopInv` hashes to `44fddaf6…`.
- The snapshot, rebuilt by my own script from git objects only:
  - The base is `4d55f602e`. On it go `lean/ProofRegression` from `9d034924e`, `132a3b71e` and `c8f261e6e`, the
    branch's `lean/AchatesProof*` from `d20b16aea`, the doc from `b4d51dc37`, and the goldens the models' `SOURCE`
    files name.
  - `lake build AchatesProof ProofRegression` passes, and so does `make proofs` (with its audit).
  - The statement check exits 1 with exactly the four `bv_decide` certificate-axiom listing refusals named in the request
    (`Adler32` `ax_11` and `ax_5`, `Crc32Step` `ax_11`, `PopTricks` `ax_9`). They are M8-T5h's.
  - Both `M8-T3c` `loopInv` proofs (`triSum_loopInv`, `search_loopInv`) build unchanged.
  - The prover branches' review sets `M8-T3a`, `M8-T3b` and `M8-T3c` pass against the snapshot. That includes
    `M8-T3c`'s statement pins, which were written for the arrow form and compare by `Expr.eqv`.
- The 13 sets on this checkout that build against `AchatesProof` pass: M1-T3, M1-T4b, M2-T3a, M2-T3b, M3-D2spike,
  M3-S1, M3-T13a, M3-T16b, M5-cpubudget, M5-T2b, M6-T2c, M8-T1b and M8-T5e.

**Plants** (each a changed copy of `Templates.lean`, compiled as `REVIEW_M8T5I_PLANT` reads it; `build/rv5i/plants`,
not committed). The unchanged copy (p0) passes. Each of these fails the set:
- p1: `main`'s file (the earlier schema, fingerprint and prefix rule).
- p2: a prefix test beside the table.
- p3: no placeholder test. Lean's own "identifier or `_` expected" then replaces the rule's message, and `«achates.w1»`
  in `exnFree` is admitted.
- p4: a narrower set, with no `proof` and no `w<i>` without a witness hole.
- p5: `Name` equality. The unquoted spelling then reaches Lean's "invalid binder name …, it must be atomic".
- p6: a wider set: `T<i>` and `w<i>` for i ≤ 9 at every arity.
- p7: `loopInv` binding `h`, with a fingerprint that matches its own bytes.
- p8: the earlier `∀ $binders*, $pre $args* → …` with `6bbb547a…`. This one does not parse at zero parameters.

**What I tried that did not break it:**
- **The set against the table.**
  - `replace` rewrites only identifiers whose `Name` is a placeholder from the table. The binder test compares
    `toString (escape := false)` against the same table, so every name `replace` could rewrite is refused.
  - Exactly two `Name`s print as `achates.pre`. One is the quoted single component, which the text writes. The other is
    the unquoted pair, which Lean refuses as a binder anyway (not atomic), so the command's test only gives it the rule's
    message.
  - `«achates.proof»` and the holes a template lacks are reserved without being replaced. They are in the doc's list.
  - `fillSchema`'s first-match order, with the new keys, cannot misread a `$` token of the four schemas: `pre`/`post`,
    `witness*`/`w1`.
- **Zero parameters.** `$binders*`, `$args*` and `$witness*` become empty strings in all four texts. The non-`loopInv`
  telescope introduces `hpre` alone, even when `pre` is itself a `∀`. The witness command takes `True` from the
  first conjunct, refuses an input ("too many witness inputs"), and its `loopInv` arity comparison is `[] = []`.
- **`hpre` now bound in `loopInv`.** Holes are closed and inserted as expressions, so they cannot see it. A binder named
  `hpre` is still refused. `#check` prints the unused binder as an arrow, as the design allows.

**Observations** (no fixture; outside items 33 and 34, and not introduced here):
- O1. **A macro-written binder, for the architect.**
  - The binder tests judge `x.getId`. The schema text gets the identifier's spelling, and `Syntax.reprint` of a
    synthetic identifier is its raw value, so the names part company when a hygienic macro writes the binder. A
    macro that passes the kind and the theorem name as `mkIdent` and writes `(r : JInt)` in its quotation gets
    `rcap (r : JInt) (hpre : True) : ∃ r, g r = JResult.ok r`, declared and tagged `exnFree` for `g`. The schema's
    `∃ r` captures the input, and `g` diverges on every nonzero input. The `loopInv` form gives
    `(∀ (r : JInt), True → ∀ (r : JInt), g r = JResult.ok r → r = 0#32) ∧ …`.
  - `main` (`4d55f602e`) declares the same two statements.
  - The route is closed in `lean/ProofRegression/`: the check's scan refuses `macro`, `syntax`, `elab`, `notation` and
    the rest before any build.
  - On this branch a hygienic `«achates.pre»` binder is still refused, by Lean's "identifier or `_` expected" from the
    parsed text. On `main` the prefix rule refused it, after a PANIC in `Name.getString!` on the macro-scoped name, a
    call the branch removed.
  - The class is M8-T5e round 1's F1: the check judges another object than the one used. Judging the names that the
    parsed `$binders*` carry, or refusing a binder identifier that is not original source (macro scopes, synthetic
    `SourceInfo`), would close it for consumers too.
  - Probe: `build/rv5i/p1/src/ReviewM8T5i/Probe3.lean`, not committed. It is three macros that build the kind and the
    theorem name with `mkIdent` and quote the rest.
- O2. **Error positions.** An error Lean raises while elaborating the parsed schema text is reported at that text's
  offsets, mapped onto the file. For example, "invalid binder name `achates.x`, it must be atomic" was reported at a
  probe's line 2, inside its imports. This predates the branch (since M8-T5c). It is cosmetic, since no check reads
  positions.
