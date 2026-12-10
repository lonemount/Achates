import AchatesProof
import AchatesProof.Array
import AchatesProof.Compare
import ProofRegression.Models.java.tricky.AlgoPrecondition.Funs

/-!
# `AlgoPrecondition.dotPrefix` returns when every index of `a` is an index of `b`

M8-T3c: `exnFree` (`docs/promise/proof-templates.md` 3.1) under a precondition on the method's two arguments, about
the model of `dotPrefix` in `tests/fixtures/java/tricky/AlgoPrecondition.java` (`tests/fixtures/proof-targets.md`:
"`dotPrefix a b` does not raise when `a.length <= b.length`").
-/

namespace ProofRegression.AlgoPreconditionDotPrefix

/-- The precondition: `a` is not `null`, and `b` is not `null` and not shorter than `a`, or `a` is empty (the loop
then reads no element of `b`, which may be `null`). -/
def dotPrefixPre (a b : JArrayRef JInt) : Prop :=
  match a, b with
  | some x, some y => x.nElems ≤ y.nElems
  | some x, none => x.nElems = 0
  | none, _ => False

instance (a b : JArrayRef JInt) : Decidable (dotPrefixPre a b) := by
  unfold dotPrefixPre; split <;> infer_instance

achates_theorem exnFree dotPrefix_exnFree (a : JArrayRef JInt) (b : JArrayRef JInt) where
    (pre := dotPrefixPre) (model := _root_.tricky.AlgoPrecondition.dotPrefix) := by
  obtain ⟨x, rfl⟩ : ∃ x, a = some x := by
    cases a with
    | none => exact absurd hpre (by simp [dotPrefixPre])
    | some x => exact ⟨x, rfl⟩
  -- Every index of `x` is an index of `b`.
  have hb : ∀ j, j < x.nElems → ∃ y, b = some y ∧ j < y.nElems := by
    intro j hj
    cases b with
    | none => simp [dotPrefixPre] at hpre; omega
    | some y => exact ⟨y, rfl, by simp [dotPrefixPre] at hpre; omega⟩
  have hx := AchatesProof.Array.length_lt x
  -- The loop's test, `i >= a.length`, on the unsigned reading of a counter at most the length.
  have hge : ∀ i : JInt, i.toNat ≤ x.nElems →
      Java.icmpge i (BitVec.ofNat 32 x.nElems) = decide (x.nElems ≤ i.toNat) := by
    intro i hi
    have hl : (BitVec.ofNat 32 x.nElems).toNat = x.nElems := by
      simp only [BitVec.toNat_ofNat]; exact Nat.mod_eq_of_lt (by omega)
    rw [Java.icmpge_def, BitVec.sle_eq_decide,
      AchatesProof.BV.toInt_eq_toNat _ (by simp only [hl]; omega),
      AchatesProof.BV.toInt_eq_toNat _ (by omega), hl]
    simp
  -- The loop returns from every state whose counter is at most the length (induction on what is left).
  have loop : ∀ k (s i : JInt), x.nElems - i.toNat = k → i.toNat ≤ x.nElems →
      ∃ r, tricky.AlgoPrecondition.dotPrefix.loop0 (some x) b s i (some x) b = .ok r := by
    intro k
    induction k with
    | zero =>
      intro s i hk hle
      rw [tricky.AlgoPrecondition.dotPrefix.loop0.eq_1]
      simp only [Java.checkNonnull_def, Java.arraylength_def, JResult.ok_bind, hge i hle]
      simp only [show x.nElems ≤ i.toNat by omega, decide_true, ↓reduceIte]
      exact ⟨s, rfl⟩
    | succ k ih =>
      intro s i hk hle
      rw [tricky.AlgoPrecondition.dotPrefix.loop0.eq_1]
      have hlt : i.toNat < x.nElems := by omega
      obtain ⟨y, rfl, hy⟩ := hb _ hlt
      simp only [Java.checkNonnull_def, Java.arraylength_def, JResult.ok_bind, hge i hle,
        show ¬ x.nElems ≤ i.toNat by omega, decide_false, Bool.false_eq_true, ↓reduceIte]
      simp only [Java.checkIndex_def, Java.iaload_def, AchatesProof.Array.loadElem_ok _ _ hlt,
        AchatesProof.Array.loadElem_ok _ _ hy, hlt, hy, ↓reduceIte, JResult.ok_bind]
      have hi1 : (Java.iadd i 1#32).toNat = i.toNat + 1 :=
        AchatesProof.BV.iadd_toNat _ _ (by simp only [BitVec.toNat_ofNat]; omega)
      exact ih _ _ (by omega) (by omega)
  obtain ⟨r, hr⟩ := loop _ 0#32 0#32 rfl (by simp)
  exact ⟨r, by simp [tricky.AlgoPrecondition.dotPrefix, hr]⟩

/-- The witness's `a`, `{1, 2}`. A literal with its length proof does not round-trip through the witness command's
syntax check (the proof prints as `⋯`), so each array of the witness is a named literal. -/
def witnessA : JArrayRef JInt := some ⟨[1#32, 2#32], by decide⟩
/-- The witness's `b`, `{3, 4, 5}`. -/
def witnessB : JArrayRef JInt := some ⟨[3#32, 4#32, 5#32], by decide⟩

achates_witness exnFree dotPrefix_exnFree witnessA, witnessB

end ProofRegression.AlgoPreconditionDotPrefix
