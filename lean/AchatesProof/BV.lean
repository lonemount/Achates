import AchatesProof.OperationSpecs
import Std.Tactic.BVDecide

/-! `simp only [java_bv]` exposes the proved sealed equations before
`bv_decide`. This set contains theorems only. Numeric bridge lemmas are kept
explicit so bit blasting does not turn a bounded goal into Nat arithmetic. -/

namespace AchatesProof.BV

theorem toInt_eq_toNat {w : Nat} (a : BitVec w) (h : a.toNat < 2 ^ (w - 1)) :
    a.toInt = a.toNat := by
  cases w with
  | zero =>
    apply BitVec.toInt_eq_toNat_of_lt
    have := a.isLt
    simp only [Nat.pow_zero] at *
    omega
  | succ w =>
    apply BitVec.toInt_eq_toNat_of_lt
    simp only [Nat.succ_sub_one] at h
    simp only [Nat.pow_succ]
    omega

theorem icmplt_nat (a b : JInt) (ha : a.toNat < 2 ^ 31) (hb : b.toNat < 2 ^ 31) :
    Java.icmplt a b = decide (a.toNat < b.toNat) := by
  simp only [Java.icmplt_def, BitVec.slt_eq_decide, toInt_eq_toNat a ha, toInt_eq_toNat b hb]
  simp

theorem iadd_toNat (a b : JInt) (h : a.toNat + b.toNat < 2 ^ 32) :
    (Java.iadd a b).toNat = a.toNat + b.toNat := by
  simp only [Java.iadd_def, BitVec.toNat_add, Nat.mod_eq_of_lt h]

theorem ladd_toNat (a b : JLong) (h : a.toNat + b.toNat < 2 ^ 64) :
    (Java.ladd a b).toNat = a.toNat + b.toNat := by
  simp only [Java.ladd_def, BitVec.toNat_add, Nat.mod_eq_of_lt h]

end AchatesProof.BV

/-- Bit-level automation after the kernel-checked normalization equations. -/
macro "java_bv_decide" : tactic => `(tactic| (simp only [java_bv] at *; bv_decide))
