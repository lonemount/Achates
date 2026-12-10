import Funs                              -- the generated model: demo.Demo.add, .max, ... (module Funs of the package in ../out/pkg)
import AchatesProof.SealedEquations      -- Java.f_def for every runtime operation (docs/naming.md, "Sealed definitions")
import AchatesProof.Array                -- lemmas about array stores (AchatesProof.Array.iastore_ok)
import Std.Tactic.BVDecide               -- bv_decide

/-!
# Easy theorems about the generated model of `Demo.java`

Each theorem is about a function that `achates lean` wrote (`demo.Demo.add`, ...), not about a copy of it.
The generated functions call the runtime's operations (`Java.iadd`, `Java.icmplt`, ...), which are `sealed def`s:
the kernel cannot unfold them, so a proof says what an operation computes with its equation `Java.f_def`, from
`AchatesProof.SealedEquations`. After that the goal is about `BitVec 32`, and `omega`, `simp`, `grind` and
`bv_decide` finish it.

The model is a function to `JResult α`: `.ok v` (the method returned `v`), `.throw e` (it threw `e`), or `.div`
(it does not end, D2). A statement therefore says which of these happens.

There is no `sorry` and no axiom declared here. `bv_decide` (used once, in `tri_succ`) has an external SAT solver find
a proof that Lean's compiled checker accepts, and records that as an axiom of its own, named after the theorem
(`tri_succ._native.bv_decide.ax_…`); `sumBelow_small` depends on it. `#print axioms` at the end lists what each
theorem rests on.
-/

open Java

/-! ## `add`: wrapping addition -/

/-- `add` is the 32-bit sum; so, for instance, it is commutative. -/
theorem add_eq (a b : JInt) : demo.Demo.add a b = .ok (a + b) := by
  simp only [demo.Demo.add, Java.iadd_def]

theorem add_comm' (a b : JInt) : demo.Demo.add a b = demo.Demo.add b a := by
  rw [add_eq, add_eq, BitVec.add_comm]

/-! ## `max` and `clamp`: branches

The comparisons are signed (`Java.icmplt a b` is `a.slt b`); `BitVec.slt_iff_toInt_lt` turns them into `Int`
inequalities, which `omega` decides. -/

/-- `max` returns an argument, and it is at least both of them (as signed ints). -/
theorem max_ge (a b : JInt) :
    ∃ r, demo.Demo.max a b = .ok r ∧ a.toInt ≤ r.toInt ∧ b.toInt ≤ r.toInt := by
  simp only [demo.Demo.max, Java.icmplt_def]
  split
  · rename_i h
    exact ⟨b, rfl, by have := BitVec.slt_iff_toInt_lt.1 h; omega, Int.le_refl _⟩
  · rename_i h
    exact ⟨a, rfl, Int.le_refl _, by have := mt BitVec.slt_iff_toInt_lt.2 h; omega⟩

/-- With `lo ≤ hi`, `clamp` returns a value in `lo..hi`. -/
theorem clamp_in_range (x lo hi : JInt) (h : lo.toInt ≤ hi.toInt) :
    ∃ r, demo.Demo.clamp x lo hi = .ok r ∧ lo.toInt ≤ r.toInt ∧ r.toInt ≤ hi.toInt := by
  simp only [demo.Demo.clamp, Java.icmplt_def, Java.icmple_def]
  split
  · exact ⟨lo, rfl, Int.le_refl _, h⟩
  · rename_i h1
    split
    · rename_i h2
      have := mt BitVec.slt_iff_toInt_lt.2 h1
      have := BitVec.sle_iff_toInt_le.1 h2
      exact ⟨x, rfl, by omega, by omega⟩
    · rename_i h2
      have := mt BitVec.sle_iff_toInt_le.2 h2
      exact ⟨hi, rfl, h, Int.le_refl _⟩

/-! ## `quotient`: an exception is part of the model -/

theorem quotient_zero (a : JInt) : demo.Demo.quotient a 0#32 = .throw JExn.arithmeticException := by
  simp only [demo.Demo.quotient, Java.checkDivisor_def]
  rfl

theorem quotient_nonzero (a d : JInt) (h : d ≠ 0#32) : demo.Demo.quotient a d = .ok (a.sdiv d) := by
  simp only [demo.Demo.quotient, Java.checkDivisor_def, Java.idiv_def, h]
  rfl

/-! ## `sumBelow`: a loop

The loop is the function `demo.Demo.sumBelow.loop0`, defined by `partial_fixpoint`. Lean gives it one equation
(`loop_step`); a theorem about all its runs is an induction on the number of steps left, `n - i`, which uses the
equation once per step. (Proof support for loops in general, loop invariants as a tool, is M8's; this is the same
induction written by hand for one loop.) -/

/-- The loop function, one step: the equation that `partial_fixpoint` gives. -/
theorem loop_step (n s i : JInt) : demo.Demo.sumBelow.loop0 n s i =
    (if Java.icmpge i n then .ok s else demo.Demo.sumBelow.loop0 n (Java.iadd s i) (Java.iadd i 1#32)) := by
  rw [demo.Demo.sumBelow.loop0]

/-- `i + 1` does not wrap while `i < Int.MAX`. -/
theorem toInt_succ (i : JInt) (h : i.toInt < 2147483647) : (i + 1#32).toInt = i.toInt + 1 := by
  have := @BitVec.le_toInt 32 i
  simp only [BitVec.toInt_add]
  simp at this ⊢
  rw [Int.bmod_eq_of_le (by omega) (by omega)]

/-- The loop from any state with `i ≤ n`: it ends, and `2 r = 2 s + n (n - 1) - i (i - 1)` in `int` arithmetic
(mod 2^32). The `2 ·` is there because the sum may wrap: `r` is known up to its top bit. -/
theorem loop_spec (n : JInt) : ∀ (k : Nat) (s i : JInt), i.toInt ≤ n.toInt → (n.toInt - i.toInt).toNat = k →
    ∃ r, demo.Demo.sumBelow.loop0 n s i = .ok r ∧ 2#32 * r = 2#32 * s + n * (n - 1#32) - i * (i - 1#32) := by
  intro k
  induction k with
  | zero =>
    intro s i hi hk
    refine ⟨s, ?_, ?_⟩
    · rw [loop_step, Java.icmpge_def]
      have : n.sle i = true := BitVec.sle_iff_toInt_le.2 (by omega)
      simp [this]
    · have : i = n := BitVec.eq_of_toInt_eq (by omega)
      subst this
      bv_omega
  | succ k ih =>
    intro s i hi hk
    have hlt : ¬ n.sle i = true := fun h => by have := BitVec.sle_iff_toInt_le.1 h; omega
    have hn : n.toInt < 2147483648 := by simpa using @BitVec.toInt_lt 32 n
    have hnext := toInt_succ i (by omega)
    obtain ⟨r, hr, hspec⟩ := ih (s + i) (i + 1#32) (by rw [hnext]; omega) (by rw [hnext]; omega)
    refine ⟨r, ?_, ?_⟩
    · rw [loop_step, Java.icmpge_def]
      simp only [hlt, Java.iadd_def]
      exact hr
    · rw [hspec]
      grind

/-- The method, for every `n ≥ 0`: it ends, and `2 · sumBelow(n) = n (n - 1)` in `int` arithmetic. -/
theorem sumBelow_spec (n : JInt) (h : 0 ≤ n.toInt) :
    ∃ r, demo.Demo.sumBelow n = .ok r ∧ 2#32 * r = n * (n - 1#32) := by
  obtain ⟨r, hr, hspec⟩ := loop_spec n (n.toInt.toNat) 0#32 0#32 (by simp; omega) (by simp)
  refine ⟨r, ?_, ?_⟩
  · simp only [demo.Demo.sumBelow, hr]
    rfl
  · simpa using hspec

/-- A negative `n` (or 0) runs the loop zero times. -/
theorem sumBelow_nonpos (n : JInt) (h : n.toInt ≤ 0) : demo.Demo.sumBelow n = .ok 0#32 := by
  simp only [demo.Demo.sumBelow]
  rw [loop_step, Java.icmpge_def]
  have : n.sle 0#32 = true := BitVec.sle_iff_toInt_le.2 (by simpa using h)
  simp [this]
  rfl

/-- The triangular number `x (x - 1) / 2`, as `int` arithmetic computes it. -/
def tri (x : JInt) : JInt := (x * (x - 1#32)) >>> 1

/-- `tri (i + 1) = tri i + i`, while `0 ≤ i ≤ 1000`: no wrapping in the products. -/
theorem tri_succ (i : JInt) (h0 : 0 ≤ i.toInt) (h1 : i.toInt ≤ 1000) : tri (i + 1#32) = tri i + i := by
  have a : (0#32).sle i = true := BitVec.sle_iff_toInt_le.2 (by simpa using h0)
  have b : i.sle 1000#32 = true := BitVec.sle_iff_toInt_le.2 (by simpa using h1)
  unfold tri
  bv_decide

theorem add_sub_regroup (s i a b : JInt) : s + i + a - (b + i) = s + a - b := by bv_omega

/-- With `n ≤ 1000` the loop adds up `tri n - tri i` exactly. -/
theorem loop_small (n : JInt) (hn : n.toInt ≤ 1000) : ∀ (k : Nat) (s i : JInt), 0 ≤ i.toInt → i.toInt ≤ n.toInt →
    (n.toInt - i.toInt).toNat = k → demo.Demo.sumBelow.loop0 n s i = .ok (s + tri n - tri i) := by
  intro k
  induction k with
  | zero =>
    intro s i h0 hi hk
    have : n.sle i = true := BitVec.sle_iff_toInt_le.2 (by omega)
    have e : i = n := BitVec.eq_of_toInt_eq (by omega)
    subst e
    rw [loop_step, Java.icmpge_def]
    simp only [this, ite_true]
    congr 1
    bv_omega
  | succ k ih =>
    intro s i h0 hi hk
    have hlt : ¬ n.sle i = true := fun h => by have := BitVec.sle_iff_toInt_le.1 h; omega
    have hnext := toInt_succ i (by omega)
    rw [loop_step, Java.icmpge_def]
    simp only [hlt, Java.iadd_def]
    rw [ih (s + i) (i + 1#32) (by omega) (by omega) (by omega), tri_succ i h0 (by omega)]
    simp only [Bool.false_eq_true, ↓reduceIte]
    congr 1
    exact add_sub_regroup s i (tri n) (tri i)

/-- The headline loop theorem: for `0 ≤ n ≤ 1000`, `sumBelow n` returns `n (n - 1) / 2`. -/
theorem sumBelow_small (n : JInt) (h0 : 0 ≤ n.toInt) (h1 : n.toInt ≤ 1000) :
    demo.Demo.sumBelow n = .ok (tri n) := by
  simp only [demo.Demo.sumBelow]
  rw [loop_small n h1 n.toInt.toNat 0#32 0#32 (by simp) (by simpa using h0) (by simp)]
  have : tri 0#32 = 0#32 := by decide
  simp only [this]
  show JResult.ok _ = _
  congr 1
  grind

/-- A value: `sumBelow 5 = 0 + 1 + 2 + 3 + 4 = 10`. -/
example : demo.Demo.sumBelow 5#32 = .ok 10#32 := by
  rw [sumBelow_small 5#32 (by decide) (by decide)]
  decide

/-! ## `setFirst`: an array parameter that is written

The model takes the array as a value (`JArrayRef JInt = Option (JArray JInt)`, `none` is `null`) and returns the
array it ends with, which is the caller's parameter after the call (the manifest says `writes: [p0]`). -/

theorem setFirst_null (v : JInt) : demo.Demo.setFirst none v = .throw JExn.nullPointerException := by
  simp only [demo.Demo.setFirst, Java.checkNonnull_def]
  rfl

theorem setFirst_empty (arr : JArray JInt) (v : JInt) (h : arr.nElems = 0) :
    demo.Demo.setFirst (some arr) v = .throw JExn.arrayIndexOutOfBoundsException := by
  simp only [demo.Demo.setFirst, Java.checkNonnull_def, Java.checkIndex_def]
  simp [h]
  rfl

/-- On a non-empty array the call returns an array of the same length whose element 0 is `v` and whose other
elements are as they were. -/
theorem setFirst_writes (arr : JArray JInt) (v : JInt) (h : 0 < arr.nElems) :
    ∃ arr' : JArray JInt, demo.Demo.setFirst (some arr) v = .ok (some arr') ∧
      arr'.val[0]? = some v ∧ arr'.nElems = arr.nElems ∧ ∀ j, j ≠ 0 → arr'.val[j]? = arr.val[j]? := by
  refine ⟨arr.withElem 0 v, ?_, ?_, ?_, ?_⟩
  · simp only [demo.Demo.setFirst, Java.checkNonnull_def, Java.checkIndex_def]
    have : (0#32 : JInt).toNat < arr.nElems := h
    simp only [this, ite_true]
    rw [AchatesProof.Array.iastore_ok arr 0#32 v this]
    rfl
  · have h' : 0 < arr.val.length := h
    simp [JArray.withElem, h']
  · simp [JArray.nElems, JArray.withElem]
  · intro j hj
    simp [JArray.withElem, List.getElem?_set_ne (Ne.symm hj)]

/-! ## Disproving a claim: three plausible statements that are false

A statement that looks right can be wrong, and then the proof is a witness. Each theorem below is the negation of a
naive claim about the generated functions, proved with one concrete input. Each explains the hypothesis of a theorem
above: without it, this input breaks the claim. (The same inputs are in `inputs/*.ndjson`, so `run.sh` shows that the
JVM gives the wrapped answers too.) -/

/-- "Adding a positive number makes a number larger" is false: `2147483647 + 1` wraps to `-2147483648`.
This is why `add_eq` says `a + b` in `BitVec 32` and not an `Int` sum. -/
theorem add_not_monotone :
    ¬ (∀ a b : JInt, 0 < b.toInt → ∃ r, demo.Demo.add a b = .ok r ∧ a.toInt < r.toInt) := by
  intro h
  obtain ⟨r, hr, hlt⟩ := h 2147483647#32 1#32 (by decide)
  rw [add_eq] at hr
  have : r = 2147483647#32 + 1#32 := (JResult.ok.inj hr).symm
  subst this
  revert hlt
  decide

/-- "`clamp` always returns a value in `lo..hi`" is false: with `lo = 1`, `hi = 0` there is no such value, whatever
`x` is (the model returns `hi` for `x = 5`, outside the range). This is why `clamp_in_range` assumes `lo ≤ hi`. -/
theorem clamp_not_always_in_range :
    ¬ (∀ x lo hi : JInt, ∃ r, demo.Demo.clamp x lo hi = .ok r ∧ lo.toInt ≤ r.toInt ∧ r.toInt ≤ hi.toInt) := by
  intro h
  obtain ⟨r, -, h1, h2⟩ := h 5#32 1#32 0#32
  have e1 : (1#32 : JInt).toInt = 1 := by decide
  have e2 : (0#32 : JInt).toInt = 0 := by decide
  omega

/-- "`sumBelow n` is `n (n - 1) / 2` for every `n ≥ 0`, read as an `Int`" is false: for `n = 65537` the sum is
`2147516416`, more than `Integer.MAX_VALUE`, so no `int` equals it, and the JVM's answer wrapped to a negative one.
This is why `sumBelow_small` stops at `n ≤ 1000` (and `sumBelow_spec` only claims the equation mod 2^32).
The proof does not run the 65,537-step loop (the kernel cannot unfold it: `loop0` is a `partial_fixpoint`): the claim
asks for an `int` whose double is `4295032832`, and there is none. -/
theorem sumBelow_not_exact :
    ¬ (∀ n : JInt, 0 ≤ n.toInt → ∃ r, demo.Demo.sumBelow n = .ok r ∧ 2 * r.toInt = n.toInt * (n.toInt - 1)) := by
  intro h
  obtain ⟨r, -, hr⟩ := h 65537#32 (by decide)
  have e : (65537#32 : JInt).toInt = 65537 := by decide
  have hlt := @BitVec.toInt_lt 32 r
  rw [e] at hr
  simp at hlt
  omega

/-! ## The axioms each theorem rests on

`propext`, `Classical.choice` and `Quot.sound` are Lean's standard three. `sorryAx` must not appear, and run.sh fails
when it does, or when an axiom other than those three and a `bv_decide` one appears. -/

#print axioms add_comm'
#print axioms max_ge
#print axioms clamp_in_range
#print axioms quotient_zero
#print axioms quotient_nonzero
#print axioms sumBelow_spec
#print axioms sumBelow_nonpos
#print axioms sumBelow_small
#print axioms setFirst_null
#print axioms setFirst_empty
#print axioms setFirst_writes
#print axioms add_not_monotone
#print axioms clamp_not_always_in_range
#print axioms sumBelow_not_exact
