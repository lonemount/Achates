import AchatesProof
import AchatesProof.Array
import ProofRegression.Models.java.tricky.AlgoBinSearch.Funs

/-!
# `AlgoBinSearch.search`: it returns on every array, and on a sorted one it finds `key` or its insertion point

M8-T3c, about the model of `search` in `tests/fixtures/java/tricky/AlgoBinSearch.java` (`tests/fixtures/proof-targets.md`:
"with `Sorted a`, a nonnegative result is an index holding `key` and a negative result `-(p + 1)` means every element
below `p` is less than `key` and every element from `p` is greater; [...] at every round all indices below `lo` hold
smaller elements and all above `hi` greater ones; without `Sorted a` the methods still end and do not raise"):

* `search_exnFree`, `exnFree` (`docs/promise/proof-templates.md` 3.1): for every array that is not `null` and every
  `key`, the model returns. The proof is an induction on `hi + 1 - lo`, with `0 ≤ lo ≤ hi + 1 ≤ a.length`.
* `search_loopInv`, `loopInv` (3.2): for a sorted array, the result is an index holding `key`, or `-(p + 1)` for the
  insertion point `p`. The proof is by `fixpoint_induct` on the loop, with the invariant of the target's words:
  `0 ≤ lo ≤ hi + 1 ≤ a.length`, every element below `lo` is less than `key`, every element above `hi` is greater.
-/

namespace ProofRegression.AlgoBinSearchSearch

/-- The elements of an array reference; none for `null`. -/
def elemsOf (a : JArrayRef JInt) : List JInt :=
  match a with
  | some x => x.val
  | none => []

/-- `search_exnFree`'s precondition: `a` is not `null`; `key` is any `int`. -/
def nonNullPre (a : JArrayRef JInt) (_key : JInt) : Prop := a.isSome = true

instance (a : JArrayRef JInt) (key : JInt) : Decidable (nonNullPre a key) := by
  unfold nonNullPre; infer_instance

/-- `search_loopInv`'s precondition: `a` is not `null` and sorted, each element at most every later one in `int`'s
signed order; `key` is any `int`. -/
def sortedPre (a : JArrayRef JInt) (_key : JInt) : Prop :=
  a.isSome = true ∧ (elemsOf a).Pairwise (fun u v => u.toInt ≤ v.toInt)

instance (a : JArrayRef JInt) (key : JInt) : Decidable (sortedPre a key) := by
  unfold sortedPre; infer_instance

/-- What `search a key` returns, `r`: when `r ≥ 0`, the element at `r` is `key`; when `r < 0`, `r` is `-(p + 1)` for
an insertion point `p` with `0 ≤ p ≤ a.length`: every element at an index below `p` is less than `key`, and every
element at an index from `p` on is greater. -/
def searchPost (a : JArrayRef JInt) (key r : JInt) : Prop :=
  (0 ≤ r.toInt → (elemsOf a)[r.toNat]? = some key) ∧
  (r.toInt < 0 → -(r.toInt + 1) ≤ (elemsOf a).length ∧
    ∀ (j : Nat) (v : JInt), (elemsOf a)[j]? = some v →
      ((j : Int) < -(r.toInt + 1) → v.toInt < key.toInt) ∧ (-(r.toInt + 1) ≤ (j : Int) → key.toInt < v.toInt))

achates_theorem exnFree search_exnFree (a : JArrayRef JInt) (key : JInt) where
    (pre := nonNullPre) (model := _root_.tricky.AlgoBinSearch.search) := by
  obtain ⟨x, rfl⟩ : ∃ x, a = some x := by
    cases a with
    | none => simp [nonNullPre] at hpre
    | some x => exact ⟨x, rfl⟩
  have hx := AchatesProof.Array.length_lt x
  -- The `int` arithmetic of the loop, on values that do not wrap.
  have hnn : ∀ y : JInt, 0 ≤ y.toInt → y.toInt = y.toNat ∧ y.toNat < 2 ^ 31 := by
    intro y hy
    rw [BitVec.toInt_eq_toNat_cond] at *
    split at hy <;> split <;> omega
  have hmid : ∀ lo hi : JInt, 0 ≤ lo.toInt → lo.toInt ≤ hi.toInt →
      (Java.iushr (Java.iadd lo hi) 1#32).toInt = (lo.toInt + hi.toInt) / 2 := by
    intro lo hi h0 h1
    obtain ⟨hl, hl'⟩ := hnn lo h0
    obtain ⟨hh, hh'⟩ := hnn hi (by omega)
    have h31 : (1#32 &&& 31#32) = 1#32 := by decide
    have hm : (Java.iushr (Java.iadd lo hi) 1#32).toNat = (lo.toNat + hi.toNat) / 2 := by
      simp only [Java.iushr_def, Java.iadd_def, h31, BitVec.ushiftRight_eq', BitVec.toNat_ushiftRight,
        BitVec.toNat_add, BitVec.toNat_ofNat, Nat.shiftRight_eq_div_pow, Nat.reducePow, Nat.reduceMod]
      omega
    rw [AchatesProof.BV.toInt_eq_toNat _ (by rw [hm]; omega), hm, hl, hh]
    omega
  have hinc : ∀ m : JInt, 0 ≤ m.toInt → m.toInt < 2147483647 → (Java.iadd m 1#32).toInt = m.toInt + 1 := by
    intro m h0 h1
    simp only [Java.iadd_def, BitVec.toInt_eq_toNat_cond] at *
    bv_omega
  have hdec : ∀ m : JInt, 0 ≤ m.toInt → (Java.isub m 1#32).toInt = m.toInt - 1 := by
    intro m h0
    simp only [Java.isub_def, BitVec.toInt_eq_toNat_cond] at *
    bv_omega
  have hlen : (BitVec.ofNat 32 x.nElems).toInt = x.nElems := by
    rw [AchatesProof.BV.toInt_eq_toNat _ (by simp only [BitVec.toNat_ofNat]; omega)]
    simp only [BitVec.toNat_ofNat]; omega
  -- The loop returns from every state with `0 ≤ lo ≤ hi + 1 ≤ a.length` (induction on `hi + 1 - lo`).
  have loop : ∀ k (lo hi : JInt), (hi.toInt + 1 - lo.toInt).toNat = k →
      0 ≤ lo.toInt → lo.toInt ≤ hi.toInt + 1 → hi.toInt < x.nElems →
      ∃ res, tricky.AlgoBinSearch.search.loop1 (some x) key lo hi (some x) = .ok res := by
    intro k
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro lo hi hk h0 _h1 h2
      rw [tricky.AlgoBinSearch.search.loop1.eq_1]
      by_cases hgt : hi.toInt < lo.toInt
      · simp only [Java.icmpgt_def, BitVec.slt_eq_decide, hgt, decide_true, ↓reduceIte]
        exact ⟨_, rfl⟩
      · have hm := hmid lo hi h0 (by omega)
        have hidx : (Java.iushr (Java.iadd lo hi) 1#32).toNat < x.nElems :=
          (AchatesProof.Array.index_lt_iff_length _ x).2 ⟨by omega, by omega⟩
        simp only [Java.icmpgt_def, BitVec.slt_eq_decide, hgt, decide_false, Bool.false_eq_true, ↓reduceIte,
          Java.checkNonnull_def, Java.checkIndex_def, hidx, JResult.ok_bind, Java.iaload_def,
          AchatesProof.Array.loadElem_ok _ _ hidx]
        split
        · split
          · exact ⟨_, rfl⟩
          · exact ih _ (by rw [hdec _ (by omega)]; omega) _ _ rfl h0 (by rw [hdec _ (by omega)]; omega)
              (by rw [hdec _ (by omega)]; omega)
        · exact ih _ (by rw [hinc _ (by omega) (by omega)]; omega) _ _ rfl
            (by rw [hinc _ (by omega) (by omega)]; omega) (by rw [hinc _ (by omega) (by omega)]; omega) h2
  have hhi := hdec _ (by rw [hlen]; omega : 0 ≤ (BitVec.ofNat 32 x.nElems).toInt)
  obtain ⟨res, hres⟩ := loop _ 0#32 (Java.isub (BitVec.ofNat 32 x.nElems) 1#32) rfl (by decide)
    (by rw [hhi, hlen]; simp) (by rw [hhi, hlen]; omega)
  obtain ⟨lo, mid, tag⟩ := res
  simp only [tricky.AlgoBinSearch.search, Java.checkNonnull_def, Java.arraylength_def, JResult.ok_bind, hres]
  split <;> exact ⟨_, rfl⟩

/-- The witnesses' `a`, `{1, 3, 5}`, sorted. A literal with its length proof does not round-trip through the witness
command's syntax check (the proof prints as `⋯`), so the array is a named literal. -/
def witnessA : JArrayRef JInt := some ⟨[1#32, 3#32, 5#32], by decide⟩

achates_witness exnFree search_exnFree witnessA, 3#32

achates_theorem loopInv search_loopInv (a : JArrayRef JInt) (key : JInt) where
    (pre := sortedPre) (model := _root_.tricky.AlgoBinSearch.search)
    post := (searchPost) witness := (witnessA, 3#32) := by
  refine ⟨?_, search_exnFree witnessA 3#32 (by decide)⟩
  intro a key hpre r hr
  obtain ⟨x, rfl⟩ : ∃ x, a = some x := by
    cases a with
    | none => simp [sortedPre] at hpre
    | some x => exact ⟨x, rfl⟩
  have hs : x.val.Pairwise (fun u v => u.toInt ≤ v.toInt) := hpre.2
  have hx := AchatesProof.Array.length_lt x
  -- The `int` arithmetic of the loop, on values that do not wrap.
  have hnn : ∀ y : JInt, 0 ≤ y.toInt → y.toInt = y.toNat ∧ y.toNat < 2 ^ 31 := by
    intro y hy
    rw [BitVec.toInt_eq_toNat_cond] at *
    split at hy <;> split <;> omega
  have hmid : ∀ lo hi : JInt, 0 ≤ lo.toInt → lo.toInt ≤ hi.toInt →
      (Java.iushr (Java.iadd lo hi) 1#32).toInt = (lo.toInt + hi.toInt) / 2 := by
    intro lo hi h0 h1
    obtain ⟨hl, hl'⟩ := hnn lo h0
    obtain ⟨hh, hh'⟩ := hnn hi (by omega)
    have h31 : (1#32 &&& 31#32) = 1#32 := by decide
    have hm : (Java.iushr (Java.iadd lo hi) 1#32).toNat = (lo.toNat + hi.toNat) / 2 := by
      simp only [Java.iushr_def, Java.iadd_def, h31, BitVec.ushiftRight_eq', BitVec.toNat_ushiftRight,
        BitVec.toNat_add, BitVec.toNat_ofNat, Nat.shiftRight_eq_div_pow, Nat.reducePow, Nat.reduceMod]
      omega
    rw [AchatesProof.BV.toInt_eq_toNat _ (by rw [hm]; omega), hm, hl, hh]
    omega
  have hinc : ∀ m : JInt, 0 ≤ m.toInt → m.toInt < 2147483647 → (Java.iadd m 1#32).toInt = m.toInt + 1 := by
    intro m h0 h1
    simp only [Java.iadd_def, BitVec.toInt_eq_toNat_cond] at *
    bv_omega
  have hdec : ∀ m : JInt, 0 ≤ m.toInt → (Java.isub m 1#32).toInt = m.toInt - 1 := by
    intro m h0
    simp only [Java.isub_def, BitVec.toInt_eq_toNat_cond] at *
    bv_omega
  have hlen : (BitVec.ofNat 32 x.nElems).toInt = x.nElems := by
    rw [AchatesProof.BV.toInt_eq_toNat _ (by simp only [BitVec.toNat_ofNat]; omega)]
    simp only [BitVec.toNat_ofNat]; omega
  -- The loop's invariant: `0 ≤ lo ≤ hi + 1 ≤ a.length`, every element below `lo` is less than `key`, every element
  -- above `hi` is greater.
  let inv : JInt → JInt → Prop := fun lo hi =>
    0 ≤ lo.toInt ∧ lo.toInt ≤ hi.toInt + 1 ∧ hi.toInt < x.nElems ∧
      ∀ (j : Nat) (v : JInt), x.val[j]? = some v →
        ((j : Int) < lo.toInt → v.toInt < key.toInt) ∧ (hi.toInt < j → key.toInt < v.toInt)
  -- What it gives at the loop's two exits, `(lo, mid, tag)`: with `tag = 0` the loop ended, and `lo` is the insertion
  -- point; with `tag ≠ 0` it found `key` at `mid`.
  let out : JInt × JInt × Nat → Prop := fun res =>
    (res.2.2 = 0 → 0 ≤ res.1.toInt ∧ res.1.toInt ≤ x.nElems ∧
      ∀ (j : Nat) (v : JInt), x.val[j]? = some v →
        ((j : Int) < res.1.toInt → v.toInt < key.toInt) ∧ (res.1.toInt ≤ j → key.toInt < v.toInt)) ∧
    (res.2.2 ≠ 0 → 0 ≤ res.2.1.toInt ∧ x.val[res.2.1.toNat]? = some key)
  have loop : ∀ lo hi : JInt, inv lo hi →
      ∀ res, tricky.AlgoBinSearch.search.loop1 (some x) key lo hi (some x) = .ok res → out res := by
    refine tricky.AlgoBinSearch.search.loop1.fixpoint_induct (some x) key (some x)
      (fun f => ∀ lo hi, inv lo hi → ∀ res, f lo hi = .ok res → out res) ?_ ?_
    · exact Lean.Order.admissible_pi_apply _ fun lo => Lean.Order.admissible_pi_apply _ fun hi =>
        Lean.Order.admissible_pi _ fun _ => Lean.Order.admissible_pi _ fun res => JResult.admissible_eq_ok _ _
    · intro f ih lo hi ⟨h0, h1, h2, h3⟩ res h
      dsimp only at h
      by_cases hgt : hi.toInt < lo.toInt
      · simp only [Java.icmpgt_def, BitVec.slt_eq_decide, hgt, decide_true, ↓reduceIte] at h
        cases h
        dsimp only [out]
        exact ⟨fun _ => ⟨h0, by omega, fun j v hv => ⟨(h3 j v hv).1, fun hj => (h3 j v hv).2 (by omega)⟩⟩,
          fun h => absurd rfl h⟩
      · have hm := hmid lo hi h0 (by omega)
        obtain ⟨hmn, -⟩ := hnn _ (by omega : 0 ≤ (Java.iushr (Java.iadd lo hi) 1#32).toInt)
        have hidx : (Java.iushr (Java.iadd lo hi) 1#32).toNat < x.nElems :=
          (AchatesProof.Array.index_lt_iff_length _ x).2 ⟨by omega, by omega⟩
        simp only [Java.icmpgt_def, BitVec.slt_eq_decide, hgt, decide_false, Bool.false_eq_true, ↓reduceIte,
          Java.checkNonnull_def, Java.checkIndex_def, hidx, JResult.ok_bind, Java.iaload_def,
          AchatesProof.Array.loadElem_ok _ _ hidx, Java.icmpge_def, Java.icmple_def, BitVec.sle_eq_decide,
          decide_eq_true_eq] at h
        -- The element at `mid`, and what sortedness says of the elements on either side of it.
        have hv : x.val[(Java.iushr (Java.iadd lo hi) 1#32).toNat]? =
            some (x.val[(Java.iushr (Java.iadd lo hi) 1#32).toNat]'hidx) := List.getElem?_eq_getElem hidx
        have hbelow : ∀ (j : Nat) (v : JInt), x.val[j]? = some v → j ≤ (Java.iushr (Java.iadd lo hi) 1#32).toNat →
            v.toInt ≤ (x.val[(Java.iushr (Java.iadd lo hi) 1#32).toNat]'hidx).toInt := by
          intro j v hjv hj
          obtain ⟨hjl, rfl⟩ := List.getElem?_eq_some_iff.1 hjv
          rcases Nat.lt_or_eq_of_le hj with hj | hj
          · exact List.pairwise_iff_getElem.1 hs _ _ hjl hidx hj
          · subst hj; exact Int.le_refl _
        have habove : ∀ (j : Nat) (v : JInt), x.val[j]? = some v → (Java.iushr (Java.iadd lo hi) 1#32).toNat ≤ j →
            (x.val[(Java.iushr (Java.iadd lo hi) 1#32).toNat]'hidx).toInt ≤ v.toInt := by
          intro j v hjv hj
          obtain ⟨hjl, rfl⟩ := List.getElem?_eq_some_iff.1 hjv
          rcases Nat.lt_or_eq_of_le hj with hj | hj
          · exact List.pairwise_iff_getElem.1 hs _ _ hidx hjl hj
          · subst hj; exact Int.le_refl _
        split at h
        · split at h
          · cases h
            dsimp only [out]
            refine ⟨fun h => absurd h (by simp), fun _ => ⟨by omega, ?_⟩⟩
            rw [hv]
            congr 1
            exact BitVec.toInt_inj.1 (by omega)
          · refine ih lo _ ⟨h0, by rw [hdec _ (by omega)]; omega, by rw [hdec _ (by omega)]; omega, ?_⟩ res h
            intro j v hjv
            refine ⟨(h3 j v hjv).1, fun hj => ?_⟩
            rw [hdec _ (by omega)] at hj
            have := habove j v hjv (by omega)
            omega
        · refine ih _ hi ⟨by rw [hinc _ (by omega) (by omega)]; omega, by rw [hinc _ (by omega) (by omega)]; omega,
            h2, ?_⟩ res h
          intro j v hjv
          refine ⟨fun hj => ?_, (h3 j v hjv).2⟩
          rw [hinc _ (by omega) (by omega)] at hj
          have := hbelow j v hjv (by omega)
          omega
  have hhi := hdec _ (by rw [hlen]; omega : 0 ≤ (BitVec.ofNat 32 x.nElems).toInt)
  simp only [tricky.AlgoBinSearch.search, Java.checkNonnull_def, Java.arraylength_def, JResult.ok_bind,
    JResult.bind_eq_ok_iff] at hr
  obtain ⟨⟨lo, mid, tag⟩, hres, hr⟩ := hr
  have hq := loop 0#32 _ ⟨by decide, by rw [hhi, hlen]; simp, by rw [hhi, hlen]; omega, fun j v hjv => ?_⟩ _ hres
  · simp only [searchPost, elemsOf]
    dsimp only [out] at hr hq
    split at hr
    · cases hr
      obtain ⟨hl0, hln, hlj⟩ := hq.1 ‹_›
      have hr' : (Java.ineg (Java.iadd lo 1#32)).toInt = -(lo.toInt + 1) := by
        simp only [Java.ineg_def, Java.iadd_def, BitVec.toInt_eq_toNat_cond] at *
        bv_omega
      rw [hr']
      refine ⟨fun h => absurd h (by omega), fun _ => ⟨by simp only [JArray.nElems] at hln; omega, ?_⟩⟩
      intro j v hjv
      have := hlj j v hjv
      exact ⟨fun hj => this.1 (by omega), fun hj => this.2 (by omega)⟩
    · cases hr
      obtain ⟨hm0, hmk⟩ := hq.2 ‹_›
      exact ⟨fun _ => hmk, fun h => absurd h (by omega)⟩
  · obtain ⟨hjl, -⟩ := List.getElem?_eq_some_iff.1 hjv
    rw [hhi, hlen]
    exact ⟨fun h => absurd h (by simp), fun h => absurd hjl (by simp only [JArray.nElems] at h; omega)⟩

achates_witness loopInv search_loopInv witnessA, 3#32

end ProofRegression.AlgoBinSearchSearch
