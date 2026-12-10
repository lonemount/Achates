# M8-T3c: four theorems of the proof regression suite, and three gaps in the suite's mechanics

Prover, 2026-10-25, lane L2 (cores 9 and 11), nothing timed. Branch `M8-T3c` from `M8-T5`'s `3daffc9d9`; `main` merged in `48b147951`.
Lean v4.34.1. What was learned by running the macros, the check and Lean, for the next prover and for the builders.

## The theorems

| Theorem | Template | Target (model) | Pre | Proof |
|---|---|---|---|---|
| `ProofRegression.AlgoPreconditionDotPrefix.dotPrefix_exnFree` | `exnFree` | `tricky.AlgoPrecondition.dotPrefix` | `dotPrefixPre a b`: `a` not null; `b` not null and `a.length ≤ b.length`, or `a` empty | induction on `a.length - i` |
| `ProofRegression.AlgoBinSearchSearch.search_exnFree` | `exnFree` | `tricky.AlgoBinSearch.search` | `nonNullPre a key`: `a` not null | strong induction on `hi + 1 - lo`, with `0 ≤ lo ≤ hi + 1 ≤ a.length` |
| `ProofRegression.AlgoBinSearchSearch.search_loopInv` | `loopInv` | `tricky.AlgoBinSearch.search` | `sortedPre a key`: `a` not null, `Pairwise (·.toInt ≤ ·.toInt)` | `fixpoint_induct` on `search.loop1`; the witness conjunct is `search_exnFree` at the witness |
| `ProofRegression.AlgoNestedLoopsTriSum.triSum_loopInv` | `loopInv` | `tricky.AlgoNestedLoops.triSum` | `True` | total: induction on each loop's remaining count; both conjuncts from it |

`search_loopInv`'s `post` is `searchPost a key`: `r ≥ 0` → the element at `r` is `key`; `r < 0` → `p = -(r + 1)` has `p ≤ a.length`, every
element below `p` is less than `key` and every element from `p` is greater. `triSum_loopInv`'s `post` is `r = BitVec.ofNat 32 (pairSum n.toInt.toNat)`,
`pairSum m` the natural-number sum of `i * j` over `j < i < m`. In session 1 both `post`s named the theorem's parameters (the macro put
`$post` under the schema's `∀ $binders*`). Session 2 (decision "M8-T5b", item 5: every hole term is elaborated closed, and `loopInv`'s
`$post` is `T₁ → … → Tₙ → R → Prop`, applied to `$args* r`): `post := (searchPost)` and `post := (fun n r => r = BitVec.ofNat 32 (pairSum
n.toInt.toNat))`, closed. The elaborated statements are the same propositions as before (`#check`: `… → searchPost a key r` and
`… → r = BitVec.ofNat 32 (pairSum n.toInt.toNat)`, the command beta-reduces the applied `fun`), and the proofs needed no change; one unused
name in `search_exnFree`'s proof became `_h1` (a linter warning since session 1).

The elaborated statements (`#check` with `pp.fullNames`; the command is `env -C lean lake env lean <file>` on a file that imports the three
modules) are in `docs/reviews/M8-T3c.md`.

## Gap 1 (known): the check does not compile, and a witness leaves no declaration

Answered by M8-T1b (`AchatesProof.templateOf?`/`witnessOf?`, a named witness), merged into `M8-T3c` at `8e18b734d` (2026-10-26).

`scripts/check-proof-statements.sh` on a non-empty `lean/ProofRegression/` fails with `check_statements.lean failed`;
`env -C lean lake env lean --run ../scripts/check_statements.lean ProofRegression.AlgoPreconditionDotPrefix` says
`Unknown identifier AchatesProof.witnessOf?` and `... AchatesProof.templateOf?`. This is `STATUS.md`, "Blockers", "M8-T4 → M8-T1": the two
functions are not in `lean/AchatesProof/Templates.lean`, and `achates_witness` elaborates an `example`, which keeps no attribute. A copy of
the lister that reads `AchatesProof.Templates.templateAttr.getParam?` and `witnessAttr.getParam?` instead (two lines changed; kept under
`build/m8-t3c/`, not committed) lists the four statements with their template names and the doc's fingerprints, and no witness:
`scripts/check-proof-statements.sh --listing` on that listing refuses each theorem as having no witness.

## Gap 2 (new): Lean writes a model's equation lemmas into the proof's module, and the check counts them as statements

Answered by M8-T4b (the check leaves out the names Lean realizes on first use), merged into `M8-T3c` at `8e18b734d` (2026-10-26).

`rw [f.eq_1]`, `unfold`, `f.eq_unfold` and `f.fixpoint_induct` of a `partial_fixpoint` model function make Lean *realize* the reserved
declarations `f.eq_def`, `f.eq_1`, `f.eq_unfold`, `f.fixpoint_induct` on first use, in the module that uses them (inside a `theorem` or `def`;
inside an `example` they are discarded with it). `scripts/check_statements.lean` lists every proposition defined in a module of
`lean/ProofRegression/` whose name is not `Name.isInternalDetail`; `eq_1` is internal (`eq_` and digits), but `eq_def`, `eq_unfold` and
`fixpoint_induct` are not. On this branch the listing has, besides the four statements:

```
statement	tricky.AlgoBinSearch.search.loop1.eq_def	-	-
statement	tricky.AlgoBinSearch.search.loop1.fixpoint_induct	-	-
statement	tricky.AlgoNestedLoops.triSum.loop0.eq_def	-	-
statement	tricky.AlgoNestedLoops.triSum.loop1.eq_def	-	-
statement	tricky.AlgoPrecondition.dotPrefix.loop0.eq_def	-	-
```

and the check refuses each ("has no achates_template attribute"). A proof about a model with a loop cannot avoid them: the template's own
technique (`fixpoint_induct`, 3.2) and every unfolding of a loop realize one. A probe module with one `def` per form (`have := @f.fixpoint_induct`,
`f.eq_1`, `f.eq_unfold`) listed `eq_def`, `eq_1` (internal), `eq_unfold` and `fixpoint_induct`, each in the probe's module. What the check could
do instead is the builder's to decide (`STATUS.md`, "Blockers", the entry of M8-T3c): for instance leave out a declaration that is a reserved
name of a declaration defined under `ProofRegression.Models` (`Lean.isReservedName`; a user cannot declare a reserved name by hand).

## Gap 3 (new, worked around): an array literal does not pass the witness's round trip

Answered by M8-T1b (inline array readback; `STATUS.md`, "Findings", M8-T5b's entry). `M8-T3c` keeps its named literals, which pass too.

The template doc's holes table allows "an array literal" as a witness term. `achates_witness` delaborates the closed precondition and
elaborates it again (`Templates.lean`, the `Kernel.isDefEq` round trip). A `JArray` literal carries its length proof
(`some ⟨[1#32, 2#32], by decide⟩`, or `some (AchatesProof.Array.mk [1#32, 2#32])`), which prints as `⋯`; the second elaboration reads `⋯`
as a hole, warns, and the command fails with `witness precondition did not round-trip through syntax`. A named literal passes:
`def witnessA : JArrayRef JInt := some ⟨[1#32, 3#32, 5#32], by decide⟩` and `achates_witness exnFree search_exnFree witnessA, 3#32`
(`decide` unfolds the name). Both files with array parameters use that form.

## Proof recipes that worked (for the next prover)

- **Signed comparisons:** `rw [Java.icmpge_def, BitVec.sle_eq_decide]` (or `icmpgt_def`, `slt_eq_decide`), then
  `AchatesProof.BV.toInt_eq_toNat` for a value below `2^31`.
- **`int` arithmetic that does not wrap:** `simp only [Java.iadd_def, BitVec.toInt_eq_toNat_cond] at *; bv_omega` proves
  `(iadd m 1).toInt = m.toInt + 1` (`0 ≤ m < 2^31 - 1`), `(isub m 1).toInt = m.toInt - 1` (`0 ≤ m`) and
  `(ineg (iadd lo 1)).toInt = -(lo.toInt + 1)` (`0 ≤ lo`). The midpoint `(lo + hi) >>> 1` needs the shift count normalized first:
  `1#32 &&& 31#32 = 1#32` by `decide`, `BitVec.ushiftRight_eq'`, `BitVec.toNat_ushiftRight`, `Nat.shiftRight_eq_div_pow`,
  `Nat.reducePow`, `Nat.reduceMod`, then `omega` on `toNat`.
- **Array steps:** `simp only [Java.checkNonnull_def, Java.checkIndex_def, h, Java.iaload_def, AchatesProof.Array.loadElem_ok _ _ h,
  JResult.ok_bind]` with `h : i.toNat < x.nElems` (from `AchatesProof.Array.index_lt_iff_length`).
- **`fixpoint_induct`** of a loop fixes the arguments the recursive calls pass unchanged (`a`, `key`, `#P0` for `search.loop1`) and
  inducts over the rest: `loop1.fixpoint_induct a key p0 (fun f => ∀ lo hi, inv lo hi → ∀ res, f lo hi = .ok res → out res)`.
  Admissibility: `Lean.Order.admissible_pi_apply _ fun lo => Lean.Order.admissible_pi_apply _ fun hi => Lean.Order.admissible_pi _ fun _ =>
  Lean.Order.admissible_pi _ fun res => JResult.admissible_eq_ok _ _`. The invariant and the exit property as local `let`s; `dsimp only [out]`
  before `omega` reduces the tuple projections.
- **Sortedness:** `List.pairwise_iff_getElem` and `List.getElem?_eq_some_iff`.
- **Wrapping sums:** state the accumulator as `BitVec.ofNat 32 (Nat sum)` and step with `List.range_succ`, `List.map_append`,
  `List.sum_append`, `BitVec.ofNat_add`, and `BitVec.eq_of_toNat_eq` for `imul i j = BitVec.ofNat 32 (i.toNat * j.toNat)`.

## Runs

`make proofs`: ok after each theorem (the last: 72/73 Lake jobs, `audit-axioms: 1259 declarations audited, 800 use standard axioms`, `ok`;
no native dependency in `ProofRegression`). `scripts/check-proof-statements.sh`: exit 2 after each theorem, gap 1. The hook's `make t0` on each
commit: ok (wall 6 to 8 s). No goal got stuck, so `bin/achates counterexample` was not needed. No gate (the proofs-only rule).

After `main` (M8-T1b, M8-T4b) merged in `8e18b734d` (2026-10-26, no conflict, the proof files unchanged): `make proofs` ok (29.5 s wall;
75 Lake jobs; `audit-axioms: 1294 declarations audited, 803 use standard axioms`; the 21 native declarations are all `AchatesProof`'s,
none in `ProofRegression`); `scripts/check-proof-statements.sh`: exit 0, `check-proof-statements: ok (4 statements, 4 witnesses, 4 templates
in the doc)` (3.6 s wall).

Session 2 (2026-10-26, after `main` with M8-T5c and M8-T5d, then `M8-T5` with the amended templates, merged, no conflict): the two `post`s
rewritten closed; `make proofs` ok (31 s wall; `audit-axioms: 1358 declarations audited, 819 use standard axioms`, `ok`; the 21 native
declarations all `AchatesProof`'s); `scripts/check-proof-statements.sh` exit 0, `ok (4 statements, 4 witnesses, 4 templates in the doc)`;
`#print axioms` of each of the four theorems: `[propext, Classical.choice, Quot.sound]`. The command refused no hole. Nothing timed.
