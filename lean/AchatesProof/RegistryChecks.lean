import AchatesProof.CommonSpecs

namespace AchatesProof.RegistryChecks
open Lean Meta Elab Command Term

def unknown (a : JInt) : JResult JInt := .ok a

@[jspec] theorem z_general (a b : JInt) (h : b ≠ 0#32) :
    Spec (Java.idiv a b) (fun r => r = a.sdiv b) := idiv_ok a b h

@[jspec] theorem a_specific (a : JInt) :
    Spec (Java.idiv a 1#32) (fun r => r = a.sdiv 1#32) := idiv_ok a _ (by decide)

@[jspec 2000] theorem high_priority (a b : JInt) (h : b ≠ 0#32) :
    Spec (Java.idiv a b) (fun r => r = a.sdiv b) := idiv_ok a b h

run_cmd liftTermElabM do
  let a ← mkFreshExprMVar (mkConst ``JInt)
  let call ← mkAppM ``Java.idiv #[a, ← elabTerm (← `(1#32)) none]
  let names ← JStep.declaredSpecs call
  unless names[0]? == some ``high_priority do throwError "jspec priority order"
  let some si := names.toList.idxOf? ``a_specific | throwError "missing specific spec"
  let some gi := names.toList.idxOf? ``z_general | throwError "missing general spec"
  unless si < gi do throwError "jspec specificity order"

theorem unknown_spec (a : JInt) (h : a = 0#32) :
    Spec (unknown a) (fun r => r = 0#32) := by
  subst a
  rfl

section
attribute [local jspec] unknown_spec
example (a : JInt) (h : a = 0#32) : Spec (unknown a) (fun r => r = 0#32) := by
  jstep* (disch := fail)
  · exact h_r
  · exact h
end

example (a : JInt) : Spec (unknown a) (fun r => r = a) := by
  fail_if_success jstep
  jstep*
  guard_target = Spec (unknown a) (fun r => r = a)
  rfl

end AchatesProof.RegistryChecks
