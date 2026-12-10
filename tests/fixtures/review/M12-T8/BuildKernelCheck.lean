import AchatesProof
namespace BuildKernelCheck
open Sem Sem.Ir
def doc : Doc := { methods := [.lifted {
  id := "review.Kernel#value()I", ret := {ty := .I},
  body := [.ret (some (.const .I "0"))] }] }
def wrong : JResult JInt := .ok 1
set_option debug.skipKernelTC true in
theorem wrong.tv : Sem.tv doc "review.Kernel#value()I" wrong []
    [.clinitOk, .noStackOverflow, .noOom] := by
  run_tac do
    (← Lean.Elab.Tactic.getMainGoal).assign (Lean.mkConst ``True.intro)
#print axioms wrong.tv
#eval wrong
run_cmd do
  let env ← Lean.getEnv
  let some (.thmInfo info) := env.find? ``wrong.tv
    | throwError "missing theorem"
  match env.addDeclCore 0 1024 (.thmDecl {info with name := `BuildKernelCheck.replayed}) none true with
  | .ok _ => throwError "unexpectedly accepted by kernel replay"
  | .error (.declTypeMismatch ..) => Lean.logInfo "kernel replay refused: declaration type mismatch"
  | .error _ => throwError "unexpected kernel error"
end BuildKernelCheck
