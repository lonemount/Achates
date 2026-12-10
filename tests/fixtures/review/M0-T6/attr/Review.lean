-- achates-fixture
-- source: review:M0-T6
-- feature: D3 registry as a real `@[jspec]` attribute (lean/Spikes/d3attr): what is and is not a candidate, ties between tagged lemmas, a loop spec from another module
-- verdict: ACCEPT             (run.sh adds this module to the scratch package d3attr builds and runs `lake build`)
-- evidence: lean              (the package is derived from lean/Spikes/D3.lean by d3attr/gen.py)
-- compilers: lean v4.34.1
import D3Attr.Test

namespace D3
open Lean.Order

/-!
Property: with the attribute, the candidates for a call are exactly the tagged lemmas whose key
matches it (plus extra terms and local hypotheses), whatever else the file declares and in
whatever order.  Pins the note's claim that, of two tagged lemmas matching one call, the
general one is tried first and wins when its precondition discharges (`docs/notes/jstep.md`,
"Order, and the scan"); re-pin if a priority is added at M8.
-/

/-! ### An untagged theorem with a `Spec` conclusion in this module is not a candidate
(in `D3.lean`'s scan it would be). -/

theorem Java.ldiv_spec_untagged (a b : JLong) (h : b ≠ 0#64) :
    Spec (Java.ldiv a b) (fun r => r = a.sdiv b) := by
  simp [Java.ldiv, h, Spec]

/-- error: jstep: no spec for Java.ldiv a b -/
#guard_msgs in
example (a b : JLong) (hb : b ≠ 0#64) : Spec (needsSpec a b) (fun _ => True) := by
  unfold needsSpec
  jstep

/-- The same lemma as a local hypothesis is found. -/
example (a b : JLong) (hs : Spec (Java.ldiv a b) (fun r => r = a.sdiv b)) :
    Spec (needsSpec a b) (fun r => r = a.sdiv b) := by
  unfold needsSpec
  jstep*
  exact h_q

/-! ### Two tagged lemmas for one call -/

@[jspec] theorem Java.idiv_one_spec (a : JInt) : Spec (Java.idiv a 1#32) (fun r => r = a) := by
  simp [Java.idiv, Spec]

def divOne (a : JInt) : JResult JInt := do
  let q ← Java.idiv a 1#32
  .ok q

/-- The general `idiv_spec` (precondition `1#32 ≠ 0#32`, discharged by `simp`) is tried before
the specific `idiv_one_spec` and wins, as the note says. -/
example (a : JInt) : Spec (divOne a) (fun r => r = a) := by
  unfold divOne
  jstep*
  guard_hyp h_q : q = a.sdiv 1#32
  simp [h_q]

/-- Given explicitly, the specific lemma is used. -/
example (a : JInt) : Spec (divOne a) (fun r => r = a) := by
  unfold divOne
  jstep* [Java.idiv_one_spec]
  guard_hyp h_q : q = a
  exact h_q

/-- When the general lemma's precondition does not discharge, the one that discharges wins:
`idiv_zero_spec` over `idiv_spec` for a literal zero divisor (both tagged in `Test`). -/
example (a : JInt) : Spec (do let q ← Java.idiv a 0#32; JResult.ok q) (fun _ => False)
    (fun e => e = JExn.arith) := by
  jstep*

/-! ### A loop spec from another module, used for a nested loop through the registry alone -/

def outer (this : Limbs) (n : JInt) : JResult (Limbs × JInt) := do
  if Java.icmplt n 2#32 then
    let (this, _c) ← Limbs.norm.loop0 this 0#64 0#32
    outer this (Java.iadd n 1#32)
  else .ok (this, n)
partial_fixpoint

theorem Java.icmplt_two {i : JInt} (h : i.toNat < 2) : Java.icmplt i 2#32 = true := by
  simp only [Java.icmplt, BitVec.slt_eq_decide, decide_eq_true_eq]
  rw [BitVec.toInt_eq_toNat_of_lt (by simp; omega)]
  simp; omega

theorem Java.icmplt_two_not {i : JInt} (h : i.toNat = 2) : Java.icmplt i 2#32 = false := by
  have : i = 2#32 := BitVec.eq_of_toNat_eq (by simpa using h)
  subst this; decide

theorem outer_spec : ∀ (k : Nat) (this : Limbs) (n : JInt), 4 ≤ this.w.length → n.toNat + k = 2 →
    Spec (outer this n) (fun r => r.1.w.length = this.w.length) := by
  intro k
  induction k with
  | zero =>
    intro this n hlen hn
    rw [outer.eq_1]
    simp only [Java.icmplt_two_not (by omega : n.toNat = 2), Bool.false_eq_true, ↓reduceIte]
    jstep*
    rfl
  | succ k ih =>
    intro this n hlen hn
    rw [outer.eq_1]
    simp (config := { zeta := false }) only [Java.icmplt_two (by omega : n.toNat < 2), ↓reduceIte]
    jstep* [ih] (disch := first | omega | (simp_all [Java.iadd, BitVec.toNat_add] <;> omega))
    rw [h_r]; exact h_r₁

end D3
