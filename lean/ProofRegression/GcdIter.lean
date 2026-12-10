import AchatesProof
import ProofRegression.Models.java.tricky.AlgoGcdIter.Funs

/-!
# Euclid's loop computes the gcd (M8-T3a)

`tricky.AlgoGcdIter#gcdEuclid(II)I` (`tests/fixtures/java/tricky/AlgoGcdIter.java`, javac): on two nonnegative `int`s the model
returns the greatest common divisor of their values, `Nat.gcd`. Template `funCorrect`. The proof is by strong induction on the
second argument's value, which the loop's remainder step makes smaller (`a % b < b`).
-/

namespace ProofRegression.GcdIter

open AchatesProof

achates_theorem funCorrect gcdEuclid_correct (a : JInt) (b : JInt) where
  (pre := fun (a b : JInt) => 0 ≤ a.toInt ∧ 0 ≤ b.toInt) (model := _root_.tricky.AlgoGcdIter.gcdEuclid)
  spec := (fun (a b : JInt) => BitVec.ofNat 32 (Nat.gcd a.toNat b.toNat)) := by
  have loop : ∀ n (a b : JInt), b.toNat = n → a.toNat < 2 ^ 31 → b.toNat < 2 ^ 31 →
      tricky.AlgoGcdIter.gcdEuclid.loop0 a b = .ok (BitVec.ofNat 32 (Nat.gcd a.toNat b.toNat)) := by
    intro n
    induction n using Nat.strongRecOn with
    | _ n ih =>
    intro a b hn ha hb
    rw [tricky.AlgoGcdIter.gcdEuclid.loop0.eq_1]
    by_cases hb0 : b = 0#32
    · subst hb0
      simp [Java.icmpeq_def]
    · have hmsa : a.msb = false := by simp [BitVec.msb_eq_decide]; omega
      have hmsb : b.msb = false := by simp [BitVec.msb_eq_decide]; omega
      have hrem : a.srem b = a % b := by rw [BitVec.srem_eq, hmsa, hmsb]
      have hbpos : 0 < b.toNat := by
        have : b.toNat ≠ 0 := fun h => hb0 (BitVec.eq_of_toNat_eq (by simpa using h))
        omega
      have hlt : (a % b).toNat < b.toNat := by rw [BitVec.toNat_umod]; exact Nat.mod_lt _ hbpos
      simp [Java.icmpeq_def, hb0, Java.checkDivisor_def, Java.irem_def, hrem]
      rw [ih _ (hn ▸ hlt) b (a % b) rfl hb (by omega)]
      rw [BitVec.toNat_umod, Nat.gcd_comm b.toNat, ← Nat.gcd_rec, Nat.gcd_comm]
  have small : ∀ x : JInt, 0 ≤ x.toInt → x.toNat < 2 ^ 31 := by
    intro x hx
    rw [BitVec.toInt_eq_toNat_cond] at hx
    split at hx <;> omega
  obtain ⟨ha, hb⟩ := hpre
  unfold tricky.AlgoGcdIter.gcdEuclid
  rw [loop _ a b rfl (small a ha) (small b hb)]
  rfl

achates_witness funCorrect gcdEuclid_correct 12#32, 18#32

end ProofRegression.GcdIter
