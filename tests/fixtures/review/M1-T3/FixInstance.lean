-- achates-fixture
-- source: review:M1-T3 (round 2)
-- feature: D2 bottom check (`AchatesProof/FixpointCheck.lean`): the instance argument of `Lean.Order.fix`
-- verdict: ACCEPT             (this file must elaborate without error)
-- evidence: lean              (run.sh runs it with `lake env lean` after `lake build AchatesProof`)
-- compilers: lean v4.34.1
import Lean
import AchatesExec
import AchatesProof.Result
import AchatesProof.FixpointCheck
open Lean Meta Elab Command Lean.Order

/-!
Property: `#assert_jresult_fixpoint f` (and the module scan) fails for every `partial_fixpoint`
definition whose bottom is not `div`, and accepts one whose bottom is `div`. Round 2 of the check
reads the `CCPO` instance argument of every `Lean.Order.fix` application in the value. This file
aims at that rule from both sides.

Must be rejected (the bottom is provably not `div`):
* `letFix`: `Lean.Order.fix` partially applied under a `let` (two arguments, so the instance is
  present), with a shadowing instance. The check must find the instance in the partial
  application.

Must be accepted (the bottom is provably `div`, pointwise):
* `spinFunShadow`: a shadowing `CCPO (JInt → JResult JInt)` at the *function* type.
  `partial_fixpoint` does not synthesize that instance; it builds `instCCPOPi` from the result
  type's, so the value uses `JResult.instCCPO` and the loop is `div`. Pinned so a toolchain that
  starts synthesizing the function-type instance is noticed here (the check would then reject).
* `spinOptT`, `spinStateT`, `spinReaderT`, `spinExcOpt`: the transformer instances the check
  lists as `structural`, each with a divergence proof through the same `fixpoint_induct` pattern
  as `AchatesProof.Fixpoint.spin_div`.
* `mA`/`mB`: a `mutual` pair with different parameter types, both results `JResult JInt`.
* `outer`: a `partial_fixpoint` definition whose body contains a hand-assembled inner
  `Lean.Order.fix` under our instance; every `fix` in the value is ours.

Boundary, pinned as a theorem and not as a verdict: `wrapped` is a plain `def` that applies
`Lean.Order.fix` with our instance and then maps `div` to `ok 0`. Its only `fix` instance is ours,
so the branch's check accepts it, and `wrapped i = ok 0` for every `i` (`wrapped_ok`). It is not a
`partial_fixpoint` definition (no elaborator writes that value), so it is outside the property;
the review records it. A check that also required the value, under its leading lambdas, to *be*
a `Lean.Order.fix` application (or a projection of a `.mutual` one) would reject it. The verdict is
logged and dropped, so either answer passes here.
-/

/-- `#must_reject f`: fails unless `AchatesProof.FixpointCheck.problem` reports a problem for `f`.
Independent of the message text. -/
elab "#must_reject " id:ident : command => liftTermElabM do
  let c ← realizeGlobalConstNoOverloadWithInfo id
  match ← AchatesProof.FixpointCheck.problem c with
  | some _ => pure ()
  | none => throwErrorAt id "{c}: the bottom check accepts a definition whose bottom is not div"

/-- `#verdict f`: logs what the check says, as info. -/
elab "#verdict " id:ident : command => liftTermElabM do
  let c ← realizeGlobalConstNoOverloadWithInfo id
  match ← AchatesProof.FixpointCheck.problem c with
  | some m => logInfo m!"rejected: {m}"
  | none => logInfo m!"accepted: {c}"

/-- The functional of `while (true) i++;`, named so that a hand-assembled `fix` can use it. -/
abbrev Floop : (JInt → JResult JInt) → (JInt → JResult JInt) := fun f i => f (Java.iadd i 1#32)

theorem Floop_mono : monotone Floop := by
  intro f g h i
  exact h _

/-! ### Must be rejected -/

section
local instance otherBottom : CCPO (JResult JInt) :=
  inferInstanceAs (CCPO (FlatOrder (JResult.ok 0#32)))

/-- `fix` partially applied (type and instance only) under a `let`, then applied. The instance is
`otherBottom` under `instCCPOPi`, and the loop is `ok 0`. -/
noncomputable def letFix : JInt → JResult JInt :=
  let g := @Lean.Order.fix (JInt → JResult JInt) (@instCCPOPi _ _ fun _ => otherBottom)
  g Floop (by intro f g h i; exact h _)
end

theorem letFix_ok : ∀ i, letFix i = .ok 0#32 := by
  intro i
  unfold letFix
  refine @fix_induct _ (@instCCPOPi _ _ fun _ => otherBottom) _ _
    (fun g : JInt → JResult JInt => ∀ i, g i = .ok 0#32) ?_ ?_ i
  · exact admissible_pi_apply _ fun _ =>
      (admissible_flatOrder (b := JResult.ok 0#32) (fun x => x = .mk _ (.ok 0#32)) rfl)
  · intro g ih i
    exact ih _

#must_reject letFix

/-! ### Must be accepted, and the bottom is `div` -/

section
/-- A shadowing instance at the function type. `partial_fixpoint` does not use it. -/
local instance otherFun : CCPO (JInt → JResult JInt) :=
  inferInstanceAs (CCPO (FlatOrder (fun _ => JResult.ok 0#32)))
def spinFunShadow (i : JInt) : JResult JInt := spinFunShadow (Java.iadd i 1#32)
partial_fixpoint
end

theorem spinFunShadow_div : ∀ i, spinFunShadow i = .div := by
  refine spinFunShadow.fixpoint_induct (fun f => ∀ i, f i = .div) ?_ ?_
  · exact admissible_pi_apply _ fun _ => JResult.admissible_eq_div
  · intro f ih i
    exact ih _

def spinOptT (i : JInt) : OptionT JResult JInt := spinOptT (Java.iadd i 1#32)
partial_fixpoint

theorem spinOptT_div : ∀ i, spinOptT i = (.div : JResult (Option JInt)) := by
  refine spinOptT.fixpoint_induct (fun f => ∀ i, f i = (.div : JResult (Option JInt))) ?_ ?_
  · exact admissible_pi_apply _ fun _ => JResult.admissible_eq_div
  · intro f ih i
    exact ih _

def spinStateT (i : JInt) : StateT JInt JResult JInt := spinStateT (Java.iadd i 1#32)
partial_fixpoint

theorem spinStateT_div : ∀ i s, spinStateT i s = (.div : JResult (JInt × JInt)) := by
  refine spinStateT.fixpoint_induct (fun f => ∀ i s, f i s = (.div : JResult (JInt × JInt))) ?_ ?_
  · exact admissible_pi_apply _ fun _ => admissible_pi_apply _ fun _ => JResult.admissible_eq_div
  · intro f ih i s
    exact ih _ _

def spinReaderT (i : JInt) : ReaderT JInt JResult JInt := spinReaderT (Java.iadd i 1#32)
partial_fixpoint

theorem spinReaderT_div : ∀ i r, spinReaderT i r = (.div : JResult JInt) := by
  refine spinReaderT.fixpoint_induct (fun f => ∀ i r, f i r = (.div : JResult JInt)) ?_ ?_
  · exact admissible_pi_apply _ fun _ => admissible_pi_apply _ fun _ => JResult.admissible_eq_div
  · intro f ih i r
    exact ih _ _

def spinExcOpt (i : JInt) : ExceptT String (OptionT JResult) JInt := spinExcOpt (Java.iadd i 1#32)
partial_fixpoint

theorem spinExcOpt_div : ∀ i, spinExcOpt i = (.div : JResult (Option (Except String JInt))) := by
  refine spinExcOpt.fixpoint_induct
    (fun f => ∀ i, f i = (.div : JResult (Option (Except String JInt)))) ?_ ?_
  · exact admissible_pi_apply _ fun _ => JResult.admissible_eq_div
  · intro f ih i
    exact ih _

mutual
def mA (i : JInt) : JResult JInt := mB (Java.i2l i)
partial_fixpoint
def mB (l : JLong) : JResult JInt := mA (Java.l2i l)
partial_fixpoint
end

/-- A `partial_fixpoint` definition whose body holds a hand-assembled `fix` under our instance
(post-processed): its own `fix` and the inner one are both ours. -/
noncomputable def outer (i : JInt) : JResult JInt :=
  if i = 0#32 then
    match @Lean.Order.fix (JInt → JResult JInt) (@instCCPOPi _ _ fun _ => JResult.instCCPO)
        Floop Floop_mono i with
    | .div => .ok 0#32
    | r => r
  else outer (Java.isub i 1#32)
partial_fixpoint

#assert_jresult_fixpoint spinFunShadow spinOptT spinStateT spinReaderT spinExcOpt mA mB outer

/-! ### Boundary: a plain `def` around `fix`, not a `partial_fixpoint` definition -/

noncomputable def wrapped (i : JInt) : JResult JInt :=
  match @Lean.Order.fix (JInt → JResult JInt) (@instCCPOPi _ _ fun _ => JResult.instCCPO)
      Floop Floop_mono i with
  | .div => .ok 0#32
  | r => r

theorem wrapped_ok : ∀ i, wrapped i = .ok 0#32 := by
  have hdiv : ∀ i, @Lean.Order.fix (JInt → JResult JInt) (@instCCPOPi _ _ fun _ => JResult.instCCPO)
      Floop Floop_mono i = .div := by
    refine fix_induct (motive := fun g : JInt → JResult JInt => ∀ i, g i = .div) _ ?_ ?_
    · exact admissible_pi_apply _ fun _ => JResult.admissible_eq_div
    · intro g ih i
      exact ih _
  intro i
  unfold wrapped
  rw [hdiv i]

/-- info: 'wrapped_ok' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms wrapped_ok

#guard_msgs (drop info) in
#verdict wrapped
