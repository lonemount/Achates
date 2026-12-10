import AchatesProof.Tv.PreparedRows

namespace AchatesProof.Tv.PreparedRowsTests
open Lean Meta Elab Command

def refused : Sem.Ir.MethodRecord := .refused "same" []
def caller : Sem.Ir.MethodRecord := .lifted {
  id := "same", params := [{name := "x", ty := .cls "Leaf"}],
  body := [.ite (.cmp "eq" (.const .I "0") (.const .I "1"))
    [.call "marker" [] (some "cha")] []]}
def marker : Sem.Ir.MethodRecord := .lifted {
  id := "marker", params := [{name := "m", ty := .cls "Marker", kind := .marker}],
  outlines := [{id := 0, body := [.ret (some (.load (.static "Globals" "k" .I)))]}]}
def left : List Sem.Ir.MethodRecord := [refused, caller]
def right : List Sem.Ir.MethodRecord := [marker, caller]
def doc : Sem.Ir.Doc := {methods := List.flatten [left, right]}

achates_tv_source left
achates_tv_source right
achates_tv_source doc.methods

/-- error: tv.rows.source.unprepared -/
#guard_msgs in
achates_tv_index doc

achates_tv_method_record refused
achates_tv_method_record caller
achates_tv_method_record marker
achates_tv_method_rows left
achates_tv_method_rows right
achates_tv_method_rows doc.methods
achates_tv_index doc
achates_tv_index doc

run_cmd liftTermElabM do
  let tables ← PreparedRows.get (mkConst ``doc)
  for (name, fact, proof) in [( ``Sem.Tv.callIndex, tables.calls, tables.callsEquation),
      (``Sem.Tv.readIndex, tables.reads, tables.readsEquation),
      (``Sem.Tv.docReads, tables.rawReads, tables.rawReadsEquation)] do
    let query ← mkAppM name #[mkConst ``doc]
    unless proof.isConst && fact.value.isConst do throwError "index facts must be named"
    unless ← isDefEq (← inferType proof) (← mkEq query fact.value) do
      throwError "index bridge disagrees"
  unless tables.rawReads.empty.isNone do throwError "outline's static read was lost"
  let expected := toExpr (["marker", "marker"] : List String)
  let strings := mkApp (mkConst ``List [Level.zero]) (mkConst ``String)
  let snd := mkAppN (mkConst ``Prod.snd [Level.zero, Level.zero]) #[mkConst ``String, strings]
  let calls ← mkAppM ``List.flatMap #[snd, tables.calls.value]
  unless ← isDefEq calls expected do throwError "dead calls, duplicate or refused rows changed"

-- Empty-read evidence composes through the tree, without asking the root
-- evaluator to discover that every record contributes an empty list.
def noReads : Sem.Ir.Doc := {methods := List.flatten [left, left]}
achates_tv_source noReads.methods
achates_tv_method_rows noReads.methods
achates_tv_index noReads

run_cmd liftTermElabM do
  let tables ← PreparedRows.get (mkConst ``noReads)
  let some empty := tables.rawReads.empty | throwError "empty reads were not certified"
  unless empty.isConst do throwError "empty evidence must be named"
  let proof ← mkEqTrans tables.rawReadsEquation empty
  let query ← mkAppM ``Sem.Tv.docReads #[mkConst ``noReads]
  let nil ← mkListLit (mkConst ``Sem.FieldKey) []
  unless ← isDefEq (← inferType proof) (← mkEq query nil) do
    throwError "empty-read certificate disagrees"

def unprepared : Sem.Ir.Doc := noReads
/-- error: tv.index.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| PreparedRows.get (mkConst ``unprepared)

end AchatesProof.Tv.PreparedRowsTests
