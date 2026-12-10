import AchatesProof.Tv.PreparedMetadata

namespace AchatesProof.Tv.PreparedMetadataTests
open Lean Meta Elab Command
open PreparedMetadata

namespace Valid
def doc : Sem.Ir.Doc := {}
def empty : List Row := []
def first : List Row := [("λ雪", [1], [.nonnull 1])]
def last : List Row := [("entry", [], [.clinitOk])]
def entries : List Row := List.flatten [empty, first, last, empty]
def helpers : List Row := [("helper", [2], [.unshared 2])]
def surplus : List Row := [("outside", [], [])]
achates_tv_source empty
achates_tv_source first
achates_tv_source last
achates_tv_source entries
achates_tv_source helpers
achates_tv_source surplus
/-- error: tv.metadata.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do discard <| PreparedMetadata.get (mkConst ``doc) "entry"
/-- error: tv.metadata.unvisited -/
#guard_msgs in
achates_tv_metadata doc "entries" first
/-- error: tv.metadata.unreachable -/
#guard_msgs in
achates_tv_metadata_visit doc "entries" surplus
achates_tv_metadata_visit doc "entries" entries
achates_tv_metadata_visit doc "entries" entries
achates_tv_metadata_visit doc "entries" empty
achates_tv_metadata_visit doc "entries" first
achates_tv_metadata_visit doc "entries" last
/-- error: tv.metadata.unprepared -/
#guard_msgs in
achates_tv_metadata doc "entries" entries
achates_tv_metadata doc "entries" empty
achates_tv_metadata doc "entries" first
achates_tv_metadata doc "entries" last
achates_tv_metadata doc "entries" entries
achates_tv_metadata doc "entries" entries
/-- error: tv.metadata.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do discard <| PreparedMetadata.get (mkConst ``doc) "entry"
achates_tv_metadata_visit doc "helpers" helpers
achates_tv_metadata doc "helpers" helpers
run_cmd liftTermElabM do
  let row ← PreparedMetadata.get (mkConst ``doc) "λ雪"
  unless !row.helper && (← isDefEq row.writes (toExpr ([1] : List Nat))) &&
      (← isDefEq row.words (← mkListLit (mkConst ``Sem.Word) [mkApp (mkConst ``Sem.Word.nonnull) (mkNatLit 1)])) do
    throwError "entry row changed"
  let row ← PreparedMetadata.get (mkConst ``doc) "helper"
  unless row.helper && (← isDefEq row.writes (toExpr ([2] : List Nat))) do
    throwError "helper row changed"
  unless (← PreparedMetadata.find? (mkConst ``doc) "outside").isNone do
    throwError "surplus row escaped its root"
/-- error: missing reference callee metadata for absent -/
#guard_msgs in
run_cmd liftTermElabM do discard <| PreparedMetadata.get (mkConst ``doc) "absent"
def aliasDoc : Sem.Ir.Doc := doc
/-- error: tv.metadata.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do discard <| PreparedMetadata.get (mkConst ``aliasDoc) "entry"
/-- error: tv.metadata.unreachable -/
#guard_msgs in
achates_tv_metadata_visit doc "helpers" first
end Valid

namespace Duplicate
def doc : Sem.Ir.Doc := {}
def entries : List Row := [("duplicate", [], [])]
def helpers : List Row := [("duplicate", [1], [.nonnull 1])]
achates_tv_source entries
achates_tv_source helpers
achates_tv_metadata_visit doc "entries" entries
achates_tv_metadata_visit doc "helpers" helpers
achates_tv_metadata doc "entries" entries
/-- error: duplicate reference callee metadata for duplicate -/
#guard_msgs in
achates_tv_metadata doc "helpers" helpers
/-- error: tv.metadata.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do discard <| PreparedMetadata.get (mkConst ``doc) "duplicate"
end Duplicate

namespace LocalDuplicate
def doc : Sem.Ir.Doc := {}
def entries : List Row := [("duplicate", [], []), ("duplicate", [], [])]
achates_tv_source entries
achates_tv_metadata_visit doc "entries" entries
/-- error: duplicate reference callee metadata for duplicate -/
#guard_msgs in
achates_tv_metadata doc "entries" entries
end LocalDuplicate

namespace Repeated
def doc : Sem.Ir.Doc := {}
def part : List Row := [("same", [], [])]
def entries : List Row := List.flatten [part, part]
achates_tv_source part
achates_tv_source entries
/-- error: tv.metadata.repeated_part -/
#guard_msgs in
achates_tv_metadata_visit doc "entries" entries
end Repeated

namespace SharedGrandchild
def doc : Sem.Ir.Doc := {}
def part : List Row := [("same", [], [])]
def left : List Row := List.flatten [part]
def right : List Row := List.flatten [part]
def entries : List Row := List.flatten [left, right]
achates_tv_source part
achates_tv_source left
achates_tv_source right
achates_tv_source entries
achates_tv_metadata_visit doc "entries" entries
achates_tv_metadata_visit doc "entries" left
/-- error: tv.metadata.repeated_part -/
#guard_msgs in
achates_tv_metadata_visit doc "entries" right
end SharedGrandchild

namespace Late
def doc : Sem.Ir.Doc := {}
def entries : List Row := [("entry", [], [])]
achates_tv_source entries
achates_tv_metadata_visit doc "entries" entries
achates_tv_metadata doc "entries" entries
run_cmd liftTermElabM do discard <| PreparedMetadata.get (mkConst ``doc) "entry"
def helpers : List Row := []
achates_tv_source helpers
/-- error: tv.metadata.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do discard <| PreparedMetadata.get (mkConst ``doc) "entry"
achates_tv_metadata_visit doc "entries" entries
achates_tv_metadata_visit doc "helpers" helpers
achates_tv_metadata doc "entries" entries
achates_tv_metadata doc "helpers" helpers
run_cmd liftTermElabM do discard <| PreparedMetadata.get (mkConst ``doc) "entry"
end Late

namespace WrittenParts
def doc : Sem.Ir.Doc := {}
def first : List Row := List.flatten [[], [("first", [1], [.nonnull 1])]]
def last : List Row := List.flatten [[], [("last", [], [])]]
def entries : List Row := List.flatten [first, last]
def helpers : List Row := List.flatten [[], [("helper", [2], [.unshared 2])]]
achates_tv_metadata_source first
achates_tv_metadata_source last
achates_tv_metadata_source entries
achates_tv_metadata_source helpers
achates_tv_metadata_visit doc "entries" entries
achates_tv_metadata_visit doc "entries" last
achates_tv_metadata_visit doc "entries" first
achates_tv_metadata_visit doc "helpers" helpers
achates_tv_metadata doc "entries" first
achates_tv_metadata doc "entries" last
achates_tv_metadata doc "entries" entries
achates_tv_metadata doc "helpers" helpers
run_cmd liftTermElabM do
  let doc := mkConst ``doc
  unless ← PreparedMetadata.registered doc do throwError "entry preparation was not registered"
  unless ← isDefEq (← PreparedMetadata.get doc "first").writes (toExpr ([1] : List Nat)) do
    throwError "wrong inline entry row"
  unless (← PreparedMetadata.get doc "helper").helper do throwError "wrong inline helper row"
end WrittenParts

-- Open terms, malformed kinds and definitionally equal aliases are refused.
/-- error: tv.metadata.kind -/
#guard_msgs in
achates_tv_metadata Valid.doc "other" Valid.entries
/-- error: tv.metadata.open -/
#guard_msgs in
run_cmd liftTermElabM do
  withLocalDeclD `doc (mkConst ``Sem.Ir.Doc) fun doc =>
    PreparedMetadata.visit doc false (mkConst ``Valid.entries)

end AchatesProof.Tv.PreparedMetadataTests
