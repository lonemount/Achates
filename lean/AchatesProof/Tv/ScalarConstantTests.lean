import AchatesProof.Tv.EntryGraph

namespace AchatesProof.Tv.ScalarConstantTests
open Lean Meta Elab Command Tactic

def methods : List Sem.Ir.MethodRecord := []
def doc : Sem.Ir.Doc := {methods := methods, classes := [{name := "C", kind := "final"}]}
def legacy : Sem.Ir.Doc := {classes := [{name := "C", kind := "final"}]}
def partialSchedule : Sem.Ir.Doc := {classes := []}
def constantSchedule : Sem.Ir.Doc := {constants := []}

-- Preserve the handwritten legacy route, and warm the same document/query
-- before registration. A cached successful equation cannot skip the guard.
run_cmd liftTermElabM do
  for doc in [mkConst ``doc, mkConst ``legacy] do
    discard <| EntryGraph.scalarConstant doc (← mkAppM ``Sem.Ty.cls #[mkStrLit "C"]) (mkStrLit "null")
achates_tv_source methods
achates_tv_source doc.methods
achates_tv_source partialSchedule.classes
achates_tv_source constantSchedule.constants
/-- error: tv.constant.scalar.kind -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| EntryGraph.scalarConstant (mkConst ``partialSchedule)
    (← mkAppM ``Sem.Ty.cls #[mkStrLit "Missing"]) (mkStrLit "null")
/-- error: tv.constant.scalar.kind -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| EntryGraph.scalarConstant (mkConst ``constantSchedule)
    (← mkAppM ``Sem.Ty.cls #[mkStrLit "Missing"]) (mkStrLit "null")

elab "scalar_constant_test" : tactic => withMainContext do
  let goal ← getMainGoal
  let some (_, query, expected) := (← goal.getType).eq? | throwError "expected equation"
  let a := query.getAppArgs
  let (value, checked) ← EntryGraph.scalarConstant a[0]! a[1]! a[2]!
  goal.assign (← mkEqTrans checked
    (← DocumentFacts.equation (← mkAppM ``Option.some #[value]) expected))
  replaceMainGoal []

theorem int_min : Sem.evalConst doc .I "-2147483648" = some (.int (-2147483648#32)) := by scalar_constant_test
example : Sem.evalConst doc .J "-9223372036854775808" = some (.long (-9223372036854775808#64)) := by scalar_constant_test
example : Sem.evalConst doc .Z "1" = some (.bool true) := by scalar_constant_test
example : Sem.evalConst doc .B "-128" = some (.byte (-128#8)) := by scalar_constant_test
example : Sem.evalConst doc .S "32767" = some (.short 32767#16) := by scalar_constant_test
example : Sem.evalConst doc .C "65535" = some (.char 65535#16) := by scalar_constant_test

-- No class source, lookup, chain, or type was prepared for this document.
-- Malformed scalar kinds refuse before null can ask for those dependencies.
run_cmd liftTermElabM do
  for ty in [← mkAppM ``Sem.Ty.cls #[mkStrLit "C"],
      ← mkAppM ``Sem.Ty.cls #[mkStrLit "Missing"],
      ← mkAppM ``Sem.Ty.arr #[mkConst ``Sem.Ty.I], mkConst ``Sem.Ty.V,
      ← mkAppM ``Sem.Ty.other #[mkStrLit "F"]] do
    try
      discard <| EntryGraph.scalarConstant (mkConst ``doc) ty (mkStrLit "null")
      throwError "malformed scalar kind accepted"
    catch error =>
      unless (← error.toMessageData.toString) == "tv.constant.scalar.kind" do throw error
  for (ty, text) in [(``Sem.Ty.I, "2147483648"), (``Sem.Ty.J, "9223372036854775808"),
      (``Sem.Ty.B, "-129"), (``Sem.Ty.S, "32768"), (``Sem.Ty.C, "-1"), (``Sem.Ty.Z, "2"),
      (``Sem.Ty.I, "01"), (``Sem.Ty.I, "-0"), (``Sem.Ty.I, "+1"), (``Sem.Ty.I, ""), (``Sem.Ty.I, "null")] do
    try
      discard <| EntryGraph.scalarConstant (mkConst ``doc) (mkConst ty) (mkStrLit text)
      throwError "invalid scalar literal accepted"
    catch error =>
      unless (← error.toMessageData.toString) == "undefined scalar constant" do throw error

/-- error: tv.constant.scalar.kind -/
#guard_msgs in
example (ty : Sem.Ty) : True := by
  run_tac do
    discard <| EntryGraph.scalarConstant (mkConst ``doc)
      (← getLocalDeclFromUserName `ty).toExpr (mkStrLit "null")
  trivial

#print axioms int_min
end AchatesProof.Tv.ScalarConstantTests
