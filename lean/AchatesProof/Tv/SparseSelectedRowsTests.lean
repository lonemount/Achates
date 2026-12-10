import AchatesProof.Tv.ProductionActivation

namespace AchatesProof.Tv.SparseSelectedRowsTests
open Lean Meta Elab Command

def refused : Sem.Ir.MethodRecord := .refused "a" []
def a : Sem.Ir.MethodRecord := .lifted {
  id := "a", params := [{name := "p", ty := .cls "A"}],
  body := [.call "outside" [], .ret (some (.load (.static "K" "x" .I)))]}
def b : Sem.Ir.MethodRecord := .lifted {
  id := "b", params := [{name := "noise", ty := .cls "Noise"}],
  body := [.ret (some (.load (.static "Noise" "x" .I)))]}
def left : List Sem.Ir.MethodRecord := [refused, a, b, a]
def baseline : List Sem.Ir.MethodRecord := [refused, a, b, a]
def dead : List Sem.Ir.MethodRecord := [b]
def alias : List Sem.Ir.MethodRecord := left
def doc : Sem.Ir.Doc := {methods := List.flatten [alias, dead]}
def active : List String := ["a", "outside"]

achates_tv_source left
achates_tv_source baseline
achates_tv_source dead
achates_tv_source alias
achates_tv_source doc.methods
achates_tv_source active

/-- error: tv.sparse.leaf -/
#guard_msgs in
achates_tv_sparse_leaf doc.methods active
/-- error: tv.sparse.parent -/
#guard_msgs in
achates_tv_sparse_parent left active
/-- error: tv.contains.unprepared -/
#guard_msgs in
achates_tv_sparse_leaf left active

achates_tv_contains active "a"
achates_tv_contains active "b"
/-- error: tv.rows.record.unprepared -/
#guard_msgs in
achates_tv_sparse_leaf left active

achates_tv_selected_record refused
achates_tv_selected_record a
achates_tv_selected_record b
achates_tv_word_record refused
achates_tv_word_record a
achates_tv_word_record b
run_cmd liftTermElabM do
  ActiveLeaf.prepareRecordKey (mkConst ``refused) "a"
  ActiveLeaf.prepareRecordKey (mkConst ``a) "a"
  ActiveLeaf.prepareRecordKey (mkConst ``b) "b"

achates_tv_active_key active 0
achates_tv_active_key active 1
achates_tv_active_members_part left active 0 filter
achates_tv_sparse_leaf left active
achates_tv_sparse_leaf left active

-- The leaf has named final equations, without filling a selected-record
-- cache entry for every record in the document and every method's query.
/-- error: tv.rows.record.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  let mapper ← mkAppM ``Sem.Tv.SelectedRows.selected
    #[mkConst ``active, mkConst ``Sem.Tv.SelectedRows.callRow]
  discard <| SourceRows.record (mkConst ``a) mapper

achates_tv_live_select dead "a"
achates_tv_live_select dead "outside"
achates_tv_inactive dead active
achates_tv_sparse_inactive dead active
achates_tv_sparse_parent alias active
achates_tv_sparse_parent doc.methods active
achates_tv_selected_index doc active

run_cmd liftTermElabM do
  let tables ← SelectedRows.get (mkConst ``doc) (mkConst ``active)
  unless ← isDefEq tables.calls.value (toExpr (["outside", "outside"] : List String)) do
    throwError "sparse calls changed duplicate source records"
  let scan ← PreparedWordScan.get tables.scans.value
  unless ← isDefEq scan.names (toExpr (["A", "A"] : List String)) do
    throwError "sparse scans changed order or selected inactive names"
  unless tables.calls.equation.isConst && tables.reads.equation.isConst && scan.equation.isConst do
    throwError "sparse facts are not named"

-- Compare all three exact row equations with the existing per-record path
-- on this small source, including a refused-first duplicate id.
achates_tv_selected_member refused active
achates_tv_selected_member a active
achates_tv_selected_member b active
achates_tv_selected_rows baseline active
run_cmd liftTermElabM do
  for mapper in [``Sem.Tv.SelectedRows.callRow, ``Sem.Tv.PreparedRows.rawReadRow,
      ``Sem.Tv.SelectedRows.scanRow] do
    let mapper ← mkAppM ``Sem.Tv.SelectedRows.selected #[mkConst ``active, mkConst mapper]
    let sparse ← SourceRows.get (mkConst ``left) mapper
    let old ← SourceRows.get (mkConst ``baseline) mapper
    unless ← isDefEq sparse.value old.value do throwError "sparse row differs from semantic baseline"

end AchatesProof.Tv.SparseSelectedRowsTests
