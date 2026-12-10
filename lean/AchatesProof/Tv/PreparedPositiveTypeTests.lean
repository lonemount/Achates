import AchatesProof.Tv.PreparedTreeType

/-! Stable typing depth, both modes, immutable/owned fields, inherited
variants, first-match shadowing and exact preparation keys. -/
namespace AchatesProof.Tv.PreparedPositiveTypeTests
open Lean Meta Elab Command Tactic

def atom : Sem.Ir.Class := {
  name := "Atom", kind := "final",
  fields := [{name := "n", ty := .I, isFinal := true}]}
def bag : Sem.Ir.Class := {
  name := "Bag", kind := "final",
  fields := [{name := "a", ty := .arr .I, isFinal := false},
    {name := "v", ty := .cls "Atom", isFinal := true}]}
def wrapper : Sem.Ir.Class := {
  name := "Wrapper", kind := "final",
  fields := [{name := "bag", ty := .cls "Bag", isFinal := true}]}
def shadow : Sem.Ir.Class := {
  name := "Bag", kind := "final"}
def bad : Sem.Ir.Class := {
  name := "Bad", kind := "final",
  fields := [{name := "v", ty := .V, isFinal := true}]}
def children : List String := ["Leaf"]
def root : Sem.Ir.Class := {
  name := "Root", kind := "abstract", «sealed» := some children}
def leaf : Sem.Ir.Class := {
  name := "Leaf", kind := "final", super := "Root",
  fields := [{name := "v", ty := .cls "Atom", isFinal := true}]}
def gap : Sem.Ir.Class := {
  name := "Gap", kind := "final", super := "Missing"}
def classes : List Sem.Ir.Class := [atom, bag, wrapper, shadow, bad, root, leaf, gap]
def doc : Sem.Ir.Doc := {classes := classes}
def other : Sem.Ir.Doc := {classes := classes}
def trueMode : Bool := true
def atomName : String := "Atom"

elab "positive_type_eq" : tactic => withMainContext do
  let goal ← getMainGoal
  let some (_, left, right) := (← goal.getType).eq? | throwError "expected equality"
  let (value, proof) ← ClassFacts.equation left
  unless ← isDefEq value right do throwError "wrong completed result"
  goal.assign proof
  replaceMainGoal []

-- A cached positive may not survive registration without a completion.
run_cmd liftTermElabM do
  discard <| ClassFacts.equation (← mkAppM ``Sem.classTypeAt
    #[mkConst ``doc, mkNatLit 10, toExpr true, mkStrLit "Atom"])
  discard <| ClassFacts.equation (← mkAppM ``Sem.variantClass #[mkConst ``doc, mkConst ``leaf])
achates_tv_source classes
achates_tv_source doc.classes
achates_tv_source children
run_cmd liftTermElabM do
  for name in ["Atom", "Bag", "Wrapper", "Bad", "Root", "Leaf", "Gap", "Missing"] do
    let p ← SourceSelect.predicate (mkConst ``Sem.Ir.Class) (mkStrLit name)
    for source in [mkConst ``classes, ← mkAppM ``Sem.Ir.Doc.classes #[mkConst ``doc]] do
      discard <| SourceSelect.prepare source p
/-- error: tv.class.type.unprepared -/
#guard_msgs in
example : Sem.classTypeAt doc 10 true "Atom" = true := by positive_type_eq
/-- error: tv.any.unprepared -/
#guard_msgs in
achates_tv_class_type_plain doc true "Atom"
run_cmd liftTermElabM do
  for name in ["Atom", "Bag", "Wrapper", "Bad", "Root", "Leaf", "Gap"] do
    for source in [mkConst ``classes, ← mkAppM ``Sem.Ir.Doc.classes #[mkConst ``doc]] do
      discard <| SourceAny.prepare source (mkApp (mkConst ``PreparedClassWords.superPredicate) (mkStrLit name))
/-- error: tv.class.type.unprepared -/
#guard_msgs in
achates_tv_class_type_plain doc false "Wrapper"
achates_tv_class_type_plain doc true "Atom"
achates_tv_class_type_plain doc false "Atom"
achates_tv_class_type_plain doc true "Bag"
achates_tv_class_type_plain doc false "Bag"
achates_tv_class_type_plain doc true "Wrapper"
achates_tv_class_type_plain doc false "Wrapper"
achates_tv_class_type_plain doc true "Bad"
achates_tv_class_type_plain doc true "Missing"
achates_tv_class_type_plain doc true "[I"

theorem immutable : Sem.classTypeAt doc (doc.classes.length + 1) true "Atom" = true := by
  positive_type_eq
theorem aliases : Sem.classTypeAt doc (doc.classes.length + 1) trueMode atomName = true := by
  positive_type_eq
theorem owned : Sem.classTypeAt doc (doc.classes.length + 1) false "Wrapper" = true := by
  positive_type_eq
theorem not_value : Sem.classTypeAt doc (doc.classes.length + 1) true "Wrapper" = false := by
  positive_type_eq
theorem unsupported_field : Sem.classTypeAt doc (doc.classes.length + 1) true "Bad" = false := by
  positive_type_eq
theorem missing (fuel : Nat) : Sem.classTypeAt doc fuel true "Missing" = false := by
  positive_type_eq
theorem bad_name (fuel : Nat) : Sem.classTypeAt doc fuel true "[I" = false := by
  positive_type_eq
/-- error: tv.class.fuel.bound -/
#guard_msgs in
example : Sem.classTypeAt doc 1 false "Wrapper" = true := by positive_type_eq
/-- error: tv.class.fuel.unprepared -/
#guard_msgs in
example (fuel : Nat) : Sem.classTypeAt doc fuel true "Atom" = true := by positive_type_eq
/-- error: tv.class.type.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| PreparedClassType.getComplete (mkConst ``other) (toExpr true) (mkStrLit "Atom")
/-- error: tv.class.type.plain -/
#guard_msgs in
achates_tv_class_type_plain doc true "Root"

def goodNames : List String := ["Atom", "Atom"]
def badNames : List String := ["Missing"]
def emptyNames : List String := []
def allNames : List String := List.flatten [goodNames, emptyNames, badNames]
achates_tv_source goodNames
achates_tv_source badNames
achates_tv_source emptyNames
achates_tv_source allNames
/-- error: tv.class.type.list.unprepared -/
#guard_msgs in
achates_tv_class_type_list doc true allNames
achates_tv_class_type_list doc true goodNames
achates_tv_class_type_list doc true emptyNames
achates_tv_class_type_list doc true badNames
achates_tv_class_type_list doc true allNames
/-- error: tv.class.type.list.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| PreparedTypeList.get (mkConst ``doc) (toExpr false) (mkConst ``allNames)

theorem typed_list_false : PreparedTypeList.Complete doc true allNames 1 false := by
  run_tac
    let fact ← PreparedTypeList.get (mkConst ``doc) (toExpr true) (mkConst ``allNames)
    (← getMainGoal).assign fact.complete

-- Eligibility of an inherited variant is prepared along the ancestor chain.
/-- error: tv.class.variant.unprepared -/
#guard_msgs in
example : Sem.variantClass doc leaf = true := by positive_type_eq
/-- error: tv.class.variant.unprepared -/
#guard_msgs in
achates_tv_class_type_plain doc true "Leaf"
achates_tv_class_chain doc "java.lang.Object"
achates_tv_class_chain doc "Root"
achates_tv_class_chain doc "Leaf"
achates_tv_class_chain doc "Missing"
achates_tv_class_chain doc "Gap"
achates_tv_variants doc "Leaf"
achates_tv_variants_children doc children
achates_tv_variants doc "Root"
/-- error: tv.class.variant.parents.unprepared -/
#guard_msgs in
achates_tv_variant_class doc leaf
achates_tv_variant_parent doc "java.lang.Object" "Leaf"
/-- error: tv.contains.unprepared -/
#guard_msgs in
achates_tv_variant_parent doc "Root" "Leaf"
run_cmd liftTermElabM do
  let done ← PreparedVariants.get (mkConst ``doc) (mkStrLit "Root")
  let rec prepare (source : Expr) : MetaM Unit := do
    let node ← Source.get source
    match node.shape with
    | .leaf _ => pure ()
    | .link child => prepare child
    | .join children => for child in children do prepare child
    discard <| SourceContains.prepare source (mkStrLit "Leaf")
  prepare done.value.appArg!
achates_tv_variant_parent doc "Root" "Leaf"
achates_tv_variant_class doc leaf
achates_tv_class_type_plain doc true "Leaf"
achates_tv_class_type_plain doc false "Leaf"
achates_tv_variant_class doc gap
achates_tv_class_type_plain doc true "Gap"

def objectNamed : Sem.Ir.Class := {name := "java.lang.Object", kind := "final"}
achates_tv_variant_class doc objectNamed
theorem empty_chain : Sem.variantClass doc objectNamed = false := by positive_type_eq

theorem inherited_value : Sem.classTypeAt doc (doc.classes.length + 1) true "Leaf" = true := by
  positive_type_eq
theorem absent_parent (fuel : Nat) : Sem.classTypeAt doc fuel true "Gap" = false := by
  positive_type_eq
theorem variant : Sem.variantClass doc leaf = true := by positive_type_eq
theorem missing_chain : Sem.variantClass doc gap = false := by positive_type_eq

-- The whole sealed node consumes bounded name-list typing completions and
-- a named field check over the root's prepared class filter.
achates_tv_class_chain doc "Atom"
achates_tv_class_chain doc "Bag"
achates_tv_class_chain doc "Wrapper"
achates_tv_class_chain doc "Bad"
achates_tv_class_last doc "java.lang.Object"
achates_tv_class_last doc "Root"
achates_tv_tree_root doc "Root"
run_cmd liftTermElabM do
  for name in ["java.lang.Object", "Atom", "Bag", "Wrapper", "Bad", "Root", "Leaf", "Gap"] do
    discard <| PreparedNodeMembership.prepare (mkConst ``doc) (mkStrLit name) (mkStrLit "Root")
achates_tv_class_predicate classes (ClassFacts.nodePredicate doc "Root")
achates_tv_class_predicate doc.classes (ClassFacts.nodePredicate doc "Root")
/-- error: tv.predicate.unprepared -/
#guard_msgs in
achates_tv_class_type_tree doc false "Root"
run_cmd liftTermElabM do
  let query ← mkAppM ``ClassFacts.treeNodes #[mkConst ``doc, mkConst ``root]
  let (source, _) ← ClassFacts.equation query
  let rec prepare (source : Expr) : MetaM Unit := do
    let node ← Source.get source
    match node.shape with
    | .leaf _ => pure ()
    | .link child => prepare child
    | .join children => for child in children do prepare child
    discard <| SourcePredicate.prepare source (mkConst ``ClassFacts.nodeFields) ClassFacts.equation
  prepare source
/-- error: tv.class.type.list.unprepared -/
#guard_msgs in
achates_tv_class_type_tree doc false "Root"
run_cmd liftTermElabM do
  let done ← PreparedVariants.get (mkConst ``doc) (mkStrLit "Root")
  let rec prepare (mode source : Expr) : MetaM Unit := do
    let node ← Source.get source
    match node.shape with
    | .leaf _ => pure ()
    | .link child => prepare mode child
    | .join children => for child in children do prepare mode child
    discard <| PreparedTypeList.prepare (mkConst ``doc) mode source
  prepare (toExpr false) done.value.appArg!
  prepare (toExpr true) done.value.appArg!
achates_tv_class_type_tree doc false "Root"
achates_tv_class_type_tree doc true "Root"

theorem sealed_value : Sem.classTypeAt doc (doc.classes.length + 1) true "Root" = true := by
  positive_type_eq
theorem sealed_owned : Sem.classTypeAt doc (doc.classes.length + 1) false "Root" = true := by
  positive_type_eq

#print axioms sealed_value
#print axioms sealed_owned
#print axioms typed_list_false
#print axioms immutable
#print axioms aliases
#print axioms owned
#print axioms not_value
#print axioms unsupported_field
#print axioms missing
#print axioms bad_name
#print axioms inherited_value
#print axioms absent_parent
#print axioms empty_chain
#print axioms variant
#print axioms missing_chain
end AchatesProof.Tv.PreparedPositiveTypeTests
