import D3Attr.Test

namespace D3
open Lean.Order

/-- In another module: the specs of `Test` are found through the environment extension. -/
theorem scale_other_module (a b c : JInt) (hc : c ≠ 0#32) :
    Spec (scale a b c) (fun r => r = ((a + b).sdiv c <<< 2) + (a + b).sshiftRight 31) := by
  unfold scale
  jstep*
  simp only [r, s, Java.iadd, Java.ishl, Java.ishr, h_q]
  generalize (a + b).sdiv c = m
  bv_decide

/-- `Java.idiv_full` is declared in `Test` without `@[jspec]`, so it is not a candidate for `jstep`
(in `D3.lean`, which has no attribute, every theorem with a `Spec` conclusion is): the precondition
of `idiv_spec` is left as a goal, after the postcondition. -/
example (a b c : JInt) (hc : 0#32 ≠ c) : Spec (scale a b c) (fun _ => True) := by
  unfold scale
  jstep*
  · trivial
  · guard_target =ₛ c ≠ 0#32
    exact hc.symm

-- Tagging something that is not a spec is an error at the attribute.
/-- error: @[jspec]: D3.Java.iadd_notspec does not conclude with `Spec x P Q` -/
#guard_msgs in
@[jspec] theorem Java.iadd_notspec (a : JInt) : Java.iadd a 0#32 = a := by simp [Java.iadd]

/-- A spec with a `local` attribute is used in its section only. -/
def Java.twice (a : JInt) : JResult JInt := .ok (a + a)

theorem Java.twice_spec (a : JInt) : Spec (Java.twice a) (fun r => r = a + a) := by
  simp [Java.twice, Spec]

section
attribute [local jspec] Java.twice_spec
example (a : JInt) : Spec (do let q ← Java.twice a; .ok q) (fun r => r = a + a) := by
  jstep*
  exact h_q
end

/-- error: jstep: no spec for Java.twice a -/
#guard_msgs in
example (a : JInt) : Spec (do let q ← Java.twice a; JResult.ok q) (fun r => r = a + a) := by
  jstep

end D3
