import AchatesProof.Tv.ClassFacts
import AchatesProof.Tv.ReachedRows

/-! Completed, incomplete and cyclic ancestry; inherited order and keys.
Every production dependency is prepared by the actual commands. -/
namespace AchatesProof.Tv.PreparedSubclassTests
open Lean Meta Elab Command Tactic

elab "prepared_ancestry_eq" : tactic => withMainContext do
  let goal ← getMainGoal
  let some (_, left, right) := (← goal.getType).eq? | throwError "expected equality"
  let (value, checked) ← ClassFacts.equation left
  goal.assign (← mkEqTrans checked (← DocumentFacts.equation value right))
  replaceMainGoal []

def root : Sem.Ir.Class := {name := "λRoot", fields := [{name := "x", ty := .I}]}
def child : Sem.Ir.Class := {
  name := "Child", super := "λRoot",
  fields := [{name := "x", ty := .J}, {name := "x", ty := .Z}]}
def shadow : Sem.Ir.Class := {name := "Child", super := "Missing"}
def grandchild : Sem.Ir.Class := {name := "Grandchild", super := "Child"}
def orphan : Sem.Ir.Class := {name := "Orphan", super := "Missing"}
def descendant : Sem.Ir.Class := {name := "Desc", super := "Orphan"}
def a : Sem.Ir.Class := {name := "A", super := "B"}
def b : Sem.Ir.Class := {name := "B", super := "A"}
def recRoot : Sem.Ir.Class := {name := "Rec", super := "java.lang.Record"}
-- A root record makes the complete-chain versus prefix distinction visible.
def object : Sem.Ir.Class := {name := "java.lang.Object"}
def left : List Sem.Ir.Class := [root, child, shadow, orphan]
def right : List Sem.Ir.Class := [grandchild, descendant, a, b, recRoot, object]
def classes : List Sem.Ir.Class := [left, right].flatten
def doc : Sem.Ir.Doc := {classes := classes}

-- Legacy cache entries cannot discharge registered queries.
example : Sem.subclass doc "Child" "λRoot" = some true := by prepared_ancestry_eq
example : Sem.fieldsOf doc "Child" = some [
    (("Child", "x"), {name := "x", ty := .J}),
    (("Child", "x"), {name := "x", ty := .Z}),
    (("λRoot", "x"), {name := "x", ty := .I})] := by prepared_ancestry_eq

achates_tv_source left
achates_tv_source right
achates_tv_source classes
achates_tv_source doc.classes
run_cmd liftTermElabM do
  for name in ["java.lang.Object", "java.lang.Record", "λRoot", "Child", "Grandchild", "Orphan",
      "Desc", "A", "B", "Rec", "Missing"] do
    let p ← SourceSelect.predicate (mkConst ``Sem.Ir.Class) (mkStrLit name)
    for source in [mkConst ``left, mkConst ``right, mkConst ``classes,
        ← mkAppM ``Sem.Ir.Doc.classes #[mkConst ``doc]] do
      discard <| SourceSelect.prepare source p

/-- error: tv.subclass.unprepared -/
#guard_msgs in
example : Sem.subclass doc "Child" "λRoot" = some true := by prepared_ancestry_eq
/-- error: tv.class.fields.unprepared -/
#guard_msgs in
example : Sem.fieldsOf doc "Child" = none := by prepared_ancestry_eq
/-- error: tv.class.chain.unprepared -/
#guard_msgs in
achates_tv_class_fields doc "Child"
achates_tv_class_chain doc "java.lang.Object"
achates_tv_class_chain doc "java.lang.Record"
achates_tv_class_chain doc "λRoot"
achates_tv_class_chain doc "Child"
achates_tv_class_chain doc "Grandchild"
achates_tv_class_chain doc "Missing"
achates_tv_class_chain doc "Orphan"
achates_tv_class_chain doc "Desc"
achates_tv_class_chain doc "Rec"

/-- error: tv.subclass.unprepared -/
#guard_msgs in
example : Sem.subclass doc "Grandchild" "λRoot" = some true := by prepared_ancestry_eq
achates_tv_class_node_index doc "java.lang.Object"
achates_tv_class_node_index doc "λRoot"
achates_tv_class_node_index doc "Child"
achates_tv_class_node_index doc "Grandchild"
example : Sem.subclass doc "λRoot" "λRoot" = some true := by prepared_ancestry_eq
theorem complete_chain : Sem.subclass doc "Child" "λRoot" = some true := by prepared_ancestry_eq
example : Sem.subclass doc "Grandchild" "λRoot" = some true := by prepared_ancestry_eq

/-- error: tv.class.fields.unprepared -/
#guard_msgs in
achates_tv_class_fields doc "Child"
achates_tv_class_fields doc "java.lang.Object"
achates_tv_class_fields doc "java.lang.Record"
achates_tv_class_fields doc "λRoot"
achates_tv_class_fields doc "Child"
achates_tv_class_fields doc "Orphan"
achates_tv_class_fields doc "Rec"
theorem inherited : Sem.fieldsOf doc "Child" = some [
    (("Child", "x"), {name := "x", ty := .J}),
    (("Child", "x"), {name := "x", ty := .Z}),
    (("λRoot", "x"), {name := "x", ty := .I})] := by prepared_ancestry_eq
theorem unknown_fields : Sem.fieldsOf doc "Orphan" = none := by prepared_ancestry_eq
theorem record_fields : Sem.fieldsOf doc "Rec" = some [] := by prepared_ancestry_eq
run_cmd liftTermElabM do
  let f ← PreparedFields.get (mkConst ``doc) (mkStrLit "Child")
  let source ← Source.get f.value.appArg!
  let .join parts := source.shape | throwError "inherited source flattened"
  unless parts.size == 2 && source.size == 3 do throwError "field order/count changed"

-- A prefix succeeds at a known class before the missing ancestor.
/-- error: tv.subclass.prefix.unprepared -/
#guard_msgs in
achates_tv_subclass doc "Desc" "Orphan"
achates_tv_subclass_index doc "Missing"
achates_tv_subclass_index doc "Orphan"
achates_tv_subclass_index doc "Desc"
theorem known_prefix : Sem.subclass doc "Desc" "Orphan" = some true := by prepared_ancestry_eq
theorem unknown_prefix : Sem.subclass doc "Orphan" "λRoot" = none := by prepared_ancestry_eq
theorem missing_target : Sem.subclass doc "Child" "Missing" = none := by prepared_ancestry_eq

-- Complete chains exclude Object/Record even if a target record exists;
-- the standalone prefix checks name equality before the root branch.
achates_tv_subclass_index doc "java.lang.Object"
achates_tv_subclass_index doc "java.lang.Record"
theorem complete_root : Sem.subclass doc "java.lang.Object" "java.lang.Object" = some false := by
  prepared_ancestry_eq
theorem equal_root : Sem.subclassPrefix doc "java.lang.Object" 1 "java.lang.Object" = some true := by
  prepared_ancestry_eq
theorem unequal_root : Sem.subclassPrefix doc "λRoot" 1 "java.lang.Record" = some false := by
  prepared_ancestry_eq
theorem zero_fuel : Sem.subclassPrefix doc "A" 0 "A" = none := by prepared_ancestry_eq

achates_tv_active_leaf "cycle:a" ["A"]
achates_tv_active_leaf "cycle:b" ["B"]
achates_tv_active_join "cycle" ["cycle:a", "cycle:b"]
achates_tv_order_key (achates_tv_active% "cycle:a") 0
achates_tv_order_key (achates_tv_active% "cycle:b") 0
achates_tv_order (achates_tv_active% "cycle:a")
achates_tv_order (achates_tv_active% "cycle:b")
achates_tv_order (achates_tv_active% "cycle")
achates_tv_reached_member (achates_tv_active% "cycle") "A"
achates_tv_reached_member (achates_tv_active% "cycle") "B"
local notation "bad" => achates_tv_active% "cycle"
achates_tv_contains (achates_tv_active% "cycle:a") "λRoot"
achates_tv_contains (achates_tv_active% "cycle:b") "λRoot"
achates_tv_contains bad "λRoot"
achates_tv_class_bad_member doc bad "A"
achates_tv_class_bad_member doc bad "B"
achates_tv_class_bad_closed doc bad (achates_tv_active% "cycle:a")
achates_tv_class_bad_closed doc bad (achates_tv_active% "cycle:b")
achates_tv_class_bad_closed doc bad bad
achates_tv_class_chain_bad doc bad "A"
achates_tv_class_chain_bad doc bad "B"
/-- error: tv.subclass.prefix.target.inside -/
#guard_msgs in
achates_tv_subclass_prefix_bad doc bad "A" "B"
achates_tv_subclass_ring_edge doc "B" "A"
achates_tv_subclass_ring_edge doc "A" "A"
achates_tv_subclass_ring_index doc "A" "A"
achates_tv_subclass_ring_index doc "B" "A"
theorem excluded_cycle (fuel : Nat) : Sem.subclassPrefix doc "λRoot" fuel "A" = none := by
  prepared_ancestry_eq
theorem unknown_cycle : Sem.subclass doc "A" "λRoot" = none := by prepared_ancestry_eq
theorem reached_in_cycle : Sem.subclass doc "A" "B" = some true := by prepared_ancestry_eq
example : Sem.subclass doc "B" "A" = some true := by prepared_ancestry_eq

/-- error: tv.class.fuel.unprepared -/
#guard_msgs in
example (fuel : Nat) : Sem.subclassPrefix doc "B" fuel "A" = some true := by prepared_ancestry_eq
/-- error: tv.class.fuel.bound -/
#guard_msgs in
example : Sem.subclassPrefix doc "B" 1 "A" = some true := by prepared_ancestry_eq
achates_tv_class_fields doc "A"
theorem cycle_fields : Sem.fieldsOf doc "A" = none := by prepared_ancestry_eq

#print axioms complete_chain
#print axioms inherited
#print axioms unknown_fields
#print axioms record_fields
#print axioms known_prefix
#print axioms unknown_prefix
#print axioms missing_target
#print axioms complete_root
#print axioms equal_root
#print axioms unequal_root
#print axioms zero_fuel
#print axioms excluded_cycle
#print axioms unknown_cycle
#print axioms reached_in_cycle
#print axioms cycle_fields
end AchatesProof.Tv.PreparedSubclassTests
