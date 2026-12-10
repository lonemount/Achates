import Std.Tactic.Do
import Std.Tactic.BVDecide

/-!
# D3 alternative (M0-T6): the same models through Lean core's `mvcgen`

`D3.lean` builds `jstep`.  This file asks whether Lean's own monadic verification condition
generator (`Std.Do`, `mvcgen`, the `@[spec]` attribute; in the toolchain, no Mathlib) does the
same job for `JResult`, at the cost of one `WPMonad` instance.  It does: model 1 and the
length-preserving part of the loop's spec go through, with the same `bv_decide`/`omega`/`simp`
for the arithmetic.  Run with `cd lean && lake env lean Spikes/D3mvcgen.lean`; it prints only the
warning that `mvcgen` is experimental.  What it shows and does not show is in `docs/decisions.md`
(D3) and `docs/notes/jstep.md`.

Self-contained, like the other spikes.
-/

set_option linter.unusedSimpArgs false

universe u

namespace D3mvc

open Lean.Order

/-! ## 1. `JResult` (D2's form), and its `WP` instance for `mvcgen` -/

structure JExn where
  cls : String
  supers : List String
  deriving Repr, DecidableEq

def JExn.aioobe : JExn :=
  ⟨"java.lang.ArrayIndexOutOfBoundsException",
    ["java.lang.IndexOutOfBoundsException", "java.lang.RuntimeException",
     "java.lang.Exception", "java.lang.Throwable", "java.lang.Object"]⟩

def JExn.arith : JExn :=
  ⟨"java.lang.ArithmeticException",
    ["java.lang.RuntimeException", "java.lang.Exception", "java.lang.Throwable",
     "java.lang.Object"]⟩

inductive JResult (α : Type u) : Type u where
  | ok (a : α)
  | throw (e : JExn)
  | div
  deriving Repr, DecidableEq

namespace JResult

variable {α : Type u}

instance : Monad JResult where
  pure := ok
  bind x f := match x with
    | ok a => f a
    | throw e => throw e
    | div => div

instance : PartialOrder (JResult α) :=
  inferInstanceAs (PartialOrder (FlatOrder (JResult.div : JResult α)))

instance : CCPO (JResult α) :=
  inferInstanceAs (CCPO (FlatOrder (JResult.div : JResult α)))

instance : MonoBind JResult where
  bind_mono_left h := by
    cases h
    · exact FlatOrder.rel.bot
    · exact FlatOrder.rel.refl
  bind_mono_right h := by
    cases ‹JResult _›
    · exact h _
    · exact FlatOrder.rel.refl
    · exact FlatOrder.rel.refl

end JResult


namespace JResult
variable {α : Type u}
instance : LawfulMonad JResult := LawfulMonad.mk'
  (id_map := by intro α x; cases x <;> rfl)
  (pure_bind := by intros; rfl)
  (bind_assoc := by intro α β γ x f g; cases x <;> rfl)
  (bind_pure_comp := by intro α β f x; cases x <;> rfl)
end JResult

open Std.Do

/-- The weakest precondition of a `JResult`: `ok a` satisfies `Q.1 a`, `throw e` satisfies `Q.2.1 e`,
and `div` satisfies nothing.  That is `Spec` of `D3.lean`, with the pair `(P, Q)` as the postcondition. -/
instance : WP JResult (.except JExn .pure) where
  wp x := match x with
    | .ok a => pure a
    | .throw e => PredTrans.throw e
    | .div => PredTrans.const (⌜False⌝ : Assertion (.except JExn .pure))

/-- Both laws hold by cases and `rfl`. -/
instance : WPMonad JResult (.except JExn .pure) where
  wp_pure a := rfl
  wp_bind x f := by cases x <;> rfl

/-! ## 2. Java operations (as in `D3.lean`) -/

abbrev JInt := BitVec 32
abbrev JLong := BitVec 64

namespace Java

def iadd (a b : JInt) : JInt := a + b
def ladd (a b : JLong) : JLong := a + b
def land (a b : JLong) : JLong := a &&& b
def ishl (a s : JInt) : JInt := a <<< (s &&& 31#32)
def ishr (a s : JInt) : JInt := a.sshiftRight' (s &&& 31#32)
def lshr (a : JLong) (s : JInt) : JLong := a.sshiftRight' (s &&& 63#32)
/-- `if_icmplt`: signed. -/
def icmplt (a b : JInt) : Bool := a.slt b

/-- `idiv`: a zero divisor throws; `BitVec.sdiv` is Java's `/` otherwise, `MIN / -1 = MIN` included. -/
def idiv (a b : JInt) : JResult JInt :=
  if b = 0#32 then .throw .arith else .ok (a.sdiv b)

/-- `laload` on an array modeled as a list (D2's stand-in; D4 fixes the real `JArray`). -/
def laload (a : List JLong) (i : JInt) : JResult JLong :=
  if i.toInt < 0 then .throw .aioobe else
  match a[i.toNat]? with
  | some x => .ok x
  | none => .throw .aioobe

def lastore (a : List JLong) (i : JInt) (v : JLong) : JResult (List JLong) :=
  if i.toInt < 0 ∨ a.length ≤ i.toNat then .throw .aioobe else .ok (a.set i.toNat v)

end Java


/-! ## 3. Spec lemmas, as Hoare triples with the `@[spec]` attribute of the core -/

@[spec] theorem Java.idiv_spec (a b : JInt) :
    ⦃⌜b ≠ 0#32⌝⦄ Java.idiv a b ⦃⇓ r => ⌜r = a.sdiv b⌝⦄ := by
  mintro h
  mpure h
  simp [Java.idiv, h, wp, PredTrans.apply, pure, Pure.pure, PredTrans.pure, PostCond.noThrow, Assertion]

@[spec] theorem Java.laload_spec (a : List JLong) (i : JInt) :
    ⦃⌜0 ≤ i.toInt ∧ i.toNat < a.length⌝⦄ Java.laload a i ⦃⇓ v => ⌜a[i.toNat]? = some v⌝⦄ := by
  mintro h
  mpure h
  obtain ⟨h0, h1⟩ := h
  have h2 : ¬ i.toInt < 0 := by omega
  simp [Java.laload, h2, h1, wp, PredTrans.apply, pure, Pure.pure, PredTrans.pure,
    PostCond.noThrow, Assertion]

@[spec] theorem Java.lastore_spec (a : List JLong) (i : JInt) (v : JLong) :
    ⦃⌜0 ≤ i.toInt ∧ i.toNat < a.length⌝⦄ Java.lastore a i v ⦃⇓ a' => ⌜a' = a.set i.toNat v⌝⦄ := by
  mintro h
  mpure h
  obtain ⟨h0, h1⟩ := h
  have h2 : ¬ (i.toInt < 0 ∨ a.length ≤ i.toNat) := by omega
  simp [Java.lastore, h2, wp, PredTrans.apply, pure, Pure.pure, PredTrans.pure,
    PostCond.noThrow, Assertion]

/-! ## 4. Model 1 -/

def scale (a b c : JInt) : JResult JInt := do
  let s := Java.iadd a b
  let q ← Java.idiv s c
  let r := Java.ishl q 2#32
  .ok (Java.iadd r (Java.ishr s 31#32))

theorem scale_spec (a b c : JInt) :
    ⦃⌜c ≠ 0#32⌝⦄ scale a b c
    ⦃⇓ r => ⌜r = ((a + b).sdiv c <<< 2) + (a + b).sshiftRight 31⌝⦄ := by
  mvcgen [scale]
  rename_i s hc q r
  intro hq
  simp [wp, PredTrans.apply, pure, Pure.pure, PredTrans.pure, PostCond.noThrow, Assertion,
    Java.iadd, Java.ishl, Java.ishr, r, s, hq]

/-! ## 5. Model 2: the loop, length only -/

structure Limbs where
  w : List JLong
  deriving Repr, DecidableEq

def Limbs.MASK : JLong := 0xFFFFFFF#64
def Limbs.SHIFT : JInt := 28#32

/-- PLAN §6.3's loop: `while (i < 4) { d = w[i] + carry; w[i] = d & MASK; carry = d >> 28; i++ }`.
Ends with `ok`, or with `throw` (`AIOOBE`) when the array is too short or `i` is negative. -/
def Limbs.norm.loop0 (this : Limbs) (carry : JLong) (i : JInt) : JResult (Limbs × JLong) := do
  if Java.icmplt i 4#32 then
    let wi ← Java.laload this.w i
    let d := Java.ladd wi carry
    let w' ← Java.lastore this.w i (Java.land d Limbs.MASK)
    Limbs.norm.loop0 { this with w := w' } (Java.lshr d Limbs.SHIFT) (Java.iadd i 1#32)
  else
    .ok (this, carry)
partial_fixpoint


theorem JInt.toInt_of_le {i : JInt} (h : i.toNat ≤ 4) : i.toInt = i.toNat :=
  BitVec.toInt_eq_toNat_of_lt (by omega)

theorem Java.icmplt_four {i : JInt} (h : i.toNat < 4) : Java.icmplt i 4#32 = true := by
  simp only [Java.icmplt, BitVec.slt_eq_decide, decide_eq_true_eq]
  rw [BitVec.toInt_eq_toNat_of_lt (by simp; omega)]
  simp; omega

theorem loop0_length : ∀ (k : Nat) (this : Limbs) (carry : JLong) (i : JInt),
    ⦃⌜4 ≤ this.w.length ∧ i.toNat + k = 4⌝⦄ Limbs.norm.loop0 this carry i
    ⦃⇓ r => ⌜r.1.w.length = this.w.length⌝⦄ := by
  intro k
  induction k with
  | zero =>
    intro this carry i
    mintro h
    mpure h
    obtain ⟨hlen, hi⟩ := h
    have h4 : i = 4#32 := BitVec.eq_of_toNat_eq (by simpa using (by omega : i.toNat = 4))
    subst h4
    rw [Limbs.norm.loop0.eq_1]
    simp [wp, PredTrans.apply, pure, Pure.pure, PredTrans.pure, PostCond.noThrow, Assertion,
      Java.icmplt]
  | succ k ih =>
    intro this carry i
    mintro h
    mpure h
    obtain ⟨hlen, hi⟩ := h
    have hint : i.toInt = i.toNat := JInt.toInt_of_le (by omega)
    rw [Limbs.norm.loop0.eq_1]
    simp (config := { zeta := false }) only [Java.icmplt_four (by omega : i.toNat < 4), ↓reduceIte]
    mvcgen [ih] <;> first | omega | (simp_all [Java.iadd, BitVec.toNat_add] <;> omega)

#print axioms scale_spec
#print axioms loop0_length

end D3mvc
