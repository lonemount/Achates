import AchatesProof.Tv.PreparedValueLayout
import AchatesProof.Tv.PreparedPositiveType
import AchatesProof.Tv.ValueGraph

namespace AchatesProof.Tv.PreparedValueLayoutTests
open Lean Meta Elab Command Tactic

def atom : Sem.Ir.Class := {
  name := "Atom", kind := "final", fields := [{name := "i", ty := .I, isFinal := true}]}
def box : Sem.Ir.Class := {
  name := "Box", kind := "final", fields := [{name := "v", ty := .cls "Atom", isFinal := true}]}
def mutable : Sem.Ir.Class := {
  name := "Mutable", kind := "final", fields := [{name := "a", ty := .arr .I}]}
def left : List Sem.Ir.Class := [atom, box]
def right : List Sem.Ir.Class := [mutable, box]
def classes : List Sem.Ir.Class := [left, right].flatten
def doc : Sem.Ir.Doc := {classes := classes}

elab "prepared_value_eq" : tactic => withMainContext do
  let goal ← getMainGoal
  let some (_, left, right) := (← goal.getType).eq? | throwError "expected equality"
  let (value, checked) ← ClassFacts.equation left
  goal.assign (← mkEqTrans checked (← DocumentFacts.equation value right))
  replaceMainGoal []

-- Warm the whole-query and per-class legacy caches before registration.
example : Sem.Tv.noValueClassesGuarded doc = false := by prepared_value_eq
example : Sem.Tv.valueLayoutGuarded doc = true := by prepared_value_eq
example : Sem.Tv.valueClassGuarded doc "Atom" = true := by prepared_value_eq
achates_tv_source left
achates_tv_source right
achates_tv_source classes
achates_tv_source doc.classes
run_cmd liftTermElabM do
  for name in ["Atom", "Box", "Mutable", "java.lang.Object"] do
    let p ← SourceSelect.predicate (mkConst ``Sem.Ir.Class) (mkStrLit name)
    for source in [mkConst ``left, mkConst ``right, mkConst ``classes,
        ← mkAppM ``Sem.Ir.Doc.classes #[mkConst ``doc]] do
      discard <| SourceSelect.prepare source p
    let p := mkApp (mkConst ``PreparedClassWords.superPredicate) (mkStrLit name)
    for source in [mkConst ``left, mkConst ``right, mkConst ``classes,
        ← mkAppM ``Sem.Ir.Doc.classes #[mkConst ``doc]] do
      discard <| SourceAny.prepare source p

/-- error: tv.predicate.unprepared -/
#guard_msgs in
example : Sem.Tv.valueLayoutGuarded doc = true := by prepared_value_eq
/-- error: tv.class.type.unprepared -/
#guard_msgs in
example : Sem.Tv.valueClassGuarded doc "Atom" = true := by prepared_value_eq
achates_tv_class_type_plain doc true "Atom"
achates_tv_class_type_plain doc true "Box"
achates_tv_class_type_plain doc true "Mutable"
achates_tv_class_chain doc "java.lang.Object"
achates_tv_class_chain doc "Atom"
achates_tv_class_chain doc "Box"
achates_tv_class_chain doc "Mutable"
achates_tv_class_node_index doc "java.lang.Object"
achates_tv_class_node_index doc "Atom"
achates_tv_class_node_index doc "Box"
achates_tv_class_node_index doc "Mutable"
achates_tv_class_fields doc "java.lang.Object"
achates_tv_class_fields doc "Atom"
achates_tv_class_fields doc "Box"
achates_tv_class_fields doc "Mutable"

achates_tv_class_predicate left (Sem.Tv.noValueRow doc)
achates_tv_class_predicate right (Sem.Tv.noValueRow doc)
/-- error: tv.predicate.unprepared -/
#guard_msgs in
example : Sem.Tv.noValueClassesGuarded doc = false := by prepared_value_eq
achates_tv_class_predicate classes (Sem.Tv.noValueRow doc)
achates_tv_class_predicate doc.classes (Sem.Tv.noValueRow doc)
theorem some_values : Sem.Tv.noValueClassesGuarded doc = false := by prepared_value_eq

achates_tv_class_predicate left (Sem.Tv.fieldTargetRow doc "Atom")
achates_tv_class_predicate right (Sem.Tv.fieldTargetRow doc "Atom")
achates_tv_class_predicate classes (Sem.Tv.fieldTargetRow doc "Atom")
/-- error: tv.predicate.unprepared -/
#guard_msgs in
example : Sem.Tv.valueFieldClosedGuarded doc (.cls "Atom") = true := by prepared_value_eq
achates_tv_class_predicate doc.classes (Sem.Tv.fieldTargetRow doc "Atom")
theorem field_closed : Sem.Tv.valueFieldClosedGuarded doc (.cls "Atom") = true := by prepared_value_eq
/-- error: tv.value.field.open -/
#guard_msgs in
example (ty : Sem.Ty) : Sem.Tv.valueFieldClosedGuarded doc ty = true := by prepared_value_eq

/-- error: tv.predicate.unprepared -/
#guard_msgs in
achates_tv_value_fields doc "Atom"
achates_tv_value_fields doc "java.lang.Object"
achates_tv_value_fields doc "Atom"
achates_tv_value_fields doc "Box"
achates_tv_value_fields doc "Mutable"
achates_tv_class_predicate left (Sem.Tv.layoutRow doc)
achates_tv_class_predicate right (Sem.Tv.layoutRow doc)
achates_tv_class_predicate classes (Sem.Tv.layoutRow doc)
achates_tv_class_predicate doc.classes (Sem.Tv.layoutRow doc)
theorem layout : Sem.Tv.valueLayoutGuarded doc = true := by prepared_value_eq
run_cmd liftTermElabM do
  let doc := mkConst ``doc
  let (value, proof) ← ValueGraph.noValuesEquation doc
  unless value.isConstOf ``Bool.false do throwError "no-values bridge changed"
  discard <| DocumentFacts.proof proof
  let some proof ← ValueGraph.layout? doc | throwError "positive layout bridge refused"
  discard <| DocumentFacts.proof proof

-- A mutable dynamic subclass falsifies reference-field closure. Its
-- immutable target still passes its own independent class-type check.
namespace Bad
def child : Sem.Ir.Class := {
  name := "Bad", super := "Atom", fields := [{name := "m", ty := .I}]}
def classes : List Sem.Ir.Class := [atom, box, child]
def doc : Sem.Ir.Doc := {classes := classes}
achates_tv_source classes
achates_tv_source doc.classes
run_cmd liftTermElabM do
  for name in ["Atom", "Box", "Bad", "java.lang.Object"] do
    let p ← SourceSelect.predicate (mkConst ``Sem.Ir.Class) (mkStrLit name)
    for source in [mkConst ``classes, ← mkAppM ``Sem.Ir.Doc.classes #[mkConst ``doc]] do
      discard <| SourceSelect.prepare source p
    let p := mkApp (mkConst ``PreparedClassWords.superPredicate) (mkStrLit name)
    for source in [mkConst ``classes, ← mkAppM ``Sem.Ir.Doc.classes #[mkConst ``doc]] do
      discard <| SourceAny.prepare source p
achates_tv_class_type_plain doc true "Atom"
achates_tv_class_type_plain doc true "Box"
achates_tv_class_chain doc "java.lang.Object"
achates_tv_class_chain doc "Atom"
achates_tv_class_chain doc "Box"
achates_tv_class_chain doc "Bad"
achates_tv_class_node_member doc "java.lang.Object" "Atom"
achates_tv_class_node_member doc "Atom" "Atom"
achates_tv_class_node_member doc "Box" "Atom"
achates_tv_class_node_member doc "Bad" "Atom"
achates_tv_subclass doc "Atom" "Atom"
achates_tv_subclass doc "Box" "Atom"
achates_tv_subclass doc "Bad" "Atom"
-- This class is record-locally ineligible, so its guarded value is false
-- without asking for another whole-document classification.
achates_tv_class_predicate classes (Sem.Tv.fieldTargetRow doc "Atom")
achates_tv_class_predicate doc.classes (Sem.Tv.fieldTargetRow doc "Atom")
theorem not_closed : Sem.Tv.valueFieldClosedGuarded doc (.cls "Atom") = false := by prepared_value_eq
achates_tv_class_fields doc "java.lang.Object"
achates_tv_class_fields doc "Atom"
achates_tv_class_fields doc "Box"
achates_tv_value_fields doc "java.lang.Object"
achates_tv_value_fields doc "Atom"
achates_tv_value_fields doc "Box"
achates_tv_class_predicate classes (Sem.Tv.layoutRow doc)
achates_tv_class_predicate doc.classes (Sem.Tv.layoutRow doc)
theorem bad_layout : Sem.Tv.valueLayoutGuarded doc = false := by prepared_value_eq
run_cmd liftTermElabM do
  unless (← ValueGraph.layout? (mkConst ``doc)).isNone do throwError "bad layout admitted"
#print axioms not_closed
#print axioms bad_layout
end Bad

namespace Targets
def iface : Sem.Ir.Class := {
  name := "Iface", kind := "interface", fields := [{name := "m", ty := .I}]}
def base : Sem.Ir.Class := {name := "Base", kind := "class"}
def child : Sem.Ir.Class := {name := "Child", super := "Base", kind := "final"}
def classes : List Sem.Ir.Class := [base, child, iface]
def doc : Sem.Ir.Doc := {classes := classes}
achates_tv_source classes
achates_tv_source doc.classes
achates_tv_select classes "Iface"
achates_tv_select doc.classes "Iface"
achates_tv_select classes "Absent"
achates_tv_select doc.classes "Absent"
achates_tv_select classes "Base"
achates_tv_select doc.classes "Base"
achates_tv_class_chain doc "java.lang.Object"
achates_tv_class_chain doc "Iface"
achates_tv_class_chain doc "Base"
achates_tv_class_node_member doc "java.lang.Object" "Iface"
achates_tv_class_node_member doc "Iface" "Iface"
achates_tv_class_node_member doc "java.lang.Object" "Base"
achates_tv_class_node_member doc "Base" "Base"
achates_tv_subclass doc "Iface" "Iface"
achates_tv_subclass doc "Iface" "Absent"
achates_tv_subclass doc "Base" "Base"
achates_tv_super_slice classes 0
achates_tv_super_index classes
achates_tv_super_index doc.classes
achates_tv_variant_class doc base
achates_tv_class_type_plain doc true "Base"
achates_tv_field_target doc "Iface"
achates_tv_field_target doc "Absent"
achates_tv_field_target doc "Base"
theorem interface_target : Sem.Tv.valueFieldClosedGuarded doc (.cls "Iface") = false := by
  prepared_value_eq
-- Preserve the definition's vacuous check for an absent target; callers'
-- other type premises decide whether such a document is admissible.
theorem absent_target : Sem.Tv.valueFieldClosedGuarded doc (.cls "Absent") = true := by
  prepared_value_eq
theorem open_target : Sem.Tv.valueFieldClosedGuarded doc (.cls "Base") = false := by
  prepared_value_eq
#print axioms interface_target
#print axioms absent_target
#print axioms open_target
end Targets

#print axioms some_values
#print axioms field_closed
#print axioms layout
end AchatesProof.Tv.PreparedValueLayoutTests
