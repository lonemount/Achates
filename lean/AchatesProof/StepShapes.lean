import AchatesProof.CommonSpecs
import AchatesProof.BV

/-! Production counterparts of every control-flow shape in
`tests/fixtures/review/M0-T6/Shapes.lean`. The fixture is read, never edited.
All stepping proofs below use `jstep*` without a join-point or pure-bind
workaround. Loop induction and bit arithmetic are separate obligations. -/

namespace AchatesProof.StepShapes
set_option warningAsError true

def bindLet (a b c : JInt) : JResult JInt := do
  let q ← (let t := Java.iadd a b; Java.idiv t c)
  .ok q

theorem bindLet_spec (a b c : JInt) (hc : c ≠ 0#32) :
    Spec (bindLet a b c) (fun r => r = (Java.iadd a b).sdiv c) := by
  unfold bindLet
  jstep*

def optM (o : Option JInt) (c : JInt) : JResult JInt := do
  match o with
  | some a => Java.idiv a c
  | none => .ok 0#32

theorem optM_spec (o : Option JInt) (c : JInt) (hc : c ≠ 0#32) :
    Spec (optM o c) (fun _ => True) := by
  unfold optM
  jstep*

def sw (t : Nat) (a c : JInt) : JResult JInt := do
  match t with
  | 0 => Java.idiv a c
  | 1 => .ok a
  | _ => .throw JExn.arithmeticException

theorem sw_spec (t : Nat) (a c : JInt) (hc : c ≠ 0#32) :
    Spec (sw t a c) (fun _ => True) (fun e => e = JExn.arithmeticException) := by
  unfold sw
  jstep*

def dit (a : List JLong) (i : JInt) : JResult JLong := do
  if h : i.toNat < a.length then .ok (a[i.toNat]'h)
  else .throw JExn.arrayIndexOutOfBoundsException

theorem dit_spec (a : List JLong) (i : JInt) :
    Spec (dit a i) (fun v => a[i.toNat]? = some v)
      (fun e => e = JExn.arrayIndexOutOfBoundsException) := by
  unfold dit
  jstep*

def lam (a c : JInt) : JResult JInt := do
  let f := fun (x : JInt) => Java.idiv x c
  let q ← f a
  .ok q

theorem lam_spec (a c : JInt) (hc : c ≠ 0#32) :
    Spec (lam a c) (fun r => r = a.sdiv c) := by
  unfold lam
  jstep*

theorem idiv_arg_spec (a b : JInt) (h : b ≠ 0#32) :
    Spec (Java.idiv a b) (fun r => r.sdiv 1#32 = a.sdiv b ∧ b ≠ 0#32) := by
  simp [Java.idiv_def, h, Spec]

theorem argument_post (a b c : JInt) (hc : c ≠ 0#32) :
    Spec (bindLet a b c) (fun r => r.sdiv 1#32 = (Java.iadd a b).sdiv c) := by
  unfold bindLet
  jstep* [idiv_arg_spec]

def pair (a : JInt) : JResult (JInt × JInt) := .ok (a, a)

@[jspec] theorem pair_spec (a : JInt) :
    Spec (pair a) (fun r => r.1 = a ∧ r.2 = a) := by
  simp [pair, Spec]

def twoPairs (a : JInt) : JResult JInt := do
  let (x, _) ← pair a
  let (y, _) ← pair x
  .ok y

theorem twoPairs_spec (a : JInt) : Spec (twoPairs a) (fun r => r = a) := by
  unfold twoPairs
  jstep*

example (a : JInt) : Spec (twoPairs a) (fun r => r = a) := by
  unfold twoPairs
  jstep* (disch := fail)
  guard_hyp r : JInt × JInt
  guard_hyp r₃ : JInt × JInt
  guard_hyp h_r₁ : r.1 = a
  guard_hyp h_r₃₁ : r₃.1 = r.1
  simp_all

example : ¬ Spec (JResult.div : JResult JInt) (fun _ => True) (fun _ => True) := by
  simp [Spec]

example : ¬ Spec (JResult.throw JExn.arithmeticException : JResult JInt) (fun _ => True) := by
  simp [Spec]

def early (a c : JInt) : JResult JInt := do
  if c = 0#32 then return 7#32
  let q ← Java.idiv a c
  .ok q

theorem early_spec (a c : JInt) :
    Spec (early a c) (fun r => (c = 0#32 → r = 7#32) ∧ (c ≠ 0#32 → r = a.sdiv c)) := by
  unfold early
  jstep*

def afterIf (a b c : JInt) : JResult JInt := do
  let mut q := 0#32
  if c ≠ 0#32 then q ← Java.idiv a c
  let r ← Java.idiv q b
  .ok (Java.iadd r q)

theorem afterIf_spec (a b c : JInt) (hb : b ≠ 0#32) :
    Spec (afterIf a b c) (fun r => r.sdiv 1#32 = r) := by
  unfold afterIf
  jstep*

theorem pure_bind_spec (a : JInt) :
    Spec (do let q ← JResult.ok a; JResult.ok (Java.iadd q 1#32))
      (fun r => r = Java.iadd a 1#32) := by
  jstep*

/-- A total spec of a nested loop call is used like any other registered call. -/
def inner (n : Nat) : JResult (Nat × Nat) :=
  if n = 0 then .ok (0, 0) else inner (n - 1)
partial_fixpoint

@[jspec] theorem inner_spec (n : Nat) : Spec (inner n) (fun r => r = (0, 0)) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    rw [inner.eq_1]
    jstep* [ih] (disch := first | omega | simp_all)

def outer (n : Nat) : JResult Nat := do
  if n = 0 then return 0
  let (_, _) ← inner n
  outer (n - 1)
partial_fixpoint

theorem outer_spec (n : Nat) : Spec (outer n) (fun r => r = 0) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    rw [outer.eq_1]
    jstep* [ih] (disch := first | omega | simp_all)

/-- Fixpoint induction proves a partial statement, including for divergence.
The admissibility helper lives beside the tactic in `Result.lean`. -/
theorem outer_partial : ∀ n r, outer n = .ok r → r = 0 := by
  refine outer.fixpoint_induct (fun f => ∀ n r, f n = .ok r → r = 0) ?_ ?_
  · exact Lean.Order.admissible_pi_apply _ fun _ =>
      Lean.Order.admissible_pi _ fun _ => JResult.admissible_eq_ok _ _
  · intro f ih n r h
    dsimp only at h
    split at h
    · cases h
      rfl
    · simp only [JResult.bind_eq_ok_iff] at h
      obtain ⟨_, _, h⟩ := h
      exact ih _ _ h

/-- A runtime-width counter: the arithmetic is sealed even in the loop body. -/
def countdown (n : JInt) : JResult JInt :=
  if Java.icmpeq n 0#32 then .ok 0#32 else countdown (Java.isub n 1#32)
partial_fixpoint

theorem countdown_steps : ∀ k (n : JInt), n.toNat = k →
    Spec (countdown n) (fun r => r = 0#32) := by
  intro k
  induction k with
  | zero =>
    intro n hn
    have hz : n = 0#32 := BitVec.eq_of_toNat_eq (by simpa using hn)
    subst n
    rw [countdown.eq_1]
    simp only [Java.icmpeq_def, beq_self_eq_true, ↓reduceIte]
    jstep*
  | succ k ih =>
    intro n hn
    have hle : (1#32) ≤ n := by
      rw [BitVec.le_def]
      simp only [BitVec.toNat_ofNat]
      omega
    have hsub : (Java.isub n 1#32).toNat = k := by
      rw [Java.isub_def, BitVec.toNat_sub_of_le hle]
      simp only [BitVec.toNat_ofNat]
      omega
    rw [countdown.eq_1]
    simp only [Java.icmpeq_def, beq_iff_eq]
    jstep* [ih] (disch := first | rfl | omega)

@[jspec] theorem countdown_spec (n : JInt) : Spec (countdown n) (fun r => r = 0#32) :=
  countdown_steps n.toNat n rfl

theorem bit_identity (a : JInt) : Java.ixor (Java.iadd a a) (Java.ishl a 1#32) = 0#32 := by
  fail_if_success bv_decide
  java_bv_decide

def carry (a b : JInt) : JResult JInt :=
  .ok (Java.iadd (Java.ior a b) (Java.iand a b))

theorem carry_spec (a b : JInt) : Spec (carry a b) (fun r => r = Java.iadd a b) := by
  unfold carry
  jstep*
  fail_if_success done
  java_bv_decide

end AchatesProof.StepShapes
