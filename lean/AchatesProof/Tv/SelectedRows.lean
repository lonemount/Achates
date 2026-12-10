import AchatesProof.Tv.PreparedRows
import AchatesProof.Tv.SourceContains

/-! Active rows use prepared membership, record rows and source nodes. Each
command selects one record or composes one bounded source node. The root
bridges contain a fixed number of named premises, never an aggregate scan. -/
namespace Sem.Tv.SelectedRows
open Ir

def selected {α : Type} (active : List String) (row : MethodRecord → List α)
    (record : MethodRecord) : List α :=
  if active.contains record.id then row record else []

theorem hit {α : Type} (active : List String) (row : MethodRecord → List α)
    (record : MethodRecord) (values : List α) (member : active.contains record.id = true)
    (checked : row record = values) : selected active row record = values := by
  simp only [selected, member, ite_true, checked]

theorem miss {α : Type} (active : List String) (row : MethodRecord → List α)
    (record : MethodRecord) (member : active.contains record.id = false) :
    selected active row record = [] := by
  simp only [selected, member, Bool.false_eq_true, ite_false]

def callRow : MethodRecord → List String
  | .refused _ _ => []
  | .lifted m => ((m.body ++ m.outlines.flatMap (·.body)).map stmtRefs).flatMap Prod.snd

def scanRow : MethodRecord → List WordScan
  | .refused _ _ => []
  | .lifted m => [wordsMethodScan m]

theorem calls (records : List MethodRecord) (active : List String) :
    selectRows (records.flatMap PreparedRows.callRow) active =
      records.flatMap (selected active callRow) := by
  induction records with
  | nil => rfl
  | cons head tail ih =>
    cases head with
    | refused => simp [PreparedRows.callRow, selected, callRow, ih]
    | lifted m =>
      simp only [List.flatMap_cons, PreparedRows.callRow, List.singleton_append,
        selected, MethodRecord.id, callRow]
      rw [selectRows_flatMap, List.flatMap_cons]
      rw [← selectRows_flatMap, ih]
      rfl

theorem reads (records : List MethodRecord) (active : List String) :
    ExpectedWords.readRows records active =
      records.flatMap (selected active PreparedRows.rawReadRow) := by
  unfold ExpectedWords.readRows
  apply congrArg (fun row : MethodRecord → List FieldKey => records.flatMap row)
  funext record
  cases record <;> simp [selected, PreparedRows.rawReadRow, MethodRecord.id]

theorem scans (records : List MethodRecord) (active : List String) :
    ExpectedWords.scans records active = records.flatMap (selected active scanRow) := by
  induction records with
  | nil => rfl
  | cons head tail ih =>
    cases head with
    | refused => simpa [ExpectedWords.scans, selected, scanRow] using ih
    | lifted m =>
      simp only [ExpectedWords.scans, List.filterMap_cons, List.flatMap_cons,
        selected, MethodRecord.id, scanRow]
      split <;> simp_all [ExpectedWords.scans]

theorem step_of_rows (doc : Doc) (active calls : List String)
    (checked : doc.methods.flatMap (selected active callRow) = calls) :
    activationStep (callIndex doc) active = (active ++ calls).eraseDups := by
  apply activationStep_selected
  have indexed : callIndex doc = doc.methods.flatMap PreparedRows.callRow :=
    PreparedRows.callIndex_of_rows doc _ rfl
  rw [indexed, SelectedRows.calls, checked]

theorem reads_of_rows (doc : Doc) (active : List String) (rows : List FieldKey)
    (checked : doc.methods.flatMap (selected active PreparedRows.rawReadRow) = rows) :
    ExpectedWords.readRows doc.methods active = rows := by
  rw [reads, checked]

theorem scans_of_rows (doc : Doc) (active : List String) (rows : List WordScan)
    (checked : doc.methods.flatMap (selected active scanRow) = rows) :
    ExpectedWords.scans doc.methods active = rows := by
  rw [scans, checked]

end Sem.Tv.SelectedRows

namespace AchatesProof.Tv.SelectedRows
open Lean Meta

private def mappers : Array Name := #[``Sem.Tv.SelectedRows.callRow,
  ``Sem.Tv.PreparedRows.rawReadRow, ``Sem.Tv.SelectedRows.scanRow]

private def selected (active row : Expr) : MetaM Expr :=
  mkAppM ``Sem.Tv.SelectedRows.selected #[active, row]

/-- Record-local scans; this command does not read any active set. -/
def prepareRecord (record : Expr) : MetaM Unit := do
  for mapper in mappers do discard <| SourceRows.prepareRecord record (mkConst mapper)

/-- One selected record, with the exact active/id membership already checked
by the explicit bottom-up membership schedule. No membership fallback. -/
def prepareMember (record active : Expr) : MetaM Unit := do
  if #[record, active].any (fun e => e.hasFVar || e.hasMVar || e.hasLooseBVars) then
    throwError "tv.selected.open"
  let id ← mkAppM ``Sem.Ir.MethodRecord.id #[record]
  let key ← withTransparency .all <| whnf id
  let member ← SourceContains.get active key
  -- The record-id link is local to this record, not a document lookup.
  let membershipType ← mkEq (← mkAppM ``List.contains #[active, id]) (toExpr member.value)
  let membership ← DocumentFacts.proof (mkExpectedPropHint member.equation membershipType)
  for mapper in mappers do
    let row := mkConst mapper
    let source ← SourceRows.record record row
    let chosen ← selected active row
    if member.value then
      let proof ← mkAppM ``Sem.Tv.SelectedRows.hit
        #[active, row, record, source.value, membership, source.equation]
      discard <| SourceRows.certifyRecord record chosen source.value proof source.empty
    else
      let type ← whnf (← inferType source.value)
      let nil ← mkListLit type.appArg! []
      let proof ← mkAppM ``Sem.Tv.SelectedRows.miss #[active, row, record, membership]
      discard <| SourceRows.certifyRecord record chosen nil proof (some (← mkEqRefl nil))

def preparePart (source active : Expr) : MetaM Unit := do
  for mapper in mappers do
    discard <| SourceRows.prepare source (← selected active (mkConst mapper))

structure Tables where
  calls : SourceRows.Fact
  reads : SourceRows.Fact
  scans : SourceRows.Fact
  stepEquation : Expr
  readsEquation : Expr
  scansEquation : Expr

private initialize tables : EnvExtension (ClosedMetadata.Cache Tables) ←
  ClosedMetadata.register Tables

private def query (doc active : Expr) : MetaM Expr := do
  mkAppM ``Sem.Tv.ExpectedWords.scans
    #[← mkAppM ``Sem.Ir.Doc.methods #[doc], active]

def get (doc active : Expr) : MetaM Tables := do
  let some result ← ClosedMetadata.find? tables (← query doc active)
    | throwError "tv.selected.unprepared"
  return result

/-- A fixed number of prepared roots, with no tree traversal. -/
def prepareIndex (doc active : Expr) : MetaM Tables := do
  let key ← query doc active
  if key.hasFVar || key.hasMVar || key.hasLooseBVars then throwError "tv.selected.open"
  if let some result ← ClosedMetadata.find? tables key then return result
  let source ← mkAppM ``Sem.Ir.Doc.methods #[doc]
  let calls ← SourceRows.get source (← selected active (mkConst mappers[0]!))
  let reads ← SourceRows.get source (← selected active (mkConst mappers[1]!))
  let scans ← SourceRows.get source (← selected active (mkConst mappers[2]!))
  let stepEquation ← DocumentFacts.proof (← mkAppM ``Sem.Tv.SelectedRows.step_of_rows
    #[doc, active, calls.value, calls.equation])
  let readsEquation ← DocumentFacts.proof (← mkAppM ``Sem.Tv.SelectedRows.reads_of_rows
    #[doc, active, reads.value, reads.equation])
  let scansEquation ← DocumentFacts.proof (← mkAppM ``Sem.Tv.SelectedRows.scans_of_rows
    #[doc, active, scans.value, scans.equation])
  let result := {calls, reads, scans, stepEquation, readsEquation, scansEquation}
  ClosedMetadata.remember tables key result
  return result

elab "achates_tv_selected_record " record:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let record ← Elab.Term.elabTermEnsuringType record (mkConst ``Sem.Ir.MethodRecord)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    prepareRecord (← instantiateMVars record)

elab "achates_tv_selected_member " record:term:max active:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let record ← Elab.Term.elabTermEnsuringType record (mkConst ``Sem.Ir.MethodRecord)
    let active ← Elab.Term.elabTerm active none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    prepareMember (← instantiateMVars record) (← instantiateMVars active)

elab "achates_tv_selected_rows " source:term:max active:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let source ← Elab.Term.elabTerm source none
    let active ← Elab.Term.elabTerm active none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    preparePart (← instantiateMVars source) (← instantiateMVars active)

elab "achates_tv_selected_index " doc:term:max active:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let active ← Elab.Term.elabTerm active none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepareIndex (← instantiateMVars doc) (← instantiateMVars active)

end AchatesProof.Tv.SelectedRows
