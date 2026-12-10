import AchatesProof
import ProofRegression.Models.java.tricky.AlgoGcdIter.Funs

/-!
# Subtraction gcd equals a consumer's Euclid gcd on positive ints (M8-T3a)

`tricky.AlgoGcdIter#gcdSubtract(II)I` (`tests/fixtures/java/tricky/AlgoGcdIter.java`, javac) is the model; the consumer's
function is `euclid`, written below by hand: Euclid's remainder algorithm on the two 32-bit values read unsigned, calling no
model. On two positive `int`s the two are the same `JResult`. Template `equivModel` (`proof-templates.md` 3.4: `$fn` a constant
of the statement's module). Off the precondition they differ: `gcdSubtract 0 1` does not return (the loop subtracts 0 from 1 for
ever), `euclid 0 1` returns 1. The proof shows that both return `Nat.gcd` of the values: the subtraction loop by strong
induction on the sum of its two values, which each round makes smaller; `euclid` by strong induction on its second value, which
the remainder makes smaller.
-/

namespace ProofRegression.GcdSubtract

open AchatesProof

/-- The consumer's gcd: `euclid a b` is `a` when `b` is zero, else `euclid b (a % b)` (`%` is `BitVec.umod`, the remainder of the
unsigned values). -/
def euclid (a b : JInt) : JResult JInt :=
  if b = 0#32 then .ok a else euclid b (a % b)
termination_by b.toNat
decreasing_by
  have : b.toNat ≠ 0 := fun h => ‹¬b = 0#32› (BitVec.eq_of_toNat_eq (by simpa using h))
  rw [BitVec.toNat_umod]
  exact Nat.mod_lt _ (by omega)

achates_theorem equivModel gcdSubtract_eq_gcdEuclid (a : JInt) (b : JInt) where
  (pre := fun (a b : JInt) => 0 < a.toInt ∧ 0 < b.toInt) (model := _root_.tricky.AlgoGcdIter.gcdSubtract)
  fn := (euclid) := by
  have euclid_gcd : ∀ n (a b : JInt), b.toNat = n → euclid a b = .ok (BitVec.ofNat 32 (Nat.gcd a.toNat b.toNat)) := by
    intro n
    induction n using Nat.strongRecOn with
    | _ n ih =>
    intro a b hn
    rw [euclid]
    by_cases hb0 : b = 0#32
    · subst hb0
      simp
    · have hbpos : 0 < b.toNat := by
        have : b.toNat ≠ 0 := fun h => hb0 (BitVec.eq_of_toNat_eq (by simpa using h))
        omega
      have hlt : (a % b).toNat < b.toNat := by rw [BitVec.toNat_umod]; exact Nat.mod_lt _ hbpos
      simp only [hb0, ite_false]
      rw [ih _ (hn ▸ hlt) b (a % b) rfl]
      rw [BitVec.toNat_umod, Nat.gcd_comm b.toNat, ← Nat.gcd_rec, Nat.gcd_comm]
  have loop : ∀ n (a b : JInt), a.toNat + b.toNat = n → 0 < a.toNat → 0 < b.toNat → a.toNat < 2 ^ 31 →
      b.toNat < 2 ^ 31 →
      tricky.AlgoGcdIter.gcdSubtract.loop0 a b = .ok (BitVec.ofNat 32 (Nat.gcd a.toNat b.toNat)) := by
    intro n
    induction n using Nat.strongRecOn with
    | _ n ih =>
    intro a b hn ha0 hb0 ha hb
    rw [tricky.AlgoGcdIter.gcdSubtract.loop0.eq_1]
    by_cases hab : a = b
    · subst hab
      simp [Java.icmpeq_def]
    · have hne : a.toNat ≠ b.toNat := fun h => hab (BitVec.eq_of_toNat_eq h)
      by_cases hle : a.toNat ≤ b.toNat
      · have hcmp : Java.icmple a b = true := by
          simp only [Java.icmple_def, BitVec.sle, BitVec.toInt]
          split <;> split <;> simp <;> omega
        have hsub : (Java.isub b a).toNat = b.toNat - a.toNat := by
          rw [Java.isub_def, BitVec.toNat_sub_of_le (by rw [BitVec.le_def]; omega)]
        simp [Java.icmpeq_def, hab, hcmp]
        rw [ih _ (by omega) a (Java.isub b a) rfl ha0 (by omega) ha (by omega), hsub, Nat.gcd_sub_self_right hle]
      · have hcmp : Java.icmple a b = false := by
          simp only [Java.icmple_def, BitVec.sle, BitVec.toInt]
          split <;> split <;> simp <;> omega
        have hsub : (Java.isub a b).toNat = a.toNat - b.toNat := by
          rw [Java.isub_def, BitVec.toNat_sub_of_le (by rw [BitVec.le_def]; omega)]
        simp [Java.icmpeq_def, hab, hcmp]
        rw [ih _ (by omega) (Java.isub a b) b rfl (by omega) hb0 (by omega) hb, hsub,
          Nat.gcd_sub_self_left (by omega)]
  have small : ∀ x : JInt, 0 < x.toInt → 0 < x.toNat ∧ x.toNat < 2 ^ 31 := by
    intro x hx
    rw [BitVec.toInt_eq_toNat_cond] at hx
    split at hx <;> omega
  obtain ⟨ha, hb⟩ := hpre
  obtain ⟨ha0, ha⟩ := small a ha
  obtain ⟨hb0, hb⟩ := small b hb
  rw [euclid_gcd _ a b rfl]
  unfold tricky.AlgoGcdIter.gcdSubtract
  rw [loop _ a b rfl ha0 hb0 ha hb]
  rfl

achates_witness equivModel gcdSubtract_eq_gcdEuclid 12#32, 18#32

end ProofRegression.GcdSubtract
