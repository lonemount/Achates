import AchatesProof.Tv.ReferenceEval

namespace AchatesProof.Tv.PreparedConstantExprTests
open Lean Meta Elab Command Tactic

def firstClass : Sem.Ir.Class := {name := "λ.C", kind := "interface"}
def laterClass : Sem.Ir.Class := {name := "λ.C", kind := "final"}
def first : List Sem.Ir.Class := [firstClass]
def last : List Sem.Ir.Class := [laterClass, {name := "Other", kind := "class"}]
def empty : List Sem.Ir.Class := []
def classes : List Sem.Ir.Class := [empty, first, last].flatten
def doc : Sem.Ir.Doc := {classes := classes}
def otherDoc : Sem.Ir.Doc := {classes := classes}
def methodsOnly : Sem.Ir.Doc := {classes := classes}
def constantsOnly : Sem.Ir.Doc := {classes := classes}
def legacy : Sem.Ir.Doc := {classes := classes}
def typeAlias : Sem.Ty := .cls "λ.C"
def textAlias : String := "null"
def initial : Sem.St := {}

private def evaluate (doc ty text : Expr) : MetaM (Expr × Expr) := do
  let state := mkConst ``initial
  let e ← mkAppM ``Sem.Ir.Expr.const #[ty, text]
  let (value, proof) ← ReferenceEval.expression doc state e none {}
  let query ← mkAppM ``Sem.evalE #[doc, state, e]
  let expected ← mkEq query (← mkAppM ``Option.some #[value])
  -- Force a fresh kernel check even when the legacy type was cached.
  let name ← withOptions (Elab.async.set · false) <|
    mkAuxLemma [] expected (mkExpectedPropHint proof expected)
  unless (← collectAxioms name).all
      (fun name => [``propext, ``Classical.choice, ``Quot.sound].contains name) do
    throwError "constant expression has unexpected axioms"
  return (value, mkConst name)

-- Warm both the old outer-expression and inner-metadata equations. A
-- registered reader must still require its exact named selection.
run_cmd liftTermElabM do
  for d in [``doc, ``otherDoc, ``methodsOnly, ``constantsOnly, ``legacy] do
    discard <| evaluate (mkConst d) (mkConst ``typeAlias) (mkConst ``textAlias)
    discard <| ClassFacts.equation (← mkAppM ``Sem.zero #[mkConst d, mkConst ``typeAlias])

achates_tv_source first
achates_tv_source last
achates_tv_source empty
achates_tv_source classes
achates_tv_writer_source doc.classes
achates_tv_source otherDoc.classes
achates_tv_source methodsOnly.methods
achates_tv_source constantsOnly.constants

/-- error: tv.select.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| evaluate (mkConst ``doc) (mkConst ``typeAlias) (mkConst ``textAlias)
/-- error: tv.source.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| evaluate (mkConst ``methodsOnly) (mkConst ``typeAlias) (mkConst ``textAlias)
/-- error: tv.source.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| evaluate (mkConst ``constantsOnly) (mkConst ``typeAlias) (mkConst ``textAlias)

run_cmd liftTermElabM do
  let sources := #[mkConst ``first, mkConst ``last, mkConst ``empty, mkConst ``classes,
    ← mkAppM ``Sem.Ir.Doc.classes #[mkConst ``doc]]
  for name in ["λ.C", "Missing"] do
    for source in sources do
      discard <| SourceSelect.prepare source
        (← SourceSelect.predicate (mkConst ``Sem.Ir.Class) (mkStrLit name))
  let (value, _) ← evaluate (mkConst ``doc) (mkConst ``typeAlias) (mkConst ``textAlias)
  let expected ← Elab.Term.elabTerm (← `(term| (Sem.Val.ref none))) none
  unless ← isDefEq value expected do throwError "class-null value changed"
  -- Handwritten input still has the legacy path.
  discard <| evaluate (mkConst ``legacy) (mkConst ``typeAlias) (mkConst ``textAlias)

/-- error: tv.select.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| evaluate (mkConst ``otherDoc) (mkConst ``typeAlias) (mkConst ``textAlias)
/-- error: tv.select.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| evaluate (mkConst ``doc)
    (← mkAppM ``Sem.Ty.cls #[mkStrLit "Other"]) (mkStrLit "null")

run_cmd liftTermElabM do
  for (ty, text) in [(← mkAppM ``Sem.Ty.cls #[mkStrLit "Missing"], "null"),
      (mkConst ``typeAlias, "not-null"), (mkConst ``typeAlias, "NULL"),
      (mkConst ``Sem.Ty.I, "2147483648"), (mkConst ``Sem.Ty.J, "-9223372036854775809"),
      (mkConst ``Sem.Ty.I, "01"), (mkConst ``Sem.Ty.I, "-0"),
      (mkConst ``Sem.Ty.Z, "0"), (mkConst ``Sem.Ty.B, "0"),
      (mkConst ``Sem.Ty.S, "0"), (mkConst ``Sem.Ty.C, "0"), (mkConst ``Sem.Ty.V, "null"),
      (← mkAppM ``Sem.Ty.other #[mkStrLit "F"], "0"),
      (← mkAppM ``Sem.Ty.arr #[mkConst ``Sem.Ty.V], "null"),
      (← mkAppM ``Sem.Ty.arr #[← mkAppM ``Sem.Ty.cls #[mkStrLit "Missing"]], "null"),
      (← mkAppM ``Sem.Ty.arr #[mkConst ``Sem.Ty.I], "0")] do
    try
      discard <| evaluate (mkConst ``doc) ty (mkStrLit text)
      throwError "undefined constant expression accepted"
    catch error =>
      unless (← error.toMessageData.toString) == "no successful evaluator fact for Sem.evalE" do
        throw error
  for (ty, text) in [(mkConst ``Sem.Ty.I, "-2147483648"),
      (mkConst ``Sem.Ty.J, "9223372036854775807"),
      (← mkAppM ``Sem.Ty.arr #[mkConst ``Sem.Ty.I], "null"),
      (← mkAppM ``Sem.Ty.arr #[← mkAppM ``Sem.Ty.arr #[mkConst ``Sem.Ty.J]], "null")] do
    discard <| evaluate (mkConst ``doc) ty (mkStrLit text)

-- The generic transport handles an arbitrary state without reducing it.
example (state : Sem.St) :
    Sem.evalE doc state (.const typeAlias textAlias) = some (.ref none) := by
  run_tac do
    let goal ← getMainGoal
    let some (_, query, expected) := (← goal.getType).eq? | throwError "expected equation"
    let a := query.getAppArgs
    let (value, proof) ← ReferenceEval.expression a[0]! a[1]! a[2]! none {}
    goal.assign (← mkEqTrans proof
      (← DocumentFacts.equation (← mkAppM ``Option.some #[value]) expected))
    replaceMainGoal []

end AchatesProof.Tv.PreparedConstantExprTests
