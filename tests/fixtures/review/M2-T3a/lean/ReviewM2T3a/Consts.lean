-- Reviewer module for M2-T3a: a generated-package module other than `Funs` (the layout of
-- docs/naming.md: `Funs` imports `Types` and `Consts`) that holds two loops whose bottom is not `div`.
-- Not an `achates fixtures` fixture (no marker); run.sh compiles it to an olean.
import AchatesExec
set_option linter.unusedVariables false

/-- D2's trap: a `def` synonym for `JResult JInt`; `partial_fixpoint` takes the fallback bottom. -/
def Res := JResult JInt

/-- A loop with the fallback bottom, in a module the documented recipe (`_in Funs`) does not scan. -/
def p.A.helper.loop0 (i : JInt) : Res := p.A.helper.loop0 (Java.iadd i 1#32)
partial_fixpoint

-- A single function with a function-typed result, under a shadowing instance whose bottom is
-- `ok 0`. `partial_fixpoint` packs it into `p.A.badFun.mutual` (the `spinFun` shape of
-- `AchatesProof/Fixpoint.lean`), and that packed definition is what a member in `Funs` can apply.
section
local instance otherBottom : Lean.Order.CCPO (JResult JInt) :=
  inferInstanceAs (Lean.Order.CCPO (Lean.Order.FlatOrder (JResult.ok 0#32)))
def p.A.badFun (i : JInt) : JInt → JResult JInt := fun j => p.A.badFun (Java.iadd i 1#32) j
partial_fixpoint
end


open Lean.Order in
/-- The bottom of `badFun` is `ok 0` at every point: the loop that never ends returns `ok 0`. -/
theorem p.A.badFun_ok : ∀ a i, p.A.badFun i a = .ok 0#32 := by
  intro a
  refine p.A.badFun.fixpoint_induct a (fun f => ∀ i, f i = .ok 0#32) ?_ ?_
  · exact admissible_pi_apply _ fun _ =>
      (admissible_flatOrder (b := JResult.ok 0#32) (fun x => x = .mk _ (.ok 0#32)) rfl)
  · intro f ih i
    exact ih _
