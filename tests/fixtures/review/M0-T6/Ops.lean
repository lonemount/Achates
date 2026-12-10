-- achates-fixture
-- source: review:M0-T6
-- feature: D3 `Spec` and the copied operations: outcomes and exception classes the spike's own checks do not pin
-- verdict: ACCEPT             (this file must elaborate without error or warning)
-- evidence: lean              (run.sh compiles lean/Spikes/D3.lean and runs this file against it)
-- compilers: lean v4.34.1
import D3
open D3 Lean.Order
set_option warningAsError true

/-!
Property: `Spec x P Q` holds exactly when `x` is `ok a` with `P a` or `throw e` with `Q e`
(never for `div`), and the operations `D3.lean` copied from D1 and D2 return the JVMS outcome
and the JVMS exception class on every input, not only on the paths the two models take.

Two one-line mutants of `lean/Spikes/D3.lean` survive the whole file and are not equivalent:
`lastore` throwing `ArithmeticException` instead of `ArrayIndexOutOfBoundsException` (no `#guard`
and no proof of the spike reaches `lastore`'s throw branch: in the loop `laload` on the same
index throws first, and `lastore_spec` has the default exception clause), and a wrong superclass
chain in `JExn.arith` (nothing in the spike reads `supers`).  This file pins both, and states the
exact behavior of `laload`, `lastore` and the loop with both exits, in the style of the spike's
`Java.idiv_full`.
-/

/-! ### `lastore` alone: the throw branch, and the JVMS exception class -/

#guard Java.lastore [1, 2, 3] 3 0 == .throw .aioobe
#guard Java.lastore [1, 2, 3] 5 0 == .throw .aioobe
#guard Java.lastore [] 0 0 == .throw .aioobe
#guard Java.lastore [1, 2, 3] (-1) 0 == .throw .aioobe
#guard Java.lastore [1, 2, 3] 0x80000000 0 == .throw .aioobe
#guard Java.lastore [1, 2, 3] 0x7FFFFFFF 0 == .throw .aioobe
#guard Java.lastore [1, 2, 3] 2 9 == .ok [1, 2, 9]
#guard Java.lastore [1, 2, 3] 0 (-1) == .ok [-1, 2, 3]
#guard Java.laload [1, 2, 3] 3 == .throw .aioobe
#guard Java.laload [1, 2, 3] (-1) == .throw .aioobe
#guard Java.laload [1, 2, 3] 0x7FFFFFFF == .throw .aioobe
#guard Java.laload [1, 2, 3] 2 == .ok 3
#guard Java.idiv 7 0 == .throw .arith
#guard Java.idiv 0x80000000 (-1) == .ok 0x80000000

/-! ### The exception values: class and superclass chain (PLAN §4 D11, the JDK's hierarchy) -/

#guard JExn.arith.cls == "java.lang.ArithmeticException"
#guard JExn.arith.supers ==
  ["java.lang.RuntimeException", "java.lang.Exception", "java.lang.Throwable", "java.lang.Object"]
#guard JExn.aioobe.cls == "java.lang.ArrayIndexOutOfBoundsException"
#guard JExn.aioobe.supers ==
  ["java.lang.IndexOutOfBoundsException", "java.lang.RuntimeException", "java.lang.Exception",
   "java.lang.Throwable", "java.lang.Object"]
#guard JExn.arith != JExn.aioobe

/-! ### Exact behavior of the array operations, both exits, without a precondition -/

theorem Java.laload_full (a : List JLong) (i : JInt) :
    Spec (Java.laload a i) (fun v => 0 ≤ i.toInt ∧ a[i.toNat]? = some v)
      (fun e => (i.toInt < 0 ∨ a.length ≤ i.toNat) ∧ e = JExn.aioobe) := by
  unfold Java.laload
  by_cases h : i.toInt < 0
  · simp [h, Spec]
  · simp only [h, ↓reduceIte]
    cases hx : a[i.toNat]? with
    | some v => simp [Spec]; omega
    | none => simp [Spec]; exact List.getElem?_eq_none_iff.mp hx

theorem Java.lastore_full (a : List JLong) (i : JInt) (v : JLong) :
    Spec (Java.lastore a i v) (fun a' => 0 ≤ i.toInt ∧ i.toNat < a.length ∧ a' = a.set i.toNat v)
      (fun e => (i.toInt < 0 ∨ a.length ≤ i.toNat) ∧ e = JExn.aioobe) := by
  unfold Java.lastore
  split <;> simp [Spec] <;> omega

/-- The negative-index test of `lastore` is as redundant as `laload`'s (the spike's surviving
mutant) for arrays shorter than 2^31: the same argument, for the same reason. -/
theorem Java.lastore_neg_redundant (a : List JLong) (i : JInt) (hlen : a.length < 2 ^ 31)
    (h : i.toInt < 0) : a.length ≤ i.toNat := by
  rw [BitVec.toInt_eq_toNat_cond] at h
  split at h <;> omega

/-! ### The loop with both exits: for `i ≤ 4` and any array, it returns or throws
`ArrayIndexOutOfBoundsException`, never anything else, and never diverges.  This is the
statement the same-behavior rules need (exception classes), proved with `jstep*` from the two
full specs above and the induction hypothesis; the exception clauses are discharged by the
tactic. -/

theorem Limbs.norm.loop0_exc :
    ∀ (k : Nat) (this : Limbs) (carry : JLong) (i : JInt), i.toNat + k = 4 →
      Spec (Limbs.norm.loop0 this carry i) (fun _ => True) (fun e => e = JExn.aioobe) := by
  intro k
  induction k with
  | zero =>
    intro this carry i hi
    rw [Limbs.norm.loop0.eq_1]
    simp only [Java.icmplt_four_not (by omega : i.toNat = 4), Bool.false_eq_true, ↓reduceIte]
    jstep*
    trivial
  | succ k ih =>
    intro this carry i hi
    rw [Limbs.norm.loop0.eq_1]
    simp (config := { zeta := false }) only [Java.icmplt_four (by omega : i.toNat < 4), ↓reduceIte]
    jstep* [ih, Java.laload_full, Java.lastore_full]
      (disch := first | omega | (simp_all [Java.iadd, BitVec.toNat_add] <;> omega))
    trivial

theorem Limbs.norm_exc (this : Limbs) :
    Spec (Limbs.norm this) (fun _ => True) (fun e => e = JExn.aioobe) := by
  unfold Limbs.norm
  jstep* [Limbs.norm.loop0_exc 4 this 0#64 0#32 (by simp)]
  trivial

/-! ### `Spec` says something on every input -/

theorem Spec.true_true_iff {α : Type} (x : JResult α) :
    Spec x (fun _ => True) (fun _ => True) ↔ x ≠ .div := by
  cases x <;> simp [Spec]

/-- With the default exception clause, a spec of `laload` for every index is false. -/
example : ¬ ∀ (a : List JLong) (i : JInt), Spec (Java.laload a i) (fun _ => True) := by
  intro h
  have := h [] 0#32
  simp [Java.laload, Spec] at this

/-- A short array is a real exception (`loop0_exc` says it is not `div`; the guard says which). -/
example : Spec (Limbs.norm.loop0 ⟨[1, 2, 3]⟩ 0#64 0#32) (fun _ => True) (fun e => e = JExn.aioobe) :=
  Limbs.norm.loop0_exc 4 _ _ _ (by simp)
#guard Limbs.norm.loop0 ⟨[1, 2, 3]⟩ 0#64 0#32 == .throw .aioobe

/-- No spec at all holds of the loop that never ends, whatever `P` and `Q` say. -/
example (i : JInt) : ¬ Spec (spin i) (fun _ => True) (fun _ => True) := by
  rw [spin_div]; exact id

/-- `closeIfFalse` closes a goal only from a real contradiction: here the `False` comes from
`idiv_zero_spec`, whose value clause no result satisfies because `idiv a 0` never returns. -/
example (a : JInt) : Spec (do let q ← Java.idiv a 0#32; JResult.ok (Java.iadd q 1#32))
    (fun r => r = 42#32) (fun e => e = JExn.arith) := by
  jstep* [Java.idiv_zero_spec]

/-- The same statement with a value is false: the tactic proved unreachability, not the value. -/
example (a : JInt) : ¬ Spec (do let q ← Java.idiv a 0#32; JResult.ok (Java.iadd q 1#32))
    (fun r => r = 42#32) := by
  simp [Java.idiv, Spec, Bind.bind]
