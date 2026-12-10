import AchatesProof.Tv.SelectedRows

namespace AchatesProof.Tv.SelectedRowsTests
open Lean Meta Elab Command

def refused : Sem.Ir.MethodRecord := .refused "same" []
def caller : Sem.Ir.MethodRecord := .lifted {
  id := "same", body := [.ite (.cmp "eq" (.const .I "0") (.const .I "1"))
    [.call "marker" [] (some "cha")] []]}
def marker : Sem.Ir.MethodRecord := .lifted {
  id := "marker", params := [{name := "m", ty := .cls "Marker", kind := .marker}],
  outlines := [{id := 0, body := [.ret (some (.load (.static "Globals" "k" .I)))]}]}
def inactive : Sem.Ir.MethodRecord := .lifted {
  id := "inactive", body := [.call "unreached" [],
    .ret (some (.load (.static "Other" "k" .I)))]}
def left : List Sem.Ir.MethodRecord := [refused, caller]
def right : List Sem.Ir.MethodRecord := [marker, caller, inactive]
def doc : Sem.Ir.Doc := {methods := List.flatten [left, right, left]}
def initial : List String := ["same"]
def callee : List String := ["marker"]
def active : List String := List.flatten [initial, callee, initial]

achates_tv_source left
achates_tv_source right
achates_tv_source doc.methods
achates_tv_source initial
achates_tv_source callee
achates_tv_source active

/-- error: tv.contains.unprepared -/
#guard_msgs in
achates_tv_selected_member caller active

run_cmd liftTermElabM do
  for key in ["same", "marker", "inactive"] do
    for source in [``initial, ``callee, ``active] do
      discard <| SourceContains.prepare (mkConst source) (mkStrLit key)

/-- error: tv.rows.record.unprepared -/
#guard_msgs in
achates_tv_selected_member caller active

achates_tv_selected_record refused
achates_tv_selected_record caller
achates_tv_selected_record marker
achates_tv_selected_record inactive
achates_tv_selected_member refused active
achates_tv_selected_member caller active
achates_tv_selected_member marker active
achates_tv_selected_member inactive active
achates_tv_selected_member caller active

/-- error: tv.rows.source.unprepared -/
#guard_msgs in
achates_tv_selected_index doc active

achates_tv_selected_rows left active
achates_tv_selected_rows right active
achates_tv_selected_rows doc.methods active
achates_tv_selected_index doc active
achates_tv_selected_index doc active

run_cmd liftTermElabM do
  let table ← SelectedRows.get (mkConst ``doc) (mkConst ``active)
  for fact in [table.calls, table.reads, table.scans] do
    unless fact.value.isConst && fact.equation.isConst do throwError "rows must be named"
  for proof in [table.stepEquation, table.readsEquation, table.scansEquation] do
    unless proof.isConst do throwError "root bridges must be named"
  unless ← isDefEq table.calls.value (toExpr (["marker", "marker", "marker"] : List String)) do
    throwError "call ordering, duplicates or inactivity changed"
  let key := mkAppN (mkConst ``Sem.FieldKey.mk)
    #[mkStrLit "Globals", mkStrLit "k", mkConst ``Sem.Ty.I]
  let expected ← mkListLit (mkConst ``Sem.FieldKey) [key]
  unless ← isDefEq table.reads.value expected do
    throwError "outline reads, refusal or inactivity changed"
  let cha ← mkAppM ``Sem.WordScan.cha #[← mkAppM ``Sem.wordsMerge #[table.scans.value]]
  unless ← isDefEq cha (toExpr true) do throwError "dead CHA scan disappeared"
  let query ← mkAppM ``Sem.Tv.ExpectedWords.scans
    #[← mkAppM ``Sem.Ir.Doc.methods #[mkConst ``doc], mkConst ``active]
  unless ← isDefEq (← inferType table.scansEquation) (← mkEq query table.scans.value) do
    throwError "scans have the wrong provenance"

-- Equivalent active/document aliases are separate exact preparation queries.
def activeAlias : List String := active
def docAlias : Sem.Ir.Doc := doc
/-- error: tv.selected.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| SelectedRows.get (mkConst ``doc) (mkConst ``activeAlias)
/-- error: tv.selected.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| SelectedRows.get (mkConst ``docAlias) (mkConst ``active)

/-- error: tv.selected.open -/
#guard_msgs in
run_cmd liftTermElabM do
  withLocalDeclD `ids (mkApp (mkConst ``List [Level.zero]) (mkConst ``String)) fun ids => do
    SelectedRows.prepareMember (mkConst ``caller) ids

-- With only the caller active, the marker outline is excluded compositionally.
achates_tv_contains initial "same"
achates_tv_contains initial "marker"
achates_tv_contains initial "inactive"
achates_tv_selected_member refused initial
achates_tv_selected_member caller initial
achates_tv_selected_member marker initial
achates_tv_selected_member inactive initial
achates_tv_selected_rows left initial
achates_tv_selected_rows right initial
achates_tv_selected_rows doc.methods initial
achates_tv_selected_index doc initial

run_cmd liftTermElabM do
  let table ← SelectedRows.get (mkConst ``doc) (mkConst ``initial)
  let some empty := table.reads.empty | throwError "selected empty reads were not certified"
  unless empty.isConst do throwError "selected emptiness must be named"
  let query ← mkAppM ``Sem.Tv.ExpectedWords.readRows
    #[← mkAppM ``Sem.Ir.Doc.methods #[mkConst ``doc], mkConst ``initial]
  let nil ← mkListLit (mkConst ``Sem.FieldKey) []
  let proof ← mkEqTrans table.readsEquation empty
  unless ← isDefEq (← inferType proof) (← mkEq query nil) do
    throwError "selected empty-read bridge disagrees"

-- A caller cannot register a false or open derived row to bypass the checker.
run_cmd liftTermElabM do
  let record := mkConst ``caller
  let row := mkConst ``Sem.Tv.SelectedRows.callRow
  let before ← SourceRows.record record row
  let nil ← mkListLit (mkConst ``String) []
  let rejected ← try
      discard <| SourceRows.certifyRecord record row nil (← mkEqRefl nil)
      pure false
    catch _ => pure true
  unless rejected do throwError "false row evidence was accepted"
  let after ← SourceRows.record record row
  unless before.value == after.value && before.equation == after.equation do
    throwError "failed replacement changed a checked row"

end AchatesProof.Tv.SelectedRowsTests
