import AchatesProof
import AchatesProof.Array
import ProofRegression.Models.java.tricky.AlgoAdler.Funs

/-!
# `AlgoAdler.adler32` is the Adler-32 checksum of RFC 1950 (M8-T3b)

Template `funCorrect` (`docs/promise/proof-templates.md` 3.3), target `tests/fixtures/java/tricky/AlgoAdler.java`,
`adler32(byte[])`: on every array that is not `null` (the method throws `NullPointerException` on `null`, as the JVM does),
of any length the JVM allows, the method returns the Adler-32 checksum of its bytes: `A` is 1 plus the sum of the bytes
read unsigned and `B` the sum of the successive values of `A`, both modulo 65521, and the result is `B * 65536 + A`. The
specification computes it on natural numbers, with no `int` arithmetic; `null`, which `pre` excludes, is given 0.
-/

open AchatesProof

-- A namespace of its own: the witness command's `achatesWitness` is unique only within one.
namespace ProofRegression.Adler32

open _root_.tricky.AlgoAdler in
achates_theorem funCorrect adler32_is_rfc1950_adler32 (d : JArrayRef JByte) where
    (pre := fun d => d.isSome = true) (model := _root_.tricky.AlgoAdler.adler32)
    spec := (fun d => match d with
      | none => 0#32
      | some arr =>
        let s := arr.val.foldl (fun (s : Nat × Nat) x =>
          ((s.1 + x.toNat) % 65521, (s.2 + (s.1 + x.toNat) % 65521) % 65521)) (1, 0)
        BitVec.ofNat 32 (s.2 * 65536 + s.1)) := by
  -- `d[i] & 0xff` after the sign extension of `baload` is the byte read unsigned.
  have hbyte : ∀ x : JByte, (Java.iand (x.signExtend 32) 255#32).toNat = x.toNat := by
    intro x
    clear hpre
    have h : Java.iand (x.signExtend 32) 255#32 = x.setWidth 32 := by simp only [java_bv]; bv_decide
    rw [h, BitVec.toNat_setWidth]
    exact Nat.mod_eq_of_lt (by have := x.isLt; omega)
  -- `(b << 16) | a` with both below 2^16 is `b * 65536 + a`.
  have hor : ∀ a b : JInt, a < 65536#32 → b < 65536#32 → Java.ior (Java.ishl b 16#32) a = b * 65536#32 + a := by
    intro a b ha hb
    clear hpre hbyte
    simp only [java_bv]
    bv_decide
  have h0 : (65521#32 : JInt) ≠ 0#32 := by decide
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
  -- `%` of a nonnegative `int` by 65521 is the remainder on naturals.
  have hsrem : ∀ v : JInt, v.toNat < 2 ^ 31 → (v.srem 65521#32).toNat = v.toNat % 65521 := by
    intro v h
    have hm : v.msb = false := by rw [BitVec.msb_eq_false_iff_two_mul_lt]; omega
    have hy : (65521#32).msb = false := by decide
    simp only [BitVec.srem, hm, hy]
    exact BitVec.toNat_umod
  -- The loop's invariant, by induction on the number of elements left: both sums stay below 65521 and the loop ends
  -- with the fold of the specification over the elements from `i`, started from the loop's state.
  have outer : ∀ n (a b i : JInt), arr.nElems - i.toNat = n → i.toNat ≤ arr.nElems →
      a.toNat < 65521 → b.toNat < 65521 →
      ∃ a' b', adler32.loop0 (some arr) a b i (some arr) = .ok (a', b') ∧
        a'.toNat < 65521 ∧ b'.toNat < 65521 ∧
        (a'.toNat, b'.toNat) = (arr.val.drop i.toNat).foldl (fun (s : Nat × Nat) x =>
          ((s.1 + x.toNat) % 65521, (s.2 + (s.1 + x.toNat) % 65521) % 65521)) (a.toNat, b.toNat) := by
    intro n
    induction n with
    | zero =>
      intro a b i hn hle ha hb
      have hdrop : arr.val.drop i.toNat = [] := List.drop_eq_nil_of_le (by show arr.val.length ≤ _; unfold JArray.nElems at hn; omega)
      rw [adler32.loop0.eq_1]
      simp only [Java.checkNonnull_def, Java.arraylength_def, Java.icmpge_def, JResult.ok_bind,
        hsle i hle, decide_eq_true (show arr.nElems ≤ i.toNat by omega), ↓reduceIte, hdrop, List.foldl_nil]
      exact ⟨a, b, rfl, ha, hb, rfl⟩
    | succ n ih =>
      intro a b i hn hle ha hb
      have hi : i.toNat < arr.nElems := by omega
      have hi1 : (Java.iadd i 1#32).toNat = i.toNat + 1 := BV.iadd_toNat i 1#32 (by simp; omega)
      rw [adler32.loop0.eq_1]
      simp only [Java.checkNonnull_def, Java.arraylength_def, Java.icmpge_def, JResult.ok_bind,
        hsle i hle, decide_eq_false (show ¬ arr.nElems ≤ i.toNat by omega), Bool.false_eq_true, ↓reduceIte,
        Java.checkIndex_def, hi, AchatesProof.Array.baload_ok arr i hi, Java.checkDivisor_def, Java.irem_def, h0]
      have hs1 : (Java.iadd a (Java.iand ((arr.val[i.toNat]'hi).signExtend 32) 255#32)).toNat
          = a.toNat + (arr.val[i.toNat]'hi).toNat := by
        rw [BV.iadd_toNat _ _ (by rw [hbyte]; have := (arr.val[i.toNat]'hi).isLt; omega), hbyte]
      have hr1 := hsrem _ (by rw [hs1]; have := (arr.val[i.toNat]'hi).isLt; omega)
      rw [hs1] at hr1
      generalize BitVec.srem (Java.iadd a (Java.iand ((arr.val[i.toNat]'hi).signExtend 32) 255#32)) 65521#32 = r1 at hr1 ⊢
      have r1lt : r1.toNat < 65521 := by rw [hr1]; exact Nat.mod_lt _ (by decide)
      have hs2 : (Java.iadd b r1).toNat = b.toNat + r1.toNat := BV.iadd_toNat _ _ (by omega)
      have hr2 := hsrem (Java.iadd b r1) (by rw [hs2]; omega)
      rw [hs2] at hr2
      generalize BitVec.srem (Java.iadd b r1) 65521#32 = r2 at hr2 ⊢
      have r2lt : r2.toNat < 65521 := by rw [hr2]; exact Nat.mod_lt _ (by decide)
      obtain ⟨a', b', e1, e2, e3, e4⟩ := ih r1 r2 (Java.iadd i 1#32) (by omega) (by omega) r1lt r2lt
      refine ⟨a', b', e1, e2, e3, ?_⟩
      rw [e4, List.drop_eq_getElem_cons hi, List.foldl_cons, hr2, hr1, hi1]
  -- The method starts the loop at `i = 0` with `a = 1`, `b = 0`.
  obtain ⟨a', b', e1, e2, e3, e4⟩ := outer _ 1#32 0#32 0#32 rfl (by simp) (by decide) (by decide)
  rw [show (1#32 : JInt).toNat = 1 from rfl, show (0#32 : JInt).toNat = 0 from rfl, List.drop_zero] at e4
  unfold adler32
  dsimp only
  rw [e1, JResult.ok_bind, ← e4]
  congr 1
  rw [hor a' b' (by rw [BitVec.lt_def]; simp; omega) (by rw [BitVec.lt_def]; simp; omega)]
  apply BitVec.eq_of_toNat_eq
  simp only [BitVec.toNat_add, BitVec.toNat_mul, BitVec.toNat_ofNat]
  omega

achates_witness funCorrect adler32_is_rfc1950_adler32 some ⟨[49#8, 200#8, 0#8], by decide⟩

end ProofRegression.Adler32
