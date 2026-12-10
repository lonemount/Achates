import AchatesProof.Tv.TotalReaderTests

namespace AchatesProof.Tv.PreparedDecoderTagsTests
open Lean Meta Elab Command Tactic

achates_class "decode.λLeaf" Leaf
achates_class "decode.Root" RootObject
achates_node "decode.Root" Node ("decode.λLeaf" Leaf)

def root : Sem.Ir.Class := {
  name := "decode.Root", kind := "abstract", «sealed» := some ["decode.λLeaf"]}
def leaf : Sem.Ir.Class := {name := "decode.λLeaf", super := "decode.Root", kind := "final"}
def duplicate : Sem.Ir.Class := {name := "decode.λLeaf", super := "Missing"}
def broken : Sem.Ir.Class := {name := "Broken", super := "Missing"}
def left : List Sem.Ir.Class := [root, leaf]
def right : List Sem.Ir.Class := [broken, duplicate]
def empty : List Sem.Ir.Class := []
def lower : List Sem.Ir.Class := [empty, left].flatten
def classes : List Sem.Ir.Class := [lower, right].flatten
def doc : Sem.Ir.Doc := {classes := classes}
def otherDoc : Sem.Ir.Doc := {classes := classes}
def names : List String := ["decode.λLeaf", "decode.λLeaf"]
def noNames : List String := []
def aliasNames : List String := names

-- Warm both legacy certificates. Registration must require the new facts,
-- even when the exact same totality proposition has already been checked.
example : Sem.Tv.AbsTotal doc (.cls "decode.λLeaf") (Option Leaf) := by total_reader_test
example : Sem.Tv.CtorTotal doc "decode.λLeaf" (Option Leaf) := by ctor_total_reader_test
example : Sem.Tv.AbsTotal doc (.cls "decode.Root") (Option Node) := by total_reader_test

achates_tv_source left
achates_tv_source right
achates_tv_source empty
achates_tv_source lower
achates_tv_source classes
achates_tv_source doc.classes
achates_tv_source otherDoc.classes
achates_tv_source names
achates_tv_source noNames
achates_tv_source ["decode.λLeaf"]

private def sources (doc : Expr) : MetaM (Array Expr) := do
  return #[mkConst ``left, mkConst ``right, mkConst ``empty, mkConst ``lower,
    mkConst ``classes, ← mkAppM ``Sem.Ir.Doc.classes #[doc]]

run_cmd liftTermElabM do
  let doc := mkConst ``doc
  for name in ["java.lang.Object", "decode.Root", "decode.λLeaf", "Missing", "Broken"] do
    for source in ← sources doc do
      discard <| SourceSelect.prepare source
        (← SourceSelect.predicate (mkConst ``Sem.Ir.Class) (mkStrLit name))
    discard <| PreparedClassChain.prepare doc (mkStrLit name)
    PreparedNodeMembership.prepareIndex doc (mkStrLit name)
    PreparedSubclassIndex.prepare doc (mkStrLit name)
  for name in ["java.lang.Object", "decode.Root", "decode.λLeaf"] do
    discard <| PreparedClassNames.prepare doc (mkStrLit name)
    discard <| PreparedFields.prepare doc (mkStrLit name)
  for source in ← sources doc do discard <| ClassFacts.prepareTagRows doc source

-- A leaf can use the prepared ancestry indexes and expected-class selection.
-- The parent still needs each bounded child result.
achates_tv_decoder_exact doc left "decode.λLeaf"
/-- error: tv.predicate.unprepared -/
#guard_msgs in
achates_tv_decoder_exact doc classes "decode.λLeaf"

-- Only named name-membership is allowed, even for an empty permitted set.
/-- error: tv.any.unprepared -/
#guard_msgs in
achates_tv_decoder_node doc left "decode.Root" names
/-- error: tv.any.unprepared -/
#guard_msgs in
achates_tv_decoder_node doc left "decode.Root" noNames

run_cmd liftTermElabM do
  let literal ← mkListLit (mkConst ``String) [mkStrLit "decode.λLeaf"]
  for source in #[mkConst ``names, mkConst ``noNames, literal] do
    for name in ["decode.Root", "decode.λLeaf", "Broken"] do
      discard <| SourceAny.prepare source
        (mkApp (mkConst ``PreparedDecoderTags.namePredicate) (mkStrLit name))

achates_tv_decoder_exact doc left "decode.λLeaf"
achates_tv_decoder_exact doc right "decode.λLeaf"
achates_tv_decoder_exact doc empty "decode.λLeaf"
achates_tv_decoder_exact doc lower "decode.λLeaf"
achates_tv_decoder_exact doc classes "decode.λLeaf"
-- A prepared body does not replace its field link; the warm legacy
-- totality cache cannot bypass the still-missing root predicate.
/-- error: tv.predicate.unprepared -/
#guard_msgs in
example : Sem.Tv.AbsTotal doc (.cls "decode.λLeaf") (Option Leaf) := by total_reader_test
/-- error: tv.predicate.unprepared -/
#guard_msgs in
example : Sem.Tv.CtorTotal doc "decode.λLeaf" (Option Leaf) := by ctor_total_reader_test
achates_tv_decoder_exact doc doc.classes "decode.λLeaf"
achates_tv_decoder_exact doc doc.classes "decode.λLeaf"
theorem exact_total : Sem.Tv.AbsTotal doc (.cls "decode.λLeaf") (Option Leaf) := by total_reader_test
theorem ctor_total : Sem.Tv.CtorTotal doc "decode.λLeaf" (Option Leaf) := by ctor_total_reader_test

run_cmd liftTermElabM do
  let doc := mkConst ``doc
  let literal ← mkListLit (mkConst ``String) [mkStrLit "decode.λLeaf"]
  for source in ← sources doc do
    for names in #[mkConst ``names, mkConst ``noNames, literal] do
      discard <| PreparedDecoderTags.prepare doc source (mkStrLit "decode.Root") names
    discard <| PreparedDecoderTags.prepare doc source (mkStrLit "decode.Root")

theorem node_total : Sem.Tv.AbsTotal doc (.cls "decode.Root") (Option Node) := by total_reader_test

theorem duplicate_names : Sem.Tv.nodeTags doc "decode.Root" names = true := by
  run_tac do
    let fact ← PreparedDecoderTags.get (mkConst ``doc) (mkStrLit "decode.Root") (mkConst ``names)
    (← getMainGoal).assign (← mkAppM ``Sem.Tv.node_tags_prepared
      #[mkConst ``doc, mkStrLit "decode.Root", mkConst ``names, fact.allEquation])

run_cmd liftTermElabM do
  let doc := mkConst ``doc
  unless !(← PreparedDecoderTags.get doc (mkStrLit "decode.Root") (mkConst ``noNames)).all do
    throwError "unlisted concrete subclass disappeared"
  unless !(← PreparedDecoderTags.get doc (mkStrLit "decode.Root")).all do
    throwError "non-exact object accepted"
  let some (_, _) ← ClassFacts.completeTagColumn? doc
    | pure ()
  throwError "expected incomplete unrelated ancestry"

/-- error: tv.decoder.tags.refused -/
#guard_msgs in
example : Sem.Tv.AbsTotal doc (.cls "decode.Root") (Option RootObject) := by total_reader_test
/-- error: tv.predicate.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| PreparedDecoderTags.get (mkConst ``doc) (mkStrLit "decode.Root") (mkConst ``aliasNames)

/-- error: tv.predicate.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| PreparedDecoderTags.get (mkConst ``otherDoc) (mkStrLit "decode.λLeaf")
/-- error: tv.decoder.tags.open -/
#guard_msgs in
example (id : String) : True := by
  run_tac do discard <| PreparedDecoderTags.get (mkConst ``doc) (← getLocalDeclFromUserName `id).toExpr
  trivial

achates_tv_super_slice empty 0
achates_tv_super_index empty
achates_tv_super_slice_after left 0 empty
achates_tv_super_index left
achates_tv_super_slice_after right 0 left
achates_tv_super_index right
achates_tv_super_index lower
achates_tv_super_index classes
achates_tv_super_index otherDoc.classes
/-- error: tv.decoder.tags.children -/
#guard_msgs in
achates_tv_decoder_childless otherDoc "decode.Root"
achates_tv_decoder_childless otherDoc "decode.λLeaf"
example : otherDoc.classes.all (PreparedDecoderTags.exactRow otherDoc "decode.λLeaf") = true := by
  run_tac do
    let result ← PreparedDecoderTags.get (mkConst ``otherDoc) (mkStrLit "decode.λLeaf")
    (← getMainGoal).assign result.allEquation

#print axioms exact_total
#print axioms ctor_total
#print axioms node_total
#print axioms duplicate_names
end AchatesProof.Tv.PreparedDecoderTagsTests
