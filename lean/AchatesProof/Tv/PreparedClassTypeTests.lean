import AchatesProof.Tv.ClassFacts

/-! Mode-indexed closure stages, exact keys, first-match edges and symbolic
fuel. These are small library cases, not capacity or verdict fixtures. -/
namespace AchatesProof.Tv.PreparedClassTypeTests
open Lean Meta Elab Command Tactic

def a : Sem.Ir.Class := {
  name := "A", kind := "final",
  fields := [{name := "b", ty := .cls "B", isFinal := true}]}
def b : Sem.Ir.Class := {
  name := "B", kind := "final",
  fields := [{name := "a", ty := .cls "A", isFinal := true}]}
def shadow : Sem.Ir.Class := {name := "A", kind := "final"}
def good : Sem.Ir.Class := {name := "Good", kind := "final"}
def classes : List Sem.Ir.Class := [a, b, shadow, good]
def doc : Sem.Ir.Doc := {classes := classes}
def otherDoc : Sem.Ir.Doc := {classes := classes}
def aName : String := "A"
def left : List String := [aName]
def empty : List String := []
def right : List String := ["B", "A"]
def joined : List String := List.flatten [left, empty, right]
def yes : List String := joined
def no : List String := joined
def otherYes : List String := joined

-- Neither a cached negative nor a positive result may bypass registration.
run_cmd liftTermElabM do
  discard <| ClassFacts.equation (← mkAppM ``Sem.classTypeAt
    #[mkConst ``doc, mkNatLit 7, toExpr true, mkStrLit "A"])
  discard <| ClassFacts.equation (← mkAppM ``Sem.classTypeAt
    #[mkConst ``doc, mkNatLit 7, toExpr true, mkStrLit "Good"])
achates_tv_source classes
achates_tv_source doc.classes
/-- error: tv.class.type.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| ClassFacts.equation (← mkAppM ``Sem.classTypeAt
    #[mkConst ``doc, mkNatLit 7, toExpr true, mkStrLit "A"])
/-- error: tv.class.type.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| ClassFacts.equation (← mkAppM ``Sem.classTypeAt
    #[mkConst ``doc, mkNatLit 7, toExpr true, mkStrLit "Good"])

achates_tv_select classes "A"
achates_tv_select doc.classes "A"
achates_tv_select classes "B"
achates_tv_select doc.classes "B"
achates_tv_select classes "Good"
achates_tv_select doc.classes "Good"
achates_tv_select classes "Missing"
achates_tv_select doc.classes "Missing"
achates_tv_source left
achates_tv_source empty
achates_tv_source right
achates_tv_source joined
achates_tv_source yes
achates_tv_source no
achates_tv_source otherYes

/-- error: tv.class.type.closed.unprepared -/
#guard_msgs in
achates_tv_class_type_bad doc yes no true "A"
/-- error: tv.class.type.closed.unprepared -/
#guard_msgs in
achates_tv_class_type_closed doc yes no true joined
/-- error: tv.class.type.member.unprepared -/
#guard_msgs in
achates_tv_class_type_closed doc yes no true left
/-- error: tv.contains.unprepared -/
#guard_msgs in
achates_tv_class_type_field doc yes no true "A" 0

-- Both modes and both target names need their own bottom-up membership.
achates_tv_contains left "A"
achates_tv_contains empty "A"
achates_tv_contains right "A"
achates_tv_contains joined "A"
achates_tv_contains yes "A"
achates_tv_contains no "A"
achates_tv_contains left "B"
achates_tv_contains empty "B"
achates_tv_contains right "B"
achates_tv_contains joined "B"
achates_tv_contains yes "B"
achates_tv_contains no "B"
achates_tv_class_type_field doc yes no true "A" 0
achates_tv_class_type_field doc yes no true "B" 0
achates_tv_class_type_field doc yes no true "A" 0
achates_tv_class_type_closed doc yes no true left
achates_tv_class_type_closed doc yes no true empty
/-- error: tv.class.type.closed.unprepared -/
#guard_msgs in
achates_tv_class_type_closed doc yes no true joined
achates_tv_class_type_closed doc yes no true right
achates_tv_class_type_closed doc yes no true joined
achates_tv_class_type_closed doc yes no true yes
-- A true-mode closure says nothing about the false-mode dependencies.
/-- error: tv.class.type.member.unprepared -/
#guard_msgs in
achates_tv_class_type_closed doc yes no false left
/-- error: tv.class.type.closed.unprepared -/
#guard_msgs in
achates_tv_class_type_bad doc yes no true "A"
achates_tv_class_type_field doc yes no false "A" 0
achates_tv_class_type_field doc yes no false "B" 0
achates_tv_class_type_closed doc yes no false left
achates_tv_class_type_closed doc yes no false empty
achates_tv_class_type_closed doc yes no false right
achates_tv_class_type_closed doc yes no false joined
achates_tv_class_type_closed doc yes no false no
achates_tv_class_type_bad doc yes no true "A"
achates_tv_class_type_bad doc yes no false "B"
achates_tv_class_type_bad doc yes no true "A"

theorem cycle (fuel : Nat) : Sem.classTypeAt doc fuel true "A" = false := by
  run_tac do
    let fuel ← getFVarId (mkIdent `fuel)
    (← getMainGoal).assign (← ClassFacts.equation (← mkAppM ``Sem.classTypeAt
      #[mkConst ``doc, mkFVar fuel, toExpr true, mkStrLit "A"])).2
def trueMode : Bool := true
theorem aliases (fuel : Nat) : Sem.classTypeAt doc fuel trueMode aName = false := by
  run_tac do
    let fuel ← getFVarId (mkIdent `fuel)
    (← getMainGoal).assign (← ClassFacts.equation (← mkAppM ``Sem.classTypeAt
      #[mkConst ``doc, mkFVar fuel, mkConst ``trueMode, mkConst ``aName])).2
theorem own_bound : Sem.classTypeAt doc (doc.classes.length + 1) false "B" = false := by
  run_tac do
    let target ← getMainTarget
    (← getMainGoal).assign (← ClassFacts.equation target.getAppArgs[1]!).2
theorem zero : Sem.classTypeAt doc 0 false "Unprepared" = false := by
  run_tac (← getMainGoal).assign (← ClassFacts.equation
    (← mkAppM ``Sem.classTypeAt #[mkConst ``doc, mkNatLit 0, toExpr false,
      mkStrLit "Unprepared"])).2

-- Equal documents and aliases of either set keep distinct exact keys.
achates_tv_source otherDoc.classes
/-- error: tv.class.type.member.unprepared -/
#guard_msgs in
achates_tv_class_type_closed otherDoc yes no true left
/-- error: tv.class.type.member.unprepared -/
#guard_msgs in
achates_tv_class_type_closed doc otherYes no true left
/-- error: tv.class.type.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| ClassFacts.equation (← mkAppM ``Sem.classTypeAt
    #[mkConst ``otherDoc, mkNatLit 7, toExpr true, mkStrLit "A"])

achates_tv_class_type_closed doc empty empty true empty
achates_tv_class_type_closed doc empty empty false empty
/-- error: tv.class.type.outside -/
#guard_msgs in
achates_tv_class_type_bad doc empty empty true "A"
/-- error: tv.class.type.field -/
#guard_msgs in
achates_tv_class_type_field doc yes no true "A" 1
/-- error: tv.class.type.field -/
#guard_msgs in
achates_tv_class_type_field doc yes no true "Good" 0
/-- error: tv.class.type.missing -/
#guard_msgs in
achates_tv_class_type_field doc yes no true "Missing" 0
/-- error: tv.select.unprepared -/
#guard_msgs in
achates_tv_class_type_field doc yes no true "Unselected" 0
/-- error: tv.class.type.escape -/
#guard_msgs in
achates_tv_class_type_field doc empty no true "A" 0
/-- error: tv.class.type.open -/
#guard_msgs in
run_cmd liftTermElabM do
  withLocalDeclD `input (mkConst ``Sem.Ir.Doc) fun input => do
    discard <| PreparedClassType.prepareNegative input (mkConst ``yes) (mkConst ``no)
      (toExpr true) (mkStrLit "A")

-- A sealed root's dependency switches to false mode, then a plain field
-- returns to that root. This exercises a real mixed-mode component.
def r : Sem.Ir.Class := {name := "Root", kind := "abstract", «sealed» := some ["Child"]}
def c : Sem.Ir.Class := {
  name := "Child", kind := "final", super := "Root",
  fields := [{name := "r", ty := .cls "Root", isFinal := true}]}
def treeClasses : List Sem.Ir.Class := [r, c]
def treeDoc : Sem.Ir.Doc := {classes := treeClasses}
def treeYes : List String := ["Root"]
def treeNo : List String := ["Root", "Child"]
def variants : List String := ["Child"]
achates_tv_source treeClasses
achates_tv_source treeDoc.classes
achates_tv_source treeYes
achates_tv_source treeNo
achates_tv_source variants
achates_tv_select treeClasses "Root"
achates_tv_select treeDoc.classes "Root"
achates_tv_select treeClasses "Child"
achates_tv_select treeDoc.classes "Child"
achates_tv_contains variants "Child"
achates_tv_contains treeYes "Root"
achates_tv_contains treeNo "Root"
achates_tv_contains treeNo "Child"

-- These small checked metadata proofs stand for the dedicated variant
-- preparation stage. The generic edge API still requires named membership.
theorem rootSelected : Sem.findClass treeDoc "Root" = some r := rfl
theorem parent : Sem.treeRoot treeDoc "Root" = some r := rfl
theorem children : Sem.variants treeDoc "Root" = some variants := rfl
private def rootEdge (mode : Expr) : MetaM Expr := do
  let member ← SourceContains.get (mkConst ``variants) (mkStrLit "Child")
  let inside ← mkAppM ``List.mem_of_elem_eq_true #[member.equation]
  mkAppM ``ClassFacts.variant_dependency #[mkConst ``treeDoc, mode, mkStrLit "Root",
    mkConst ``r, mkConst ``r, ← mkListLit (mkConst ``String) [mkStrLit "Child"],
    mkConst ``variants, mkConst ``variants, mkStrLit "Child",
    ← DocumentFacts.equation (← mkAppM ``Sem.className #[mkStrLit "Root"]) (toExpr true),
    mkConst ``rootSelected,
    ← mkEqRefl (← mkAppM ``Sem.Ir.Class.sealed #[mkConst ``r]),
    mkConst ``parent, mkConst ``children, mkConst ``children, inside]

/-- error: tv.class.type.dependency -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| PreparedClassType.prepareMember (mkConst ``treeDoc) (mkConst ``treeYes)
    (mkConst ``treeNo) (toExpr true) (mkStrLit "Root") (toExpr true) (mkStrLit "Child")
    (← rootEdge (toExpr true))
run_cmd liftTermElabM do
  for mode in [true, false] do
    discard <| PreparedClassType.prepareMember (mkConst ``treeDoc) (mkConst ``treeYes)
      (mkConst ``treeNo) (toExpr mode) (mkStrLit "Root") (toExpr false) (mkStrLit "Child")
      (← rootEdge (toExpr mode))
achates_tv_class_type_field treeDoc treeYes treeNo false "Child" 0
achates_tv_class_type_closed treeDoc treeYes treeNo true treeYes
achates_tv_class_type_closed treeDoc treeYes treeNo false treeNo
achates_tv_class_type_bad treeDoc treeYes treeNo true "Root"
achates_tv_class_type_bad treeDoc treeYes treeNo false "Child"
theorem mixed_mode (fuel : Nat) : Sem.classTypeAt treeDoc fuel true "Root" = false := by
  run_tac do
    let fuel ← getFVarId (mkIdent `fuel)
    (← getMainGoal).assign (← ClassFacts.equation (← mkAppM ``Sem.classTypeAt
      #[mkConst ``treeDoc, mkFVar fuel, toExpr true, mkStrLit "Root"])).2

#print axioms cycle
#print axioms aliases
#print axioms own_bound
#print axioms zero
#print axioms mixed_mode
end AchatesProof.Tv.PreparedClassTypeTests
