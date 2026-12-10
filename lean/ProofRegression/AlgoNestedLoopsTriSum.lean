import AchatesProof
import ProofRegression.Models.java.tricky.AlgoNestedLoops.Funs

/-!
# `AlgoNestedLoops.triSum`: the nested loops' accumulator is the sum of `i * j` over `j < i < n`, modulo 2^32

M8-T3c: `loopInv` (`docs/promise/proof-templates.md` 3.2) for a nested-loop accumulator, about the model of `triSum` in
`tests/fixtures/java/tricky/AlgoNestedLoops.java` (`tests/fixtures/proof-targets.md`: "the result of `triSum n` equals
the sum of `i * j` over the pairs `j < i < n`, taken modulo 2^32"). The sum is over the natural numbers, so the
statement says that the `int` accumulator, which wraps, ends at the true sum reduced modulo 2^32.

The invariants are the two loops' (`triSum.loop0` over `i`, `triSum.loop1` over `j`): at the inner loop's state `j`,
the accumulator is the outer one plus `i * j'` for every `j' < j`; at the outer loop's state `i`, it is the sum over
the pairs `j' < i' < i`. Both loops end on every `n` (the counters stay below `2^31`), so the proof is by induction on
what each loop has left, and the witness's conjunct is the same result at `n = 4`.
-/

namespace ProofRegression.AlgoNestedLoopsTriSum

/-- The sum of `i * j` over the pairs of natural numbers `j < i < m`. -/
def pairSum (m : Nat) : Nat :=
  ((List.range m).map (fun i => ((List.range i).map (fun j => i * j)).sum)).sum

achates_theorem loopInv triSum_loopInv (n : JInt) where
    (pre := fun _ => True) (model := _root_.tricky.AlgoNestedLoops.triSum)
    post := (fun n r => r = BitVec.ofNat 32 (pairSum n.toInt.toNat)) witness := (4#32) := by
  -- The model returns that value on every `n`.
  have total : ∀ n : JInt, tricky.AlgoNestedLoops.triSum n = .ok (BitVec.ofNat 32 (pairSum n.toInt.toNat)) := by
    intro n
    have hn := BitVec.toInt_lt (x := n)
    -- A counter below `2^31` reads the same signed and unsigned.
    have hsmall : ∀ y : JInt, y.toNat < 2 ^ 31 → y.toInt = y.toNat := fun y hy =>
      AchatesProof.BV.toInt_eq_toNat y hy
    -- The inner loop: from `j`, it adds `i * j'` for each `j'` from `j` to `i - 1`.
    have inner : ∀ i : JInt, i.toNat < 2 ^ 31 → ∀ k (base j : JInt), j.toNat ≤ i.toNat → i.toNat - j.toNat = k →
        tricky.AlgoNestedLoops.triSum.loop1
            (base + BitVec.ofNat 32 (((List.range j.toNat).map (fun j' => i.toNat * j')).sum)) i j =
          .ok (base + BitVec.ofNat 32 (((List.range i.toNat).map (fun j' => i.toNat * j')).sum)) := by
      intro i hi k
      induction k with
      | zero =>
        intro base j hji hk
        have hij : j.toNat = i.toNat := by omega
        rw [tricky.AlgoNestedLoops.triSum.loop1.eq_1]
        have hge : Java.icmpge j i = true := by
          rw [Java.icmpge_def, BitVec.sle_eq_decide, hsmall i hi, hsmall j (by omega), hij]
          simp
        simp only [hge, ↓reduceIte, hij]
      | succ k ih =>
        intro base j hji hk
        rw [tricky.AlgoNestedLoops.triSum.loop1.eq_1]
        have hge : Java.icmpge j i = false := by
          rw [Java.icmpge_def, BitVec.sle_eq_decide, hsmall i hi, hsmall j (by omega)]
          simp only [decide_eq_false_iff_not, Int.not_le]
          omega
        have hj1 : (Java.iadd j 1#32).toNat = j.toNat + 1 :=
          AchatesProof.BV.iadd_toNat _ _ (by simp only [BitVec.toNat_ofNat]; omega)
        have hmul : Java.imul i j = BitVec.ofNat 32 (i.toNat * j.toNat) := by
          apply BitVec.eq_of_toNat_eq
          simp only [Java.imul_def, BitVec.toNat_mul, BitVec.toNat_ofNat]
        have hacc : Java.iadd (base + BitVec.ofNat 32 (((List.range j.toNat).map (fun j' => i.toNat * j')).sum))
              (Java.imul i j) =
            base + BitVec.ofNat 32 (((List.range (Java.iadd j 1#32).toNat).map (fun j' => i.toNat * j')).sum) := by
          rw [Java.iadd_def, hmul, hj1, List.range_succ, List.map_append, List.sum_append, BitVec.add_assoc,
            BitVec.ofNat_add]
          simp
        simp only [hge, Bool.false_eq_true, ↓reduceIte, hacc]
        exact ih base _ (by omega) (by omega)
    -- The outer loop: from `i`, with the sum over the pairs below `i`, it ends with the sum over the pairs below `n`.
    have outer : ∀ k (i : JInt), i.toNat ≤ n.toInt.toNat → n.toInt.toNat - i.toNat = k →
        tricky.AlgoNestedLoops.triSum.loop0 n (BitVec.ofNat 32 (pairSum i.toNat)) i =
          .ok (BitVec.ofNat 32 (pairSum n.toInt.toNat)) := by
      intro k
      induction k with
      | zero =>
        intro i hin hk
        have hi : i.toNat = n.toInt.toNat := by omega
        rw [tricky.AlgoNestedLoops.triSum.loop0.eq_1]
        have hge : Java.icmpge i n = true := by
          rw [Java.icmpge_def, BitVec.sle_eq_decide, hsmall i (by omega)]
          simp only [decide_eq_true_eq]
          omega
        simp only [hge, ↓reduceIte, hi]
      | succ k ih =>
        intro i hin hk
        rw [tricky.AlgoNestedLoops.triSum.loop0.eq_1]
        have hi : i.toNat < 2 ^ 31 := by omega
        have hge : Java.icmpge i n = false := by
          rw [Java.icmpge_def, BitVec.sle_eq_decide, hsmall i hi]
          simp only [decide_eq_false_iff_not, Int.not_le]
          omega
        have hrow := inner i hi i.toNat (BitVec.ofNat 32 (pairSum i.toNat)) 0#32 (by simp) (by simp)
        simp only [BitVec.toNat_ofNat, Nat.zero_mod, List.range_zero, List.map_nil, List.sum_nil,
          BitVec.add_zero] at hrow
        have hi1 : (Java.iadd i 1#32).toNat = i.toNat + 1 :=
          AchatesProof.BV.iadd_toNat _ _ (by simp only [BitVec.toNat_ofNat]; omega)
        have hstep : BitVec.ofNat 32 (pairSum i.toNat) +
              BitVec.ofNat 32 (((List.range i.toNat).map (fun j' => i.toNat * j')).sum) =
            BitVec.ofNat 32 (pairSum (Java.iadd i 1#32).toNat) := by
          rw [hi1, pairSum, pairSum, List.range_succ, List.map_append, List.sum_append, BitVec.ofNat_add]
          simp
        simp only [hge, Bool.false_eq_true, ↓reduceIte, hrow, JResult.ok_bind, hstep]
        exact ih _ (by omega) (by omega)
    simp only [tricky.AlgoNestedLoops.triSum]
    have h0 := outer _ 0#32 (by simp) rfl
    simp only [BitVec.toNat_ofNat, Nat.zero_mod] at h0
    rw [show BitVec.ofNat 32 (pairSum 0) = 0#32 by rfl] at h0
    rw [h0]
    rfl
  refine ⟨fun n _ r hr => ?_, ⟨_, total 4#32⟩⟩
  rw [total] at hr
  cases hr
  rfl

achates_witness loopInv triSum_loopInv 4#32

end ProofRegression.AlgoNestedLoopsTriSum
