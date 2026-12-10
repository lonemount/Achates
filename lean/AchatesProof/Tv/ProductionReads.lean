import AchatesProof.Tv.ProductionActivation
import AchatesProof.Tv.PreparedConstants
import AchatesProof.Tv.PreparedReadInventory

namespace AchatesProof.Tv.ProductionReads
open Lean Meta

private def fieldKeys : Expr := mkApp (mkConst ``List [Level.zero]) (mkConst ``Sem.FieldKey)
private def rawRow : Expr := mkConst ``Sem.Tv.PreparedRows.rawReadRow

elab "achates_tv_read_leaf " handle:str keys:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let keys ← Elab.Term.elabTermEnsuringType keys fieldKeys
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    ProductionActivation.install handle.getString (← instantiateMVars keys)

elab "achates_tv_read_join " handle:str " [" children:str,* "]" : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let children := children.getElems
    unless children.size ≤ Source.limit do throwError "tv.read.inventory.bound"
    let values ← children.toList.mapM (ProductionActivation.activeList ·.getString)
    let list ← mkListLit fieldKeys values
    ProductionActivation.install handle.getString (← mkAppM ``List.flatten #[list])

elab "achates_tv_read% " handle:str : term => ProductionActivation.activeList handle.getString

private def selectedReads (source active : Expr) : MetaM Expr := do
  let row ← mkAppM ``Sem.Tv.SelectedRows.selected #[active, rawRow]
  return (← SourceRows.get source row).value

-- This traversal starts at one named record's raw row, never a selected part.
partial def visitRecord (source : Expr) (visit : Expr → MetaM Unit) : MetaM Unit := do
  match (← Source.get source).shape with
  | .leaf _ => pure ()
  | .link child => visitRecord child visit
  | .join children => for child in children do visitRecord child visit
  visit source

private theorem read_key_order_hit (key candidate : Sem.FieldKey)
    (hit : Sem.Tv.readKeyMatches key candidate = true) :
    SourceOrder.fieldKey candidate = SourceOrder.fieldKey key :=
  congrArg SourceOrder.fieldKey (of_decide_eq_true hit)

elab "achates_tv_read_inventory_key " inventory:term:max key:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let inventory ← Elab.Term.elabTermEnsuringType inventory fieldKeys
    let key ← Elab.Term.elabTermEnsuringType key (mkConst ``Sem.FieldKey)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    let inventory ← instantiateMVars inventory
    let key ← withTransparency .all <| Meta.reduce (← instantiateMVars key)
    let predicate ← mkAppM ``Sem.Tv.readKeyMatches #[key]
    let wanted ← SourceOrder.readKey (← mkAppM ``SourceOrder.fieldKey #[key])
    let (value, proof) ← SourceOrder.select (mkConst ``SourceOrder.fieldKey) inventory predicate
      wanted (← mkAppM ``read_key_order_hit #[key])
    unless value.isAppOfArity ``Option.some 2 do throwError "tv.read.inventory.key_missing"
    SourceAny.prepareFromFind inventory predicate value proof

elab "achates_tv_read_origin " doc:term:max id:str origin:str key:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let key ← Elab.Term.elabTermEnsuringType key (mkConst ``Sem.FieldKey)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    let doc ← instantiateMVars doc
    let key ← withTransparency .all <| Meta.reduce (← instantiateMVars key)
    let id := mkStrLit id.getString
    let origin := mkStrLit origin.getString
    let source ← mkAppM ``Sem.Ir.Doc.methods #[doc]
    let selected ← SourceSelect.get source (← SourceSelect.predicate (mkConst ``Sem.Ir.MethodRecord) origin)
    unless selected.value.isAppOfArity ``Option.some 2 do throwError "tv.read.origin.lookup"
    let record := selected.value.appArg!
    let lifted ← withTransparency .all <| whnf record
    unless lifted.isAppOfArity ``Sem.Ir.MethodRecord.lifted 1 do throwError "tv.read.origin.lookup"
    let active ← SourceContains.get (← mkAppM ``Sem.activation #[doc, id]) origin
    unless active.value do throwError "tv.read.origin.inactive"
    let raw ← SourceRows.record record rawRow
    let predicate ← mkAppM ``Sem.Tv.readKeyMatches #[key]
    visitRecord raw.value fun source => discard <| SourceAny.prepare source predicate
    let found ← SourceAny.get raw.value predicate
    unless found.value do throwError "tv.read.origin.missing"
    let proof ← mkAppM ``Sem.Tv.read_mem_record
      #[doc, id, lifted.appArg!, raw.value, key, selected.equation, active.equation, raw.equation, found.equation]
    PreparedReadInventory.certifyOrigin doc id key proof

elab "achates_tv_read_record_any " record:term:max key:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let record ← Elab.Term.elabTermEnsuringType record (mkConst ``Sem.Ir.MethodRecord)
    let key ← Elab.Term.elabTermEnsuringType key (mkConst ``Sem.FieldKey)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    let raw ← SourceRows.record (← instantiateMVars record) rawRow
    let predicate ← mkAppM ``Sem.Tv.readKeyMatches #[← instantiateMVars key]
    visitRecord raw.value fun source => discard <| SourceAny.prepare source predicate

elab "achates_tv_read_part_any " source:term:max active:term:max key:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let source ← Elab.Term.elabTerm source none
    let active ← Elab.Term.elabTerm active none
    let key ← Elab.Term.elabTermEnsuringType key (mkConst ``Sem.FieldKey)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    let raw ← selectedReads (← instantiateMVars source) (← instantiateMVars active)
    let predicate ← mkAppM ``Sem.Tv.readKeyMatches #[← instantiateMVars key]
    discard <| SourceAny.prepare (← mkListLit (mkConst ``Sem.FieldKey) []) predicate
    discard <| SourceAny.prepare raw predicate

def coverage (doc id inventory source : Expr) : MetaM Unit := do
  PreparedReadInventory.prepareCoverage doc id inventory source
  PreparedStatic.prepareReads doc source

elab "achates_tv_read_record_coverage " doc:term:max id:str record:term:max inventory:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let record ← Elab.Term.elabTermEnsuringType record (mkConst ``Sem.Ir.MethodRecord)
    let inventory ← Elab.Term.elabTermEnsuringType inventory fieldKeys
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    let raw ← SourceRows.record (← instantiateMVars record) rawRow
    visitRecord raw.value (coverage (← instantiateMVars doc) (mkStrLit id.getString)
      (← instantiateMVars inventory))

elab "achates_tv_read_part_coverage " doc:term:max id:str source:term:max active:term:max inventory:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let source ← Elab.Term.elabTerm source none
    let active ← Elab.Term.elabTerm active none
    let inventory ← Elab.Term.elabTermEnsuringType inventory fieldKeys
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    let doc ← instantiateMVars doc
    let id := mkStrLit id.getString
    let inventory ← instantiateMVars inventory
    let raw ← selectedReads (← instantiateMVars source) (← instantiateMVars active)
    coverage doc id inventory (← mkListLit (mkConst ``Sem.FieldKey) [])
    coverage doc id inventory raw

elab "achates_tv_empty_reads " doc:term:max id:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    let doc ← instantiateMVars doc
    let id := mkStrLit id.getString
    PreparedReadInventory.prepareEmpty doc id
    PreparedStatic.prepareEmpty doc id

end AchatesProof.Tv.ProductionReads
