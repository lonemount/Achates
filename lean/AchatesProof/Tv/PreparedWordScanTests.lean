import AchatesProof.Tv.PreparedWordScan

namespace AchatesProof.Tv.PreparedWordScanTests
open Lean Meta Elab Command

def a : Sem.WordScan := {cha := true, names := ["α", "A", "α"]}
def b : Sem.WordScan := {names := ["B"]}
def left : List Sem.WordScan := [a, b]
def empty : List Sem.WordScan := []
def joined : List Sem.WordScan := List.flatten [empty, left, left]

achates_tv_source left
achates_tv_source empty
achates_tv_source joined

/-- error: tv.scan.item.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do discard <| PreparedWordScan.prepare (mkConst ``left)

run_cmd liftTermElabM do
  discard <| PreparedWordScan.prepareItem (mkConst ``a)
  discard <| PreparedWordScan.prepareItem (mkConst ``b)

/-- error: tv.scan.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do discard <| PreparedWordScan.prepare (mkConst ``joined)

run_cmd liftTermElabM do
  discard <| PreparedWordScan.prepare (mkConst ``left)
  discard <| PreparedWordScan.prepare (mkConst ``empty)
  discard <| PreparedWordScan.prepare (mkConst ``joined)
  let fact ← PreparedWordScan.get (mkConst ``joined)
  unless fact.cha && fact.equation.isConst do throwError "scan did not retain CHA/named proof"
  let expected := toExpr (["α", "A", "α", "B", "α", "A", "α", "B"] : List String)
  unless ← isDefEq fact.names expected do throwError "scan changed name order/duplicates"
  unless (← Source.get fact.names).size == 8 do throwError "scan length was not composed"
  let type ← mkEq (← mkAppM ``Sem.wordsMerge #[mkConst ``joined]) fact.value
  unless ← isDefEq (← inferType fact.equation) type do throwError "wrong scan equation"

-- One record's own scan can contain more names than a source node's bound.
def large : Sem.WordScan := {names := List.replicate 257 "N"}
run_cmd liftTermElabM do
  let fact ← PreparedWordScan.prepareItem (mkConst ``large)
  let node ← Source.get fact.names
  unless node.size == 257 do throwError "large scan lost names"
  let .join children := node.shape | throwError "large scan was not partitioned"
  unless children.size == 2 do throwError "wrong scan partition"

def record : Sem.Ir.MethodRecord := .lifted {
  id := "root", params := [{name := "p", ty := .cls "N"}]}
def refused : Sem.Ir.MethodRecord := .refused "no" []
def records : List Sem.Ir.MethodRecord := [record, refused]
def active : List String := ["root"]
achates_tv_source records
achates_tv_source active
achates_tv_selected_record record
achates_tv_selected_record refused
achates_tv_word_record record
achates_tv_word_record refused
achates_tv_contains active "root"
achates_tv_contains active "no"
achates_tv_selected_member record active
achates_tv_selected_member refused active
achates_tv_word_member record active
achates_tv_word_member refused active
achates_tv_selected_rows records active
achates_tv_word_rows records active

run_cmd liftTermElabM do
  let mapper ← mkAppM ``Sem.Tv.SelectedRows.selected
    #[mkConst ``active, mkConst ``Sem.Tv.SelectedRows.scanRow]
  let rows ← SourceRows.get (mkConst ``records) mapper
  let scan ← PreparedWordScan.get rows.value
  unless ← isDefEq scan.names (toExpr (["N"] : List String)) do
    throwError "selected scan changed"

def unrelated : List Sem.WordScan := [a, b]
achates_tv_source unrelated
/-- error: tv.scan.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do discard <| PreparedWordScan.get (mkConst ``unrelated)

end AchatesProof.Tv.PreparedWordScanTests
