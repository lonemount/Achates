import AchatesProof.Tv.SourceRows
import AchatesProof.Tv.ReadFacts
import AchatesProof.Tv.ExpectedWords

/-! The per-record definitions below are the existing semantic scans. The
bridges are generic list equalities; registering an index consumes their
named root certificates and never evaluates an aggregate scan. -/
namespace Sem.Tv.PreparedRows
open Ir

def callRow : MethodRecord → List (String × List String)
  | .refused _ _ => []
  | .lifted m => [(m.id, ((m.body ++ m.outlines.flatMap (·.body)).map stmtRefs).flatMap Prod.snd)]

def readRow : MethodRecord → List (String × List FieldKey)
  | .refused _ _ => []
  | .lifted m => [(m.id, ((m.body ++ m.outlines.flatMap (·.body)).map stmtRefs).flatMap Prod.fst)]

def rawReadRow : MethodRecord → List FieldKey
  | .refused _ _ => []
  | .lifted m => ((m.body ++ m.outlines.flatMap (·.body)).map stmtRefs).flatMap Prod.fst

def scanRow : MethodRecord → List (String × WordScan)
  | .refused _ _ => []
  | .lifted m => [(m.id, wordsMethodScan m)]

theorem call_rows (records : List MethodRecord) :
    records.flatMap callRow = records.filterMap (fun
      | .refused _ _ => none
      | .lifted m => some (m.id,
          ((m.body ++ m.outlines.flatMap (·.body)).map stmtRefs).flatMap Prod.snd)) := by
  induction records with
  | nil => rfl
  | cons head tail ih => cases head <;> simp [callRow, ih]

theorem read_rows (records : List MethodRecord) :
    records.flatMap readRow = records.filterMap (fun
      | .refused _ _ => none
      | .lifted m => some (m.id,
          ((m.body ++ m.outlines.flatMap (·.body)).map stmtRefs).flatMap Prod.fst)) := by
  induction records with
  | nil => rfl
  | cons head tail ih => cases head <;> simp [readRow, ih]

theorem callIndex_of_rows (doc : Doc) (rows : List (String × List String))
    (checked : doc.methods.flatMap callRow = rows) : callIndex doc = rows := by
  rw [call_rows] at checked
  exact checked

theorem readIndex_of_rows (doc : Doc) (rows : List (String × List FieldKey))
    (checked : doc.methods.flatMap readRow = rows) : readIndex doc = rows := by
  rw [read_rows] at checked
  exact checked

theorem docReads_of_rows (doc : Doc) (rows : List FieldKey)
    (checked : doc.methods.flatMap rawReadRow = rows) : docReads doc = rows := checked

theorem scans_of_rows (records : List MethodRecord) (active : List String) :
    ExpectedWords.scans records active =
      ((records.flatMap scanRow).filter (fun row => active.contains row.1)).map Prod.snd := by
  induction records with
  | nil => rfl
  | cons head tail ih =>
    cases head with
    | refused => simpa [ExpectedWords.scans, scanRow] using ih
    | lifted m =>
      simp only [ExpectedWords.scans, List.filterMap_cons, List.flatMap_cons, scanRow,
        List.singleton_append, List.filter_cons]
      split <;> simp_all [ExpectedWords.scans]

end Sem.Tv.PreparedRows

namespace AchatesProof.Tv.PreparedRows
open Lean Meta

structure Tables where
  calls : SourceRows.Fact
  reads : SourceRows.Fact
  rawReads : SourceRows.Fact
  scans : SourceRows.Fact
  callsEquation : Expr
  readsEquation : Expr
  rawReadsEquation : Expr

private initialize tables : EnvExtension (ClosedMetadata.Cache Tables) ←
  ClosedMetadata.register Tables

private def mappers : Array Name := #[``Sem.Tv.PreparedRows.callRow,
  ``Sem.Tv.PreparedRows.readRow, ``Sem.Tv.PreparedRows.rawReadRow, ``Sem.Tv.PreparedRows.scanRow]

def get (doc : Expr) : CoreM Tables := do
  let some result ← ClosedMetadata.find? tables doc | throwError "tv.index.unprepared"
  return result

def prepareRecord (record : Expr) : MetaM Unit := do
  for mapper in mappers do discard <| SourceRows.prepareRecord record (mkConst mapper)

def preparePart (source : Expr) : MetaM Unit := do
  for mapper in mappers do discard <| SourceRows.prepare source (mkConst mapper)

/-- A fixed number of named roots; no source traversal or lazy preparation. -/
def prepareIndex (doc : Expr) : MetaM Tables := do
  if let some result ← ClosedMetadata.find? tables doc then return result
  let source ← mkAppM ``Sem.Ir.Doc.methods #[doc]
  let calls ← SourceRows.get source (mkConst mappers[0]!)
  let reads ← SourceRows.get source (mkConst mappers[1]!)
  let rawReads ← SourceRows.get source (mkConst mappers[2]!)
  let scans ← SourceRows.get source (mkConst mappers[3]!)
  let callsEquation ← DocumentFacts.proof (← mkAppM ``Sem.Tv.PreparedRows.callIndex_of_rows
    #[doc, calls.value, calls.equation])
  let readsEquation ← DocumentFacts.proof (← mkAppM ``Sem.Tv.PreparedRows.readIndex_of_rows
    #[doc, reads.value, reads.equation])
  let rawReadsEquation ← DocumentFacts.proof (← mkAppM ``Sem.Tv.PreparedRows.docReads_of_rows
    #[doc, rawReads.value, rawReads.equation])
  let result := {calls, reads, rawReads, scans, callsEquation, readsEquation, rawReadsEquation}
  ClosedMetadata.remember tables doc result
  return result

elab "achates_tv_method_record " record:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let record ← Elab.Term.elabTermEnsuringType record (mkConst ``Sem.Ir.MethodRecord)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    prepareRecord (← instantiateMVars record)

elab "achates_tv_method_rows " source:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let source ← Elab.Term.elabTerm source none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    preparePart (← instantiateMVars source)

elab "achates_tv_index " doc:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepareIndex (← instantiateMVars doc)

end AchatesProof.Tv.PreparedRows
