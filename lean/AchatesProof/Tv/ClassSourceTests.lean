import AchatesProof.Tv.ClassFacts
import AchatesProof.Tv.ValueGraph
import AchatesProof.Tv.MutableOwner

/-! Shared class predicates require exact bounded preparations. These small
trees exercise missing children, duplicates, both outcomes and stale caches. -/
namespace AchatesProof.Tv.ClassSourceTests
open Lean Meta Elab Command Tactic ClassFacts

def root : Sem.Ir.Class := {
  name := "λRoot", kind := "class", fields := [{name := "x", ty := .I, isFinal := false}]}
def child : Sem.Ir.Class := {name := "Child", kind := "class", super := "λRoot"}
def foreign : Sem.Ir.Class := {name := "Other", kind := "interface"}
def left : List Sem.Ir.Class := [root, foreign]
def empty : List Sem.Ir.Class := []
def right : List Sem.Ir.Class := [child, child]
def lower : List Sem.Ir.Class := List.flatten [left, empty]
def classes : List Sem.Ir.Class := List.flatten [lower, right]
def doc : Sem.Ir.Doc := {classes := classes}
def other : Sem.Ir.Doc := {classes := classes}

-- Warm a legacy column and query before source registration.
run_cmd liftTermElabM do
  discard <| ClassFacts.equation (← mkAppM ``Sem.plainClass #[mkConst ``doc, mkConst ``root])
  discard <| ValueGraph.buildLayout (mkConst ``doc)
  discard <| ValueGraph.noValuesEquation (mkConst ``doc)
  discard <| ClassFacts.equation (← mkAppM ``treeNodes #[mkConst ``doc, mkConst ``root])

achates_tv_source left
achates_tv_source empty
achates_tv_source right
achates_tv_source lower
achates_tv_source classes
achates_tv_source doc.classes

/-- error: tv.any.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| ClassFacts.equation (← mkAppM ``Sem.plainClass #[mkConst ``doc, mkConst ``root])

/-- error: tv.predicate.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| ValueGraph.buildLayout (mkConst ``doc)
/-- error: tv.predicate.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| ValueGraph.noValuesEquation (mkConst ``doc)

achates_tv_any left (PreparedClassWords.superPredicate "λRoot")
achates_tv_any empty (PreparedClassWords.superPredicate "λRoot")
achates_tv_any right (PreparedClassWords.superPredicate "λRoot")
achates_tv_any lower (PreparedClassWords.superPredicate "λRoot")
achates_tv_any classes (PreparedClassWords.superPredicate "λRoot")
achates_tv_any doc.classes (PreparedClassWords.superPredicate "λRoot")

theorem not_plain : Sem.plainClass doc root = false := by
  run_tac (← getMainGoal).assign (← ClassFacts.equation
    (← mkAppM ``Sem.plainClass #[mkConst ``doc, mkConst ``root])).2
example : Sem.Tv.ownerHasNoChildren doc "λRoot" = false := by
  run_tac (← getMainGoal).assign (← ClassFacts.equation
    (← mkAppM ``Sem.Tv.ownerHasNoChildren #[mkConst ``doc, mkStrLit "λRoot"])).2

namespace Staged
def records : List Sem.Ir.Class := [root, child]
def input : Sem.Ir.Doc := {classes := records}
achates_tv_source records
achates_tv_writer_source input.classes
achates_tv_select records "λRoot"
achates_tv_select input.classes "λRoot"
achates_tv_select records "Child"
achates_tv_select input.classes "Child"
achates_tv_class_chain input "java.lang.Object"
achates_tv_class_chain input "λRoot"
achates_tv_class_chain input "Child"
achates_tv_class_names input "java.lang.Object"
achates_tv_class_names input "λRoot"
achates_tv_class_names input "Child"
achates_tv_class_predicate records notValueCandidate
achates_tv_class_predicate input.classes notValueCandidate
achates_tv_tags input records
achates_tv_tags input input.classes
achates_tv_class_node_member input "java.lang.Object" "λRoot"
achates_tv_class_node_member input "λRoot" "λRoot"
achates_tv_class_node_member input "Child" "λRoot"
achates_tv_subclass input "Child" "λRoot"

run_cmd liftTermElabM do
  let doc := mkConst ``input
  let classes ← mkAppM ``Sem.Ir.Doc.classes #[doc]
  unless (← Source.find? classes).isNone do throwError "class preparation published the staged source"
  let tags ← getTagRows doc classes
  unless tags.rows.isSome do throwError "class preparation omitted the complete tag rows"
  let actual := mkStrLit "Child"
  let expected := mkStrLit "λRoot"
  let subclass ← PreparedSubclass.get doc actual expected
  let (value, _) ← ClassFacts.equation (← mkAppM ``Sem.subclass #[doc, actual, expected])
  unless value == subclass.value && value.isAppOfArity ``Option.some 2 do
    throwError "staged subclass reader did not select its prepared row"

achates_tv_source input.classes
example : Sem.Tv.noValueClassesGuarded input = true := by
  run_tac (← getMainGoal).assign (← ClassFacts.equation
    (← mkAppM ``Sem.Tv.noValueClassesGuarded #[mkConst ``input])).2
end Staged

/-- error: tv.class.index.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| ClassFacts.equation (← mkAppM ``Sem.Ir.Doc.classes #[mkConst ``doc])

-- The superclass index is shared across class lookups and follows the
-- writer tree, including an empty part and duplicate superclass keys.
achates_tv_super_slice left 0
achates_tv_super_index left
achates_tv_super_slice_after empty 0 left
achates_tv_super_index empty
/-- error: tv.super.index.unprepared -/
#guard_msgs in
achates_tv_super_index classes
achates_tv_super_index lower
achates_tv_super_slice_after right 0 empty
achates_tv_super_index right
achates_tv_super_index classes
achates_tv_super_index doc.classes

run_cmd liftTermElabM do
  let source ← mkAppM ``Sem.Ir.Doc.classes #[mkConst ``doc]
  for (name, expected) in [("λRoot", true), ("Child", false), ("java.lang.Object", true)] do
    let some fact ← PreparedSuperclasses.children? source (mkStrLit name)
      | throwError "superclass index missing"
    unless fact.value == expected do throwError "superclass index returned the wrong value"
    let query ← mkAppM ``List.any #[source, mkApp (mkConst ``PreparedSuperclasses.predicate) (mkStrLit name)]
    unless ← isDefEq (← inferType fact.equation) (← mkEq query (toExpr expected)) do
      throwError "superclass index returned the wrong proposition"

-- Parent preparation cannot discover an unprepared child predicate.
/-- error: tv.predicate.unprepared -/
#guard_msgs in
achates_tv_class_predicate classes notValueCandidate
achates_tv_class_predicate left notValueCandidate
achates_tv_class_predicate empty notValueCandidate
achates_tv_class_predicate lower notValueCandidate
/-- error: tv.predicate.unprepared -/
#guard_msgs in
achates_tv_class_predicate classes notValueCandidate
achates_tv_class_predicate right notValueCandidate
achates_tv_class_predicate classes notValueCandidate
achates_tv_class_predicate doc.classes notValueCandidate
achates_tv_class_predicate doc.classes notValueCandidate

theorem no_values : Sem.Tv.noValueClassesGuarded doc = true := by
  run_tac (← getMainGoal).assign (← ClassFacts.equation
    (← mkAppM ``Sem.Tv.noValueClassesGuarded #[mkConst ``doc])).2
theorem layout : Sem.Tv.valueLayout doc = true := by
  run_tac (← getMainGoal).assign (← ValueGraph.buildLayout (mkConst ``doc))

-- An equal but separately registered document has no root predicate fact.
achates_tv_source other.classes
/-- error: tv.predicate.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| ClassFacts.equation (← mkAppM ``Sem.Tv.noValueClassesGuarded #[mkConst ``other])

-- Exact first-match selections for the class-chain dependencies.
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
achates_tv_select left "Other"
achates_tv_select empty "Other"
achates_tv_select right "Other"
achates_tv_select lower "Other"
achates_tv_select classes "Other"
achates_tv_select doc.classes "Other"

-- A node row may not hide a recursive ancestry computation.
/-- error: tv.class.chain.unprepared -/
#guard_msgs in
achates_tv_class_predicate left (nodePredicate doc "λRoot")
/-- error: tv.class.chain.unprepared -/
#guard_msgs in
achates_tv_class_chain doc "λRoot"
achates_tv_class_chain doc "java.lang.Object"
achates_tv_class_chain doc "λRoot"
achates_tv_class_chain doc "Child"
achates_tv_class_chain doc "Other"
achates_tv_class_node_index doc "java.lang.Object"
achates_tv_class_node_index doc "λRoot"
achates_tv_class_node_index doc "Child"
achates_tv_class_node_index doc "Other"

/-- error: tv.predicate.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| ClassFacts.equation (← mkAppM ``treeNodes #[mkConst ``doc, mkConst ``root])

achates_tv_class_predicate left (nodePredicate doc "λRoot")
achates_tv_class_predicate empty (nodePredicate doc "λRoot")
achates_tv_class_predicate right (nodePredicate doc "λRoot")
achates_tv_class_predicate lower (nodePredicate doc "λRoot")
achates_tv_class_predicate classes (nodePredicate doc "λRoot")
achates_tv_class_predicate doc.classes (nodePredicate doc "λRoot")

theorem nodes : treeNodes doc root = [root, child, child] := by
  run_tac
    let (value, checked) ← ClassFacts.equation (← mkAppM ``treeNodes #[mkConst ``doc, mkConst ``root])
    let goal ← getMainGoal
    goal.assign (← mkEqTrans checked (← DocumentFacts.equation value
      (← mkListLit (mkConst ``Sem.Ir.Class) [mkConst ``root, mkConst ``child, mkConst ``child])))

-- A filtered join remains a tree, not a document-sized named literal.
run_cmd liftTermElabM do
  let (value, _) ← ClassFacts.equation (← mkAppM ``treeNodes #[mkConst ``doc, mkConst ``root])
  let node ← Source.get value
  let .join children := node.shape | throwError "filter flattened its bounded tree"
  unless children.size == 2 && node.size == 3 do throwError "filter changed order or multiplicity"

def notForeign (c : Sem.Ir.Class) : Bool := c.name != "Other"
/-- error: tv.predicate.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  let source ← mkAppM ``treeNodes #[mkConst ``doc, mkConst ``root]
  discard <| ClassFacts.equation (← mkAppM ``List.all #[source, mkConst ``notForeign])

-- The emitter names source nodes; generated filtered nodes are obtained by
-- the exact source-predicate fact, never by scanning the filtered list.
run_cmd liftTermElabM do
  let predicate ← mkAppM ``nodePredicate #[mkConst ``doc, mkStrLit "λRoot"]
  for source in [mkConst ``left, mkConst ``empty, mkConst ``right,
      mkConst ``lower, mkConst ``classes, ← mkAppM ``Sem.Ir.Doc.classes #[mkConst ``doc]] do
    let fact ← SourcePredicate.get source predicate
    discard <| SourcePredicate.prepare fact.filtered (mkConst ``notForeign) ClassFacts.equation

theorem all_nodes : (treeNodes doc root).all notForeign = true := by
  run_tac
    let source ← mkAppM ``treeNodes #[mkConst ``doc, mkConst ``root]
    (← getMainGoal).assign (← ClassFacts.equation (← mkAppM ``List.all #[source,
      mkConst ``notForeign])).2

theorem chain : Sem.classChain doc "Child" = some [child, root] := by
  run_tac (← getMainGoal).assign (← ClassFacts.equation
    (← mkAppM ``Sem.classChain #[mkConst ``doc, mkStrLit "Child"])).2
achates_tv_class_fields doc "java.lang.Object"
achates_tv_class_fields doc "λRoot"
achates_tv_class_fields doc "Child"
example : Sem.fieldsOf doc "Child" = some [(("λRoot", "x"), {name := "x", ty := .I})] := by
  run_tac (← getMainGoal).assign (← ClassFacts.equation
    (← mkAppM ``Sem.fieldsOf #[mkConst ``doc, mkStrLit "Child"])).2

def orphan : Sem.Ir.Class := {name := "Orphan", super := "Missing"}
def orphanClasses : List Sem.Ir.Class := [orphan]
def orphanDoc : Sem.Ir.Doc := {classes := orphanClasses}
achates_tv_source orphanClasses
achates_tv_source orphanDoc.classes
achates_tv_select orphanClasses "Orphan"
achates_tv_select orphanDoc.classes "Orphan"
achates_tv_select orphanClasses "Missing"
achates_tv_select orphanDoc.classes "Missing"
achates_tv_class_chain orphanDoc "Missing"
achates_tv_class_chain orphanDoc "Orphan"
achates_tv_class_chain orphanDoc "java.lang.Record"
achates_tv_class_chain orphanDoc "Orphan"
theorem missing_chain : Sem.classChain orphanDoc "Orphan" = none := by
  run_tac (← getMainGoal).assign (← ClassFacts.equation
    (← mkAppM ``Sem.classChain #[mkConst ``orphanDoc, mkStrLit "Orphan"])).2
example : Sem.classChain orphanDoc "java.lang.Record" = some [] := by
  run_tac (← getMainGoal).assign (← ClassFacts.equation
    (← mkAppM ``Sem.classChain #[mkConst ``orphanDoc, mkStrLit "java.lang.Record"])).2

def loopClasses : List Sem.Ir.Class := [{name := "Loop", super := "Loop"}]
def loopDoc : Sem.Ir.Doc := {classes := loopClasses}
achates_tv_source loopClasses
achates_tv_source loopDoc.classes
achates_tv_select loopClasses "Loop"
achates_tv_select loopDoc.classes "Loop"
-- No fuel-exhaustion result is accepted as a completed execution.
/-- error: tv.class.chain.unprepared -/
#guard_msgs in
achates_tv_class_chain loopDoc "Loop"
/-- error: tv.class.chain.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| ClassFacts.equation (← mkAppM ``Sem.classChain #[mkConst ``loopDoc, mkStrLit "Loop"])
/-- error: tv.class.chain.open -/
#guard_msgs in
run_cmd liftTermElabM do
  withLocalDeclD `input (mkConst ``Sem.Ir.Doc) fun input => do
    discard <| PreparedClassChain.prepare input (mkStrLit "Loop")

-- A false all-result is retained alongside a nonempty ordered filter.
def candidates : List Sem.Ir.Class := [{name := "Value", kind := "final"}, foreign]
achates_tv_source candidates
achates_tv_class_predicate candidates notValueCandidate
example : candidates.all notValueCandidate = false := by
  run_tac (← getMainGoal).assign (← ClassFacts.equation
    (← mkAppM ``List.all #[mkConst ``candidates, mkConst ``notValueCandidate])).2
def candidateDoc : Sem.Ir.Doc := {classes := candidates}
achates_tv_source candidateDoc.classes
achates_tv_class_predicate candidateDoc.classes notValueCandidate
-- A failed shortcut requires the actual layout/classification facts.
-- It cannot trigger ValueGraph's legacy kernel-reduction fallback.
/-- error: tv.predicate.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| ValueGraph.buildLayout (mkConst ``candidateDoc)

def missing : List Sem.Ir.Class := [foreign]
/-- error: tv.source.unprepared -/
#guard_msgs in
achates_tv_class_predicate missing notValueCandidate
def methods : List Sem.Ir.MethodRecord := []
achates_tv_source methods
/-- error: tv.class.predicate.type -/
#guard_msgs in
achates_tv_class_predicate methods (fun _ => true)
/-- error: tv.class.predicate.kind -/
#guard_msgs in
achates_tv_class_predicate left (fun _ => doc.classes.isEmpty)

#print axioms not_plain
#print axioms no_values
#print axioms layout
#print axioms nodes
#print axioms all_nodes
#print axioms chain
#print axioms missing_chain
end AchatesProof.Tv.ClassSourceTests

namespace AchatesProof.Tv.ClassSegmentTests
open Lean Meta Elab Command

def left : List Sem.Ir.Class := [{name := "A"}, {name := "B"}]
def right : List Sem.Ir.Class := [{name := "C"}]
def classes : List Sem.Ir.Class := [left, right].flatten
def doc : Sem.Ir.Doc := {classes}

achates_tv_source left
achates_tv_source right
achates_tv_source classes
achates_tv_writer_source doc.classes
achates_tv_order_key left 0
achates_tv_order_key left 1
achates_tv_order_merge left 0 2
achates_tv_order_key right 0
achates_tv_order left
achates_tv_order right
achates_tv_order classes
achates_tv_order doc.classes
achates_tv_class_segment_slice doc 0
achates_tv_class_segment doc 0
achates_tv_class_segments doc

run_cmd liftTermElabM do
  let source ← mkAppM ``Sem.Ir.Doc.classes #[mkConst ``doc]
  let pred := mkConst ``ClassFacts.notValueCandidate
  let read := fun query => do
    let value ← withTransparency .all <| Meta.reduce query
    return (value, ← DocumentFacts.equation query value)
  let some view ← ClassSegments.view? source | throwError "missing class segment view"
  let slice ← Elab.Term.elabTerm (← `(achates_tv_class_segment_slice% doc 0)) none
  let segment ← Elab.Term.elabTerm (← `(achates_tv_class_segment% doc 0)) none
  discard <| SourcePredicate.prepare slice pred read
  discard <| SourcePredicate.prepare segment pred read
  let fact ← ClassSegments.preparePredicate source pred read
  let root ← SourcePredicate.get view.value pred
  unless root.filtered == fact.filtered do throwError "class segment filter changed its source"
  let type ← inferType view.equation
  unless ← isDefEq type (← mkEq source view.value) do throwError "class segment source equation"

end AchatesProof.Tv.ClassSegmentTests
