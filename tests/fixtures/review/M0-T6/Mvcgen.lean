-- achates-fixture
-- source: review:M0-T6
-- feature: D3 alternative: the full loop spec (length, prefix, mask) through Lean core's `mvcgen`, which the spike compared on the length clause only
-- verdict: ACCEPT             (this file must elaborate without error; `mvcgen` prints its "experimental" warning, so `warningAsError` is off)
-- evidence: lean              (run.sh compiles lean/Spikes/D3mvcgen.lean and runs this file against it)
-- compilers: lean v4.34.1
import D3mvcgen
open D3mvc Lean.Order Std.Do

/-!
Property (review question 8): nothing in the core's `mvcgen` prevents the full spec of
`Limbs.norm.loop0` that `D3.lean` proves with `jstep*`.  The four conditions it leaves are the
same as `jstep*`'s (two array preconditions, the induction hypothesis's precondition, the
postcondition), with inaccessible names (`rename_i` below).  Standard axioms only.  This is
evidence for the architect at M8, not a change of D3.
-/

theorem Java.icmplt_four_not {i : JInt} (h : i.toNat = 4) : Java.icmplt i 4#32 = false := by
  have : i = 4#32 := BitVec.eq_of_toNat_eq (by simpa using h)
  subst this
  decide

theorem loop0_full : ∀ (k : Nat) (this : Limbs) (carry : JLong) (i : JInt),
    ⦃⌜4 ≤ this.w.length ∧ i.toNat + k = 4⌝⦄ Limbs.norm.loop0 this carry i
    ⦃⇓ r => ⌜r.1.w.length = this.w.length ∧
        (∀ j, j < i.toNat → r.1.w[j]? = this.w[j]?) ∧
        (∀ j v, i.toNat ≤ j → j < 4 → r.1.w[j]? = some v → v &&& ~~~Limbs.MASK = 0#64)⌝⦄ := by
  intro k
  induction k with
  | zero =>
    intro this carry i
    mintro h
    mpure h
    obtain ⟨hlen, hi⟩ := h
    rw [Limbs.norm.loop0.eq_1]
    simp only [Java.icmplt_four_not (by omega : i.toNat = 4), Bool.false_eq_true, ↓reduceIte]
    simp [wp, PredTrans.apply, pure, Pure.pure, PredTrans.pure, PostCond.noThrow, Assertion]
    intro j v h1 h2
    omega
  | succ k ih =>
    intro this carry i
    mintro h
    mpure h
    obtain ⟨hlen, hi⟩ := h
    have hint : i.toInt = i.toNat := JInt.toInt_of_le (by omega)
    rw [Limbs.norm.loop0.eq_1]
    simp (config := { zeta := false }) only [Java.icmplt_four (by omega : i.toNat < 4), ↓reduceIte]
    mvcgen [ih]
    case vc1.pre => omega
    case vc2.post.success.pre => omega
    case vc3.post.success.post.success.pre =>
      rename_i w' hw'
      subst hw'
      simp only [Java.iadd, BitVec.toNat_add, List.length_set]
      constructor
      · exact hlen
      · simp; omega
    case vc4.post.success.post.success.post.success =>
      rename_i wi d hwi w' hw' r
      intro h1 h2 h3
      have hi1 : (Java.iadd i 1#32).toNat = i.toNat + 1 := by
        simp only [Java.iadd, BitVec.toNat_add]; simp; omega
      rw [hi1] at h2 h3
      subst hw'
      refine ⟨by simpa using h1, ?_, ?_⟩
      · intro j hj
        rw [h2 j (by omega)]
        simp [List.getElem?_set_ne (by omega : i.toNat ≠ j)]
      · intro j v hj1 hj2 hv
        by_cases hj : j = i.toNat
        · subst hj
          have hmid := h2 i.toNat (by omega)
          simp [(by omega : i.toNat < this.w.length)] at hmid
          rw [hmid] at hv
          cases hv
          simp [Java.land, BitVec.and_assoc]
        · exact h3 j v (by omega) hj2 hv

/-- info: 'loop0_full' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms loop0_full
