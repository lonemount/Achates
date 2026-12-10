/-!
# D2 spike: `JResult` and loops with `partial_fixpoint` (M0-T5)

Question (PLAN §4, D2): can the result monad `JResult` (`ok` / `throw` / `div`)
carry loops written with `partial_fixpoint`, so that the loops both run and can
be reasoned about?  Answer recorded in `docs/decisions.md` (D2).  What was
learned about the toolchain is in `docs/notes/partial-fixpoint.md`.

Self-contained: Lean core only, no imports.  The Java operations below are
stand-ins for the real ones (D1 owns those).  Run with
`cd lean && lake env lean Spikes/D2.lean`.

Steps, in file order:
1. `JExn`, `JResult`, `Monad`, `LawfulMonad`.
2. The `Lean.Order` instances with `div` as bottom, and the admissibility
   lemma that fixpoint induction needs.
3. Stand-ins for the Java operations a loop uses.
4. Loops: the shape of PLAN §6.3 (`Limbs.norm.loop0`, ends with `ok` or
   `throw`); a loop with two exits and an exit tag (`Search.loop0`); a loop that
   never ends (`spin`); and loops in the shapes the emitter will need
   (nested loops, tuple destructuring, recursion, mutual recursion).
5. `#guard` checks on both outcomes.
6. Proofs about the loops: partial correctness by fixpoint induction, the
   exceptions a loop can throw, termination by induction on a measure through
   the generated unfolding equation, and divergence.
-/

namespace D2

open Lean.Order

/-! ## 1. Exceptions and the result monad -/

/-- A Java exception (D11): the class name and its superclass chain, nearest first. -/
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

/-- The result of a Java computation: a value, an exception, or divergence. -/
inductive JResult (α : Type u) : Type u where
  | ok (a : α)
  | throw (e : JExn)
  | div
  deriving Repr, DecidableEq

namespace JResult

instance : Monad JResult where
  pure := ok
  bind x f := match x with
    | ok a => f a
    | throw e => throw e
    | div => div

instance : LawfulMonad JResult := LawfulMonad.mk'
  (id_map := by intro α x; cases x <;> rfl)
  (pure_bind := by intros; rfl)
  (bind_assoc := by intro α β γ x f g; cases x <;> rfl)
  (bind_pure_comp := by intro α β f x; cases x <;> rfl)

@[simp] theorem ok_bind {α β : Type u} (a : α) (f : α → JResult β) : (ok a >>= f) = f a := rfl

/-- Inversion of a successful bind, the basic step of every proof below. -/
@[simp] theorem bind_eq_ok_iff {α β : Type u} (x : JResult α) (f : α → JResult β) (b : β) :
    (x >>= f) = ok b ↔ ∃ a, x = ok a ∧ f a = ok b := by
  cases x <;> simp [bind]

@[simp] theorem bind_eq_throw_iff {α β : Type u} (x : JResult α) (f : α → JResult β) (e : JExn) :
    (x >>= f) = throw e ↔ x = throw e ∨ ∃ a, x = ok a ∧ f a = throw e := by
  cases x <;> simp [bind]

/-! ## 2. The order for `partial_fixpoint`: the flat order with `div` at the bottom

`div` is below every result; `ok a` and `throw e` are related only to
themselves.  It is the same construction the core uses for `Option`
(`none` at the bottom). -/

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

/-- `x = y → P` is admissible for any result `y` other than `div`.  This is what
fixpoint induction needs for statements of the form "if the loop returns
`y`, then …". -/
theorem admissible_eq {α : Type u} (P : Prop) (y : JResult α) (hy : y ≠ div) :
    admissible (fun (x : JResult α) => x = y → P) := by
  change admissible fun x : FlatOrder (JResult.div : JResult α) => x = .mk _ y → P
  apply admissible_flatOrder
  intro h
  exact absurd h.symm hy

theorem admissible_eq_ok {α : Type u} (P : Prop) (y : α) :
    admissible (fun (x : JResult α) => x = ok y → P) :=
  admissible_eq P _ (by intro h; cases h)

theorem admissible_eq_throw {α : Type u} (P : Prop) (e : JExn) :
    admissible (fun (x : JResult α) => x = throw e → P) :=
  admissible_eq P _ (by intro h; cases h)

/-- `x = div` is admissible: the bottom is in the set. -/
theorem admissible_eq_div {α : Type u} : admissible (fun (x : JResult α) => x = div) := by
  change admissible fun x : FlatOrder (JResult.div : JResult α) => x = .mk _ div
  apply admissible_flatOrder
  rfl

end JResult

/-! ## 3. Stand-ins for the Java operations (D1 owns the real ones) -/

abbrev JInt := BitVec 32
abbrev JLong := BitVec 64

namespace Java

def iadd (a b : JInt) : JInt := a + b
def ladd (a b : JLong) : JLong := a + b
def land (a b : JLong) : JLong := a &&& b
/-- `lshr`: arithmetic shift right of a long by an int; only the low six bits of the count count. -/
def lshr (a : JLong) (s : JInt) : JLong := a.sshiftRight (s.toNat % 64)
/-- `if_icmplt`: signed comparison. -/
def icmplt (a b : JInt) : Bool := a.slt b

/-- `idiv`: throws `ArithmeticException` on a zero divisor; `MIN / -1` wraps to `MIN`. -/
def idiv (a b : JInt) : JResult JInt :=
  if b = 0#32 then .throw .arith else .ok (a.sdiv b)

/-- `laload` on an array modeled as a list: `AIOOBE` when the index is negative or too large. -/
def laload (a : List JLong) (i : JInt) : JResult JLong :=
  if i.toInt < 0 then .throw .aioobe else
  match a[i.toNat]? with
  | some x => .ok x
  | none => .throw .aioobe

/-- `lastore`: the same bounds check, then the updated array. -/
def lastore (a : List JLong) (i : JInt) (v : JLong) : JResult (List JLong) :=
  if i.toInt < 0 ∨ a.length ≤ i.toNat then .throw .aioobe else .ok (a.set i.toNat v)

end Java

/-! ## 4. Loops -/

/-- A class with one long-array field, as in the illustration of PLAN §6.3. -/
structure Limbs where
  w : List JLong
  deriving Repr, DecidableEq

def Limbs.MASK : JLong := 0xFFFFFFF#64
def Limbs.SHIFT : JInt := 28#32

/-- The loop of PLAN §6.3.  It ends with `ok` (index 4 reached), or with `throw`
(`AIOOBE`, when the array is shorter than four or `i` starts negative).  Returns
the written parameter and the live local, in that order. -/
def Limbs.norm.loop0 (this : Limbs) (carry : JLong) (i : JInt) : JResult (Limbs × JLong) := do
  if Java.icmplt i 4#32 then
    let wi ← Java.laload this.w i
    let d := Java.ladd wi carry
    let w' ← Java.lastore this.w i (Java.land d Limbs.MASK)
    Limbs.norm.loop0 { this with w := w' } (Java.lshr d Limbs.SHIFT) (Java.iadd i 1#32)
  else
    .ok (this, carry)
partial_fixpoint

/-- The method around it, destructuring the loop's tuple as the emitter does. -/
def Limbs.norm (this : Limbs) : JResult (JLong × Limbs) := do
  let (this, carry) ← Limbs.norm.loop0 this 0#64 0#32
  .ok (carry, this)

/-- Two exits, with an exit tag: `while (i < n) { q = acc / i; if (q < 0) break; acc += q; i++ }`.
Returns `(acc, i, tag)`, tag 0 for the normal exit and 1 for the `break`.  `idiv`
throws when `i = 0`. -/
def Search.loop0 (n i acc : JInt) : JResult (JInt × JInt × JInt) := do
  if Java.icmplt i n then
    let q ← Java.idiv acc i
    if Java.icmplt q 0#32 then
      .ok (acc, i, 1#32)
    else
      Search.loop0 n (Java.iadd i 1#32) (Java.iadd acc q)
  else
    .ok (acc, i, 0#32)
partial_fixpoint

/-- `while (true) i++;` never ends, so the model's result is `div`. -/
def spin (i : JInt) : JResult JInt := spin (Java.iadd i 1#32)
partial_fixpoint

/-- A plain counting loop, tail-recursive; used for the run-time check. -/
def count.loop0 (i n acc : JInt) : JResult JInt := do
  if Java.icmplt i n then
    count.loop0 (Java.iadd i 1#32) n (Java.iadd acc i)
  else
    .ok acc
partial_fixpoint

/-- Nested loops: the inner loop is an earlier definition, called from the outer body. -/
def nested.loop1 (i n acc : JInt) : JResult JInt := do
  if Java.icmplt i n then
    let acc' ← count.loop0 0#32 i acc
    nested.loop1 (Java.iadd i 1#32) n acc'
  else
    .ok acc
partial_fixpoint

/-- Recursion that is not a tail call (a recursive Java method). -/
def fib (n : JInt) : JResult JInt := do
  if Java.icmplt n 2#32 then .ok n
  else
    let a ← fib (n - 1#32)
    let b ← fib (n - 2#32)
    .ok (a + b)
partial_fixpoint

/-- Recursion through a destructured tuple returned by a callee. -/
def pairs.loop0 (i n : JInt) (s p : JInt) : JResult (JInt × JInt) := do
  if Java.icmplt i n then
    let (q, r) ← (fun (a b : JInt) => (JResult.ok (a + b, a - b) : JResult (JInt × JInt))) s i
    pairs.loop0 (Java.iadd i 1#32) n q (p + r)
  else
    .ok (s, p)
partial_fixpoint

mutual
/-- Mutual recursion, in case the call graph needs it. -/
def isEven (n : JInt) : JResult Bool := do
  if n == 0#32 then .ok true else isOdd (n - 1#32)
partial_fixpoint
def isOdd (n : JInt) : JResult Bool := do
  if n == 0#32 then .ok false else isEven (n - 1#32)
partial_fixpoint
end

/-! ## 5. Runs on both outcomes -/

private def L (xs : List JLong) : Limbs := ⟨xs⟩

-- Every expected value below was also computed by the JDK (Temurin 21.0.12.1+1) on the same
-- loop written as a Java `while`; the output is pasted into the D2 entry of `docs/decisions.md`.

-- `ok`: no carry, then a carry that ripples through the limbs.
#guard Limbs.norm.loop0 (L [1, 2, 3, 4]) 5 0 == .ok (L [6, 2, 3, 4], 0)
#guard Limbs.norm.loop0 (L [0xFFFFFFF, 0, 0, 0]) 1 0 == .ok (L [0, 1, 0, 0], 0)
#guard Limbs.norm.loop0 (L [0xFFFFFFF, 0xFFFFFFF, 0xFFFFFFF, 0xFFFFFFF]) 1 0 == .ok (L [0, 0, 0, 0], 1)
#guard Limbs.norm.loop0 (L [0xFFFFFFF, 0xFFFFFFF, 0xFFFFFFF, 0xFFFFFFF]) 0 0 ==
  .ok (L [0xFFFFFFF, 0xFFFFFFF, 0xFFFFFFF, 0xFFFFFFF], 0)
-- negative limbs: the shift is arithmetic, so the carry is -1
#guard Limbs.norm.loop0 (L [-1, 0, 0, 0]) 0 0 == .ok (L [0xFFFFFFF, 0xFFFFFFF, 0xFFFFFFF, 0xFFFFFFF], -1)
#guard Limbs.norm.loop0 (L [0x8000000000000000, 0, 0, 0]) 0 0 ==
  .ok (L [0, 0, 268435328, 268435455], -1)
-- a longer array: only the first four limbs are touched
#guard Limbs.norm.loop0 (L [1, 2, 3, 4, 9]) 0 0 == .ok (L [1, 2, 3, 4, 9], 0)
-- `i` at or past the bound: the loop body does not run (the comparison is signed)
#guard Limbs.norm.loop0 (L []) 7 4 == .ok (L [], 7)
#guard Limbs.norm.loop0 (L []) 7 0x7FFFFFFF == .ok (L [], 7)
-- `throw`: array too short, negative index, and `MIN` (below 4 as a signed int, above it as an unsigned one)
#guard Limbs.norm.loop0 (L [1, 2, 3]) 0 0 == .throw .aioobe
#guard Limbs.norm.loop0 (L []) 0 0 == .throw .aioobe
#guard Limbs.norm.loop0 (L [1, 2, 3, 4]) 0 (-1) == .throw .aioobe
#guard Limbs.norm.loop0 (L [1, 2, 3, 4]) 0 0x80000000 == .throw .aioobe
-- the method around it (the tuple is destructured and reordered)
#guard Limbs.norm (L [1, 2, 3, 4]) == .ok (0, L [1, 2, 3, 4])
#guard Limbs.norm (L [-1, 0, 0, 0]) == .ok (-1, L [0xFFFFFFF, 0xFFFFFFF, 0xFFFFFFF, 0xFFFFFFF])
#guard Limbs.norm (L [1]) == .throw .aioobe

-- two exits and a throw from `idiv`
#guard Search.loop0 5 1 100 == .ok (500, 5, 0)          -- normal exit, tag 0
#guard Search.loop0 3 1 8 == .ok (24, 3, 0)
#guard Search.loop0 0 0 7 == .ok (7, 0, 0)              -- the body never runs
#guard Search.loop0 3 1 (-8) == .ok (-8, 1, 1)          -- -8 / 1 < 0: the break, tag 1
#guard Search.loop0 4 1 0x7FFFFFFF == .ok (-2, 2, 1)    -- the sum wraps, then the break
#guard Search.loop0 2 (-1) 5 == .ok (5, -1, 1)
#guard Search.loop0 3 0 7 == .throw .arith              -- i = 0: division by zero

-- other shapes (values from the JDK as well)
#guard count.loop0 0 1000 0 == .ok 499500
#guard nested.loop1 0 10 0 == .ok 120
#guard fib 20 == .ok 6765
#guard pairs.loop0 0 3 1 0 == .ok (4, 1)
#guard pairs.loop0 0 4 0x7FFFFFFF 0 == .ok (-2147483643, -6)
#guard isEven 10 == .ok true
#guard isOdd 10 == .ok false

/-! ## 6. Proofs about the loops -/

-- The loop's own definition rests on the three standard axioms only (`Classical.choice`
-- comes from the supremum in `Lean.Order.fix`).
#print axioms Limbs.norm.loop0

/-- A concrete run, proved by unfolding: `rfl` and `decide` cannot do this (the definition is
irreducible), but `simp` with the loop's equation and the operations it calls can.  It
uses the standard axioms only, unlike `native_decide`, which adds a generated axiom. -/
theorem Limbs.norm.loop0_concrete :
    Limbs.norm.loop0 (L [1, 2, 3, 4]) 5 0 = .ok (L [6, 2, 3, 4], 0) := by
  simp [Limbs.norm.loop0, Java.icmplt, Java.laload, Java.lastore, Java.ladd, Java.land,
    Java.lshr, Java.iadd, Limbs.MASK, Limbs.SHIFT, L]

#print axioms Limbs.norm.loop0_concrete

theorem Java.lastore_length {a a' : List JLong} {i : JInt} {v : JLong}
    (h : Java.lastore a i v = .ok a') : a'.length = a.length := by
  unfold Java.lastore at h
  split at h
  · cases h
  · cases h; simp

theorem Java.laload_throw {a : List JLong} {i : JInt} {e : JExn}
    (h : Java.laload a i = .throw e) : e = .aioobe := by
  unfold Java.laload at h
  split at h
  · cases h; rfl
  · split at h <;> cases h; rfl

theorem Java.lastore_throw {a : List JLong} {i : JInt} {v : JLong} {e : JExn}
    (h : Java.lastore a i v = .throw e) : e = .aioobe := by
  unfold Java.lastore at h
  split at h
  · cases h; rfl
  · cases h

/-- (a) Partial correctness by fixpoint induction: when the loop returns, the array has
the length it had.  `Limbs.norm.loop0.fixpoint_induct` is generated with the definition;
the motive is a statement about the function, and the step case sees the body with the
recursive call replaced by the induction hypothesis. -/
theorem Limbs.norm.loop0_length :
    ∀ (this : Limbs) (carry : JLong) (i : JInt) (this' : Limbs) (c' : JLong),
      Limbs.norm.loop0 this carry i = .ok (this', c') → this'.w.length = this.w.length := by
  refine Limbs.norm.loop0.fixpoint_induct
    (fun f => ∀ this carry i this' c', f this carry i = .ok (this', c') → this'.w.length = this.w.length)
    ?_ ?_
  · exact admissible_pi_apply _ fun _ => admissible_pi_apply _ fun _ => admissible_pi_apply _ fun _ =>
      admissible_pi _ fun _ => admissible_pi _ fun _ => JResult.admissible_eq_ok _ _
  · intro loop0 ih this carry i this' c' h
    dsimp only at h
    split at h
    · simp only [JResult.bind_eq_ok_iff] at h
      obtain ⟨wi, -, w2, hst, hrec⟩ := h
      have h1 := ih _ _ _ _ _ hrec
      have h2 := Java.lastore_length hst
      simp only at h1
      omega
    · cases h; rfl

#print axioms Limbs.norm.loop0_length

/-- (b) The exceptions the loop can throw: only `AIOOBE`.  The same induction, on the
`throw` outcome. -/
theorem Limbs.norm.loop0_throws :
    ∀ (this : Limbs) (carry : JLong) (i : JInt) (e : JExn),
      Limbs.norm.loop0 this carry i = .throw e → e = .aioobe := by
  refine Limbs.norm.loop0.fixpoint_induct
    (fun f => ∀ this carry i e, f this carry i = .throw e → e = .aioobe) ?_ ?_
  · exact admissible_pi_apply _ fun _ => admissible_pi_apply _ fun _ => admissible_pi_apply _ fun _ =>
      admissible_pi _ fun _ => JResult.admissible_eq_throw _ _
  · intro loop0 ih this carry i e h
    dsimp only at h
    split at h
    · simp only [JResult.bind_eq_throw_iff] at h
      rcases h with h | ⟨wi, -, h | ⟨w2, hst, h⟩⟩
      · exact Java.laload_throw h
      · exact Java.lastore_throw h
      · exact ih _ _ _ _ h
    · cases h

#print axioms Limbs.norm.loop0_throws

/-- (c) The same for the two-exit loop: the tag is 0 or 1, and at the normal exit (tag 0)
the loop condition is false.  The exit-tag convention of PLAN §6.3, checked. -/
theorem Search.loop0_exit :
    ∀ (n i acc : JInt) (acc' i' t : JInt),
      Search.loop0 n i acc = .ok (acc', i', t) → (t = 0 ∨ t = 1) ∧ (t = 0 → ¬ Java.icmplt i' n) := by
  intro n
  -- `n` is not changed by the recursive call, so Lean makes it a fixed parameter: the
  -- generated principle takes it before the motive, which then ranges over `i acc` only.
  refine Search.loop0.fixpoint_induct n
    (fun f => ∀ i acc acc' i' t, f i acc = .ok (acc', i', t) →
      (t = 0 ∨ t = 1) ∧ (t = 0 → ¬ Java.icmplt i' n)) ?_ ?_
  · exact admissible_pi_apply _ fun _ => admissible_pi_apply _ fun _ =>
      admissible_pi _ fun _ => admissible_pi _ fun _ => admissible_pi _ fun _ =>
        JResult.admissible_eq_ok _ _
  · intro loop0 ih i acc acc' i' t h
    dsimp only at h
    split at h
    · simp only [JResult.bind_eq_ok_iff] at h
      obtain ⟨q, -, h⟩ := h
      split at h
      · cases h
        simp
      · exact ih _ _ _ _ _ h
    · cases h
      simp_all [Java.icmplt]

#print axioms Search.loop0_exit

/-- (d) A loop that never ends is `div`.  The bottom of the order is `div`, so the least
fixpoint of `spin` is the constant `div`; this is the check that `partial_fixpoint`
picked the `CCPO` instance above and not some other bottom. -/
theorem spin_div : ∀ i, spin i = .div := by
  refine spin.fixpoint_induct (fun f => ∀ i, f i = .div) ?_ ?_
  · exact admissible_pi_apply _ fun _ => JResult.admissible_eq_div
  · intro f ih i
    exact ih _

#print axioms spin_div

/-- (e) Termination, by induction on a measure, through the generated unfolding equation
`Limbs.norm.loop0.eq_1`.  With at least four limbs and `0 ≤ i ≤ 4`, the loop returns
`ok`: it neither throws nor diverges.  Fixpoint induction cannot show this (`div` is
below everything, so every partial-correctness statement holds of `div`); it needs the
measure `4 - i` and the equation. -/
theorem Limbs.norm.loop0_ok :
    ∀ (k : Nat) (this : Limbs) (carry : JLong) (i : JInt),
      4 ≤ this.w.length → i.toNat + k = 4 →
      ∃ this' c', Limbs.norm.loop0 this carry i = .ok (this', c') := by
  intro k
  induction k with
  | zero =>
    intro this carry i hlen hi
    have hi4 : i = 4#32 := by
      apply BitVec.eq_of_toNat_eq
      simpa using hi
    subst hi4
    exact ⟨this, carry, by rw [Limbs.norm.loop0.eq_1]; simp [Java.icmplt]⟩
  | succ k ih =>
    intro this carry i hlen hi
    have hlt : i.toNat < 4 := by omega
    have hslt : Java.icmplt i 4#32 = true := by
      simp only [Java.icmplt, BitVec.slt_eq_decide, decide_eq_true_eq]
      rw [BitVec.toInt_eq_toNat_of_lt (by simp; omega)]
      simp; omega
    have hidx : i.toInt = i.toNat := BitVec.toInt_eq_toNat_of_lt (by omega)
    have hbound : i.toNat < this.w.length := by omega
    have hld : Java.laload this.w i = .ok this.w[i.toNat] := by
      simp [Java.laload, hidx, hbound]
    have hst : ∀ v, Java.lastore this.w i v = .ok (this.w.set i.toNat v) := by
      intro v
      simp [Java.lastore, hidx, hbound]
    generalize hv : Java.land (Java.ladd this.w[i.toNat] carry) Limbs.MASK = v
    have hlen' : 4 ≤ (this.w.set i.toNat v).length := by
      simp; omega
    have hi' : (Java.iadd i 1#32).toNat + k = 4 := by
      simp only [Java.iadd, BitVec.toNat_add]
      simp
      omega
    obtain ⟨this', c', hrec⟩ := ih { this with w := this.w.set i.toNat v }
      (Java.lshr (Java.ladd this.w[i.toNat] carry) Limbs.SHIFT) (Java.iadd i 1#32) hlen' hi'
    refine ⟨this', c', ?_⟩
    rw [Limbs.norm.loop0.eq_1]
    simp only [hslt, ↓reduceIte, hld, JResult.ok_bind, hv, hst]
    exact hrec

#print axioms Limbs.norm.loop0_ok

/-- (f) The other outcome, exactly: an array shorter than four limbs makes the loop throw
`AIOOBE`, at the first index past the end.  Same shape of proof as (e). -/
theorem Limbs.norm.loop0_short :
    ∀ (k : Nat) (this : Limbs) (carry : JLong) (i : JInt),
      this.w.length < 4 → i.toNat + k = this.w.length →
      Limbs.norm.loop0 this carry i = .throw .aioobe := by
  intro k
  induction k with
  | zero =>
    intro this carry i hlen hi
    have hslt : Java.icmplt i 4#32 = true := by
      simp only [Java.icmplt, BitVec.slt_eq_decide, decide_eq_true_eq]
      rw [BitVec.toInt_eq_toNat_of_lt (by simp; omega)]
      simp; omega
    have hidx : i.toInt = i.toNat := BitVec.toInt_eq_toNat_of_lt (by omega)
    have hnone : this.w[i.toNat]? = none := List.getElem?_eq_none (by omega)
    have hld : Java.laload this.w i = .throw .aioobe := by
      simp [Java.laload, hidx, hnone]
    rw [Limbs.norm.loop0.eq_1]
    simp only [hslt, ↓reduceIte, hld]
    rfl
  | succ k ih =>
    intro this carry i hlen hi
    have hlt : i.toNat < 4 := by omega
    have hslt : Java.icmplt i 4#32 = true := by
      simp only [Java.icmplt, BitVec.slt_eq_decide, decide_eq_true_eq]
      rw [BitVec.toInt_eq_toNat_of_lt (by simp; omega)]
      simp; omega
    have hidx : i.toInt = i.toNat := BitVec.toInt_eq_toNat_of_lt (by omega)
    have hbound : i.toNat < this.w.length := by omega
    have hld : Java.laload this.w i = .ok this.w[i.toNat] := by
      simp [Java.laload, hidx, hbound]
    have hst : ∀ v, Java.lastore this.w i v = .ok (this.w.set i.toNat v) := by
      intro v
      simp [Java.lastore, hidx, hbound]
    have hi' : (Java.iadd i 1#32).toNat + k = this.w.length := by
      simp only [Java.iadd, BitVec.toNat_add]
      simp
      omega
    generalize hv : Java.land (Java.ladd this.w[i.toNat] carry) Limbs.MASK = v
    have hrec := ih { this with w := this.w.set i.toNat v }
      (Java.lshr (Java.ladd this.w[i.toNat] carry) Limbs.SHIFT) (Java.iadd i 1#32)
      (by simpa using hlen) (by simpa using hi')
    rw [Limbs.norm.loop0.eq_1]
    simp only [hslt, ↓reduceIte, hld, JResult.ok_bind, hv, hst]
    exact hrec

#print axioms Limbs.norm.loop0_short

end D2
