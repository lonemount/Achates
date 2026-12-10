import AchatesProof.Tv.ClassFacts

/-! Tag tables combine named class-chain and ancestor-name facts, keeping
the class source's order and duplicates and propagating negative ancestry. -/
namespace AchatesProof.Tv.PreparedTagTests
open Lean Meta Elab Command Tactic ClassFacts

def r : Sem.Ir.Class := {name := "λRoot", kind := "abstract", «sealed» := some ["Child"]}
def c : Sem.Ir.Class := {name := "Child", super := "λRoot", kind := "final"}
def duplicate : Sem.Ir.Class := {name := "Child", kind := "abstract", «sealed» := some []}
def left : List Sem.Ir.Class := [r]
def empty : List Sem.Ir.Class := []
def right : List Sem.Ir.Class := [c, duplicate]
def lower : List Sem.Ir.Class := List.flatten [left, empty]
def classes : List Sem.Ir.Class := List.flatten [lower, right]
def doc : Sem.Ir.Doc := {classes := classes}
def otherDoc : Sem.Ir.Doc := {classes := classes}

-- Warm the legacy table before registration. It must not bypass preparations.
run_cmd liftTermElabM do
  unless (← completeTagColumn? (mkConst ``doc)).isSome do throwError "expected complete legacy tags"
achates_tv_source left
achates_tv_source empty
achates_tv_source right
achates_tv_source lower
achates_tv_source classes
achates_tv_source doc.classes
achates_tv_source otherDoc.classes
/-- error: tv.class.tags.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| completeTagColumn? (mkConst ``doc)
/-- error: tv.class.chain.unprepared -/
#guard_msgs in
achates_tv_tags doc left

achates_tv_select left "λRoot"
achates_tv_select empty "λRoot"
achates_tv_select right "λRoot"
achates_tv_select lower "λRoot"
achates_tv_select classes "λRoot"
achates_tv_select doc.classes "λRoot"
achates_tv_select left "Child"
achates_tv_select empty "Child"
achates_tv_select right "Child"
achates_tv_select lower "Child"
achates_tv_select classes "Child"
achates_tv_select doc.classes "Child"
achates_tv_class_chain doc "java.lang.Object"
achates_tv_class_chain doc "java.lang.Record"
achates_tv_class_chain doc "λRoot"
achates_tv_class_chain doc "Child"
-- Mapping is also explicitly bottom-up and refuses missing dependencies.
/-- error: tv.class.names.unprepared -/
#guard_msgs in
achates_tv_class_names doc "λRoot"
/-- error: tv.class.names.unprepared -/
#guard_msgs in
achates_tv_tags doc left
achates_tv_class_names doc "java.lang.Object"
achates_tv_class_names doc "java.lang.Record"
/-- error: tv.class.names.unprepared -/
#guard_msgs in
achates_tv_class_names doc "Child"
achates_tv_class_names doc "λRoot"
achates_tv_class_names doc "Child"
achates_tv_class_names doc "Child"

theorem record_root_names : ([] : List Sem.Ir.Class).map PreparedClassNames.nameChars = [] := by
  run_tac do
    let fact ← PreparedClassNames.get (mkConst ``doc) (mkStrLit "java.lang.Record")
    let expected := (← (← getMainGoal).getType).appArg!
    (← getMainGoal).assign (← mkEqTrans fact.equation (← DocumentFacts.equation fact.names expected))

theorem ancestor_names : [c, r].map PreparedClassNames.nameChars =
    ["Child".toList, "λRoot".toList] := by
  run_tac do
    let fact ← PreparedClassNames.get (mkConst ``doc) (mkStrLit "Child")
    let expected := (← (← getMainGoal).getType).appArg!
    (← getMainGoal).assign (← mkEqTrans fact.equation (← DocumentFacts.equation fact.names expected))
run_cmd liftTermElabM do
  let fact ← PreparedClassNames.get (mkConst ``doc) (mkStrLit "Child")
  let source ← Source.get fact.names
  unless source.size == 2 do throwError "expected two ancestors"
  let .join children := source.shape | throwError "expected bounded ancestor join"
  unless children.size == 2 do throwError "expected singleton and predecessor"
  -- Equal document values are distinct exact keys.
  try
    discard <| PreparedClassNames.get (mkConst ``otherDoc) (mkStrLit "Child")
    throwError "unexpected foreign names"
  catch error =>
    unless (← error.toMessageData.toString) == "tv.class.names.unprepared" do throw error

/-- error: tv.class.tags.unprepared -/
#guard_msgs in
achates_tv_tags doc classes
achates_tv_tags doc left
achates_tv_tags doc empty
achates_tv_tags doc lower
/-- error: tv.class.tags.unprepared -/
#guard_msgs in
achates_tv_tags doc classes
achates_tv_tags doc right
achates_tv_tags doc classes
-- The field link is a required fact even after preparing its body.
/-- error: tv.class.tags.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| completeTagColumn? (mkConst ``doc)
achates_tv_tags doc doc.classes
achates_tv_tags doc doc.classes

theorem rows : tagRows doc doc.classes = some [
    ⟨"λRoot".toList, true, ["λRoot".toList]⟩,
    ⟨"Child".toList, false, ["Child".toList, "λRoot".toList]⟩,
    ⟨"Child".toList, true, ["Child".toList, "λRoot".toList]⟩] := by
  run_tac do
    let some (rows, proof) ← completeTagColumn? (mkConst ``doc) | throwError "missing complete tags"
    let actual ← mkAppM ``Option.some #[rows]
    let expected := (← (← getMainGoal).getType).appArg!
    (← getMainGoal).assign (← mkEqTrans proof (← DocumentFacts.equation actual expected))
run_cmd liftTermElabM do
  let some (rows, _) ← completeTagColumn? (mkConst ``doc) | throwError "missing tags"
  let root ← Source.get rows
  unless root.size == 3 do throwError "tag order or duplicates lost"
  let .join children := root.shape | throwError "expected bounded tag join"
  unless children.size ≤ Source.limit do throwError "unbounded tag join"
-- A registered tag table cannot become a whole-table predicate reduction.
-- Tag predicates need their own bottom-up preparations after the table.
/-- error: tv.predicate.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  let some (rows, _) ← completeTagColumn? (mkConst ``doc) | throwError "missing tags"
  let predicate ← withLocalDeclD `row (mkConst ``TagRow) fun row =>
    mkLambdaFVars #[row] (mkConst ``Bool.true)
  discard <| ClassFacts.equation (← mkAppM ``List.all #[rows, predicate])
/-- error: tv.class.tags.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| completeTagColumn? (mkConst ``otherDoc)

-- Incomplete ancestry propagates through a join, without a name mapping.
def broken : List Sem.Ir.Class := [{name := "Broken", super := "Absent"}]
def brokenParts : List Sem.Ir.Class := List.flatten [empty, broken, empty]
def brokenDoc : Sem.Ir.Doc := {classes := brokenParts}
run_cmd liftTermElabM do
  unless (← completeTagColumn? (mkConst ``brokenDoc)).isNone do
    throwError "expected incomplete legacy tags"
achates_tv_source broken
achates_tv_source brokenParts
achates_tv_source brokenDoc.classes
/-- error: tv.class.tags.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| completeTagColumn? (mkConst ``brokenDoc)
achates_tv_select empty "Absent"
achates_tv_select broken "Absent"
achates_tv_select brokenParts "Absent"
achates_tv_select brokenDoc.classes "Absent"
achates_tv_select empty "Broken"
achates_tv_select broken "Broken"
achates_tv_select brokenParts "Broken"
achates_tv_select brokenDoc.classes "Broken"
achates_tv_class_chain brokenDoc "Absent"
achates_tv_class_chain brokenDoc "Broken"
/-- error: tv.class.names.incomplete -/
#guard_msgs in
achates_tv_class_names brokenDoc "Broken"
achates_tv_tags brokenDoc empty
achates_tv_tags brokenDoc broken
achates_tv_tags brokenDoc brokenParts
achates_tv_tags brokenDoc brokenDoc.classes
theorem incomplete : tagRows brokenDoc brokenDoc.classes = none := by
  run_tac do
    let fact ← getTagRows (mkConst ``brokenDoc) (← mkAppM ``Sem.Ir.Doc.classes #[mkConst ``brokenDoc])
    (← getMainGoal).assign fact.equation
run_cmd liftTermElabM do
  unless (← completeTagColumn? (mkConst ``brokenDoc)).isNone do
    throwError "incomplete chain produced a complete table"

-- The staged cycle certificate supplies the same negative table case.
def loopClasses : List Sem.Ir.Class := [{name := "Loop", super := "Loop"}]
def loopDoc : Sem.Ir.Doc := {classes := loopClasses}
def loopBad : List String := ["Loop"]
achates_tv_source loopClasses
achates_tv_source loopDoc.classes
achates_tv_source loopBad
achates_tv_select loopClasses "Loop"
achates_tv_select loopDoc.classes "Loop"
achates_tv_contains loopBad "Loop"
achates_tv_class_bad_member loopDoc loopBad "Loop"
achates_tv_class_bad_closed loopDoc loopBad loopBad
achates_tv_class_chain_bad loopDoc loopBad "Loop"
achates_tv_tags loopDoc loopClasses
achates_tv_tags loopDoc loopDoc.classes
theorem cyclic : tagRows loopDoc loopDoc.classes = none := by
  run_tac do
    let fact ← getTagRows (mkConst ``loopDoc) (← mkAppM ``Sem.Ir.Doc.classes #[mkConst ``loopDoc])
    (← getMainGoal).assign fact.equation

/-- error: tv.class.tags.open -/
#guard_msgs in
run_cmd liftTermElabM do
  withLocalDeclD `input (mkConst ``Sem.Ir.Doc) fun input => do
    discard <| prepareTagRows input (mkConst ``left)
/-- error: tv.class.names.open -/
#guard_msgs in
run_cmd liftTermElabM do
  withLocalDeclD `input (mkConst ``Sem.Ir.Doc) fun input => do
    discard <| PreparedClassNames.prepare input (mkStrLit "Child")
def strings : List String := []
achates_tv_source strings
/-- error: tv.class.tags.type -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| prepareTagRows (mkConst ``doc) (mkConst ``strings)

#print axioms record_root_names
#print axioms ancestor_names
#print axioms rows
#print axioms incomplete
#print axioms cyclic
end AchatesProof.Tv.PreparedTagTests
