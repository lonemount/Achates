import AchatesProof.Tv.SourceSelect
import AchatesProof.Tv.SelectedRows

/-! An inactive source part contributes no selected rows. Prove that fact
from named per-id lookup results, rather than materializing a selected fact
for each unrelated record and each method's active set. -/
namespace Sem.Tv.InactiveRows
open Ir

private def liveKey : MethodRecord → Option String
  | .lifted m => some m.id
  | .refused .. => none

/-- Refused records have no row, including when they precede a lifted record
with the same id. This predicate must therefore search lifted records only. -/
def livePredicate (id : String) : MethodRecord → Bool :=
  AchatesProof.Tv.SourceSelect.keyPredicate liveKey id

theorem live_order_hit (id : String) (record : MethodRecord) (hit : livePredicate id record = true) :
    AchatesProof.Tv.SourceOrder.singleKey MethodRecord.id record = [id] := by
  cases record with
  | refused => simp [livePredicate, liveKey, AchatesProof.Tv.SourceSelect.keyPredicate] at hit
  | lifted method =>
    exact AchatesProof.Tv.SourceOrder.single_hit MethodRecord.id id (.lifted method) hit

def Absent (records : List MethodRecord) (active : List String) : Prop :=
  ∀ id ∈ active, records.find? (livePredicate id) = none

inductive Keys (records : List MethodRecord) : List String → Prop where
  | nil : Keys records []
  | cons {id : String} {ids : List String}
      (head : records.find? (livePredicate id) = none) (tail : Keys records ids) :
      Keys records (id :: ids)

theorem absent_keys (records : List MethodRecord) (active : List String)
    (checked : Keys records active) : Absent records active := by
  induction checked with
  | nil => intro _ member; cases member
  | cons head tail ih =>
    intro id member
    rcases List.mem_cons.mp member with same | rest
    · subst id; exact head
    · exact ih id rest

inductive Parts (records : List MethodRecord) : List (List String) → Prop where
  | nil : Parts records []
  | cons {part : List String} {parts : List (List String)}
      (head : Absent records part) (tail : Parts records parts) : Parts records (part :: parts)

theorem absent_flatten (records : List MethodRecord) (parts : List (List String))
    (checked : Parts records parts) : Absent records parts.flatten := by
  induction checked with
  | nil => intro _ member; cases member
  | cons head tail ih =>
    intro id member
    rcases List.mem_append.mp member with first | rest
    · exact head id first
    · exact ih id rest

theorem absent_link (records : List MethodRecord) (active body : List String)
    (same : active = body) (checked : Absent records body) : Absent records active := by
  rw [same]; exact checked

theorem not_live (records : List MethodRecord) (active : List String)
    (checked : Absent records active) (m : Method) (member : .lifted m ∈ records) :
    active.contains m.id = false := by
  apply Bool.eq_false_iff.mpr
  intro hit
  have absent := List.find?_eq_none.mp (checked m.id (List.contains_iff_mem.mp hit))
  have bad := absent (.lifted m) member
  simp [livePredicate, AchatesProof.Tv.SourceSelect.keyPredicate, liveKey] at bad

theorem selected_empty {α : Type} (row : MethodRecord → List α)
    (refused : ∀ id reasons, row (.refused id reasons) = [])
    (records : List MethodRecord) (active : List String) (checked : Absent records active) :
    records.flatMap (SelectedRows.selected active row) = [] := by
  have all (record : MethodRecord) (member : record ∈ records) :
      SelectedRows.selected active row record = [] := by
    cases record with
    | refused id reasons => simp [SelectedRows.selected, refused]
    | lifted m =>
      simp only [SelectedRows.selected, MethodRecord.id,
        not_live records active checked m member, Bool.false_eq_true, ite_false]
  exact List.flatMap_eq_nil_iff.mpr all

theorem calls_empty (records : List MethodRecord) (active : List String)
    (checked : Absent records active) :
    records.flatMap (SelectedRows.selected active SelectedRows.callRow) = [] :=
  selected_empty _ (fun _ _ => rfl) records active checked

theorem reads_empty (records : List MethodRecord) (active : List String)
    (checked : Absent records active) :
    records.flatMap (SelectedRows.selected active PreparedRows.rawReadRow) = [] :=
  selected_empty _ (fun _ _ => rfl) records active checked

theorem scans_empty (records : List MethodRecord) (active : List String)
    (checked : Absent records active) :
    records.flatMap (SelectedRows.selected active SelectedRows.scanRow) = [] :=
  selected_empty _ (fun _ _ => rfl) records active checked

end Sem.Tv.InactiveRows

namespace AchatesProof.Tv.InactiveRows
open Lean Meta

private initialize facts : EnvExtension (ClosedMetadata.Cache Expr) ← ClosedMetadata.register Expr

private def query (source active : Expr) : MetaM Expr :=
  mkAppM ``Sem.Tv.InactiveRows.Absent #[source, active]

def get (source active : Expr) : MetaM Expr := do
  let some fact ← ClosedMetadata.find? facts (← query source active)
    | throwError "tv.inactive.unprepared"
  return fact

/-- At most one bounded active-source node. Its method source may be large:
the per-id selection equations are already named and never recomputed here. -/
def prepare (source active : Expr) (ordered := false) : MetaM Expr := do
  let key ← query source active
  if key.hasFVar || key.hasMVar || key.hasLooseBVars then throwError "tv.inactive.open"
  if let some fact ← ClosedMetadata.find? facts key then return fact
  let node ← Source.get active
  unless node.element == mkConst ``String do throwError "tv.inactive.type"
  let proof ← match node.shape with
    | .link child => get source child
    | .leaf entries =>
      let mut ids ← mkListLit (mkConst ``String) []
      let mut checked := mkApp (mkConst ``Sem.Tv.InactiveRows.Keys.nil) source
      for id in entries.toList.reverse do
        let name ← withTransparency .all <| whnf id
        let .lit (.strVal literal) := name | throwError "tv.inactive.id"
        let predicate := mkApp (mkConst ``Sem.Tv.InactiveRows.livePredicate) name
        let (value, equation) ← if ordered then do
          let project ← SourceOrder.projection source
          let keyOfHit ← mkAppM ``Sem.Tv.InactiveRows.live_order_hit #[name]
          SourceOrder.select project source predicate [literal] keyOfHit
        else do
          let selected ← SourceSelect.get source predicate
          pure (selected.value, selected.equation)
        unless value.isAppOfArity ``Option.none 1 do throwError "tv.inactive.live"
        let expected ← mkEq (← mkAppM ``List.find?
          #[mkApp (mkConst ``Sem.Tv.InactiveRows.livePredicate) id, source]) value
        let head := mkExpectedPropHint equation expected
        checked ← mkAppM ``Sem.Tv.InactiveRows.Keys.cons #[head, checked]
        ids ← mkAppM ``List.cons #[id, ids]
      mkAppM ``Sem.Tv.InactiveRows.absent_keys #[source, ids, checked]
    | .join children =>
      let partType := mkApp (mkConst ``List [Level.zero]) (mkConst ``String)
      let mut parts ← mkListLit partType []
      let mut checked := mkApp (mkConst ``Sem.Tv.InactiveRows.Parts.nil) source
      for child in children.toList.reverse do
        checked ← mkAppM ``Sem.Tv.InactiveRows.Parts.cons #[← get source child, checked]
        parts ← mkAppM ``List.cons #[child, parts]
      mkAppM ``Sem.Tv.InactiveRows.absent_flatten #[source, parts, checked]
  let proof ← DocumentFacts.proof (← mkAppM ``Sem.Tv.InactiveRows.absent_link
    #[source, active, node.body, node.equation, proof])
  ClosedMetadata.remember facts key proof
  return proof

/-- A fully inactive part needs no selected-record or raw-record facts.
The three empty rows come directly from the checked absence certificate. -/
def prepareRows (source active : Expr) : MetaM Unit := do
  let absent ← get source active
  for (mapper, theoremName) in [
      (``Sem.Tv.SelectedRows.callRow, ``Sem.Tv.InactiveRows.calls_empty),
      (``Sem.Tv.PreparedRows.rawReadRow, ``Sem.Tv.InactiveRows.reads_empty),
      (``Sem.Tv.SelectedRows.scanRow, ``Sem.Tv.InactiveRows.scans_empty)] do
    let row ← mkAppM ``Sem.Tv.SelectedRows.selected #[active, mkConst mapper]
    let proof ← mkAppM theoremName #[source, active, absent]
    let value := (← inferType proof).getAppArgs[2]!
    discard <| SourceRows.certify source row value proof (some (← mkEqRefl value))

elab "achates_tv_live_select " source:term:max id:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let source ← Elab.Term.elabTerm source none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    let predicate := mkApp (mkConst ``Sem.Tv.InactiveRows.livePredicate) (mkStrLit id.getString)
    discard <| SourceSelect.prepare (← instantiateMVars source) predicate

private def elaborate (source active : Syntax) (ordered : Bool) : Elab.Command.CommandElabM Unit :=
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let source ← Elab.Term.elabTerm source none
    let active ← Elab.Term.elabTerm active none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepare (← instantiateMVars source) (← instantiateMVars active) ordered

elab "achates_tv_inactive " source:term:max active:term : command => elaborate source active false

elab "achates_tv_inactive_ordered " source:term:max active:term : command => elaborate source active true

elab "achates_tv_inactive_rows " source:term:max active:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let source ← Elab.Term.elabTerm source none
    let active ← Elab.Term.elabTerm active none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    prepareRows (← instantiateMVars source) (← instantiateMVars active)

end AchatesProof.Tv.InactiveRows
