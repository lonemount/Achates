# Review fixtures: M8-T5i

The change: `lean/AchatesProof/Templates.lean` (`d20b16aea`): `loopInv`'s first conjunct binds `hpre`, so every
schema is well-formed at zero parameters, and the binder names the command reserves are derived from its own
placeholder table, not a prefix. Specification: `M8-T5:docs/promise/proof-templates.md` at `b4d51dc37`, sections 1,
2, 3.2, 5 and 6; decision "M8-T5b", round 4, items 33 and 34; the binding design (`m8-t5b-binding.md` on `M8-T5`),
steps 3 and 6 as amended in round 4.

**The property.** Each of the four schemas the command holds is the doc's block byte for byte, with the doc's
fingerprint, and is well-formed at every arity, zero included: its instance is exactly the schema with the holes
filled, the inputs and `hpre` bound as binders in that order. The binder names the command refuses are exactly the
placeholders it writes into the schema's text at that arity, with `r`, `hpre`, a `_root_` head and duplicates, each
refusal naming the placeholder; any other name, `achates`-prefixed or not, is an ordinary binder.

`run.sh [<repo root>]` runs everything and exits 0 when all pass, about 2 s and 2 CPU s. `REVIEW_M8T5I_PLANT=<dir>`
reads `<dir>/AchatesProof/Templates.olean` first, compiled from a changed copy with plain `lean`.

| File | What it holds |
|---|---|
| `expected/{exnFree,loopInv,funCorrect,equivModel}` | the four blocks of the doc at `b4d51dc37`, written by section 6's recipe |
| `expected/fingerprints.tsv` | their SHA-256, in the doc's order; `run.sh` recomputes each and compares the library's table |
| `tools/Schemas.lean` | writes the library's `schemas` (each value, the names in order) and `fingerprints`; not judged |
| `lean/ReviewM8T5i/Models/Funs.lean` | stand-in models under `ReviewM8T5i.Models`: `g`, `h`, `k`, and `seven`, `stuck`, `tick` with no parameter; not judged |
| `lean/ReviewM8T5i/Cmd.lean` | `#review_type` (alpha-equivalence after beta reduction) and `#review_binders` (the leading binders' names); not judged |
| `lean/ReviewM8T5i/Controls.lean` | must build with no message: the four schemas at zero parameters (`True`, a decidable equation, `Unit` result) and at two, each against the reviewer's instance, its binder names and its `#check` line; proofs that introduce the inputs, `hpre`, `r` and the equation by name, in that order; ordinary names (`achatesInput`, `achates`, `«achates.T3»`, `«achates.w0»`, `«achates.T0»`, `«achates.Pre»`, `«achates.w1x»`, `«achates.model2»`, and `«achates.T2»` at arity 1) admitted and kept |
| `lean/ReviewM8T5i/Refusals.lean` | must build with no message: refusals at zero parameters (witness arity, missing witness hole, a binder, a function as `pre`, holes that name the model in `pre`, `spec`, `fn` and `post`, an input to a zero-parameter witness, a `False` pre's witness) and every placeholder as a binder name in each template and position, quoted and unquoted, each with its message under `#guard_msgs`; then no refused statement or witness exists |

Plants (round 1, not committed; `build/rv5i/plants/plant.sh`): p0 the branch unchanged passes; each of these fails the
set: p1 `main`'s `Templates.lean` (the earlier schema, fingerprint and prefix rule); p2 a prefix test beside the
table; p3 no placeholder test (Lean's own errors instead of the rule's); p4 a narrower set (no `proof`, no `w<i>`
without a witness hole); p5 `Name` equality (the unquoted spelling reaches Lean's "must be atomic"); p6 a wider set
(`T<i>`, `w<i>` for i ≤ 9 at every arity); p7 `loopInv` binding `h` with a self-consistent fingerprint; p8 the
earlier `∀ $binders*, $pre $args* → …` with its fingerprint.
