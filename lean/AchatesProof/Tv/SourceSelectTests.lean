import AchatesProof.Tv.SourceSelect

namespace AchatesProof.Tv.SourceSelectTests
open Lean Meta Elab Command

def refused : Sem.Ir.MethodRecord := .refused "same" []
def lifted : Sem.Ir.MethodRecord := .lifted {id := "same"}
def other : Sem.Ir.MethodRecord := .lifted {id := "other"}
def first : List Sem.Ir.MethodRecord := [refused, other]
def last : List Sem.Ir.MethodRecord := [lifted]
def empty : List Sem.Ir.MethodRecord := []
def joined : List Sem.Ir.MethodRecord := List.flatten [empty, first, last, first]
def doc : Sem.Ir.Doc := {methods := joined}

achates_tv_source first
achates_tv_source last
achates_tv_source empty
achates_tv_source joined
achates_tv_source doc.methods

/-- error: tv.select.unprepared -/
#guard_msgs in
achates_tv_select joined "same"

achates_tv_select first "same"
achates_tv_select last "same"
achates_tv_select empty "same"
achates_tv_select joined "same"
achates_tv_select doc.methods "same"
achates_tv_select doc.methods "same"

run_cmd liftTermElabM do
  let source ← mkAppM ``Sem.Ir.Doc.methods #[mkConst ``doc]
  let predicate ← SourceSelect.predicate (mkConst ``Sem.Ir.MethodRecord) (mkStrLit "same")
  let fact ← SourceSelect.get source predicate
  let expected ← mkAppM ``Option.some #[mkConst ``refused]
  unless fact.value == expected && fact.equation.isConst do
    throwError "duplicate/refused selection changed"
  let query ← mkAppM ``Sem.findMethod #[mkConst ``doc, mkStrLit "same"]
  unless ← isDefEq (← inferType fact.equation) (← mkEq query expected) do
    throwError "selection does not prove the semantic lookup"

achates_tv_select first "missing"
achates_tv_select last "missing"
achates_tv_select empty "missing"
achates_tv_select joined "missing"
achates_tv_select doc.methods "missing"

run_cmd liftTermElabM do
  let source ← mkAppM ``Sem.Ir.Doc.methods #[mkConst ``doc]
  let predicate ← SourceSelect.predicate (mkConst ``Sem.Ir.MethodRecord) (mkStrLit "missing")
  let fact ← SourceSelect.get source predicate
  unless fact.value.isAppOfArity ``Option.none 1 do throwError "absence changed"

-- Every child result is explicit: an already prepared key does not grant
-- another key permission to recompute the tree.
/-- error: tv.select.unprepared -/
#guard_msgs in
achates_tv_select joined "other"

def classA : Sem.Ir.Class := {name := "A", kind := "class"}
def classB : Sem.Ir.Class := {name := "A", kind := "final"}
def leftClasses : List Sem.Ir.Class := [classA]
def rightClasses : List Sem.Ir.Class := [classB]
def classDoc : Sem.Ir.Doc := {classes := List.flatten [leftClasses, rightClasses]}

achates_tv_source leftClasses
achates_tv_source rightClasses
achates_tv_source classDoc.classes
achates_tv_select leftClasses "A"
achates_tv_select rightClasses "A"
achates_tv_select classDoc.classes "A"

run_cmd liftTermElabM do
  let source ← mkAppM ``Sem.Ir.Doc.classes #[mkConst ``classDoc]
  let predicate ← SourceSelect.predicate (mkConst ``Sem.Ir.Class) (mkStrLit "A")
  let fact ← SourceSelect.get source predicate
  let expected ← mkAppM ``Option.some #[mkConst ``classA]
  unless ← isDefEq fact.value expected do throwError "first class changed"
  let query ← mkAppM ``Sem.findClass #[mkConst ``classDoc, mkStrLit "A"]
  unless ← isDefEq (← inferType fact.equation) (← mkEq query expected) do
    throwError "selection does not prove the semantic lookup"

-- A matching term in an unrelated source is still a missing exact query.
def unrelated : List Sem.Ir.Class := [classA]
achates_tv_source unrelated
/-- error: tv.select.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| SourceSelect.get (mkConst ``unrelated)
    (← SourceSelect.predicate (mkConst ``Sem.Ir.Class) (mkStrLit "A"))

/-- error: tv.select.open -/
#guard_msgs in
run_cmd liftTermElabM do
  withLocalDeclD `id (mkConst ``String) fun id => do
    discard <| SourceSelect.prepare (mkConst ``first)
      (← SourceSelect.predicate (mkConst ``Sem.Ir.MethodRecord) id)

def orderedLeft : List Sem.Ir.MethodRecord := [.refused "b" [], .refused "bβ" []]
def orderedRight : List Sem.Ir.MethodRecord := [.refused "f" [], .refused "g" []]
def orderedParts : List Sem.Ir.MethodRecord := List.flatten [empty, orderedLeft, orderedRight]
def orderedDoc : Sem.Ir.Doc := {methods := orderedParts}

achates_tv_source orderedLeft
achates_tv_source orderedRight
achates_tv_source orderedParts
achates_tv_writer_source orderedDoc.methods

achates_tv_order_key orderedLeft 0
achates_tv_order_key orderedLeft 1
achates_tv_order_key orderedRight 0
achates_tv_order_key orderedRight 1
achates_tv_order empty
achates_tv_order_merge orderedLeft 0 2
achates_tv_order orderedLeft
achates_tv_order_merge orderedRight 0 2
achates_tv_order orderedRight
achates_tv_order orderedParts
achates_tv_order orderedDoc.methods

achates_tv_select_ordered orderedDoc.methods "a"
achates_tv_select_ordered orderedDoc.methods "b"
achates_tv_select_ordered orderedDoc.methods "bα"
achates_tv_select_ordered orderedDoc.methods "bβ"
achates_tv_select_ordered orderedDoc.methods "d"
achates_tv_select_ordered orderedDoc.methods "f"
achates_tv_select_ordered orderedDoc.methods "g"
achates_tv_select_ordered orderedDoc.methods "h"
achates_tv_select_ordered empty "b"

run_cmd liftTermElabM do
  let source ← mkAppM ``Sem.Ir.Doc.methods #[mkConst ``orderedDoc]
  for (id, hit) in [("a", false), ("b", true), ("bα", false), ("bβ", true), ("d", false),
                    ("f", true), ("g", true), ("h", false)] do
    let predicate ← SourceSelect.predicate (mkConst ``Sem.Ir.MethodRecord) (mkStrLit id)
    let fact ← SourceSelect.get source predicate
    let value ← if hit then do
      let record ← mkAppM ``Sem.Ir.MethodRecord.refused
        #[mkStrLit id, ← mkListLit (mkConst ``Sem.Ir.Reason) []]
      mkAppM ``Option.some #[record]
    else mkAppOptM ``Option.none #[some (mkConst ``Sem.Ir.MethodRecord)]
    let lookup ← mkAppM ``Sem.findMethod #[mkConst ``orderedDoc, mkStrLit id]
    unless ← isDefEq (← inferType fact.equation) (← mkEq lookup value) do
      throwError "ordered selection did not certify {id}"

end AchatesProof.Tv.SourceSelectTests
