-- achates-fixture
-- source: review:M0-T6
-- feature: D3 `jstep*` on shapes the spike lacks and the emitter (M1/M2) or `do` notation produces
-- verdict: ACCEPT             (this file must elaborate without error or warning)
-- evidence: lean              (run.sh compiles lean/Spikes/D3.lean and runs this file against it)
-- compilers: lean v4.34.1
import D3
open D3 Lean.Order
set_option warningAsError true

/-!
Property: on a shape it handles, `jstep*` leaves goals that are exactly the postconditions and the
undischarged preconditions; on a shape it does not handle it stops (a goal is left, `jstep` fails)
and never closes, drops or rewrites a goal wrongly.  Every proof here is checked by the kernel, so
what this file pins is *which* shapes go through and how a user continues on the others.

Shapes here that `lean/Spikes/D3.lean` does not have: a `bind` whose first computation is a
`let`; a `match` on `Option` and a `switch` (a `match` on `Nat` literals); `if h : …` with the
proof used in the body; a `let`-bound lambda called later; a spec whose postcondition mentions
the call's arguments; two tuple-destructured calls in one method; a loop that calls a loop; `do`
with an early `return`; an `if` followed by statements (a `do` join point); a `bind` of `pure`.

Findings, for M8 (not defects of the spike, which lists `match` and nested loops as not done):
1. `jstep` does not step a `bind` whose first computation is `pure`/`.ok`, and does not see
   through a `let`-bound join point (`__do_jp✝`) that `do` notation creates for an `if` followed
   by statements: it stops at `Spec (__do_jp✝ () q) P Q`.  Both are shapes the emitter's `do`
   blocks produce as soon as an `if` is not in tail position.  A `zetaDelta` `simp` and then
   `jstep*` again continues; a `Spec.pure_bind` rule and zeta-delta in `headNorm` would remove
   the stop.
2. Two destructured results in one method both get the automatic name `r`, so the first one's
   facts become inaccessible (`h_r₁✝`); `rename_i` recovers them.
-/

/-! ### A `bind` whose first computation is a `let` (the let is inlined by unification) -/

def bindLet (a b c : JInt) : JResult JInt := do
  let q ← (let t := Java.iadd a b; Java.idiv t c)
  .ok q

example (a b c : JInt) (hc : c ≠ 0#32) : Spec (bindLet a b c) (fun r => r = (Java.iadd a b).sdiv c) := by
  unfold bindLet
  jstep* [Java.idiv_spec]
  exact h_q

/-! ### `match` on `Option`: `jstep` stops; `split` and `jstep*` finish -/

def optM (o : Option JInt) (c : JInt) : JResult JInt := do
  match o with
  | some a => Java.idiv a c
  | none => .ok 0#32

example (o : Option JInt) (c : JInt) (hc : c ≠ 0#32) : Spec (optM o c) (fun _ => True) := by
  unfold optM
  fail_if_success jstep
  split <;> jstep* [Java.idiv_spec] <;> trivial

/-! ### `switch`: a `match` on literals, the same way -/

def sw (t : Nat) (a c : JInt) : JResult JInt := do
  match t with
  | 0 => Java.idiv a c
  | 1 => .ok a
  | _ => .throw .arith

example (t : Nat) (a c : JInt) (hc : c ≠ 0#32) :
    Spec (sw t a c) (fun _ => True) (fun e => e = .arith) := by
  unfold sw
  fail_if_success jstep
  split <;> jstep* [Java.idiv_spec] <;> trivial

/-! ### `if h : …` with the proof used in the body -/

def dit (a : List JLong) (i : JInt) : JResult JLong := do
  if h : i.toNat < a.length then .ok (a[i.toNat]'h) else .throw .aioobe

example (a : List JLong) (i : JInt) :
    Spec (dit a i) (fun v => a[i.toNat]? = some v) (fun e => e = .aioobe) := by
  unfold dit
  jstep*
  · exact List.getElem?_eq_getElem h
  · rfl

/-! ### A `let`-bound lambda called later: found by unification through the let -/

def lam (a c : JInt) : JResult JInt := do
  let f := fun (x : JInt) => Java.idiv x c
  let q ← f a
  .ok q

example (a c : JInt) (hc : c ≠ 0#32) : Spec (lam a c) (fun r => r = a.sdiv c) := by
  unfold lam
  jstep* [Java.idiv_spec]
  exact h_q

/-! ### A postcondition that mentions the call's arguments, with a `let`-bound argument -/

theorem idiv_arg_spec (a b : JInt) (h : b ≠ 0#32) :
    Spec (Java.idiv a b) (fun r => r.sdiv 1#32 = a.sdiv b ∧ b ≠ 0#32) := by
  simp [Java.idiv, h, Spec]

example (a b c : JInt) (hc : c ≠ 0#32) : Spec (scale a b c) (fun r => r = r) := by
  unfold scale
  jstep* [idiv_arg_spec]
  guard_hyp h_q₁ : q.sdiv 1#32 = s.sdiv c
  guard_hyp h_q₂ : c ≠ 0#32
  rfl

/-! ### Two destructured results: the first `r` becomes inaccessible (finding 2) -/

def twoLoops (this : Limbs) : JResult (JLong × Limbs) := do
  let (this, c1) ← Limbs.norm.loop0 this 0#64 0#32
  let (this, c2) ← Limbs.norm.loop0 this c1 0#32
  .ok (Java.ladd c1 c2, this)

example (this : Limbs) (hlen : 4 ≤ this.w.length) :
    Spec (twoLoops this) (fun r => r.2.w.length = this.w.length) := by
  unfold twoLoops
  jstep* [Limbs.norm.loop0_spec']
  rename_i r₀ h₀₁ _ _
  exact h_r₁.trans h₀₁

/-! ### A loop that calls a loop: the inner loop's spec is a call with a spec like any other -/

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
    jstep* [ih, Limbs.norm.loop0_spec']
      (disch := first | omega | (simp_all [Java.iadd, BitVec.toNat_add] <;> omega))
    rw [h_r]; exact h_r₁

#guard outer ⟨[1, 2, 3, 4]⟩ 0 == .ok (⟨[1, 2, 3, 4]⟩, 2)
#guard outer ⟨[0xFFFFFFF, 0xFFFFFFF, 0xFFFFFFF, 0xFFFFFFF]⟩ 0 ==
  .ok (⟨[0xFFFFFFF, 0xFFFFFFF, 0xFFFFFFF, 0xFFFFFFF]⟩, 2)
#guard outer ⟨[1, 2, 3]⟩ 0 == .throw .aioobe

/-! ### `do` with an early `return`: a plain `if` in tail position, no join point -/

def early (a c : JInt) : JResult JInt := do
  if c = 0#32 then return 7#32
  let q ← Java.idiv a c
  .ok q

example (a c : JInt) :
    Spec (early a c) (fun r => (c = 0#32 → r = 7#32) ∧ (c ≠ 0#32 → r = a.sdiv c)) := by
  unfold early
  jstep* [Java.idiv_spec]
  · exact ⟨fun _ => rfl, fun h' => (h' h).elim⟩
  · exact ⟨fun h' => (hn h').elim, fun _ => h_q⟩

/-! ### An `if` followed by statements: the `do` join point stops `jstep` (finding 1) -/

def afterIf (a b c : JInt) : JResult JInt := do
  let mut q := 0#32
  if c ≠ 0#32 then
    q ← Java.idiv a c
  let r ← Java.idiv q b
  .ok (Java.iadd r q)

example (a b c : JInt) (hb : b ≠ 0#32) : Spec (afterIf a b c) (fun r => r.sdiv 1#32 = r) := by
  unfold afterIf
  jstep* [Java.idiv_spec]
  -- two goals `Spec (__do_jp✝ () q) …`, one per branch; the `idiv q b` after the `if` is not stepped
  all_goals fail_if_success jstep
  all_goals (simp (config := { zetaDelta := true }) only []; jstep* [Java.idiv_spec])
  all_goals exact BitVec.sdiv_one

/-! ### A `bind` of `pure`: not stepped (finding 1); `show` or unfolding `Bind.bind` continues -/

example (a : JInt) :
    Spec (do let q ← JResult.ok a; JResult.ok (Java.iadd q 1#32)) (fun r => r = a + 1#32) := by
  fail_if_success jstep
  simp only [Bind.bind]
  jstep*
  rfl
