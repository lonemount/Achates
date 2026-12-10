# M8-T3a: proofs about the emitted models (prover, 2026-10-25)

Lean v4.34.1, `AchatesProof` of M8-T1, the models by `scripts/proof-models.sh --update`. What worked, and what the tools did not take.

## The route that closed every proof

- A loop (`<method>.loop0`, `partial_fixpoint`) or a recursive model: a `have` that states the loop's result for a measure `n`, proved
  by `induction n` (a counter: elements left to read) or `induction n using Nat.strongRecOn` (a value that shrinks: the remainder, a sum).
  Each case starts with `rw [<f>.eq_1]` (the generated equation), then `simp [Java.<op>_def, …]` with the sealed operations' equations
  and the facts of the case (`hb0 : b ≠ 0#32`, `hlt : i.toNat < arr.val.length`, the comparison's value as a `Bool` equation), then
  `rw [ih …]` on the recursive call and the arithmetic. `jstep*` was not needed: `simp` reduced every bind of `ok`.
- The comparisons are `Bool`s over `BitVec.sle`/`slt`. On values known to be below `2^31`,
  `simp only [Java.icmple_def, BitVec.sle, BitVec.toInt]` then `split <;> split <;> simp <;> omega` decides them.
- `0 ≤ x.toInt` (a precondition a reader reads as "nonnegative") gives `x.toNat < 2 ^ 31` by
  `rw [BitVec.toInt_eq_toNat_cond] at h; split at h <;> omega`; `x.msb = false` by `simp [BitVec.msb_eq_decide]; omega`.
- `a.srem b = a % b` when both `msb` are false: `rw [BitVec.srem_eq, ha, hb]`. Then `BitVec.toNat_umod`, `Nat.gcd_rec`,
  `Nat.gcd_sub_self_left`/`_right`, `BitVec.toNat_sub_of_le`.
- The integer sum reduced to 32 bits: `BitVec.ofInt_add`, `BitVec.ofInt_toInt`, `List.drop_eq_getElem_cons`, `List.map_drop`.
- A method body's `let x := …` lines are `have`s after `unfold`: `simp only` removes them before `rw` with a loop's result.
- A `have` cannot be named `rec` (a keyword).

## What the tools did not take

- **`scripts/check_statements.lean` and the equations made on demand.** `rw [<f>.eq_1]` makes `<f>.eq_1` and `<f>.eq_def` in the module
  that first asks for them, here the prover's module. `Name.isInternalDetail` skips `eq_1` but not `eq_def`, so the check lists
  `<f>.eq_def` as a statement without a template and refuses it. `Lean.isReservedName env n` (`Lean/ResolveName.lean`) is true for
  every name Lean makes on demand (`Lean/Meta/Eqns.lean`; `PartialFixpoint/Induction.lean`: `fixpoint_induct`, `partial_correctness`).
  `STATUS.md`, "Blockers", M8-T3a → M8-T4.
- **`achates_witness` and an inline array.** `elabWitness` delaborates the precondition at the inputs and elaborates the text again; the
  anonymous constructor `⟨[…], h⟩` of `JArray` prints without its type and with its proof as `⋯`, and does not elaborate. A named
  constant (`def sumWitness : JArray JInt := ⟨[…], by decide⟩`) does. `STATUS.md`, "Findings".
- **`scripts/proof-models.sh --update` and a JDK import.** A model whose `Funs.lean` has `import AchatesExec.Jdk.Math` (AlgoGcdEdge,
  `Math.abs`) is refused. `STATUS.md`, "Blockers", M8-T3a → M8-T4.
- **The statement check on this tree** stops compiling (`AchatesProof.templateOf?`, `witnessOf?` unknown): the M8-T4 → M8-T1 need in
  `STATUS.md`, "Blockers". The evidence for the four statements is from a copy of `scripts/check_statements.lean` under `build/` that
  reads `AchatesProof.Templates.templateAttr.getParam?` and `witnessAttr.getParam?` instead, then
  `scripts/check-proof-statements.sh --listing <its output>`: each statement with its template and the fingerprint of
  `docs/promise/proof-templates.md`; the refusals are the missing witnesses (an `example` keeps no attribute) and the `eq_def`s.

## Session 2 (2026-10-26): after M8-T1b and M8-T4b

Merging `main` at `31107721d` answered all three points above, and no proof file changed. The real
`scripts/check-proof-statements.sh` exits 0 (4 statements, 4 witnesses): the `eq_def`s are left out as reserved names, the
witnesses are named theorems that `AchatesProof.witnessOf?` reads, and an inline array is accepted. `WrapSum.lean` still uses its
named constant.

## Round 2 (2026-10-26): `$fn` a constant of the statement's module

After `main` (M8-T5c, M8-T5d) and `M8-T5` (decision "M8-T5b") merged, `achates_theorem equivModel` refuses an `fn` that is a model
function (`fn module rule`); `gcdSubtract_eq_gcdEuclid` now takes `fn := (euclid)`, a function `GcdSubtract.lean` defines:
`if b = 0#32 then .ok a else euclid b (a % b)`, `termination_by b.toNat`. The theorem keeps its name (Euclid's gcd, now written by
hand), so the reviewer's pin finds it; only its `fn` changed. What the tools did with it:

- A well-founded `def` in a statement's module passes the statement check: `euclid` is a definition, and `euclid.eq_1`,
  `euclid.eq_def` (made by `rw [euclid]`) are reserved names the check leaves out. A helper *theorem* would be refused (no template),
  so the fact about `euclid` is a `have` inside the proof, as the loop facts are.
- Lean turns the `if` into a `dite` for the termination proof: in `decreasing_by` the hypothesis is there, unnamed, and
  `‹¬b = 0#32›` reaches it. Writing `if h : …` instead makes the unused-variables linter warn (it does not count a use in
  `decreasing_by`).
- `if_false` is deprecated in Lean v4.34.1; `ite_false` is its name.
- The fact about `euclid` needs no precondition: `euclid a b = .ok (BitVec.ofNat 32 (Nat.gcd a.toNat b.toNat))` for every `a b`
  (`BitVec.umod` is the remainder of the unsigned values), by strong induction on `b.toNat` as `GcdIter`'s loop. The file no
  longer imports `ProofRegression.GcdIter`.
- A `match` in a hole is elaborated before the theorem exists (M8-T5c: holes are closed terms), so its matcher is no longer
  `<thm>.match_1` but a private auxiliary of the module: `WrapSum`'s `spec` uses `_private.ProofRegression.WrapSum.0.match_4`
  (read from `sum_correct`'s type with `Expr.getUsedConstants`). The reviewer's pin that names `sum_correct.match_1` fails for that.
