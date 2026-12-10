import AchatesProof.Tv.ProductionReads
import AchatesProof.Tv.WordClosure

namespace Sem.Tv.ReachedRows
open Ir
open AchatesProof.Tv.SourceOrder (Ordered singleKey)

private theorem equal_of_ordered_members {α : Type} {r : α → α → Prop}
    (asymm : ∀ {a b}, r a b → ¬ r b a) (left right : List α)
    (hl : left.Pairwise r) (hr : right.Pairwise r)
    (members : ∀ x, x ∈ left ↔ x ∈ right) : left = right := by
  induction left generalizing right with
  | nil =>
    cases right with
    | nil => rfl
    | cons head rest =>
      exact False.elim (by simpa using (members head).mpr (List.mem_cons_self))
  | cons head rest ih =>
    cases right with
    | nil =>
      exact False.elim (by simpa using (members head).mp (List.mem_cons_self))
    | cons next more =>
      have leftOrder := List.pairwise_cons.mp hl
      have rightOrder := List.pairwise_cons.mp hr
      have eq : head = next := by
        by_cases eq : head = next
        · exact eq
        · have h := (List.mem_cons.mp ((members head).mp (List.mem_cons_self))).resolve_left eq
          have n := (List.mem_cons.mp ((members next).mpr (List.mem_cons_self))).resolve_left (Ne.symm eq)
          exact False.elim (asymm (leftOrder.1 next n) (rightOrder.1 head h))
      subst next
      congr 1
      apply ih more leftOrder.2 rightOrder.2
      intro item
      constructor
      · intro h
        have ne : item ≠ head := fun eq => by
          subst item
          exact asymm (leftOrder.1 head h) (leftOrder.1 head h)
        exact (List.mem_cons.mp ((members item).mp (List.mem_cons_of_mem head h))).resolve_left ne
      · intro h
        have ne : item ≠ head := fun eq => by
          subst item
          exact asymm (rightOrder.1 head h) (rightOrder.1 head h)
        exact (List.mem_cons.mp ((members item).mpr (List.mem_cons_of_mem head h))).resolve_left ne

private theorem selected_id {doc : Doc} {id : String} {record : MethodRecord}
    (selected : findMethod doc id = some record) : record.id = id := by
  have matched : (record.id == id) = true :=
    List.find?_some (p := fun item : MethodRecord => item.id == id) selected
  exact eq_of_beq matched

private theorem find_of_mem (doc : Doc) (record : MethodRecord)
    (ordered : Ordered (singleKey MethodRecord.id) doc.methods)
    (member : record ∈ doc.methods) : findMethod doc record.id = some record := by
  cases selected : findMethod doc record.id with
  | none =>
    have notFound := List.find?_eq_none.mp selected record member
    simp at notFound
  | some other =>
    have otherMember := List.mem_of_find?_eq_some selected
    obtain ⟨i, hi⟩ := List.mem_iff_getElem?.mp member
    obtain ⟨j, hj⟩ := List.mem_iff_getElem?.mp otherMember
    have same := congrArg (singleKey id) (selected_id selected)
    rw [AchatesProof.Tv.SourceOrder.unique_at ordered hj hi same]

private theorem filter_eq_lookups (doc : Doc) (active : List String)
    (documentOrder : Ordered (singleKey MethodRecord.id) doc.methods)
    (activeOrder : Ordered (singleKey id) active) :
    doc.methods.filter (fun record => active.contains record.id) =
      active.filterMap (findMethod doc) := by
  apply equal_of_ordered_members (r := fun a b : MethodRecord => singleKey MethodRecord.id a < singleKey MethodRecord.id b)
  · intro a b ab ba
    exact List.lt_irrefl _ (List.lt_trans ab ba)
  · exact List.pairwise_filter.mpr (documentOrder.imp fun h _ _ => h)
  · apply activeOrder.filterMap (findMethod doc)
    intro i j order a ha b hb
    simpa only [singleKey, id_eq, selected_id ha, selected_id hb] using order
  · intro record
    rw [List.mem_filter, List.mem_filterMap]
    constructor
    · rintro ⟨member, present⟩
      exact ⟨record.id, List.contains_iff_mem.mp present, find_of_mem doc record documentOrder member⟩
    · rintro ⟨id, present, found⟩
      exact ⟨List.mem_of_find?_eq_some found, List.contains_iff_mem.mpr (selected_id found ▸ present)⟩

def rowOf {α : Type} (doc : Doc) (row : MethodRecord → List α) (id : String) : List α :=
  match findMethod doc id with
  | some record => row record
  | none => []

theorem row_hit {α : Type} (doc : Doc) (row : MethodRecord → List α) (id : String)
    (record : MethodRecord) (values : List α)
    (selected : findMethod doc id = some record) (raw : row record = values) :
    rowOf doc row id = values := by simp [rowOf, selected, raw]

theorem row_miss {α : Type} (doc : Doc) (row : MethodRecord → List α) (id : String)
    (selected : findMethod doc id = none) : rowOf doc row id = [] := by
  simp [rowOf, selected]

private theorem filter_rows {α : Type} (records : List MethodRecord) (active : List String)
    (row : MethodRecord → List α) :
    records.flatMap (SelectedRows.selected active row) =
      (records.filter (fun record => active.contains record.id)).flatMap row := by
  induction records with
  | nil => rfl
  | cons record rest ih =>
    cases present : active.contains record.id <;>
      simp only [List.flatMap_cons, List.filter_cons, SelectedRows.selected, present,
        Bool.false_eq_true, ite_true, ite_false, List.nil_append, ih]

private theorem lookup_rows {α : Type} (doc : Doc) (active : List String)
    (row : MethodRecord → List α) :
    (active.filterMap (findMethod doc)).flatMap row = active.flatMap (rowOf doc row) := by
  induction active with
  | nil => rfl
  | cons key rest ih =>
    cases h : findMethod doc key <;> simp [rowOf, h, ih]

theorem selected_rows {α : Type} (doc : Doc) (active : List String)
    (row : MethodRecord → List α) (values : List α)
    (documentOrder : Ordered (singleKey MethodRecord.id) doc.methods)
    (activeOrder : Ordered (singleKey id) active)
    (checked : active.flatMap (rowOf doc row) = values) :
    doc.methods.flatMap (SelectedRows.selected active row) = values := by
  rw [filter_rows, filter_eq_lookups doc active documentOrder activeOrder, lookup_rows, checked]

end Sem.Tv.ReachedRows

namespace AchatesProof.Tv.ReachedRows
open Lean Meta

private def mappers : Array Name := #[``Sem.Tv.SelectedRows.callRow,
  ``Sem.Tv.PreparedRows.rawReadRow, ``Sem.Tv.SelectedRows.scanRow]

private def reachedMapper (doc row : Expr) : MetaM Expr :=
  mkAppM ``Sem.Tv.ReachedRows.rowOf #[doc, row]

private def prepareRecord (doc key : Expr) : MetaM Unit := do
  let methods ← mkAppM ``Sem.Ir.Doc.methods #[doc]
  let result ← SourceSelect.get methods (mkApp (mkConst ``SourceSelect.methodPredicate) key)
  if result.value.isAppOfArity ``Option.some 2 then
    let record := result.value.appArg!
    SelectedRows.prepareRecord record
    PreparedWordScan.prepareRecord record
    WordClosure.prepareScanRecord doc record
    for name in mappers do
      let row := mkConst name
      let fact ← SourceRows.record record row
      let checked ← mkAppM ``Sem.Tv.ReachedRows.row_hit
        #[doc, row, key, record, fact.value, result.equation, fact.equation]
      discard <| SourceRows.certifyRecord key (← reachedMapper doc row) fact.value checked fact.empty
  else
    unless result.value.isAppOfArity ``Option.none 1 do throwError "tv.reached.record"
    for name in mappers do
      let row := mkConst name
      let proof ← mkAppM ``Sem.Tv.ReachedRows.row_miss #[doc, row, key, result.equation]
      let nil := (← inferType proof).getAppArgs[2]!
      discard <| SourceRows.certifyRecord key (← reachedMapper doc row) nil proof (some (← mkEqRefl nil))
      if name == ``Sem.Tv.SelectedRows.scanRow then
        discard <| PreparedWordScan.prepare nil
        WordClosure.prepareScanSource doc nil

private theorem key_of_hit (key item : String) (hit : (item == key) = true) :
    SourceOrder.stringKey item = [key] := by rw [eq_of_beq hit]; rfl

private def prepareMember (active key : Expr) (literal : String) : MetaM Unit := do
  let predicate ← withLocalDeclD `item (mkConst ``String) fun item => do
    mkLambdaFVars #[item] (← mkAppM ``BEq.beq #[item, key])
  let (value, proof) ← SourceOrder.select (mkConst ``SourceOrder.stringKey) active predicate
    [literal] (← mkAppM ``key_of_hit #[key])
  unless value.isAppOfArity ``Option.some 2 do throwError "tv.reached.member"
  let member ← mkAppM ``List.mem_of_find?_eq_some #[proof]
  SourceContains.certifyMember active key member

private def preparePart (doc part active : Expr) : MetaM Unit := do
  let calls ← SourceRows.prepare part (← reachedMapper doc (mkConst mappers[0]!))
  discard <| SourceRows.prepare part (← reachedMapper doc (mkConst mappers[1]!))
  let scans ← SourceRows.prepare part (← reachedMapper doc (mkConst mappers[2]!))
  let nil ← mkListLit (mkConst ``String) []
  discard <| Source.prepare nil
  discard <| SourceSubset.prepare nil active
  discard <| SourceSubset.prepare calls.value active
  discard <| PreparedWordScan.prepare scans.value
  WordClosure.prepareScanSource doc scans.value

private def prepareIndex (doc active : Expr) : MetaM Unit := do
  let methods ← mkAppM ``Sem.Ir.Doc.methods #[doc]
  let documentOrder ← SourceOrder.orderProof methods
  let activeOrder ← SourceOrder.orderProof active
  for name in mappers do
    let row := mkConst name
    let fact ← SourceRows.get active (← reachedMapper doc row)
    let equality ← mkAppM ``Sem.Tv.ReachedRows.selected_rows
      #[doc, active, row, fact.value, documentOrder, activeOrder, fact.equation]
    let selected ← mkAppM ``Sem.Tv.SelectedRows.selected #[active, row]
    discard <| SourceRows.certify methods selected fact.value equality fact.empty
  discard <| SelectedRows.prepareIndex doc active

private def elaborate (doc : Syntax) (run : Expr → Elab.Term.TermElabM Unit) :
    Elab.Command.CommandElabM Unit :=
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    run (← instantiateMVars doc)

elab "achates_tv_reached_record " doc:term:max key:str : command =>
  elaborate doc fun d => prepareRecord d (mkStrLit key.getString)

elab "achates_tv_reached_member " active:term:max key:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let active ← Elab.Term.elabTerm active none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    prepareMember (← instantiateMVars active) (mkStrLit key.getString) key.getString

elab "achates_tv_reached_part " doc:term:max part:term:max active:term : command =>
  elaborate doc fun d => do
    let part ← Elab.Term.elabTerm part none
    let active ← Elab.Term.elabTerm active none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    preparePart d (← instantiateMVars part) (← instantiateMVars active)

elab "achates_tv_reached_index " doc:term:max active:term : command =>
  elaborate doc fun d => do
    let active ← Elab.Term.elabTerm active none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    prepareIndex d (← instantiateMVars active)

elab "achates_tv_reached_read_coverage " doc:term:max id:str part:term:max inventory:term : command =>
  elaborate doc fun d => do
    let part ← Elab.Term.elabTerm part none
    let inventory ← Elab.Term.elabTerm inventory none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    let part ← instantiateMVars part
    let inventory ← instantiateMVars inventory
    let id := mkStrLit id.getString
    let reached ← SourceRows.get part (← reachedMapper d (mkConst mappers[1]!))
    let nil ← mkListLit (mkConst ``Sem.FieldKey) []
    discard <| Source.prepare nil
    ProductionReads.coverage d id inventory nil
    ProductionReads.coverage d id inventory reached.value

end AchatesProof.Tv.ReachedRows
