import AchatesProof.Tv.ClassFacts
import AchatesProof.Tv.PreparedVariantCycles

/-! Small completion cases check ordered trees, explicit cycles, first-match
selection, exact keys and missing prerequisites. Capacity probes stay in build/. -/
namespace AchatesProof.Tv.PreparedTreeTests
open Lean Meta Elab Command Tactic

def direct : List String := ["λLeaf"]
def empty : List String := []
def middle : List String := ["Mid"]
def permitted : List String := List.flatten [direct, empty, middle, direct]
def midChildren : List String := ["Zed"]
def brokenChildren : List String := ["Missing"]
def root : Sem.Ir.Class := {name := "Root", kind := "abstract", «sealed» := some permitted}
def leaf : Sem.Ir.Class := {name := "λLeaf", kind := "final", super := "Root"}
def mid : Sem.Ir.Class := {name := "Mid", kind := "abstract", super := "Root", «sealed» := some midChildren}
def zed : Sem.Ir.Class := {name := "Zed", kind := "final", super := "Mid"}
def shadow : Sem.Ir.Class := {name := "Root", kind := "final"}
def record : Sem.Ir.Class := {name := "Rec", kind := "final", super := "java.lang.Record"}
def broken : Sem.Ir.Class := {name := "Broken", kind := "abstract", «sealed» := some brokenChildren}
def openClass : Sem.Ir.Class := {name := "Open", kind := "class"}
def classes : List Sem.Ir.Class := [root, leaf, mid, zed, shadow, record, broken, openClass]
def doc : Sem.Ir.Doc := {classes := classes}
def other : Sem.Ir.Doc := {classes := classes}
def rootName : String := "Root"

elab "prepared_tree_eq" : tactic => withMainContext do
  let goal ← getMainGoal
  let some (_, left, right) := (← goal.getType).eq? | throwError "expected equality"
  goal.assign (← ClassFacts.eq left right)
  replaceMainGoal []

-- Warm both legacy caches. Registration must still require preparation.
run_cmd liftTermElabM do
  discard <| ClassFacts.equation (← mkAppM ``Sem.treeRoot #[mkConst ``doc, mkStrLit "Zed"])
  discard <| ClassFacts.equation (← mkAppM ``Sem.variants #[mkConst ``doc, mkStrLit "λLeaf"])
achates_tv_source classes
achates_tv_source doc.classes
run_cmd liftTermElabM do
  for name in ["Root", "λLeaf", "Mid", "Zed", "Rec", "Broken", "Open", "Missing"] do
    let p ← SourceSelect.predicate (mkConst ``Sem.Ir.Class) (mkStrLit name)
    discard <| SourceSelect.prepare (mkConst ``classes) p
    discard <| SourceSelect.prepare (← mkAppM ``Sem.Ir.Doc.classes #[mkConst ``doc]) p

/-- error: tv.class.root.unprepared -/
#guard_msgs in
example : Sem.treeRoot doc "Zed" = some root := by prepared_tree_eq
/-- error: tv.class.variants.unprepared -/
#guard_msgs in
example : Sem.variants doc "Root" = some ["λLeaf", "Zed", "λLeaf"] := by prepared_tree_eq
/-- error: tv.class.chain.unprepared -/
#guard_msgs in
achates_tv_class_last doc "Root"
achates_tv_class_chain doc "java.lang.Object"
achates_tv_class_chain doc "java.lang.Record"
achates_tv_class_chain doc "Root"
achates_tv_class_chain doc "Mid"
achates_tv_class_chain doc "λLeaf"
achates_tv_class_chain doc "Zed"
achates_tv_class_chain doc "Rec"
achates_tv_class_chain doc "Missing"
/-- error: tv.class.last.unprepared -/
#guard_msgs in
achates_tv_class_last doc "Root"
achates_tv_class_last doc "java.lang.Object"
achates_tv_class_last doc "java.lang.Record"
achates_tv_class_last doc "Root"
achates_tv_class_last doc "Mid"
achates_tv_class_last doc "λLeaf"
achates_tv_class_last doc "Zed"
achates_tv_class_last doc "Rec"
achates_tv_class_last doc "Missing"
/-- error: tv.source.unprepared -/
#guard_msgs in
achates_tv_tree_root other "Root"
achates_tv_tree_root doc "Root"
achates_tv_tree_root doc "Mid"
achates_tv_tree_root doc "λLeaf"
achates_tv_tree_root doc "Zed"
achates_tv_tree_root doc "Rec"
achates_tv_tree_root doc "Missing"
achates_tv_tree_root doc "java.lang.Object"

theorem root_below_object : Sem.treeRoot doc "Zed" = some root := by prepared_tree_eq
theorem record_is_not_root : Sem.treeRoot doc "Rec" = none := by prepared_tree_eq
theorem missing : Sem.treeRoot doc "Missing" = none := by prepared_tree_eq
theorem empty_root : Sem.treeRoot doc "java.lang.Object" = none := by prepared_tree_eq
theorem alias : Sem.treeRoot doc rootName = some root := by prepared_tree_eq

achates_tv_source direct
achates_tv_source empty
achates_tv_source middle
achates_tv_source permitted
achates_tv_source midChildren
achates_tv_source brokenChildren
/-- error: tv.class.variants.children.unprepared -/
#guard_msgs in
achates_tv_variants doc "Root"
/-- error: tv.class.variants.children.unprepared -/
#guard_msgs in
achates_tv_variants_children doc permitted
/-- error: tv.class.variants.unprepared -/
#guard_msgs in
achates_tv_variants_children doc direct
achates_tv_variants doc "λLeaf"
achates_tv_variants doc "Zed"
achates_tv_variants doc "Open"
achates_tv_variants doc "Missing"
achates_tv_variants_children doc direct
achates_tv_variants_children doc empty
achates_tv_variants_children doc midChildren
achates_tv_variants doc "Mid"
achates_tv_variants_children doc middle
achates_tv_variants_children doc permitted
achates_tv_variants_children doc brokenChildren
achates_tv_variants doc "Root"
achates_tv_variants doc "Broken"

theorem depth_first_duplicates : Sem.variants doc "Root" = some ["λLeaf", "Zed", "λLeaf"] := by
  prepared_tree_eq
theorem negative : Sem.variants doc "Broken" = none := by prepared_tree_eq
theorem nonfinal : Sem.variants doc "Open" = none := by prepared_tree_eq

/-- error: tv.class.variants.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| PreparedVariants.get (mkConst ``other) (mkStrLit "Root")
/-- error: tv.class.fuel.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  withLocalDeclD `fuel (mkConst ``Nat) fun fuel => do
    discard <| ClassFacts.equation (← mkAppM ``Sem.variants.go
      #[mkConst ``doc, fuel, mkStrLit "Root"])

/-- error: tv.class.fuel.bound -/
#guard_msgs in
example : Sem.variants.go doc 1 "Root" = some ["λLeaf", "Zed", "λLeaf"] := by
  prepared_tree_eq

theorem document_bound : Sem.variants.go doc (doc.classes.length + 1) "Root" =
    some ["λLeaf", "Zed", "λLeaf"] := by prepared_tree_eq
theorem explicit_bound : Sem.variants.go doc 10 "Root" = some ["λLeaf", "Zed", "λLeaf"] := by
  prepared_tree_eq

namespace WriterPermits
def doc : Sem.Ir.Doc := {classes := [
  {name := "Root", kind := "abstract", «sealed» := some ["Mid", "Leaf"]},
  {name := "Leaf", kind := "final", super := "Root"},
  {name := "Mid", kind := "abstract", super := "Root", «sealed» := some ["Zed"]},
  {name := "Zed", kind := "final", super := "Mid"}]}
achates_tv_writer_source doc.classes
achates_tv_select doc.classes "Root"
achates_tv_select doc.classes "Mid"
achates_tv_select doc.classes "Leaf"
achates_tv_select doc.classes "Zed"
achates_tv_variants doc "Leaf"
achates_tv_variants doc "Zed"
achates_tv_permits_begin doc "Mid"
achates_tv_permits_visit doc "Mid" 0 "Zed"
achates_tv_permits_end doc "Mid" 1
achates_tv_permits_finish doc "Mid" 0 "Zed"
achates_tv_variants doc "Mid"
achates_tv_permits_begin doc "Root"
/-- error: tv.class.variants.permit.name -/
#guard_msgs in
achates_tv_permits_visit doc "Root" 0 "Leaf"
/-- error: tv.class.variants.permit.nil -/
#guard_msgs in
achates_tv_permits_end doc "Root" 0
achates_tv_permits_visit doc "Root" 0 "Mid"
achates_tv_permits_visit doc "Root" 1 "Leaf"
achates_tv_permits_end doc "Root" 2
achates_tv_permits_finish doc "Root" 1 "Leaf"
achates_tv_permits_finish doc "Root" 0 "Mid"
achates_tv_variants doc "Root"
achates_tv_class_chain doc "java.lang.Object"
achates_tv_class_chain doc "Root"
achates_tv_class_chain doc "Mid"
achates_tv_class_chain doc "Zed"
achates_tv_contains (achates_tv_variant_values% doc "Leaf") "Zed"
achates_tv_contains (achates_tv_variant_values% doc "Zed") "Zed"
achates_tv_contains (achates_tv_permit_values% doc "Mid" 1) "Zed"
achates_tv_contains (achates_tv_permit_values% doc "Mid" 0) "Zed"
achates_tv_contains (achates_tv_permit_values% doc "Root" 2) "Zed"
achates_tv_contains (achates_tv_permit_values% doc "Root" 1) "Zed"
achates_tv_contains (achates_tv_permit_values% doc "Root" 0) "Zed"
achates_tv_variant_parent doc "java.lang.Object" "Zed"
achates_tv_variant_parent doc "Root" "Zed"
achates_tv_variant_parent doc "Mid" "Zed"
achates_tv_variant_selected doc "Zed"
achates_tv_source doc.classes
theorem writer_order : Sem.variants doc "Root" = some ["Zed", "Leaf"] := by prepared_tree_eq
theorem writer_eligibility : Sem.variantClass doc {name := "Zed", kind := "final", super := "Mid"} =
    true := by prepared_tree_eq
#print axioms writer_order
#print axioms writer_eligibility
end WriterPermits

def yesNames : List String := ["Root"]
def noNames : List String := ["λLeaf"]
achates_tv_source yesNames
achates_tv_source noNames
achates_tv_contains noNames "λLeaf"
/-- error: tv.contains.unprepared -/
#guard_msgs in
achates_tv_class_type_variant doc yesNames noNames true "Root" "λLeaf"
run_cmd liftTermElabM do
  let fact ← PreparedVariants.get (mkConst ``doc) (mkStrLit "Root")
  let rec prepare (source : Expr) : MetaM Unit := do
    let node ← Source.get source
    match node.shape with
    | .leaf _ => pure ()
    | .link child => prepare child
    | .join children => for child in children do prepare child
    discard <| SourceContains.prepare source (mkStrLit "λLeaf")
  prepare fact.value.appArg!
achates_tv_class_type_variant doc yesNames noNames true "Root" "λLeaf"
achates_tv_class_type_closed doc yesNames noNames true yesNames

theorem prepared_variant_edge : PreparedClassType.Closed doc yesNames noNames true yesNames := by
  run_tac
    (← getMainGoal).assign (← PreparedClassType.getClosed (mkConst ``doc)
      (mkConst ``yesNames) (mkConst ``noNames) (toExpr true) (mkConst ``yesNames))

-- Both a missing name and an actual sealed cycle yield no variants.
def xs : List String := ["Y"]
def ys : List String := ["X"]
def cx : Sem.Ir.Class := {name := "X", kind := "abstract", «sealed» := some xs, super := "X"}
def cy : Sem.Ir.Class := {name := "Y", kind := "abstract", «sealed» := some ys}
def cycleClasses : List Sem.Ir.Class := [cx, cy]
def cycleDoc : Sem.Ir.Doc := {classes := cycleClasses}
def badLeft : List String := ["X"]
def badRight : List String := ["Y", "X"]
def bad : List String := List.flatten [badLeft, empty, badRight]
achates_tv_source cycleClasses
achates_tv_source cycleDoc.classes
achates_tv_source xs
achates_tv_source ys
achates_tv_source badLeft
achates_tv_source badRight
achates_tv_source bad
run_cmd liftTermElabM do
  for name in ["X", "Y"] do
    let p ← SourceSelect.predicate (mkConst ``Sem.Ir.Class) (mkStrLit name)
    discard <| SourceSelect.prepare (mkConst ``cycleClasses) p
    discard <| SourceSelect.prepare (← mkAppM ``Sem.Ir.Doc.classes #[mkConst ``cycleDoc]) p
/-- error: tv.class.variants.bad.closed.unprepared -/
#guard_msgs in
achates_tv_variants_bad cycleDoc bad "X"
/-- error: tv.class.variants.bad.member.unprepared -/
#guard_msgs in
achates_tv_variants_bad_closed cycleDoc bad badLeft
/-- error: tv.contains.unprepared -/
#guard_msgs in
achates_tv_variants_bad_member cycleDoc bad "X" "Y"
run_cmd liftTermElabM do
  for name in ["X", "Y"] do
    for source in [mkConst ``badLeft, mkConst ``empty, mkConst ``badRight, mkConst ``bad] do
      discard <| SourceContains.prepare source (mkStrLit name)
achates_tv_contains xs "Y"
achates_tv_contains ys "X"
achates_tv_variants_bad_member cycleDoc bad "X" "Y"
achates_tv_variants_bad_member cycleDoc bad "Y" "X"
achates_tv_variants_bad_closed cycleDoc bad badLeft
achates_tv_variants_bad_closed cycleDoc bad empty
achates_tv_variants_bad_closed cycleDoc bad badRight
achates_tv_variants_bad_closed cycleDoc bad bad
achates_tv_variants_bad cycleDoc bad "X"
achates_tv_variants_bad cycleDoc bad "Y"
theorem symbolic_cycle (fuel : Nat) : Sem.variants.go cycleDoc fuel "X" = none := by
  run_tac
    let goal ← getMainGoal
    let some (_, left, _) := (← goal.getType).eq? | throwError "expected equality"
    goal.assign (← ClassFacts.equation left).2

theorem sealed_cycle : Sem.variants cycleDoc "X" = none := by prepared_tree_eq

-- Negative ancestry is consumed as a fact, not traversed by the root command.
def badChain : List String := ["X"]
achates_tv_source badChain
achates_tv_contains badChain "X"
achates_tv_class_bad_member cycleDoc badChain "X"
achates_tv_class_bad_closed cycleDoc badChain badChain
achates_tv_class_chain_bad cycleDoc badChain "X"
achates_tv_class_last cycleDoc "X"
achates_tv_tree_root cycleDoc "X"
theorem ancestor_cycle : Sem.treeRoot cycleDoc "X" = none := by prepared_tree_eq

#print axioms root_below_object
#print axioms record_is_not_root
#print axioms missing
#print axioms empty_root
#print axioms alias
#print axioms depth_first_duplicates
#print axioms negative
#print axioms nonfinal
#print axioms document_bound
#print axioms explicit_bound
#print axioms symbolic_cycle
#print axioms prepared_variant_edge
#print axioms sealed_cycle
#print axioms ancestor_cycle
end AchatesProof.Tv.PreparedTreeTests
