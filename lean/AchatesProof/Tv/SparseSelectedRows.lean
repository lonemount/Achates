import AchatesProof.Tv.ActiveLeaf
import AchatesProof.Tv.InactiveRows
import AchatesProof.Tv.PreparedWordScan

/-! Selected rows without a method-by-record table. A live literal part is
checked as one bounded batch of inline head proofs; only its final equations
are named. An inactive part consumes its absence certificate instead. -/
namespace AchatesProof.Tv.SparseSelectedRows
open Lean Meta

private def mappers : Array Name := #[``Sem.Tv.SelectedRows.callRow,
  ``Sem.Tv.PreparedRows.rawReadRow, ``Sem.Tv.SelectedRows.scanRow]

private theorem selected_filter {α : Type} (records : List Sem.Ir.MethodRecord)
    (active : List String) (row : Sem.Ir.MethodRecord → List α)
    (selected : List Sem.Ir.MethodRecord)
    (checked : records.filter (ActiveLeaf.member active) = selected) :
    records.flatMap (Sem.Tv.SelectedRows.selected active row) = selected.flatMap row := by
  have equality : records.flatMap (Sem.Tv.SelectedRows.selected active row) =
      (records.filter (ActiveLeaf.member active)).flatMap row := by
    clear checked selected
    induction records with
    | nil => rfl
    | cons record rest induction =>
      cases present : active.contains record.id <;>
        simp only [List.flatMap_cons, List.filter_cons, ActiveLeaf.member,
          Sem.Tv.SelectedRows.selected, present, Bool.false_eq_true, ite_false, ite_true,
          List.nil_append, induction]
  rw [equality, checked]

private def prepareSelected (source active : Expr) (selected : ActiveLeaf.Selection) :
    MetaM Unit := do
  discard <| Source.prepare selected.value
  for mapper in mappers do
    let rawRow := mkConst mapper
    let row ← mkAppM ``Sem.Tv.SelectedRows.selected #[active, rawRow]
    if (← SourceRows.find? source row).isSome then continue
    let fact ← SourceRows.prepare selected.value rawRow
    let rowType ← whnf (← inferType fact.value)
    let nil ← mkListLit rowType.appArg! []
    discard <| Source.prepare nil
    let filter ← mkAppM ``selected_filter #[source, active, rawRow, selected.value, selected.equation]
    discard <| SourceRows.certify source row fact.value (← mkEqTrans filter fact.equation) fact.empty

private def prepareInline (source active : Expr) (node : Source.Node) (records : Array Expr) :
    MetaM Unit := do
  for mapper in mappers do
    let rawRow := mkConst mapper
    let row ← mkAppM ``Sem.Tv.SelectedRows.selected #[active, rawRow]
    if (← SourceRows.find? source row).isSome then continue
    let rowType ← withLocalDeclD `record node.element fun record => do
      whnf (← inferType (mkApp row record))
    unless rowType.isAppOfArity ``List 1 do throwError "tv.sparse.row"
    let output := rowType.appArg!
    let nil ← mkListLit output []
    discard <| Source.prepare nil
    let mut input ← mkListLit node.element []
    let mut values ← mkListLit rowType []
    let mut checked := mkAppN (mkConst ``SourceRows.Rows.nil) #[node.element, output, row]
    let mut empty := some (mkApp (mkConst ``SourceRows.Empty.nil) output)
    for record in records.toList.reverse do
      let id ← mkAppM ``Sem.Ir.MethodRecord.id #[record]
      let key ← withTransparency .all <| whnf id
      let membership ← SourceContains.get active key
      let member := mkExpectedPropHint membership.equation
        (← mkEq (← mkAppM ``List.contains #[active, id]) (toExpr membership.value))
      let (value, proof, isEmpty) ← if membership.value then do
          let raw ← SourceRows.record record rawRow
          let proof ← mkAppM ``Sem.Tv.SelectedRows.hit
            #[active, rawRow, record, raw.value, member, raw.equation]
          pure (raw.value, proof, raw.empty)
        else do
          let proof ← mkAppM ``Sem.Tv.SelectedRows.miss #[active, rawRow, record, member]
          pure (nil, proof, some (← mkEqRefl nil))
      checked ← mkAppM ``SourceRows.Rows.cons #[proof, checked]
      empty ← match empty, isEmpty with
        | some tail, some head => some <$> mkAppM ``SourceRows.Empty.cons #[head, tail]
        | _, _ => pure none
      input ← mkAppM ``List.cons #[record, input]
      values ← mkAppM ``List.cons #[value, values]
    let value ← DocumentFacts.namedValue (← mkAppM ``List.flatten #[values])
    let combined ← mkAppM ``SourceRows.flatMap_rows #[row, input, values, checked]
    let transported ← withLocalDeclD `records (← inferType source) fun records => do
      mkCongrArg (← mkLambdaFVars #[records] (← mkAppM ``List.flatMap #[row, records])) node.equation
    let proof ← mkEqTrans transported combined
    let emptyProof ← empty.mapM fun checked => mkAppM ``SourceRows.flatten_empty #[values, checked]
    discard <| SourceRows.certify source row value proof emptyProof

/-- One literal source node, at most 256 records. Raw rows and memberships
must already be prepared. No per-record selected fact is retained or named. -/
def prepareLeaf (source active : Expr) : MetaM Unit := do
  if #[source, active].any (fun e => e.hasFVar || e.hasMVar || e.hasLooseBVars) then
    throwError "tv.sparse.open"
  let node ← Source.getStaged source
  let .leaf records := node.shape | throwError "tv.sparse.leaf"
  unless node.element == mkConst ``Sem.Ir.MethodRecord do throwError "tv.sparse.type"
  if let some chosen ← ActiveLeaf.selection source active records.size then
    prepareSelected source active chosen
  else
    prepareInline source active node records
  -- Empty selections use one shared empty scan fact, not one fact per miss.
  discard <| PreparedWordScan.prepare (← mkListLit (mkConst ``Sem.WordScan) [])
  PreparedWordScan.preparePart source active

def prepareInactive (source active : Expr) : MetaM Unit := do
  InactiveRows.prepareRows source active
  PreparedWordScan.preparePart source active

/-- Joins and links compose only the immediate row and scan facts. -/
def prepareParent (source active : Expr) : MetaM Unit := do
  let node ← Source.getStaged source
  if let .leaf _ := node.shape then throwError "tv.sparse.parent"
  SelectedRows.preparePart source active
  PreparedWordScan.preparePart source active

elab "achates_tv_sparse_leaf " source:term:max active:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let source ← Elab.Term.elabTerm source none
    let active ← Elab.Term.elabTerm active none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    prepareLeaf (← instantiateMVars source) (← instantiateMVars active)

elab "achates_tv_sparse_inactive " source:term:max active:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let source ← Elab.Term.elabTerm source none
    let active ← Elab.Term.elabTerm active none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    prepareInactive (← instantiateMVars source) (← instantiateMVars active)

elab "achates_tv_sparse_parent " source:term:max active:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let source ← Elab.Term.elabTerm source none
    let active ← Elab.Term.elabTerm active none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    prepareParent (← instantiateMVars source) (← instantiateMVars active)

end AchatesProof.Tv.SparseSelectedRows
