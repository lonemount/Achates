import AchatesExec
import AchatesProof.SealedEquations

/-!
# The M2 comparisons against the JVMS

`AchatesExec.Java.Cmp` defines `lcmp` and the six `int` conditions (`icmpeq` to `icmple`). As for the
M1 operations (`AchatesProof/Runtime.lean`), two kinds of check, which fail at once and offline when a
definition changes; the trust argument is conformance against the JVM (M2-T3c), and
`AchatesProof/JdkGridCmp.lean` compares each definition with the JDK on a grid.

* **Values worked out from the JVMS text** (section 1): `lcmp` and the conditions on the operands
  where an implementation goes wrong. The core's `<` and `≤` on `BitVec` are unsigned, so `-1 < 1`
  is `false` there; `lcmp` of two longs that differ only above bit 31 is not 0.
* **Theorems** (section 2) that state what the JVMS says of each instruction in its own words, in
  terms of the signed value `BitVec.toInt`, and three facts that the structurer and the lifter rely on:
  a condition and its negation (`docs/ir-spec.md` 3.2.2: `icmpge` holds exactly when `icmplt` does
  not), the operand swap that makes `icmpgt` the mirror of `icmplt`, and a condition on `lcmp a b` and
  0 is the same condition on `a` and `b` (the form in which the lifter writes a comparison of longs).
-/

open Java

namespace AchatesProof.Compare

def i32 (n : Int) : JInt := BitVec.ofInt 32 n
def i64 (n : Int) : JLong := BitVec.ofInt 64 n

/-! ## 1. Values worked out from the specification

JVMS §6.5 `lcmp`: "a signed integer comparison is performed. If value1 is greater than value2, the int
value 1 is pushed onto the operand stack. If value1 is equal to value2, the int value 0 is pushed onto the
operand stack. If value1 is less than value2, the int value -1 is pushed onto the operand stack."
`if_icmp<cond>`: "Both value1 and value2 must be of type int. They are both popped from the operand stack
and compared. All comparisons are signed", and `if_icmplt succeeds if and only if value1 < value2` (and so
on for the other five). `if<cond>`: the value "is popped from the operand stack and compared against zero.
All comparisons are signed", and `iflt succeeds if and only if value < 0` (and so on). -/

-- lcmp
#guard (lcmp (i64 1) (i64 2)).toInt = -1
#guard (lcmp (i64 2) (i64 2)).toInt = 0
#guard (lcmp (i64 3) (i64 2)).toInt = 1
#guard (lcmp (i64 (-1)) (i64 1)).toInt = -1                 -- unsigned `<` would say 1
#guard (lcmp (i64 1) (i64 (-1))).toInt = 1
#guard (lcmp (i64 (-2)) (i64 (-1))).toInt = -1
#guard (lcmp (i64 (-9223372036854775808)) (i64 9223372036854775807)).toInt = -1
#guard (lcmp (i64 9223372036854775807) (i64 (-9223372036854775808))).toInt = 1
#guard (lcmp (i64 (-9223372036854775808)) (i64 (-9223372036854775808))).toInt = 0
#guard (lcmp (i64 9223372036854775807) (i64 9223372036854775807)).toInt = 0
#guard (lcmp (i64 (-9223372036854775808)) (i64 (-1))).toInt = -1
#guard (lcmp (i64 0) (i64 (-9223372036854775808))).toInt = 1
#guard (lcmp (i64 4294967296) (i64 0)).toInt = 1            -- equal low 32 bits: not equal
#guard (lcmp (i64 4294967296) (i64 1)).toInt = 1            -- low 32 bits 0 < 1: still greater
#guard (lcmp (i64 (-4294967296)) (i64 0)).toInt = -1
#guard (lcmp (i64 2147483648) (i64 (-2147483648))).toInt = 1 -- the same low 32 bits, both signs
#guard (lcmp (i64 2147483647) (i64 2147483648)).toInt = -1  -- across the int range

-- the six conditions
#guard icmpeq (i32 5) (i32 5) = true
#guard icmpeq (i32 5) (i32 6) = false
#guard icmpeq (i32 0) (i32 (-1)) = false
#guard icmpeq (i32 (-2147483648)) (i32 (-2147483648)) = true
#guard icmpeq (i32 (-2147483648)) (i32 2147483647) = false
#guard icmpne (i32 5) (i32 5) = false
#guard icmpne (i32 5) (i32 6) = true
#guard icmpne (i32 (-2147483648)) (i32 2147483647) = true
#guard icmplt (i32 (-1)) (i32 1) = true                     -- unsigned `<` would say false
#guard icmplt (i32 1) (i32 (-1)) = false
#guard icmplt (i32 (-2)) (i32 (-1)) = true
#guard icmplt (i32 (-1)) (i32 (-2)) = false
#guard icmplt (i32 (-2147483648)) (i32 2147483647) = true
#guard icmplt (i32 2147483647) (i32 (-2147483648)) = false
#guard icmplt (i32 (-2147483648)) (i32 (-2147483648)) = false
#guard icmplt (i32 0) (i32 0) = false
#guard icmplt (i32 2147483646) (i32 2147483647) = true
#guard icmple (i32 3) (i32 3) = true                        -- equal operands: the jump is taken
#guard icmple (i32 (-2147483648)) (i32 (-2147483648)) = true
#guard icmple (i32 (-2147483648)) (i32 2147483647) = true
#guard icmple (i32 2147483647) (i32 (-2147483648)) = false
#guard icmple (i32 (-1)) (i32 1) = true
#guard icmple (i32 1) (i32 (-1)) = false
#guard icmpgt (i32 3) (i32 3) = false
#guard icmpgt (i32 2147483647) (i32 (-2147483648)) = true
#guard icmpgt (i32 (-2147483648)) (i32 2147483647) = false
#guard icmpgt (i32 1) (i32 (-1)) = true
#guard icmpgt (i32 (-1)) (i32 (-2)) = true
#guard icmpgt (i32 (-2)) (i32 (-1)) = false
#guard icmpge (i32 3) (i32 3) = true
#guard icmpge (i32 2147483647) (i32 (-2147483648)) = true
#guard icmpge (i32 (-2147483648)) (i32 2147483647) = false
#guard icmpge (i32 1) (i32 (-1)) = true
#guard icmpge (i32 (-1)) (i32 1) = false
#guard icmpge (i32 (-2147483648)) (i32 (-2147483648)) = true

-- `if<cond>`: the same definitions with 0 as the second operand
#guard icmplt (i32 (-2147483648)) 0#32 = true               -- iflt
#guard icmplt (i32 2147483647) 0#32 = false
#guard icmplt (i32 0) 0#32 = false
#guard icmpge (i32 (-2147483648)) 0#32 = false              -- ifge
#guard icmpge (i32 0) 0#32 = true
#guard icmpgt (i32 2147483647) 0#32 = true                  -- ifgt
#guard icmpgt (i32 0) 0#32 = false
#guard icmpgt (i32 (-1)) 0#32 = false
#guard icmple (i32 0) 0#32 = true                           -- ifle
#guard icmple (i32 (-1)) 0#32 = true
#guard icmple (i32 1) 0#32 = false
#guard icmpeq (i32 0) 0#32 = true                           -- ifeq
#guard icmpeq (i32 256) 0#32 = false
#guard icmpne (i32 (-2147483648)) 0#32 = true               -- ifne
#guard icmpne (i32 0) 0#32 = false

-- a comparison of two longs is a condition on `lcmp` and 0
#guard icmplt (lcmp (i64 (-1)) (i64 1)) 0#32 = true
#guard icmplt (lcmp (i64 4294967296) (i64 0)) 0#32 = false
#guard icmpgt (lcmp (i64 4294967296) (i64 0)) 0#32 = true
#guard icmpeq (lcmp (i64 4294967296) (i64 0)) 0#32 = false
#guard icmpeq (lcmp (i64 (-9223372036854775808)) (i64 (-9223372036854775808))) 0#32 = true

/-! ## 2. Statements of the JVMS, proved -/

/-! ### `lcmp` -/

/-- "If value1 is greater than value2, the int value 1 is pushed onto the operand stack." -/
theorem lcmp_gt (a b : JLong) (h : b.toInt < a.toInt) : lcmp a b = 1#32 := by
  have hne : a ≠ b := by
    intro e; subst e; omega
  have hlt : ¬ (a.slt b = true) := by
    rw [BitVec.slt_iff_toInt_lt]; omega
  simp [lcmp_def, hne, hlt]

/-- "If value1 is equal to value2, the int value 0 is pushed onto the operand stack." -/
theorem lcmp_eq (a : JLong) : lcmp a a = 0#32 := by simp [lcmp_def]

/-- "If value1 is less than value2, the int value -1 is pushed onto the operand stack." -/
theorem lcmp_lt (a b : JLong) (h : a.toInt < b.toInt) : lcmp a b = -1#32 := by
  have hne : a ≠ b := by
    intro e; subst e; omega
  have hlt : a.slt b = true := by
    rw [BitVec.slt_iff_toInt_lt]; exact h
  simp [lcmp_def, hne, hlt]

/-- All three cases in one statement over the signed values. -/
theorem lcmp_spec (a b : JLong) :
    (lcmp a b).toInt = if a.toInt < b.toInt then -1 else if a.toInt = b.toInt then 0 else 1 := by
  by_cases h1 : a.toInt < b.toInt
  · rw [lcmp_lt a b h1]; simp [h1]
  · by_cases h2 : a.toInt = b.toInt
    · have : a = b := BitVec.eq_of_toInt_eq h2
      subst this
      rw [lcmp_eq]; simp
    · rw [lcmp_gt a b (by omega)]; simp [h1, h2]

/-- `lcmp` is 0 exactly for equal longs: the whole 64 bits are compared. -/
theorem lcmp_eq_zero_iff (a b : JLong) : lcmp a b = 0#32 ↔ a = b := by
  constructor
  · intro h
    rw [lcmp_def] at h
    split at h
    · assumption
    · split at h <;> exact absurd h (by decide)
  · intro e; subst e; exact lcmp_eq a

/-- The result is -1, 0 or 1 and nothing else. -/
theorem lcmp_range (a b : JLong) : lcmp a b = -1#32 ∨ lcmp a b = 0#32 ∨ lcmp a b = 1#32 := by
  by_cases h1 : a.toInt < b.toInt
  · exact Or.inl (lcmp_lt a b h1)
  · by_cases h2 : a.toInt = b.toInt
    · exact Or.inr (Or.inl ((lcmp_eq_zero_iff a b).2 (BitVec.eq_of_toInt_eq h2)))
    · exact Or.inr (Or.inr (lcmp_gt a b (by omega)))

/-- Swapping the operands negates the result (the result is -1, 0 or 1, so `-MIN` is not involved). -/
theorem lcmp_swap (a b : JLong) : lcmp b a = ineg (lcmp a b) := by
  by_cases h1 : a.toInt < b.toInt
  · rw [lcmp_lt a b h1, lcmp_gt b a h1, ineg_def]; decide
  · by_cases h2 : a.toInt = b.toInt
    · have hab : a = b := BitVec.eq_of_toInt_eq h2
      subst hab; rw [lcmp_eq, ineg_def]; decide
    · have h3 : b.toInt < a.toInt := by omega
      rw [lcmp_gt a b h3, lcmp_lt b a h3, ineg_def]

/-! ### The six conditions: the signed comparison of the JVMS -/

/-- `if_icmpeq succeeds if and only if value1 = value2`. -/
theorem icmpeq_iff (a b : JInt) : icmpeq a b = true ↔ a.toInt = b.toInt := by
  simp only [icmpeq_def, beq_iff_eq]
  exact ⟨fun h => by rw [h], BitVec.eq_of_toInt_eq⟩

/-- `if_icmpne succeeds if and only if value1 ≠ value2`. -/
theorem icmpne_iff (a b : JInt) : icmpne a b = true ↔ a.toInt ≠ b.toInt := by
  simp only [icmpne_def, bne_iff_ne, ne_eq]
  exact ⟨fun h e => h (BitVec.eq_of_toInt_eq e), fun h e => h (by rw [e])⟩

/-- `if_icmplt succeeds if and only if value1 < value2`, as signed integers. -/
theorem icmplt_iff (a b : JInt) : icmplt a b = true ↔ a.toInt < b.toInt := by
  simp only [icmplt_def]; exact BitVec.slt_iff_toInt_lt

/-- `if_icmpge succeeds if and only if value1 ≥ value2`. -/
theorem icmpge_iff (a b : JInt) : icmpge a b = true ↔ b.toInt ≤ a.toInt := by
  simp only [icmpge_def]; exact BitVec.sle_iff_toInt_le

/-- `if_icmpgt succeeds if and only if value1 > value2`. -/
theorem icmpgt_iff (a b : JInt) : icmpgt a b = true ↔ b.toInt < a.toInt := by
  simp only [icmpgt_def]; exact BitVec.slt_iff_toInt_lt

/-- `if_icmple succeeds if and only if value1 ≤ value2`. -/
theorem icmple_iff (a b : JInt) : icmple a b = true ↔ a.toInt ≤ b.toInt := by
  simp only [icmple_def]; exact BitVec.sle_iff_toInt_le

/-! ### Negation and mirror

A condition and its negation (`docs/ir-spec.md` 3.2.2): the six conditions pair up as `icmpeq` and
`icmpne`, `icmplt` and `icmpge`, `icmpgt` and `icmple`. The structurer swaps the arms of an `if` by
replacing the condition with its negation, so a proof about its output uses these. They hold
because the order of `Int` is total. -/

theorem icmpne_not (a b : JInt) : icmpne a b = !icmpeq a b := by
  rw [icmpne_def, icmpeq_def]; rfl
theorem icmpeq_not (a b : JInt) : icmpeq a b = !icmpne a b := by
  simp [icmpne_def, icmpeq_def, bne]

theorem icmpge_not (a b : JInt) : icmpge a b = !icmplt a b := by
  rw [Bool.eq_iff_iff, icmpge_iff]
  cases h : icmplt a b
  · have : ¬ (a.toInt < b.toInt) := fun hlt => by
      have := (icmplt_iff a b).2 hlt
      rw [h] at this; exact absurd this (by decide)
    simp only [Bool.not_false]; simp; omega
  · have := (icmplt_iff a b).1 h
    simp only [Bool.not_true]; simp; omega

theorem icmplt_not (a b : JInt) : icmplt a b = !icmpge a b := by
  rw [icmpge_not]; simp

theorem icmple_not (a b : JInt) : icmple a b = !icmpgt a b := by
  rw [Bool.eq_iff_iff, icmple_iff]
  cases h : icmpgt a b
  · have : ¬ (b.toInt < a.toInt) := fun hlt => by
      have := (icmpgt_iff a b).2 hlt
      rw [h] at this; exact absurd this (by decide)
    simp only [Bool.not_false]; simp; omega
  · have := (icmpgt_iff a b).1 h
    simp only [Bool.not_true]; simp; omega

theorem icmpgt_not (a b : JInt) : icmpgt a b = !icmple a b := by
  rw [icmple_not]; simp

/-- `a > b` is `b < a`, and `a ≥ b` is `b ≤ a`: the definitions swap the operands. -/
theorem icmpgt_swap (a b : JInt) : icmpgt a b = icmplt b a := by
  rw [icmpgt_def, icmplt_def]
theorem icmpge_swap (a b : JInt) : icmpge a b = icmple b a := by
  rw [icmpge_def, icmple_def]

/-- Exactly one of "less", "equal", "greater" holds. -/
theorem icmp_trichotomy (a b : JInt) :
    (icmplt a b = true ∧ icmpeq a b = false ∧ icmpgt a b = false) ∨
    (icmplt a b = false ∧ icmpeq a b = true ∧ icmpgt a b = false) ∨
    (icmplt a b = false ∧ icmpeq a b = false ∧ icmpgt a b = true) := by
  by_cases h1 : a.toInt < b.toInt
  · left
    refine ⟨(icmplt_iff a b).2 h1, ?_, ?_⟩
    · rw [Bool.eq_false_iff]; intro h; rw [icmpeq_iff] at h; omega
    · rw [Bool.eq_false_iff]; intro h; rw [icmpgt_iff] at h; omega
  · by_cases h2 : a.toInt = b.toInt
    · right; left
      refine ⟨?_, (icmpeq_iff a b).2 h2, ?_⟩
      · rw [Bool.eq_false_iff]; intro h; rw [icmplt_iff] at h; omega
      · rw [Bool.eq_false_iff]; intro h; rw [icmpgt_iff] at h; omega
    · right; right
      refine ⟨?_, ?_, (icmpgt_iff a b).2 (by omega)⟩
      · rw [Bool.eq_false_iff]; intro h; rw [icmplt_iff] at h; omega
      · rw [Bool.eq_false_iff]; intro h; rw [icmpeq_iff] at h; omega

/-! ### A comparison of two longs

`lcmp a b` is -1, 0 or 1, and the condition of an `if` on it tests that value against 0 (`ifge` after
`lcmp` is `icmpge _ 0`). The lifter writes a comparison of longs that way, and the conditions mean what
a comparison of the longs means. -/

theorem icmplt_lcmp (a b : JLong) : icmplt (lcmp a b) 0#32 = true ↔ a.toInt < b.toInt := by
  rw [icmplt_iff]
  have hs := lcmp_spec a b
  have h0 : (0#32 : JInt).toInt = 0 := by decide
  rw [h0, hs]
  by_cases h1 : a.toInt < b.toInt <;> by_cases h2 : a.toInt = b.toInt <;> simp [h1, h2] <;> omega

theorem icmple_lcmp (a b : JLong) : icmple (lcmp a b) 0#32 = true ↔ a.toInt ≤ b.toInt := by
  rw [icmple_iff]
  have hs := lcmp_spec a b
  have h0 : (0#32 : JInt).toInt = 0 := by decide
  rw [h0, hs]
  by_cases h1 : a.toInt < b.toInt <;> by_cases h2 : a.toInt = b.toInt <;> simp [h1, h2] <;> omega

theorem icmpgt_lcmp (a b : JLong) : icmpgt (lcmp a b) 0#32 = true ↔ b.toInt < a.toInt := by
  rw [icmpgt_iff]
  have hs := lcmp_spec a b
  have h0 : (0#32 : JInt).toInt = 0 := by decide
  rw [h0, hs]
  by_cases h1 : a.toInt < b.toInt <;> by_cases h2 : a.toInt = b.toInt <;> simp [h1, h2] <;> omega

theorem icmpge_lcmp (a b : JLong) : icmpge (lcmp a b) 0#32 = true ↔ b.toInt ≤ a.toInt := by
  rw [icmpge_iff]
  have hs := lcmp_spec a b
  have h0 : (0#32 : JInt).toInt = 0 := by decide
  rw [h0, hs]
  by_cases h1 : a.toInt < b.toInt <;> by_cases h2 : a.toInt = b.toInt <;> simp [h1, h2] <;> omega

theorem icmpeq_lcmp (a b : JLong) : icmpeq (lcmp a b) 0#32 = true ↔ a.toInt = b.toInt := by
  rw [icmpeq_iff]
  have hs := lcmp_spec a b
  have h0 : (0#32 : JInt).toInt = 0 := by decide
  rw [h0, hs]
  by_cases h1 : a.toInt < b.toInt <;> by_cases h2 : a.toInt = b.toInt <;> simp [h1, h2] <;> omega

theorem icmpne_lcmp (a b : JLong) : icmpne (lcmp a b) 0#32 = true ↔ a.toInt ≠ b.toInt := by
  rw [icmpne_iff]
  have hs := lcmp_spec a b
  have h0 : (0#32 : JInt).toInt = 0 := by decide
  rw [h0, hs]
  by_cases h1 : a.toInt < b.toInt <;> by_cases h2 : a.toInt = b.toInt <;> simp [h1, h2] <;> omega

/-! ### Axioms

The seven definitions depend on no axiom at all. The theorems use Lean's core axioms only
(`propext`, `Classical.choice`, `Quot.sound`, through `omega` and `simp`); none calls `bv_decide`. -/

/-- info: 'Java.lcmp' does not depend on any axioms -/
#guard_msgs in
#print axioms Java.lcmp

/-- info: 'Java.icmpeq' does not depend on any axioms -/
#guard_msgs in
#print axioms Java.icmpeq

/-- info: 'Java.icmpne' does not depend on any axioms -/
#guard_msgs in
#print axioms Java.icmpne

/-- info: 'Java.icmplt' does not depend on any axioms -/
#guard_msgs in
#print axioms Java.icmplt

/-- info: 'Java.icmpge' does not depend on any axioms -/
#guard_msgs in
#print axioms Java.icmpge

/-- info: 'Java.icmpgt' does not depend on any axioms -/
#guard_msgs in
#print axioms Java.icmpgt

/-- info: 'Java.icmple' does not depend on any axioms -/
#guard_msgs in
#print axioms Java.icmple

/-- info: 'AchatesProof.Compare.lcmp_spec' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms lcmp_spec

/-- info: 'AchatesProof.Compare.icmpge_not' depends on axioms: [propext, Quot.sound] -/
#guard_msgs in
#print axioms icmpge_not

end AchatesProof.Compare
