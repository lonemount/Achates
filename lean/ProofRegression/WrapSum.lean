import AchatesProof
import ProofRegression.Models.java.tricky.AlgoWrapSum.Funs

/-!
# The sum of an `int[]` wraps (M8-T3a)

`tricky.AlgoWrapSum#sum([I)I` (`tests/fixtures/java/tricky/AlgoWrapSum.java`, javac): for every array that is not `null`, the
model returns the integer sum of the elements' values, reduced to 32 bits (`BitVec.ofInt 32`, two's complement). Template
`funCorrect`. The proof is by induction on the number of elements the loop has still to read: the loop's state after `i`
elements is the partial sum of the first `i`.
-/

namespace ProofRegression.WrapSum

open AchatesProof

achates_theorem funCorrect sum_correct (a : JArrayRef JInt) where
  (pre := fun (a : JArrayRef JInt) => a.isSome = true) (model := _root_.tricky.AlgoWrapSum.sum)
  spec := (fun (a : JArrayRef JInt) => match a with
    | some arr => BitVec.ofInt 32 (arr.val.map BitVec.toInt).sum
    | none => 0#32) := by
  have loop : ∀ n (arr : JArray JInt) (s i : JInt), arr.nElems - i.toNat = n → i.toNat ≤ arr.nElems →
      tricky.AlgoWrapSum.sum.loop0 (some arr) s i (some arr) =
        .ok (s + BitVec.ofInt 32 ((arr.val.drop i.toNat).map BitVec.toInt).sum) := by
    intro n
    induction n with
    | zero =>
      intro arr s i hn hi
      have hbound := arr.property
      rw [tricky.AlgoWrapSum.sum.loop0.eq_1]
      have heq : i.toNat = arr.val.length := by simp only [JArray.nElems] at *; omega
      have hge : Java.icmpge i (BitVec.ofNat 32 arr.val.length) = true := by
        simp only [Java.icmpge_def, BitVec.sle, BitVec.toInt, BitVec.toNat_ofNat, JArray.nElems] at *
        split <;> split <;> simp <;> omega
      simp [Java.checkNonnull_def, Java.arraylength_def, hge, heq, JArray.nElems]
    | succ k ih =>
      intro arr s i hn hi
      have hbound := arr.property
      rw [tricky.AlgoWrapSum.sum.loop0.eq_1]
      have hlt : i.toNat < arr.val.length := by simp only [JArray.nElems] at *; omega
      have hge : Java.icmpge i (BitVec.ofNat 32 arr.val.length) = false := by
        simp only [Java.icmpge_def, BitVec.sle, BitVec.toInt, BitVec.toNat_ofNat, JArray.nElems] at *
        split <;> split <;> simp <;> omega
      have hsucc : (Java.iadd i 1#32).toNat = i.toNat + 1 := by
        simp only [Java.iadd_def, BitVec.toNat_add, BitVec.toNat_ofNat, JArray.nElems] at *
        omega
      simp [Java.checkNonnull_def, Java.arraylength_def, hge, Java.checkIndex_def, hlt, Java.iaload_def,
        JArray.loadElem, JArray.nElems]
      simp only [JArray.nElems] at hn hi
      rw [ih arr _ _ (by simp only [JArray.nElems]; omega) (by simp only [JArray.nElems]; omega), hsucc]
      rw [← List.map_drop, List.drop_eq_getElem_cons hlt, List.map_cons, List.sum_cons, BitVec.ofInt_add,
        BitVec.ofInt_toInt, Java.iadd_def, BitVec.add_assoc]
      rfl
  cases a with
  | none => simp at hpre
  | some arr =>
    unfold tricky.AlgoWrapSum.sum
    simp only
    rw [loop _ arr 0#32 0#32 rfl (by simp)]
    simp

/-- The witness's array, three elements whose sum wraps. A named constant, written in session 1, when `achates_witness` did not
read back an array written inline as `⟨[…], by decide⟩`; since M8-T1b it does, and `decide` checks the `pre` at it either way. -/
def sumWitness : JArray JInt := ⟨[2147483647#32, 1#32, 5#32], by decide⟩

achates_witness funCorrect sum_correct some sumWitness

end ProofRegression.WrapSum
