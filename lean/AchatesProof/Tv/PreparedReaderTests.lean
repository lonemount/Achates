import AchatesProof.Tv.Tactic
import AchatesProof.Tv.PreparedWords

/-! Production readers consume exact prepared queries. Small documents keep
the failures local: a missing query must not fall back to a legacy index,
even when that index was computed before source preparation. -/
namespace AchatesProof.Tv.PreparedReaderTests
open Lean Meta Elab Command Tactic

def stagedRecord : Sem.Ir.MethodRecord := .refused "staged" []
def stagedPart : List Sem.Ir.MethodRecord := [stagedRecord]
def stagedDoc : Sem.Ir.Doc := {methods := [stagedPart].flatten}

/-- error: tv.source.unprepared -/
#guard_msgs in
achates_tv_writer_source stagedDoc.methods
achates_tv_source stagedPart
achates_tv_writer_source stagedDoc.methods

/-- error: tv.select.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| MethodLookup.value (mkConst ``stagedDoc) (mkStrLit "staged")

achates_tv_select stagedPart "staged"
achates_tv_select stagedDoc.methods "staged"
example : Sem.findMethod stagedDoc "staged" = some stagedRecord := by
  run_tac (← getMainGoal).assign (← MethodLookup.proof (mkConst ``stagedDoc) (mkStrLit "staged"))

run_cmd liftTermElabM do
  let source ← mkAppM ``Sem.Ir.Doc.methods #[mkConst ``stagedDoc]
  if (← Source.find? source).isSome then
    throwError "staged field was made visible to other document readers"
  let staged ← Source.findWriter? source
  let published ← Source.prepare source
  unless staged.map (·.lengthEquation) == some published.lengthEquation do
    throwError "publishing the field rebuilt its checked length"

def updatedDoc : Sem.Ir.Doc :=
  { stagedDoc with classes := [{name := "Unused", kind := "final"}] }

achates_tv_writer_source updatedDoc.methods
achates_tv_writer_source updatedDoc.classes
achates_tv_select updatedDoc.methods "staged"

example : Sem.findMethod updatedDoc "staged" = some stagedRecord := by
  run_tac (← getMainGoal).assign (← MethodLookup.proof (mkConst ``updatedDoc) (mkStrLit "staged"))

example : updatedDoc.classes.length = 1 := by
  run_tac
    let classes ← mkAppM ``Sem.Ir.Doc.classes #[mkConst ``updatedDoc]
    (← getMainGoal).assign (← Source.getStaged classes).lengthEquation

namespace Relocated

def «#part» : List Sem.Ir.MethodRecord := [stagedRecord]
def doc : Sem.Ir.Doc := {methods := [«#part»].flatten}

end Relocated

achates_tv_source (achates_tv_ir% Relocated.doc "#part")
achates_tv_writer_source (achates_tv_ir% Relocated.doc "methods")
achates_tv_select (achates_tv_ir% Relocated.doc "#part") "staged"
achates_tv_select (achates_tv_ir% Relocated.doc "methods") "staged"

example : Sem.findMethod Relocated.doc "staged" = some stagedRecord := by
  run_tac
    let doc ← elabTerm (← `(achates_tv_ir% Relocated.doc "doc")) none
    (← getMainGoal).assign (← MethodLookup.proof doc (mkStrLit "staged"))

def refused : Sem.Ir.MethodRecord := .refused "same" []
def later : Sem.Ir.MethodRecord := .lifted {id := "same"}
def records : List Sem.Ir.MethodRecord := [refused, later]
def lookupDoc : Sem.Ir.Doc := {methods := records}
def aliasDoc : Sem.Ir.Doc := lookupDoc

-- Deliberately populate the old cache before preparing the document.
run_cmd liftTermElabM do
  discard <| MethodLookup.proof (mkConst ``lookupDoc) (mkStrLit "same")
achates_tv_source records
achates_tv_source lookupDoc.methods
/-- error: tv.select.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| MethodLookup.value (mkConst ``lookupDoc) (mkStrLit "same")
achates_tv_select records "same"
achates_tv_select lookupDoc.methods "same"

run_cmd liftTermElabM do
  let doc := mkConst ``lookupDoc
  let id := mkStrLit "same"
  let value ← MethodLookup.value doc id
  unless value == (← mkAppM ``Option.some #[mkConst ``refused]) do
    throwError "prepared lookup changed first-match/refused semantics"
  let source ← mkAppM ``Sem.Ir.Doc.methods #[doc]
  let selected ← SourceSelect.get source
    (← SourceSelect.predicate (mkConst ``Sem.Ir.MethodRecord) id)
  let proof ← MethodLookup.proof doc id
  unless (proof.find? fun e => e == selected.equation).isSome do
    throwError "reader rebuilt the named selection"
  if (← MethodLookup.checked? doc id (← mkAppM ``Option.some #[mkConst ``later])).isSome then
    throwError "conflicting method reused a selection"

/-- error: tv.select.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| MethodLookup.proof (mkConst ``lookupDoc) (mkStrLit "absent")
achates_tv_select records "absent"
achates_tv_select lookupDoc.methods "absent"
example : Sem.findMethod lookupDoc "absent" = none := by
  run_tac (← getMainGoal).assign (← MethodLookup.proof (mkConst ``lookupDoc) (mkStrLit "absent"))
run_cmd liftTermElabM do
  let table ← ReferenceScalarCall.methodTable (mkConst ``lookupDoc)
  let .prepared doc := table | throwError "callee reader enumerated the document"
  unless doc == mkConst ``lookupDoc && (← ReferenceScalarCall.method? table "same").isNone &&
      (← ReferenceScalarCall.method? table "absent").isNone do
    throwError "callee reader changed refused/absent lookup"
/-- error: tv.select.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  let table ← ReferenceScalarCall.methodTable (mkConst ``lookupDoc)
  discard <| ReferenceScalarCall.method? table "unprepared"

-- Preparing a definitionally equal document does not prepare another query.
-- Its field is a literal here because Source only projects a writer constructor.
def otherDoc : Sem.Ir.Doc := {methods := records}
achates_tv_source otherDoc.methods
/-- error: tv.select.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| MethodLookup.value (mkConst ``otherDoc) (mkStrLit "same")

def firstClass : Sem.Ir.Class := {name := "λ雪", kind := "class"}
def lastClass : Sem.Ir.Class := {name := "λ雪", kind := "final"}
def classes : List Sem.Ir.Class := [firstClass, lastClass]
def classDoc : Sem.Ir.Doc := {classes := classes}
achates_tv_source classes
achates_tv_writer_source classDoc.classes
run_cmd liftTermElabM do
  discard <| ClassFacts.lookupProof (mkConst ``classDoc) (mkStrLit "λ雪")
achates_tv_source classDoc.classes
/-- error: tv.select.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| ClassFacts.lookupValue (mkConst ``classDoc) (mkStrLit "λ雪")
achates_tv_select classes "λ雪"
achates_tv_select classDoc.classes "λ雪"
example : Sem.findClass classDoc "λ雪" = some firstClass := by
  run_tac (← getMainGoal).assign (← ClassFacts.lookupProof (mkConst ``classDoc) (mkStrLit "λ雪"))
example : True := by
  run_tac
    if (← ClassFacts.checked? (mkConst ``classDoc) (mkStrLit "λ雪")
        (← mkAppM ``Option.some #[mkConst ``lastClass])).isSome then
      throwError "conflicting class reused a selection"
  trivial
example : classDoc.classes.length = 2 := by
  run_tac
    let query ← mkAppM ``List.length #[← mkAppM ``Sem.Ir.Doc.classes #[mkConst ``classDoc]]
    (← getMainGoal).assign (← ClassFacts.equation query).2

def m : Sem.Ir.Method := {
  id := "P#f()I"
  ret := {ty := .I}
  body := [.ret (some (.const .I "7"))]}
def record : Sem.Ir.MethodRecord := .lifted m
def doc : Sem.Ir.Doc := {methods := [record]}
def active : List String := ["P#f()I"]
achates_tv_source doc.methods
achates_tv_source doc.classes
achates_tv_source active
achates_tv_select doc.methods "P#f()I"

/-- error: tv.reads.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| ReadIndex.equation (mkConst ``doc) (mkStrLit "P#f()I")
/-- error: tv.reads.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| ReadsNil.proof? (mkConst ``doc) (mkStrLit "P#f()I")
/-- error: tv.words.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| ClassFacts.equation (← mkAppM ``Sem.expectedWords #[mkConst ``doc, mkStrLit "P#f()I"])

achates_tv_selected_record record
achates_tv_contains active "P#f()I"
achates_tv_selected_member record active
achates_tv_selected_rows doc.methods active
achates_tv_selected_index doc active
achates_tv_activation_start doc "P#f()I" active
elab "reader_calls" : term => do
  return (← SelectedRows.get (mkConst ``doc) (mkConst ``active)).calls.value
noncomputable def combined : List String := List.flatten [active, reader_calls]
achates_tv_source combined
private partial def members (source key : Expr) : MetaM Unit := do
  let node ← Source.get source
  match node.shape with
  | .join children => for child in children do members child key
  | .link child => members child key
  | .leaf _ => pure ()
  discard <| SourceContains.prepare source key
private partial def subsets (source target : Expr) : MetaM Unit := do
  let node ← Source.get source
  match node.shape with
  | .join children => for child in children do subsets child target
  | .link child => subsets child target
  | .leaf items => for item in items do members target item
  discard <| SourceSubset.prepare source target
run_cmd liftTermElabM do
  subsets (mkConst ``combined) (mkConst ``active)
  subsets (mkConst ``active) (mkConst ``combined)
achates_tv_activation_fixed doc "P#f()I" 0 combined
achates_tv_activation_finish doc "P#f()I" 0
achates_tv_reads doc "P#f()I"
achates_tv_scalar_row doc active "P#f()I"
achates_tv_scalar_part doc active active
achates_tv_scalar_frame doc active "P#f()I"

run_cmd liftTermElabM do
  let doc := mkConst ``doc
  let id := mkStrLit "P#f()I"
  let fact ← PreparedReads.get doc id
  let read ← ReadIndex.equation doc id
  unless read == (fact.value, fact.equation) && (← ReadsNil.proof? doc id) == some fact.equation do
    throwError "readers rebuilt the prepared read equation"

def model (_ : Unit) : JResult JInt := .ok 7#32
example : True := by
  fail_if_success
    have : Sem.tv doc "P#f()I" model [] [.clinitOk, .noStackOverflow, .noOom] := by achates_tv
  trivial

-- The reader tests use a small kernel-checked word equation. The separate
-- PreparedWordsTests exercise its full compositional construction.
run_cmd liftTermElabM do
  let value ← mkListLit (mkConst ``Sem.Word)
    [mkConst ``Sem.Word.clinitOk, mkConst ``Sem.Word.noStackOverflow, mkConst ``Sem.Word.noOom]
  ExpectedWords.remember (mkConst ``doc) (mkStrLit "P#f()I") value (← mkEqRefl value)

theorem scalar_tv : Sem.tv doc "P#f()I" model [] [.clinitOk, .noStackOverflow, .noOom] := by achates_tv
example : True := by
  fail_if_success
    have : Sem.tv doc "P#f()I" model [] [.clinitOk, .noOom] := by achates_tv
  trivial

namespace Reference
def m : Sem.Ir.Method := {
  id := "P#array([I)I"
  params := [{name := "a", ty := .arr .I}]
  ret := {ty := .I}
  body := [.ret (some (.const .I "0"))]}
def record : Sem.Ir.MethodRecord := .lifted m
def doc : Sem.Ir.Doc := {methods := [record]}
def active : List String := ["P#array([I)I"]
achates_tv_source doc.methods
achates_tv_source doc.classes
achates_tv_source active
achates_tv_select doc.methods "P#array([I)I"
achates_tv_selected_record record
achates_tv_contains active "P#array([I)I"
achates_tv_selected_member record active
achates_tv_selected_rows doc.methods active
achates_tv_selected_index doc active
achates_tv_activation_start doc "P#array([I)I" active
elab "reference_reader_calls" : term => do
  return (← SelectedRows.get (mkConst ``doc) (mkConst ``active)).calls.value
noncomputable def combined : List String := List.flatten [active, reference_reader_calls]
achates_tv_source combined
run_cmd liftTermElabM do
  subsets (mkConst ``combined) (mkConst ``active)
  subsets (mkConst ``active) (mkConst ``combined)
achates_tv_activation_fixed doc "P#array([I)I" 0 combined
achates_tv_activation_finish doc "P#array([I)I" 0
achates_tv_reads doc "P#array([I)I"
def model (_ : JArrayRef JInt) : JResult JInt := .ok 0#32
example : True := by
  fail_if_success
    have : Sem.tv doc "P#array([I)I" model []
        [.nonnull 0, .unshared 0, .clinitOk, .noStackOverflow, .noOom] := by achates_tv
  trivial
run_cmd liftTermElabM do
  let singleton (name : Name) := mkApp (mkConst name) (mkNatLit 0)
  let value ← mkListLit (mkConst ``Sem.Word) [singleton ``Sem.Word.nonnull,
    singleton ``Sem.Word.unshared, mkConst ``Sem.Word.clinitOk,
    mkConst ``Sem.Word.noStackOverflow, mkConst ``Sem.Word.noOom]
  ExpectedWords.remember (mkConst ``doc) (mkStrLit "P#array([I)I") value (← mkEqRefl value)
theorem array_tv : Sem.tv doc "P#array([I)I" model []
    [.nonnull 0, .unshared 0, .clinitOk, .noStackOverflow, .noOom] := by achates_tv
example : True := by
  fail_if_success
    have : Sem.tv doc "P#array([I)I" model []
        [.nonnull 0, .clinitOk, .noStackOverflow, .noOom] := by achates_tv
  trivial
end Reference

namespace NonemptyReads
def record : Sem.Ir.MethodRecord := .lifted {
  id := "P#read()I"
  ret := {ty := .I}
  body := [.ret (some (.load (.static "K" "x" .I)))]}
def doc : Sem.Ir.Doc := {methods := [record]}
def active : List String := ["P#read()I"]
achates_tv_source doc.methods
achates_tv_source active
achates_tv_selected_record record
achates_tv_contains active "P#read()I"
achates_tv_selected_member record active
achates_tv_selected_rows doc.methods active
achates_tv_selected_index doc active
achates_tv_activation_start doc "P#read()I" active
elab "nonempty_reader_calls" : term => do
  return (← SelectedRows.get (mkConst ``doc) (mkConst ``active)).calls.value
noncomputable def combined : List String := List.flatten [active, nonempty_reader_calls]
achates_tv_source combined
run_cmd liftTermElabM do
  subsets (mkConst ``combined) (mkConst ``active)
  subsets (mkConst ``active) (mkConst ``combined)
achates_tv_activation_fixed doc "P#read()I" 0 combined
achates_tv_activation_finish doc "P#read()I" 0
achates_tv_reads doc "P#read()I"
run_cmd liftTermElabM do
  let doc := mkConst ``doc
  let id := mkStrLit "P#read()I"
  let fact ← PreparedReads.get doc id
  let result ← ReadIndex.equation doc id
  unless !fact.isEmpty && result == (fact.value, fact.equation) && fact.value.isConst &&
      (← ReadsNil.proof? doc id).isNone do
    throwError "nonempty read was reduced or erased by a reader"
end NonemptyReads

namespace CachedWords
def doc : Sem.Ir.Doc := {}
run_cmd liftTermElabM do
  discard <| ClassFacts.equation (← mkAppM ``Sem.expectedWords #[mkConst ``doc, mkStrLit "absent"])
achates_tv_source doc.methods
/-- error: tv.words.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| ClassFacts.equation (← mkAppM ``Sem.expectedWords #[mkConst ``doc, mkStrLit "absent"])
end CachedWords

namespace Hints
def doc : Sem.Ir.Doc := {}
def entries : List PreparedMetadata.Row := [("entry", [], [])]
def helpers : List PreparedMetadata.Row := [("helper", [0], [.nonnull 0])]
achates_tv_source doc.methods
achates_tv_source entries
achates_tv_source helpers
/-- error: tv.metadata.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do discard <| ReferenceCall.helperMetadata (mkConst ``doc) "helper"
achates_tv_metadata_visit doc "entries" entries
achates_tv_metadata_visit doc "helpers" helpers
achates_tv_metadata doc "entries" entries
achates_tv_metadata doc "helpers" helpers
run_cmd liftTermElabM do
  let metadata ← ReferenceCall.helperMetadata (mkConst ``doc) "helper"
  unless metadata.helper && (← isDefEq metadata.writes (toExpr ([0] : List Nat))) do
    throwError "helper reader changed its point query"
/-- error: method has an Ir.entries row -/
#guard_msgs in
run_cmd liftTermElabM do discard <| ReferenceCall.helperMetadata (mkConst ``doc) "entry"
/-- error: no Ir.helpers row -/
#guard_msgs in
run_cmd liftTermElabM do discard <| ReferenceCall.helperMetadata (mkConst ``doc) "missing"
end Hints

achates_tv_checked scalar_tv
achates_tv_checked _root_.AchatesProof.Tv.PreparedReaderTests.Reference.array_tv

#print axioms scalar_tv
#print axioms Reference.array_tv

end AchatesProof.Tv.PreparedReaderTests
