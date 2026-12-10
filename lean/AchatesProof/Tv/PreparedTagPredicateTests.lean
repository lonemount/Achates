import AchatesProof.Tv.PreparedTags
import AchatesProof.Tv.TotalReader

/-! Exact and node tags use the same predicate keys as the total reader.
Missing ancestry, mapped variants and child predicates are never reduced. -/
namespace AchatesProof.Tv.PreparedTagPredicateTests
open Lean Meta Elab Command Tactic ClassFacts

def r : Sem.Ir.Class := {name := "Root", kind := "abstract", «sealed» := some ["Child"]}
def c : Sem.Ir.Class := {name := "Child", super := "Root"}
def duplicate : Sem.Ir.Class := {name := "Child", kind := "abstract", «sealed» := some []}
def foreign : Sem.Ir.Class := {name := "λOther"}
def left : List Sem.Ir.Class := [r]
def empty : List Sem.Ir.Class := []
def right : List Sem.Ir.Class := [c, duplicate, foreign]
def lower : List Sem.Ir.Class := List.flatten [left, empty]
def classes : List Sem.Ir.Class := List.flatten [lower, right]
def doc : Sem.Ir.Doc := {classes := classes}
def otherDoc : Sem.Ir.Doc := {classes := classes}

achates_tv_source left
achates_tv_source empty
achates_tv_source right
achates_tv_source lower
achates_tv_source classes
achates_tv_source doc.classes
achates_tv_select left "Root"
achates_tv_select empty "Root"
achates_tv_select right "Root"
achates_tv_select lower "Root"
achates_tv_select classes "Root"
achates_tv_select doc.classes "Root"
achates_tv_select left "Child"
achates_tv_select empty "Child"
achates_tv_select right "Child"
achates_tv_select lower "Child"
achates_tv_select classes "Child"
achates_tv_select doc.classes "Child"
achates_tv_select left "λOther"
achates_tv_select empty "λOther"
achates_tv_select right "λOther"
achates_tv_select lower "λOther"
achates_tv_select classes "λOther"
achates_tv_select doc.classes "λOther"
achates_tv_class_chain doc "java.lang.Object"
achates_tv_class_chain doc "Root"
achates_tv_class_chain doc "Child"
achates_tv_class_chain doc "λOther"
achates_tv_class_names doc "java.lang.Object"
achates_tv_class_names doc "Root"
achates_tv_class_names doc "Child"
achates_tv_class_names doc "λOther"
achates_tv_tags doc left
achates_tv_tags doc empty
achates_tv_tags doc right
achates_tv_tags doc lower
achates_tv_tags doc classes
achates_tv_tags doc doc.classes

/-- error: tv.any.unprepared -/
#guard_msgs in
achates_tv_tag_exact doc left "Root"
/-- error: tv.predicate.unprepared -/
#guard_msgs in
achates_tv_tag_exact doc classes "Root"
/-- error: tv.any.unprepared -/
#guard_msgs in
achates_tv_tag_ancestors doc "Child" "Root"
achates_tv_tag_ancestors doc "java.lang.Object" "Root"
achates_tv_tag_ancestors doc "Root" "Root"
achates_tv_tag_ancestors doc "Child" "Root"
achates_tv_tag_ancestors doc "λOther" "Root"
achates_tv_tag_ancestors doc "java.lang.Object" "Child"
achates_tv_tag_ancestors doc "Root" "Child"
achates_tv_tag_ancestors doc "Child" "Child"
achates_tv_tag_ancestors doc "λOther" "Child"
achates_tv_tag_exact doc left "Root"
achates_tv_tag_exact doc empty "Root"
achates_tv_tag_exact doc lower "Root"
/-- error: tv.predicate.unprepared -/
#guard_msgs in
achates_tv_tag_exact doc classes "Root"
achates_tv_tag_exact doc right "Root"
achates_tv_tag_exact doc classes "Root"
achates_tv_tag_exact doc doc.classes "Root"
achates_tv_tag_exact doc left "Child"
achates_tv_tag_exact doc empty "Child"
achates_tv_tag_exact doc right "Child"
achates_tv_tag_exact doc lower "Child"
achates_tv_tag_exact doc classes "Child"
achates_tv_tag_exact doc doc.classes "Child"
achates_tv_tag_exact doc doc.classes "Child"

private def tagEquation (target : String) (names : Option Expr := none) : MetaM Expr := do
  let some (rows, _) ← completeTagColumn? (mkConst ``doc) | throwError "missing tags"
  let variants ← names.mapM fun names => return (← PreparedTags.getNames names).value
  ClassFacts.refl (← mkAppM ``List.all #[rows, ← PreparedTags.predicate (mkStrLit target) variants])

theorem exact_root_false :
    ((tagRows doc doc.classes).getD []).all (PreparedTags.exactPredicate "Root".toList) = false := by
  run_tac do
    let some (rows, selected) ← completeTagColumn? (mkConst ``doc) | throwError "missing tags"
    let checked ← tagEquation "Root"
    let fn ← withLocalDeclD `result (← inferType (← mkAppM ``tagRows
        #[mkConst ``doc, ← mkAppM ``Sem.Ir.Doc.classes #[mkConst ``doc]])) fun result => do
      let data ← mkAppM ``Option.getD #[result, ← mkListLit (mkConst ``TagRow) []]
      mkLambdaFVars #[result] (← mkAppM ``List.all
        #[data, ← PreparedTags.predicate (mkStrLit "Root")])
    (← getMainGoal).assign (← mkEqTrans (← mkCongrArg fn selected) checked)

theorem exact_child : doc.classes.all
    (fun c => !(Sem.subclass doc c.name "Child").getD false || c.name == "Child") = true := by
  run_tac do
    let some (rows, selected) ← completeTagColumn? (mkConst ``doc) | throwError "missing tags"
    let (chars, encoding) ← PreparedTags.characters (mkStrLit "Child")
    let found ← ClassFacts.eq (← mkAppM ``Option.isSome
      #[← mkAppM ``Sem.findClass #[mkConst ``doc, mkStrLit "Child"]]) (toExpr true)
    (← getMainGoal).assign (← mkAppM ``Sem.Tv.exact_tags_column
      #[mkConst ``doc, mkStrLit "Child", chars, rows, encoding, found, selected,
        ← tagEquation "Child"])

def vLeft : List String := ["Child"]
def vEmpty : List String := []
def vRight : List String := ["Child"]
def vJoined : List String := List.flatten [vLeft, vEmpty, vRight]
def variants : List String := vJoined
achates_tv_source vLeft
achates_tv_source vEmpty
achates_tv_source vRight
achates_tv_source vJoined
achates_tv_source variants
/-- error: tv.tag.names.unprepared -/
#guard_msgs in
achates_tv_tag_node doc left "Root" variants
/-- error: tv.rows.record.unprepared -/
#guard_msgs in
achates_tv_tag_names vLeft
/-- error: tv.rows.source.unprepared -/
#guard_msgs in
achates_tv_tag_names vJoined
achates_tv_tag_name "Child"
achates_tv_tag_names vLeft
achates_tv_tag_names vEmpty
achates_tv_tag_names vRight
achates_tv_tag_names vJoined
achates_tv_tag_names variants
/-- error: tv.any.unprepared -/
#guard_msgs in
achates_tv_tag_node doc left "Root" variants
/-- error: tv.any.unprepared -/
#guard_msgs in
achates_tv_tag_names_contains vJoined "Root"
achates_tv_tag_names_contains vLeft "Root"
achates_tv_tag_names_contains vEmpty "Root"
achates_tv_tag_names_contains vRight "Root"
achates_tv_tag_names_contains vJoined "Root"
achates_tv_tag_names_contains variants "Root"
achates_tv_tag_names_contains vLeft "Child"
achates_tv_tag_names_contains vEmpty "Child"
achates_tv_tag_names_contains vRight "Child"
achates_tv_tag_names_contains vJoined "Child"
achates_tv_tag_names_contains variants "Child"
achates_tv_tag_names_contains vLeft "λOther"
achates_tv_tag_names_contains vEmpty "λOther"
achates_tv_tag_names_contains vRight "λOther"
achates_tv_tag_names_contains vJoined "λOther"
achates_tv_tag_names_contains variants "λOther"
achates_tv_tag_node doc left "Root" variants
achates_tv_tag_node doc empty "Root" variants
achates_tv_tag_node doc right "Root" variants
achates_tv_tag_node doc lower "Root" variants
achates_tv_tag_node doc classes "Root" variants
achates_tv_tag_node doc doc.classes "Root" variants

theorem node : Sem.Tv.nodeTags doc "Root" variants = true := by
  run_tac do
    let some (rows, selected) ← completeTagColumn? (mkConst ``doc) | throwError "missing tags"
    let mapped ← PreparedTags.getNames (mkConst ``variants)
    let (chars, encoding) ← PreparedTags.characters (mkStrLit "Root")
    let found ← ClassFacts.eq (← mkAppM ``Option.isSome
      #[← mkAppM ``Sem.findClass #[mkConst ``doc, mkStrLit "Root"]]) (toExpr true)
    (← getMainGoal).assign (← mkAppM ``Sem.Tv.node_tags_column
      #[mkConst ``doc, mkStrLit "Root", mkConst ``variants, chars, mapped.value, rows,
        encoding, mapped.equation, found, selected, ← tagEquation "Root" (some (mkConst ``variants))])

-- A negative node result still requires every named row dependency.
def missing : List String := []
achates_tv_source missing
achates_tv_tag_names missing
achates_tv_tag_names_contains missing "Root"
achates_tv_tag_names_contains missing "Child"
achates_tv_tag_names_contains missing "λOther"
achates_tv_tag_node doc left "Root" missing
achates_tv_tag_node doc empty "Root" missing
achates_tv_tag_node doc right "Root" missing
achates_tv_tag_node doc lower "Root" missing
achates_tv_tag_node doc classes "Root" missing
achates_tv_tag_node doc doc.classes "Root" missing
run_cmd liftTermElabM do
  let some (rows, _) ← completeTagColumn? (mkConst ``doc) | throwError "missing tags"
  let mapped ← PreparedTags.getNames (mkConst ``missing)
  let result ← SourcePredicate.get rows (← PreparedTags.predicate (mkStrLit "Root") (some mapped.value))
  if result.all then throwError "missing variants were accepted"

-- Unicode uses the same canonical keys on the command and consumer paths.
achates_tv_tag_ancestors doc "java.lang.Object" "λOther"
achates_tv_tag_ancestors doc "Root" "λOther"
achates_tv_tag_ancestors doc "Child" "λOther"
achates_tv_tag_ancestors doc "λOther" "λOther"
achates_tv_tag_exact doc left "λOther"
achates_tv_tag_exact doc empty "λOther"
achates_tv_tag_exact doc right "λOther"
achates_tv_tag_exact doc lower "λOther"
achates_tv_tag_exact doc classes "λOther"
achates_tv_tag_exact doc doc.classes "λOther"
theorem unicode : doc.classes.all
    (fun c => !(Sem.subclass doc c.name "λOther").getD false || c.name == "λOther") = true := by
  run_tac do
    let some (rows, selected) ← completeTagColumn? (mkConst ``doc) | throwError "missing tags"
    let (chars, encoding) ← PreparedTags.characters (mkStrLit "λOther")
    let found ← ClassFacts.eq (← mkAppM ``Option.isSome
      #[← mkAppM ``Sem.findClass #[mkConst ``doc, mkStrLit "λOther"]]) (toExpr true)
    (← getMainGoal).assign (← mkAppM ``Sem.Tv.exact_tags_column
      #[mkConst ``doc, mkStrLit "λOther", chars, rows, encoding, found, selected,
        ← tagEquation "λOther"])

/-- error: tv.class.tags.unprepared -/
#guard_msgs in
achates_tv_tag_exact otherDoc left "Child"
/-- error: tv.tag.open -/
#guard_msgs in
run_cmd liftTermElabM do
  withLocalDeclD `input (mkConst ``Sem.Ir.Doc) fun input => do
    discard <| PreparedTags.preparePredicate input (mkConst ``left) (mkStrLit "Child")
/-- error: tv.tag.names.type -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| PreparedTags.prepareNames (mkConst ``classes)

#print axioms exact_root_false
#print axioms exact_child
#print axioms node
#print axioms unicode
end AchatesProof.Tv.PreparedTagPredicateTests
