-- achates-fixture
-- source: review:M0-T5
-- feature: D2 loops in shapes the emitter and the proofs will need, reasoned about through the generated principles
-- verdict: ACCEPT             (this file must elaborate without error or warning)
-- evidence: lean              (run.sh compiles lean/Spikes/D2.lean and runs this file against it)
-- compilers: lean v4.34.1
import D2
open D2 Lean.Order
set_option warningAsError true

/-!
Property: a loop written with `partial_fixpoint` over `JResult` both runs (`#guard`) and can be
reasoned about through `f.fixpoint_induct` and `f.eq_1`, and its value is `div` exactly when
the Java loop never ends, `throw e` when the body throws before it recurses, and `ok` otherwise.

Shapes here that `lean/Spikes/D2.lean` does not have: every parameter fixed, no parameters, an
exit by `throw` only, a `throw` before an unconditional recursive call, a D4-shaped subtype array
as a written parameter, an `Array` parameter, `if h : …` with the proof used in the recursive
argument, a `match` on `Option` and on a `List` around the call, a `do` block with early `return`
and no `else`, a `let`-bound lambda calling the loop, a recursive call under `List.forM`, two
fixed parameters including `this`, and a property proved through the mutual principle of
`isEven`/`isOdd`.  The spike's own shapes are exercised by its `#guard`s and proofs.
-/

/-! ### Every parameter fixed, and no parameters: `while (true) {}` with no local changing. -/

def sameSpin (i : JInt) : JResult JInt := sameSpin i
partial_fixpoint
-- the generated principle has no function-valued motive when every parameter is fixed
theorem sameSpin_div : ∀ i, sameSpin i = .div := by
  intro i
  refine sameSpin.fixpoint_induct i (fun r => r = .div) ?_ ?_
  · exact JResult.admissible_eq_div
  · intro r ih; exact ih

def zeroSpin : JResult Unit := zeroSpin
partial_fixpoint
theorem zeroSpin_div : zeroSpin = .div := by
  refine zeroSpin.fixpoint_induct (fun r => r = .div) ?_ ?_
  · exact JResult.admissible_eq_div
  · intro r ih; exact ih

/-! ### The only exit is a throw: `while (true) { if (i == 0) throw …; i--; }` -/

def throwOnly (i : JInt) : JResult JInt := do
  if i == 0#32 then .throw .arith else throwOnly (i - 1#32)
partial_fixpoint
#guard throwOnly 5 == .throw .arith
#guard throwOnly 0 == .throw .arith

/-- Fixpoint induction gives the exception class. -/
theorem throwOnly_class : ∀ i e, throwOnly i = .throw e → e = .arith := by
  refine throwOnly.fixpoint_induct (fun f => ∀ i e, f i = .throw e → e = .arith) ?_ ?_
  · exact admissible_pi_apply _ fun _ => admissible_pi _ fun _ => JResult.admissible_eq_throw _ _
  · intro f ih i e h
    dsimp only at h
    split at h
    · cases h; rfl
    · exact ih _ _ h

/-- A measure through `eq_1` gives that it throws for every `i` (it never diverges): the value
is `throw`, not `div`, although the loop has no `ok` exit. -/
theorem throwOnly_throws : ∀ (k : Nat) (i : JInt), i.toNat = k → throwOnly i = .throw .arith := by
  intro k
  induction k with
  | zero =>
    intro i h
    rw [throwOnly.eq_1]
    have : i = 0#32 := BitVec.eq_of_toNat_eq (by simpa using h)
    subst this; simp
  | succ k ih =>
    intro i h
    rw [throwOnly.eq_1]
    have hne : (i == 0#32) = false := by
      simp only [beq_eq_false_iff_ne, ne_eq]; intro hz; subst hz; simp at h
    simp only [hne, Bool.false_eq_true, ↓reduceIte]
    apply ih
    have : i.toNat ≠ 0 := by omega
    simp [BitVec.toNat_sub, BitVec.toNat_ofNat]; omega

/-! ### A throw before an unconditional recursive call: the value is `throw`, not `div`. -/

def throwThenSpin (i : JInt) : JResult JInt := do
  let _ ← Java.idiv i 0#32
  throwThenSpin i
partial_fixpoint
#guard throwThenSpin 7 == .throw .arith
theorem throwThenSpin_eq : ∀ i, throwThenSpin i = .throw .arith := by
  intro i; rw [throwThenSpin.eq_1]; simp [Java.idiv]

/-! ### A D4-shaped array (subtype with a length bound) as the written parameter. -/

def JArray (α : Type) := { l : List α // l.length ≤ 2147483647 }

def JArray.lastore (a : JArray JLong) (i : JInt) (v : JLong) : JResult (JArray JLong) :=
  if i.toInt < 0 ∨ a.1.length ≤ i.toNat then .throw .aioobe
  else .ok ⟨a.1.set i.toNat v, by simpa using a.2⟩

def fill.loop0 (a : JArray JLong) (i n : JInt) (v : JLong) : JResult (JArray JLong) := do
  if Java.icmplt i n then
    let a' ← JArray.lastore a i v
    fill.loop0 a' (Java.iadd i 1#32) n v
  else
    .ok a
partial_fixpoint
#guard (match fill.loop0 ⟨[1, 2, 3], by decide⟩ 0 2 9 with | .ok a => a.1 | _ => []) == [9, 9, 3]
#guard (fill.loop0 ⟨[1, 2, 3], by decide⟩ 0 4 9 matches .throw _)

theorem fill_length : ∀ (a : JArray JLong) (i n : JInt) (v : JLong) (a' : JArray JLong),
    fill.loop0 a i n v = .ok a' → a'.1.length = a.1.length := by
  intro a i n v
  -- `n` and `v` are fixed, so they come before the motive
  refine fill.loop0.fixpoint_induct n v
    (fun f => ∀ a i a', f a i = .ok a' → a'.1.length = a.1.length) ?_ ?_ a i
  · exact admissible_pi_apply _ fun _ => admissible_pi_apply _ fun _ => admissible_pi _ fun _ =>
      JResult.admissible_eq_ok _ _
  · intro f ih a i a' h
    dsimp only at h
    split at h
    · simp only [JResult.bind_eq_ok_iff] at h
      obtain ⟨a2, hst, hrec⟩ := h
      have h1 := ih _ _ _ hrec
      unfold JArray.lastore at hst
      split at hst
      · cases hst
      · cases hst; simp at h1; exact h1
    · cases h; rfl

/-! ### An `Array` parameter (the D4 fallback representation), and `if h : …` with the proof. -/

def arrLoop (a : Array JLong) (i : JInt) : JResult (Array JLong) := do
  if i.toNat < a.size then
    arrLoop (a.set! i.toNat (a[i.toNat]! + 1)) (Java.iadd i 1#32)
  else .ok a
partial_fixpoint
#guard arrLoop #[1, 2] 0 == .ok #[2, 3]
theorem arrLoop_size : ∀ a i a', arrLoop a i = .ok a' → a'.size = a.size := by
  refine arrLoop.fixpoint_induct (fun f => ∀ a i a', f a i = .ok a' → a'.size = a.size) ?_ ?_
  · exact admissible_pi_apply _ fun _ => admissible_pi_apply _ fun _ => admissible_pi _ fun _ =>
      JResult.admissible_eq_ok _ _
  · intro f ih a i a' h
    dsimp only at h
    split at h
    · have := ih _ _ _ h; simpa using this
    · cases h; rfl

def diteLoop (a : Array JLong) (i : JInt) : JResult (Array JLong) := do
  if h : i.toNat < a.size then
    diteLoop (a.set i.toNat (a[i.toNat] + 1)) (Java.iadd i 1#32)
  else .ok a
partial_fixpoint
#guard diteLoop #[1, 2] 0 == .ok #[2, 3]

/-! ### The recursive call inside a `match` (on a `List` and on an `Option`). -/

def sumList.loop0 (xs : List JInt) (acc : JInt) : JResult JInt := do
  match xs with
  | [] => .ok acc
  | x :: rest =>
    let q ← Java.idiv acc x
    sumList.loop0 rest (Java.iadd acc q)
partial_fixpoint
#guard sumList.loop0 [1, 2, 3] 12 == .ok (12 + 12 + 12 + 12)
#guard sumList.loop0 [1, 0, 3] 12 == .throw .arith
theorem sumList_throws : ∀ xs acc e, sumList.loop0 xs acc = .throw e → e = .arith := by
  refine sumList.loop0.fixpoint_induct (fun f => ∀ xs acc e, f xs acc = .throw e → e = .arith) ?_ ?_
  · exact admissible_pi_apply _ fun _ => admissible_pi_apply _ fun _ => admissible_pi _ fun _ =>
      JResult.admissible_eq_throw _ _
  · intro f ih xs acc e h
    dsimp only at h
    split at h
    · cases h
    · simp only [JResult.bind_eq_throw_iff] at h
      rcases h with h | ⟨q, -, h⟩
      · unfold Java.idiv at h; split at h <;> cases h; rfl
      · exact ih _ _ _ h

def optLoop (a : List JLong) (i : JInt) (acc : JLong) : JResult JLong := do
  match a[i.toNat]? with
  | none => .ok acc
  | some x => optLoop a (Java.iadd i 1#32) (Java.ladd acc x)
partial_fixpoint
#guard optLoop [1, 2, 3] 0 0 == .ok 6

/-! ### A `do` block with early `return` and no `else`, then statements, then the call. -/

def earlyRet.loop0 (i n acc : JInt) : JResult (JInt × JInt) := do
  if !(Java.icmplt i n) then
    return (acc, 0#32)
  let q ← Java.idiv acc i
  if Java.icmplt q 0#32 then
    return (acc, 1#32)
  earlyRet.loop0 (Java.iadd i 1#32) n (Java.iadd acc q)
partial_fixpoint
#guard earlyRet.loop0 1 5 100 == .ok (500, 0)
#guard earlyRet.loop0 1 3 (-8) == .ok (-8, 1)
#guard earlyRet.loop0 0 3 7 == .throw .arith
theorem earlyRet_tag : ∀ n i acc acc' t, earlyRet.loop0 i n acc = .ok (acc', t) → t = 0 ∨ t = 1 := by
  intro n
  refine earlyRet.loop0.fixpoint_induct n
    (fun f => ∀ i acc acc' t, f i acc = .ok (acc', t) → t = 0 ∨ t = 1) ?_ ?_
  · exact admissible_pi_apply _ fun _ => admissible_pi_apply _ fun _ => admissible_pi _ fun _ =>
      admissible_pi _ fun _ => JResult.admissible_eq_ok _ _
  · intro f ih i acc acc' t h
    dsimp only at h
    split at h
    · cases h; simp
    · simp only [JResult.bind_eq_ok_iff] at h
      obtain ⟨q, -, h⟩ := h
      split at h
      · cases h; simp
      · exact ih _ _ _ _ h

/-! ### A `let`-bound lambda calling the loop, and a call under `List.forM`. -/

def letLam (i : JInt) : JResult JInt := do
  let g := fun (x : JInt) => letLam x
  if Java.icmplt i 4#32 then g (Java.iadd i 1#32) else .ok i
partial_fixpoint
#guard letLam 0 == .ok 4

def underForM (xs : List JInt) (i : JInt) : JResult Unit := do
  if Java.icmplt i 2#32 then
    xs.forM (fun x => underForM xs (Java.iadd i x))
  else .ok ()
partial_fixpoint
#guard underForM [1, 1] 0 == .ok ()

/-! ### Two fixed parameters, one of them `this` (a read-only array). -/

def sumArr.loop0 (this : Limbs) (n : JInt) (i : JInt) (acc : JLong) : JResult JLong := do
  if Java.icmplt i n then
    let x ← Java.laload this.w i
    sumArr.loop0 this n (Java.iadd i 1#32) (Java.ladd acc x)
  else .ok acc
partial_fixpoint
#guard sumArr.loop0 ⟨[1, 2, 3]⟩ 3 0 0 == .ok 6
#guard sumArr.loop0 ⟨[1, 2, 3]⟩ 4 0 0 == .throw .aioobe
theorem sumArr_throws : ∀ this n i acc e, sumArr.loop0 this n i acc = .throw e → e = .aioobe := by
  intro this n
  refine sumArr.loop0.fixpoint_induct this n
    (fun f => ∀ i acc e, f i acc = .throw e → e = .aioobe) ?_ ?_
  · exact admissible_pi_apply _ fun _ => admissible_pi_apply _ fun _ => admissible_pi _ fun _ =>
      JResult.admissible_eq_throw _ _
  · intro f ih i acc e h
    dsimp only at h
    split at h
    · simp only [JResult.bind_eq_throw_iff] at h
      rcases h with h | ⟨x, -, h⟩
      · exact Java.laload_throw h
      · exact ih _ _ _ h
    · cases h

/-! ### A property through the mutual principle of the spike's `isEven`/`isOdd`. -/

theorem evenOdd_bool : (∀ n b, isEven n = .ok b → b = (n.toNat % 2 == 0)) ∧
    (∀ n b, isOdd n = .ok b → b = (n.toNat % 2 == 1)) := by
  have hadm : ∀ (m : Nat),
      admissible (fun (f : JInt → JResult Bool) => ∀ n b, f n = .ok b → b = (n.toNat % 2 == m)) :=
    fun m => admissible_pi_apply _ fun _ => admissible_pi _ fun _ => JResult.admissible_eq_ok _ _
  have hsub : ∀ (n : JInt), (n == 0#32) = false → (n - 1#32).toNat = n.toNat - 1 := by
    intro n h
    have : n.toNat ≠ 0 := by
      intro hz; have : n = 0#32 := BitVec.eq_of_toNat_eq (by simpa using hz); subst this; simp at h
    simp [BitVec.toNat_sub, BitVec.toNat_ofNat]; omega
  refine ⟨isEven.fixpoint_induct _ _ (hadm 0) (hadm 1) ?_ ?_,
          isOdd.fixpoint_induct _ _ (hadm 0) (hadm 1) ?_ ?_⟩ <;>
  · intro g ih n b h
    dsimp only at h
    split at h
    · cases h; simp_all [BitVec.toNat_eq]
    · have := ih _ _ h
      rename_i hne
      rw [hsub n (by simpa using hne)] at this
      subst this
      have : n.toNat ≠ 0 := by
        intro hz; have : n = 0#32 := BitVec.eq_of_toNat_eq (by simpa using hz); subst this; simp at hne
      apply Bool.eq_iff_iff.mpr; simp only [beq_iff_eq]; omega

/-! ### `partial_fixpoint` on a body with no recursive call is a warning, not an error. -/

/-- warning: unused `partial_fixpoint`, function is not recursive -/
#guard_msgs in
set_option warningAsError false in
def noRec (i : JInt) : JResult JInt := if Java.icmplt i 4#32 then .throw .arith else .ok i
partial_fixpoint
#guard noRec 1 == .throw .arith

/-! ### Axioms: the standard three for every proof here (as for the spike's). -/

/-- info: 'throwOnly_throws' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms throwOnly_throws
/-- info: 'fill_length' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms fill_length
/-- info: 'evenOdd_bool' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms evenOdd_bool
/-- info: 'earlyRet_tag' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms earlyRet_tag
/-- info: 'sameSpin_div' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms sameSpin_div
/-- info: 'sumArr_throws' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in #print axioms sumArr_throws
