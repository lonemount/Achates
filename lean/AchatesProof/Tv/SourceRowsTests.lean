import AchatesProof.Tv.SourceRows

namespace AchatesProof.Tv.SourceRowsTests
open Lean Meta Elab Command

def a : Nat := 2
def b : Nat := 0
def c : Nat := 3
def row (n : Nat) : List Nat := if n == 0 then [] else [n, n + 10]
def otherRow (n : Nat) : List Nat := [n]
def left : List Nat := [a, b]
def right : List Nat := [c]
def empty : List Nat := []
def joined : List Nat := List.flatten [left, empty, right, left]
def alias : List Nat := joined

achates_tv_source left
achates_tv_source right
achates_tv_source empty
achates_tv_source joined
achates_tv_source alias

/-- error: tv.rows.record.unprepared -/
#guard_msgs in
achates_tv_rows row left

achates_tv_row row a
achates_tv_row row b
achates_tv_row row c
achates_tv_row row c
achates_tv_rows row left
achates_tv_rows row right
achates_tv_rows row empty
achates_tv_rows row joined
achates_tv_rows row alias

run_cmd liftTermElabM do
  let fact ← SourceRows.get (mkConst ``joined) (mkConst ``row)
  unless fact.value.isConst && fact.equation.isConst do throwError "row facts must be named"
  let actual ← withTransparency .all <| Meta.reduce fact.value
  let expected ← mkListLit (mkConst ``Nat) ([2, 12, 3, 13, 2, 12].map mkNatLit)
  unless ← isDefEq actual expected do throwError "rows lost order, emptiness or duplicates"
  let key ← mkAppM ``List.flatMap #[mkConst ``row, mkConst ``joined]
  unless ← isDefEq (← inferType fact.equation) (← mkEq key fact.value) do
    throwError "wrong row provenance"
  let valueBody := (← getConstInfo fact.value.constName!).value!
  unless valueBody.isAppOfArity ``List.flatten 2 do throwError "rows were expanded"
  let aliasFact ← SourceRows.get (mkConst ``alias) (mkConst ``row)
  unless aliasFact.value == fact.value do throwError "alias copied the rows"
  unless fact.empty.isNone do throwError "nonempty rows were certified empty"
  let emptyFact ← SourceRows.get (mkConst ``empty) (mkConst ``row)
  let some proof := emptyFact.empty | throwError "empty source was not certified"
  let nil ← mkListLit (mkConst ``Nat) []
  unless proof.isConst do throwError "empty certificate must be named"
  unless ← isDefEq (← inferType proof) (← mkEq emptyFact.value nil) do
    throwError "wrong empty certificate"

-- Preparing records does not prepare their source, or another mapper.
def unprepared : List Nat := [a]
achates_tv_source unprepared
/-- error: tv.rows.source.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| SourceRows.get (mkConst ``unprepared) (mkConst ``row)

/-- error: tv.rows.record.unprepared -/
#guard_msgs in
achates_tv_rows otherRow left

/-- error: tv.rows.source.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| SourceRows.get (mkConst ``joined) (mkConst ``otherRow)

/-- error: tv.rows.open -/
#guard_msgs in
run_cmd liftTermElabM do
  withLocalDeclD `item (mkConst ``Nat) fun item => do
    discard <| SourceRows.prepareRecord item (mkConst ``row)

-- Real method records retain refusal distinctions in record-local rows.
def refused : Sem.Ir.MethodRecord := .refused "same" []
def lifted : Sem.Ir.MethodRecord := .lifted {id := "same"}
def methodRow : Sem.Ir.MethodRecord → List String
  | .refused _ _ => []
  | .lifted m => [m.id]
def methods : List Sem.Ir.MethodRecord := [refused, lifted, lifted]

achates_tv_source methods
achates_tv_row methodRow refused
achates_tv_row methodRow lifted
achates_tv_rows methodRow methods

run_cmd liftTermElabM do
  let fact ← SourceRows.get (mkConst ``methods) (mkConst ``methodRow)
  let expected ← mkListLit (mkConst ``String) [mkStrLit "same", mkStrLit "same"]
  unless ← isDefEq fact.value expected do throwError "refusal or duplicates changed"

-- A single record may contribute more than the source-part bound. Its
-- evaluated rows get bounded data leaves, not a larger document command.
def many (n : Nat) : List Nat := List.replicate (Source.limit + 1) n
achates_tv_row many a

run_cmd liftTermElabM do
  let fact ← SourceRows.record (mkConst ``a) (mkConst ``many)
  let node ← Source.get fact.value
  let .join children := node.shape | throwError "record rows were not split"
  unless node.size == Source.limit + 1 && children.size == 2 do
    throwError "wrong record-output partition"
  for child in children do
    let leaf ← Source.get child
    unless leaf.size ≤ Source.limit do throwError "record-output leaf exceeds bound"
  let query := mkApp (mkConst ``many) (mkConst ``a)
  unless ← isDefEq (← inferType fact.equation) (← mkEq query fact.value) do
    throwError "record-output partition changed its value"

end AchatesProof.Tv.SourceRowsTests
