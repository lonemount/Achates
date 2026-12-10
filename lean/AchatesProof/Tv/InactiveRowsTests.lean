import AchatesProof.Tv.InactiveRows
import AchatesProof.Tv.PreparedWordScan

namespace AchatesProof.Tv.InactiveRowsTests
open Lean Meta Elab Command

def refusedA : Sem.Ir.MethodRecord := .refused "a" []
def liftedA : Sem.Ir.MethodRecord := .lifted {id := "a", body := [.call "external" []]}
def refusedB : Sem.Ir.MethodRecord := .refused "b" []
def left : List Sem.Ir.MethodRecord := [refusedA, liftedA]
def right : List Sem.Ir.MethodRecord := [refusedB]
def root : List Sem.Ir.MethodRecord := List.flatten [left, right, left]
def doc : Sem.Ir.Doc := {methods := root}
def ids1 : List String := ["b"]
def ids2 : List String := ["external", "b"]
def active : List String := List.flatten [ids1, ids2]
def live : List String := ["a"]

achates_tv_source left
achates_tv_source right
achates_tv_source root
achates_tv_source doc.methods
achates_tv_source ids1
achates_tv_source ids2
achates_tv_source active
achates_tv_source live

/-- error: tv.inactive.unprepared -/
#guard_msgs in
achates_tv_inactive_rows left active
/-- error: tv.select.unprepared -/
#guard_msgs in
achates_tv_inactive left ids1

achates_tv_live_select left "b"
achates_tv_live_select right "b"
achates_tv_live_select root "b"
achates_tv_live_select doc.methods "b"
achates_tv_live_select left "external"
achates_tv_live_select right "external"
achates_tv_live_select root "external"
achates_tv_live_select doc.methods "external"

-- A refused record is empty even if its id is active. No selected-member
-- or raw-record preparation appears anywhere in this test's schedule.
achates_tv_inactive left ids1
achates_tv_inactive left ids2
achates_tv_inactive left active
achates_tv_inactive right ids1
achates_tv_inactive right ids2
achates_tv_inactive right active
achates_tv_inactive root ids1
achates_tv_inactive root ids2
achates_tv_inactive root active
achates_tv_inactive_rows left active
achates_tv_inactive_rows right active
achates_tv_selected_rows root active
achates_tv_selected_rows doc.methods active
achates_tv_selected_index doc active
achates_tv_word_rows left active
achates_tv_word_rows right active
achates_tv_word_rows root active
achates_tv_word_rows doc.methods active

run_cmd liftTermElabM do
  let tables ← SelectedRows.get (mkConst ``doc) (mkConst ``active)
  unless tables.calls.empty.isSome && tables.reads.empty.isSome && tables.scans.empty.isSome do
    throwError "empty certificates lost"
  let scan ← PreparedWordScan.get tables.scans.value
  unless !scan.cha && (← Source.get scan.names).size == 0 do throwError "inactive scan changed"
  unless (← InactiveRows.get (mkConst ``root) (mkConst ``active)).isConst do
    throwError "absence proof was not named"

-- First-match semantics of method lookup cannot justify this exclusion:
-- the later lifted duplicate still contributes to selected semantic rows.
achates_tv_live_select left "a"
/-- error: tv.inactive.live -/
#guard_msgs in
achates_tv_inactive left live

def ordered : List Sem.Ir.MethodRecord := [liftedA, refusedB]
achates_tv_source ordered
achates_tv_order_key ordered 0
achates_tv_order_key ordered 1
achates_tv_order_merge ordered 0 2
achates_tv_order ordered
achates_tv_inactive_ordered ordered ids1
achates_tv_inactive_ordered ordered ids2
achates_tv_inactive_ordered ordered active
achates_tv_inactive_rows ordered active

/-- error: tv.inactive.live -/
#guard_msgs in
achates_tv_inactive_ordered ordered live

def unrelated : List Sem.Ir.MethodRecord := left
achates_tv_source unrelated
/-- error: tv.select.unprepared -/
#guard_msgs in
achates_tv_inactive unrelated ids1

/-- error: tv.inactive.open -/
#guard_msgs in
run_cmd liftTermElabM do
  withLocalDeclD `ids (← inferType (mkConst ``active)) fun ids => do
    discard <| InactiveRows.prepare (mkConst ``left) ids

-- Registration is proof-driven, not a promise that the caller's nil is
-- accurate. This attempted nonempty call-row replacement is rejected.
run_cmd liftTermElabM do
  let row ← mkAppM ``Sem.Tv.SelectedRows.selected
    #[mkConst ``live, mkConst ``Sem.Tv.SelectedRows.callRow]
  let value ← mkListLit (mkConst ``String) []
  let rejected ← try
      discard <| SourceRows.certify (mkConst ``left) row value (← mkEqRefl value)
      pure false
    catch _ => pure true
  unless rejected do throwError "false source-row registration accepted"

end AchatesProof.Tv.InactiveRowsTests
