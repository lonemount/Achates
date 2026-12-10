import ReviewM8T3c.Cmd
import ProofRegression.AlgoPreconditionDotPrefix
import ProofRegression.AlgoBinSearchSearch
import ProofRegression.AlgoNestedLoopsTriSum

/-!
The reviewer's readings that the oracle module (`expected/Oracle.lean`) needs, M8-T3c:
- a `Decidable` instance for the quantifier `∀ j v, l[j]? = some v → P j v` over a list, so that `searchPost`, unfolded
  as the prover wrote it, is decided by its connectives; nothing here depends on the shape of `searchPost`;
- `pairSum`'s closed form `m (m - 1) (m - 2) (3m - 1) / 24`, the reviewer's reading of the sum of `i * j` over
  `j < i < m`, by which `decide` reaches the `post` of `triSum_loopInv` at large `n`.
-/

namespace ReviewM8T3c
open ProofRegression

instance decForallGetElem? {α : Type} (l : List α) (P : Nat → α → Prop) [∀ j v, Decidable (P j v)] :
    Decidable (∀ (j : Nat) (v : α), l[j]? = some v → P j v) :=
  decidable_of_iff (∀ (j : Nat) (h : j < l.length), P j (l[j]'h)) (by
    constructor
    · intro h j v hv
      obtain ⟨hj, rfl⟩ := List.getElem?_eq_some_iff.1 hv
      exact h j hj
    · intro h j hj
      exact h j _ (List.getElem?_eq_getElem hj))

instance (a : JArrayRef JInt) (key r : JInt) : Decidable (AlgoBinSearchSearch.searchPost a key r) := by
  unfold AlgoBinSearchSearch.searchPost; infer_instance

/-! ### triSum -/

/-- The reviewer's reading of `pairSum`: the closed form of the sum of `i * j` over `j < i < m`. -/
def closedVal (m : Nat) : Nat := m * (m - 1) * (m - 2) * (3 * m - 1) / 24

theorem rowSum (i m : Nat) : 2 * ((List.range m).map (fun j => i * j)).sum = i * (m * (m - 1)) := by
  induction m with
  | zero => simp
  | succ k ih =>
    rw [List.range_succ, List.map_append, List.sum_append]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Nat.add_zero, Nat.add_sub_cancel]
    rw [Nat.mul_add, ih]
    cases k with
    | zero => simp
    | succ k => grind

theorem pairSum_closed (m : Nat) : 24 * AlgoNestedLoopsTriSum.pairSum m = m * (m - 1) * (m - 2) * (3 * m - 1) := by
  induction m with
  | zero => simp [AlgoNestedLoopsTriSum.pairSum]
  | succ k ih =>
    have h := rowSum k k
    simp only [AlgoNestedLoopsTriSum.pairSum] at ih ⊢
    rw [List.range_succ, List.map_append, List.sum_append]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Nat.add_zero, Nat.add_sub_cancel]
    rcases k with _ | _ | k
    · simp
    · simp
    · grind

theorem pairSum_eq_closed (m : Nat) : AlgoNestedLoopsTriSum.pairSum m = closedVal m := by
  unfold closedVal
  rw [← pairSum_closed m, Nat.mul_div_cancel_left _ (by decide)]

/-- The values the target's sentence gives at small `n`, by hand: `triSum 4 = 1*0 + 2*0 + 2*1 + 3*0 + 3*1 + 3*2`. -/
example : AlgoNestedLoopsTriSum.pairSum 4 = 11 := by decide
example : AlgoNestedLoopsTriSum.pairSum 2 = 0 := by decide
example : AlgoNestedLoopsTriSum.pairSum 3 = 2 := by decide

#review_axioms rowSum pairSum_closed pairSum_eq_closed


end ReviewM8T3c
