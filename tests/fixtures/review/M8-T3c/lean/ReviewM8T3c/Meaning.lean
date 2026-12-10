import ReviewM8T3c.Cmd
import AchatesProof.Array
import ProofRegression.AlgoPreconditionDotPrefix
import ProofRegression.AlgoBinSearchSearch
import ProofRegression.AlgoNestedLoopsTriSum

/-!
The reviewer's theorems about the four statements' `pre` and `post` (M8-T3c), each proved here from the prover's
definitions as they are:
- `dotPrefixPre` reads "`a` is not `null` and every index of `a` is an index of a `b` that is not `null`", and outside it
  the model throws: it is the weakest precondition of `dotPrefix_exnFree` (`dotPrefix_ok_iff`);
- `nonNullPre` is the weakest precondition of `search_exnFree` (`search_ok_iff`); `sortedPre` is every pair in order,
  `int`'s signed order;
- `searchPost` admits at most one negative answer, and none when `key` is in the array (`searchPost_neg_unique`,
  `searchPost_found`): the post fixes the result up to which index holding `key`; with `search_exnFree` the two
  statements give total correctness on sorted arrays (`search_total_correct`);
`Read.lean` has the readings the oracle module needs (`pairSum`'s closed form; `decide` for `searchPost`).
-/

namespace ReviewM8T3c
open ProofRegression

/-! ### dotPrefixPre -/

theorem dotPrefixPre_iff (a b : JArrayRef JInt) :
    AlgoPreconditionDotPrefix.dotPrefixPre a b ↔
      ∃ x, a = some x ∧ ∀ i, i < x.val.length → ∃ y, b = some y ∧ i < y.val.length := by
  cases a with
  | none => simp [AlgoPreconditionDotPrefix.dotPrefixPre]
  | some x =>
    cases b with
    | none =>
      simp only [AlgoPreconditionDotPrefix.dotPrefixPre, JArray.nElems, Option.some.injEq, exists_eq_left',
        reduceCtorEq, false_and, exists_false, imp_false, Nat.not_lt]
      constructor
      · intro h i; omega
      · intro h; have := h 0; omega
    | some y =>
      simp only [AlgoPreconditionDotPrefix.dotPrefixPre, JArray.nElems, Option.some.injEq, exists_eq_left',
        exists_eq_left']
      constructor
      · intro h i hi; omega
      · intro h
        rcases Nat.eq_zero_or_pos x.val.length with h0 | h0
        · omega
        · have := h (x.val.length - 1) (by omega); omega

/-- Outside `dotPrefixPre` the model throws: the precondition leaves out no input on which `dotPrefix` returns. -/
theorem dotPrefix_throws_outside (a b : JArrayRef JInt) (h : ¬ AlgoPreconditionDotPrefix.dotPrefixPre a b) :
    ∃ e, tricky.AlgoPrecondition.dotPrefix a b = .throw e := by
  cases a with
  | none =>
    refine ⟨JExn.nullPointerException, ?_⟩
    simp only [tricky.AlgoPrecondition.dotPrefix]
    rw [tricky.AlgoPrecondition.dotPrefix.loop0.eq_1]
    simp [Java.checkNonnull_def]
  | some x =>
    have hx := AchatesProof.Array.length_lt x
    -- `m`: the number of indices of `x` that `b` has.
    let m : Nat := match b with | some y => y.nElems | none => 0
    have hm : m < x.nElems := by
      cases b with
      | none => simp only [AlgoPreconditionDotPrefix.dotPrefixPre] at h; simp only [m]; omega
      | some y => simp only [AlgoPreconditionDotPrefix.dotPrefixPre] at h; simp only [m]; omega
    have hge : ∀ i : JInt, i.toNat ≤ x.nElems →
        Java.icmpge i (BitVec.ofNat 32 x.nElems) = decide (x.nElems ≤ i.toNat) := by
      intro i hi
      have hl : (BitVec.ofNat 32 x.nElems).toNat = x.nElems := by
        simp only [BitVec.toNat_ofNat]; exact Nat.mod_eq_of_lt (by omega)
      rw [Java.icmpge_def, BitVec.sle_eq_decide,
        AchatesProof.BV.toInt_eq_toNat _ (by simp only [hl]; omega),
        AchatesProof.BV.toInt_eq_toNat _ (by omega), hl]
      simp
    have loop : ∀ k (s i : JInt), m - i.toNat = k → i.toNat ≤ m →
        ∃ e, tricky.AlgoPrecondition.dotPrefix.loop0 (some x) b s i (some x) b = .throw e := by
      intro k
      induction k with
      | zero =>
        intro s i hk hle
        have hlt : i.toNat < x.nElems := by omega
        rw [tricky.AlgoPrecondition.dotPrefix.loop0.eq_1]
        simp only [Java.checkNonnull_def, Java.arraylength_def, JResult.ok_bind, hge i (by omega),
          show ¬ x.nElems ≤ i.toNat by omega, decide_false, Bool.false_eq_true, ↓reduceIte]
        simp only [Java.checkIndex_def, Java.iaload_def, AchatesProof.Array.loadElem_ok _ _ hlt, hlt, ↓reduceIte,
          JResult.ok_bind]
        cases b with
        | none => exact ⟨_, rfl⟩
        | some y =>
          have hy : ¬ i.toNat < y.nElems := by simp only [m] at hk hle; omega
          simp only [hy, ↓reduceIte, JResult.throw_bind]
          exact ⟨_, rfl⟩
      | succ k ih =>
        intro s i hk hle
        have hlt : i.toNat < x.nElems := by omega
        rw [tricky.AlgoPrecondition.dotPrefix.loop0.eq_1]
        cases b with
        | none => simp only [m] at hk; omega
        | some y =>
          have hy : i.toNat < y.nElems := by simp only [m] at hk hle; omega
          simp only [Java.checkNonnull_def, Java.arraylength_def, JResult.ok_bind, hge i (by omega),
            show ¬ x.nElems ≤ i.toNat by omega, decide_false, Bool.false_eq_true, ↓reduceIte]
          simp only [Java.checkIndex_def, Java.iaload_def, AchatesProof.Array.loadElem_ok _ _ hlt,
            AchatesProof.Array.loadElem_ok _ _ hy, hlt, hy, ↓reduceIte, JResult.ok_bind]
          have hi1 : (Java.iadd i 1#32).toNat = i.toNat + 1 :=
            AchatesProof.BV.iadd_toNat _ _ (by simp only [BitVec.toNat_ofNat]; omega)
          exact ih _ _ (by simp only [m] at hk ⊢; omega) (by simp only [m] at hle ⊢; omega)
    obtain ⟨e, he⟩ := loop _ 0#32 0#32 rfl (by simp)
    exact ⟨e, by simp [tricky.AlgoPrecondition.dotPrefix, he]⟩

/-- So `dotPrefixPre` is exactly the set of inputs on which the model returns: the weakest precondition. -/
theorem dotPrefix_ok_iff (a b : JArrayRef JInt) :
    (∃ r, tricky.AlgoPrecondition.dotPrefix a b = .ok r) ↔ AlgoPreconditionDotPrefix.dotPrefixPre a b := by
  constructor
  · intro ⟨r, hr⟩
    refine Classical.byContradiction fun h => ?_
    obtain ⟨e, he⟩ := dotPrefix_throws_outside a b h
    rw [he] at hr; cases hr
  · exact AlgoPreconditionDotPrefix.dotPrefix_exnFree a b

/-! ### search -/

/-- `nonNullPre` is the weakest precondition of `search`: `null` throws, and the theorem covers the rest. -/
theorem search_ok_iff (a : JArrayRef JInt) (key : JInt) :
    (∃ r, tricky.AlgoBinSearch.search a key = .ok r) ↔ AlgoBinSearchSearch.nonNullPre a key := by
  constructor
  · intro ⟨r, hr⟩
    cases a with
    | none => simp [tricky.AlgoBinSearch.search, Java.checkNonnull_def] at hr
    | some x => simp [AlgoBinSearchSearch.nonNullPre]
  · exact AlgoBinSearchSearch.search_exnFree a key

/-- `sortedPre` reads: not `null`, and every element at most every later one, in `int`'s signed order. -/
theorem sortedPre_iff (a : JArrayRef JInt) (key : JInt) :
    AlgoBinSearchSearch.sortedPre a key ↔
      ∃ x, a = some x ∧ ∀ (i j : Nat) (hi : i < x.val.length) (hj : j < x.val.length), i < j →
        (x.val[i]'hi).toInt ≤ (x.val[j]'hj).toInt := by
  cases a with
  | none => simp [AlgoBinSearchSearch.sortedPre]
  | some x =>
    simp only [AlgoBinSearchSearch.sortedPre, AlgoBinSearchSearch.elemsOf, Option.isSome_some, true_and,
      Option.some.injEq, exists_eq_left']
    exact List.pairwise_iff_getElem

/-- A negative answer pins the result: at most one `r < 0` meets `searchPost`, and none when `key` is in the array. -/
theorem searchPost_neg_unique (a : JArrayRef JInt) (key r r' : JInt) (h : AlgoBinSearchSearch.searchPost a key r)
    (hr : r.toInt < 0) (h' : AlgoBinSearchSearch.searchPost a key r') : r' = r := by
  obtain ⟨-, hn⟩ := h
  obtain ⟨hp, hall⟩ := hn hr
  obtain ⟨hpos', hn'⟩ := h'
  by_cases hr' : 0 ≤ r'.toInt
  · have hk := hpos' hr'
    have := hall _ _ hk
    omega
  · obtain ⟨hp', hall'⟩ := hn' (by omega)
    apply BitVec.toInt_inj.1
    refine Classical.byContradiction fun hne => ?_
    rcases Int.lt_or_gt_of_ne hne with hlt | hlt
    · -- `p < p'`: the element at `p` is below `key` by `r'` and above it by `r`.
      have hj : (-(r.toInt + 1)).toNat < (AlgoBinSearchSearch.elemsOf a).length := by omega
      have hv := List.getElem?_eq_getElem hj
      have h1 := hall _ _ hv
      have h2 := hall' _ _ hv
      omega
    · have hj : (-(r'.toInt + 1)).toNat < (AlgoBinSearchSearch.elemsOf a).length := by omega
      have hv := List.getElem?_eq_getElem hj
      have h1 := hall _ _ hv
      have h2 := hall' _ _ hv
      omega

/-- A nonnegative answer is an index holding `key`, and when `key` is in the array the answer is nonnegative. -/
theorem searchPost_found (a : JArrayRef JInt) (key r : JInt) (h : AlgoBinSearchSearch.searchPost a key r)
    (hk : key ∈ AlgoBinSearchSearch.elemsOf a) :
    0 ≤ r.toInt ∧ (AlgoBinSearchSearch.elemsOf a)[r.toNat]? = some key := by
  by_cases hr : 0 ≤ r.toInt
  · exact ⟨hr, h.1 hr⟩
  · obtain ⟨j, hj, hjk⟩ := List.getElem_of_mem hk
    have := (h.2 (by omega)).2 j key (by rw [List.getElem?_eq_getElem hj, hjk])
    omega

/-- The two theorems together: on a sorted array, `search` returns, and its result meets `searchPost`. -/
theorem search_total_correct (a : JArrayRef JInt) (key : JInt) (h : AlgoBinSearchSearch.sortedPre a key) :
    ∃ r, tricky.AlgoBinSearch.search a key = .ok r ∧ AlgoBinSearchSearch.searchPost a key r := by
  obtain ⟨r, hr⟩ := AlgoBinSearchSearch.search_exnFree a key h.1
  exact ⟨r, hr, AlgoBinSearchSearch.search_loopInv.1 a key h r hr⟩

-- The reviewer's theorems rest on the standard axioms only.
#review_axioms dotPrefixPre_iff dotPrefix_throws_outside dotPrefix_ok_iff search_ok_iff sortedPre_iff searchPost_neg_unique
  searchPost_found search_total_correct

end ReviewM8T3c
