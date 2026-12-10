import AchatesProof
import AchatesProof.Array
import ProofRegression.Models.java.tricky.AlgoCrcStep.Funs

/-!
# `AlgoCrcStep.crc32` returns on every array (M8-T3b)

Template `exnFree` (`docs/promise/proof-templates.md` 3.1), target `tests/fixtures/java/tricky/AlgoCrcStep.java`,
`crc32(byte[])`: on every array that is not `null`, of any length the JVM allows and with any bytes, the method returns: the
outer loop over the indices and the inner loop of eight turns both end, and no index is out of range. `null` is excluded
because the method throws `NullPointerException` on it, as the JVM does. The proof is by induction on the number of
elements left, with the inner loop unfolded for its eight turns.
-/

open AchatesProof

-- A namespace of its own: the witness command's `achatesWitness` is unique only within one.
namespace ProofRegression.Crc32ExnFree

open _root_.tricky.AlgoCrcStep in
achates_theorem exnFree crc32_returns_on_every_array (d : JArrayRef JByte) where
    (pre := fun d => d.isSome = true) (model := _root_.tricky.AlgoCrcStep.crc32) := by
  -- The inner loop starts its counter at 0: eight turns and the exit, whatever the state.
  have inner : ∀ c, ∃ r, crc32.loop1 c 0#32 = .ok r := by
    intro c
    repeat (rw [crc32.loop1.eq_1]; simp only [Java.icmpge_def, Java.iadd_def, BitVec.reduceAdd, BitVec.reduceSLE,
      Bool.false_eq_true, ↓reduceIte])
    exact ⟨_, rfl⟩
  obtain _ | arr := d
  · simp at hpre
  have hlt := AchatesProof.Array.length_lt arr
  -- The loop's test `i >= d.length` on two values below 2^31 is the test on naturals.
  have hsle : ∀ i : JInt, i.toNat ≤ arr.nElems →
      (BitVec.ofNat 32 arr.nElems).sle i = decide (arr.nElems ≤ i.toNat) := by
    intro i hi
    have h1 : (BitVec.ofNat 32 arr.nElems).toNat = arr.nElems := by
      rw [BitVec.toNat_ofNat]; exact Nat.mod_eq_of_lt (by omega)
    rw [BitVec.sle_eq_decide, BV.toInt_eq_toNat _ (by rw [h1]; omega), BV.toInt_eq_toNat i (by omega), h1]
    simp
  -- The outer loop, by induction on the number of elements left: every index it reads is in range.
  have outer : ∀ n (c i : JInt), arr.nElems - i.toNat = n → i.toNat ≤ arr.nElems →
      ∃ r, crc32.loop0 (some arr) c i (some arr) = .ok r := by
    intro n
    induction n with
    | zero =>
      intro c i hn hle
      rw [crc32.loop0.eq_1]
      simp only [Java.checkNonnull_def, Java.arraylength_def, Java.icmpge_def, JResult.ok_bind,
        hsle i hle, decide_eq_true (show arr.nElems ≤ i.toNat by omega), ↓reduceIte]
      exact ⟨_, rfl⟩
    | succ n ih =>
      intro c i hn hle
      have hi : i.toNat < arr.nElems := by omega
      have hi1 : (Java.iadd i 1#32).toNat = i.toNat + 1 := BV.iadd_toNat i 1#32 (by simp; omega)
      rw [crc32.loop0.eq_1]
      simp only [Java.checkNonnull_def, Java.arraylength_def, Java.icmpge_def, JResult.ok_bind,
        hsle i hle, decide_eq_false (show ¬ arr.nElems ≤ i.toNat by omega), Bool.false_eq_true, ↓reduceIte,
        Java.checkIndex_def, hi, AchatesProof.Array.baload_ok arr i hi]
      obtain ⟨r1, hr1⟩ := inner (Java.ixor c (Java.iand ((arr.val[i.toNat]'hi).signExtend 32) 255#32))
      rw [hr1, JResult.ok_bind]
      exact ih r1 (Java.iadd i 1#32) (by omega) (by omega)
  unfold crc32
  dsimp only
  obtain ⟨r, hr⟩ := outer _ (-1#32) 0#32 rfl (by simp)
  rw [hr]
  exact ⟨_, rfl⟩

achates_witness exnFree crc32_returns_on_every_array some ⟨[49#8, 200#8, 0#8], by decide⟩

end ProofRegression.Crc32ExnFree
