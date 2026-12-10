import AchatesProof.Tv.EntryGraph

namespace AchatesProof.Tv.PreparedReadInventoryTests
open Lean Meta Elab Command Tactic

def good : Sem.Ir.MethodRecord := .lifted {
  id := "good", body := [
    .assign "a" (.load (.static "λ雪" "值" .I)),
    .assign "b" (.load (.static "λ雪" "值" .I)),
    .ret (some (.load (.static "K" "array" (.arr .I))))]}
def emptyRecord : Sem.Ir.MethodRecord := .lifted {id := "empty"}
def methods1 : List Sem.Ir.MethodRecord := [good]
def methods2 : List Sem.Ir.MethodRecord := [emptyRecord]
def methods : List Sem.Ir.MethodRecord := List.flatten [methods1, methods2]
def constants1 : List Sem.Ir.Constant := [
  .scalar "λ雪" "值" .I "1", .scalar "λ雪" "值" .I "2"]
def constants2 : List Sem.Ir.Constant := [.array "K" "array" (.arr .I) 0 []]
def constants : List Sem.Ir.Constant := List.flatten [constants1, constants2]
def doc : Sem.Ir.Doc := {methods := methods, constants := constants}
def otherDoc : Sem.Ir.Doc := {methods := methods, constants := constants}
-- A warm legacy read index must not substitute for a missing inventory
-- after this same document's source is registered.
run_cmd liftTermElabM do
  let members ← EntryGraph.readMemberships (mkConst ``doc) (mkStrLit "good")
  unless members.size == 2 do throwError "legacy warmup lost a read key"
achates_tv_source methods1
achates_tv_source methods2
achates_tv_source methods
achates_tv_source doc.methods
achates_tv_source otherDoc.methods
achates_tv_source constants1
achates_tv_source constants2
achates_tv_source constants
achates_tv_source doc.constants

def keys1 : List Sem.FieldKey := [⟨"λ雪", "值", .I⟩, ⟨"λ雪", "值", .I⟩]
def keys2 : List Sem.FieldKey := [⟨"K", "array", .arr .I⟩]
def empty : List Sem.FieldKey := []
def empties : List Sem.FieldKey := List.flatten [empty, empty, empty]
def keys : List Sem.FieldKey := List.flatten [empties, keys1, empty, keys2, empties]
def aliasKeys : List Sem.FieldKey := keys
def extra : List Sem.FieldKey := [⟨"λ雪", "值", .J⟩]
achates_tv_source keys1
achates_tv_source keys2
achates_tv_source empty
achates_tv_source empties
achates_tv_source keys
achates_tv_source aliasKeys
achates_tv_source extra

private partial def visit (source : Expr) (action : Expr → MetaM Unit) : MetaM Unit := do
  match (← Source.get source).shape with
  | .leaf _ => pure ()
  | .link child => visit child action
  | .join children => for child in children do visit child action
  action source

private def anyKey (source key : Expr) : MetaM Unit := do
  let key ← withTransparency .all <| Meta.reduce key
  let predicate ← mkAppM ``Sem.Tv.readKeyMatches #[key]
  visit source fun source => do discard <| SourceAny.prepare source predicate

private def raw (id : String) : MetaM Expr := do
  return (← PreparedReads.get (mkConst ``doc) (mkStrLit id)).raw.value

private def inventoryAny (inventory : Expr) (id : String) : MetaM Unit := do
  visit (← raw id) fun source => do
    if let .leaf items := (← Source.get source).shape then
      for key in items do anyKey inventory key

private def coverage (inventory : Expr) (id : String) : MetaM Unit := do
  visit (← raw id) fun source =>
    PreparedReadInventory.prepareCoverage (mkConst ``doc) (mkStrLit id) inventory source

private def contains (source key : Expr) : MetaM Unit :=
  visit source fun source => do discard <| SourceContains.prepare source key

private def subsets (source target : Expr) : MetaM Unit :=
  visit source fun source => do
    if let .leaf items := (← Source.get source).shape then
      for item in items do contains target item
    discard <| SourceSubset.prepare source target

private def prepareReads (id : String) : MetaM Unit := do
  let doc := mkConst ``doc
  let active ← DocumentFacts.namedValue (← mkListLit (mkConst ``String) [mkStrLit id])
  discard <| Source.prepare active
  for record in [mkConst ``good, mkConst ``emptyRecord] do
    SelectedRows.prepareRecord record
    let key ← withTransparency .all <| whnf (← mkAppM ``Sem.Ir.MethodRecord.id #[record])
    contains active key
    SelectedRows.prepareMember record active
  visit (← mkAppM ``Sem.Ir.Doc.methods #[doc]) fun source =>
    SelectedRows.preparePart source active
  let selected ← SelectedRows.prepareIndex doc active
  discard <| PreparedActivation.start doc (mkStrLit id) active
  let combined ← DocumentFacts.namedValue (← mkAppM ``List.flatten
    #[← mkListLit (← inferType active) [active, selected.calls.value]])
  discard <| Source.prepare combined
  subsets combined active
  subsets active combined
  discard <| PreparedActivation.prepareFixed doc (mkStrLit id) 0 combined
  discard <| PreparedActivation.finish doc (mkStrLit id) 0
  discard <| PreparedReads.prepare doc (mkStrLit id)

run_cmd liftTermElabM do
  for id in ["good", "empty"] do prepareReads id

elab "inventory_raw " id:str : term => raw id.getString

private partial def firstLeaf (source : Expr) : MetaM Expr := do
  match (← Source.get source).shape with
  | .leaf _ => return source
  | .link child => firstLeaf child
  | .join children => firstLeaf children[0]!
elab "inventory_raw_leaf " id:str : term => do firstLeaf (← raw id.getString)

achates_tv_constant constants1 ⟨"λ雪", "值", .I⟩
achates_tv_constant constants2 ⟨"λ雪", "值", .I⟩
achates_tv_constant constants ⟨"λ雪", "值", .I⟩
achates_tv_constant doc.constants ⟨"λ雪", "值", .I⟩
achates_tv_constant constants1 ⟨"K", "array", .arr .I⟩
achates_tv_constant constants2 ⟨"K", "array", .arr .I⟩
achates_tv_constant constants ⟨"K", "array", .arr .I⟩
achates_tv_constant doc.constants ⟨"K", "array", .arr .I⟩

/-- error: tv.read.inventory.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do
  discard <| EntryGraph.readMemberships (mkConst ``doc) (mkStrLit "good")
/-- error: tv.read.inventory.part.unprepared -/
#guard_msgs in
achates_tv_read_inventory doc "good" keys
/-- error: tv.read.inventory.part.unprepared -/
#guard_msgs in
achates_tv_read_inventory_part doc "good" keys
/-- error: tv.any.unprepared -/
#guard_msgs in
achates_tv_read_inventory_part doc "good" keys1

run_cmd liftTermElabM do
  for source in [mkConst ``keys1, mkConst ``keys2, mkConst ``extra] do
    let .leaf items := (← Source.get source).shape | throwError "expected hint leaf"
    for key in items do anyKey (← raw "good") key
/-- error: tv.read.inventory.not_read -/
#guard_msgs in
achates_tv_read_inventory_part doc "good" extra

achates_tv_read_inventory_part doc "good" empty
achates_tv_read_inventory_part doc "good" empties
achates_tv_read_inventory_part doc "good" keys1
achates_tv_read_inventory_part doc "good" keys2
achates_tv_read_inventory_part doc "good" keys
achates_tv_read_inventory_part doc "good" aliasKeys
/-- error: tv.predicate.unprepared -/
#guard_msgs in
achates_tv_read_inventory doc "good" keys
/-- error: tv.any.unprepared -/
#guard_msgs in
achates_tv_read_inventory_coverage doc "good" keys (inventory_raw_leaf "good")

-- Missing the array key is refused at completion, independently of whether
-- any later body proof would use the missing slot.
run_cmd liftTermElabM do
  inventoryAny (mkConst ``keys1) "good"
  coverage (mkConst ``keys1) "good"
/-- error: tv.read.inventory.incomplete -/
#guard_msgs in
achates_tv_read_inventory doc "good" keys1

run_cmd liftTermElabM do
  inventoryAny (mkConst ``keys) "good"
  coverage (mkConst ``keys) "good"
achates_tv_read_inventory_coverage doc "good" keys (inventory_raw "good")
achates_tv_read_inventory doc "good" keys
achates_tv_read_inventory doc "good" keys
/-- error: tv.read.inventory.conflict -/
#guard_msgs in
achates_tv_read_inventory doc "good" aliasKeys

-- Duplicate hints and repeated raw reads yield two exact key facts. Empty
-- branches are absent from the retained reader handles.
run_cmd liftTermElabM do
  let fact ← PreparedReadInventory.get (mkConst ``doc) (mkStrLit "good")
  let some (.join children) := fact.part.handle | throwError "expected branching handle"
  unless children.size == 2 do throwError "empty inventory branches retained"
  for child in children do
    let .leaf _ := child | throwError "unary inventory handle retained"
  let alias ← PreparedReadInventory.getPart (mkConst ``doc) (mkStrLit "good") (mkConst ``aliasKeys)
  let some (.join _) := alias.handle | throwError "link was not compressed"
  let members ← EntryGraph.readMemberships (mkConst ``doc) (mkStrLit "good")
  unless members.size == 2 do throwError "duplicate key was not deduplicated"
  for (key, proof) in members.toList do
    unless proof.isConst do throwError "read membership was not named"
    let expected ← mkAppM ``List.Mem #[key, ← mkAppM ``Sem.reads #[mkConst ``doc, mkStrLit "good"]]
    unless ← isDefEq (← inferType proof) expected do throwError "wrong read membership"
  let constants ← EntryGraph.readConstants (mkConst ``doc) (mkStrLit "good") members
  unless constants.size == 2 do throwError "prepared decoder lost a static constant"

private def member (cls name : String) (ty : Expr) : MetaM Expr := do
  let key ← mkAppM ``Sem.FieldKey.mk #[mkStrLit cls, mkStrLit name, ty]
  let members ← EntryGraph.readMemberships (mkConst ``doc) (mkStrLit "good")
  let some proof := members[key]? | throwError "missing prepared read key"
  return proof

theorem scalarMember : (⟨"λ雪", "值", .I⟩ : Sem.FieldKey) ∈ Sem.reads doc "good" := by
  run_tac (← getMainGoal).assign (← member "λ雪" "值" (mkConst ``Sem.Ty.I))
theorem arrayMember : (⟨"K", "array", .arr .I⟩ : Sem.FieldKey) ∈ Sem.reads doc "good" := by
  run_tac (← getMainGoal).assign (← member "K" "array" (mkApp (mkConst ``Sem.Ty.arr) (mkConst ``Sem.Ty.I)))
theorem complete : Sem.Tv.readInventoryCovers doc "good" keys = true := by
  run_tac (← getMainGoal).assign (← PreparedReadInventory.get (mkConst ``doc) (mkStrLit "good")).covered

-- Empty results still require the explicit part and raw coverage roots.
achates_tv_read_inventory_part doc "empty" empty
/-- error: tv.predicate.unprepared -/
#guard_msgs in
achates_tv_read_inventory doc "empty" empty
run_cmd liftTermElabM do coverage (mkConst ``empty) "empty"
achates_tv_read_inventory doc "empty" empty
run_cmd liftTermElabM do
  let members ← EntryGraph.readMemberships (mkConst ``doc) (mkStrLit "empty")
  unless members.isEmpty do throwError "empty reads gained a key"
  unless (← PreparedReadInventory.get (mkConst ``doc) (mkStrLit "empty")).part.handle.isNone do
    throwError "empty reader retained a handle"
theorem emptyComplete : Sem.Tv.readInventoryCovers doc "empty" empty = true := by
  run_tac (← getMainGoal).assign (← PreparedReadInventory.get (mkConst ``doc) (mkStrLit "empty")).covered

-- Exact document/method queries and open-term rejection.
/-- error: tv.read.inventory.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do discard <| EntryGraph.readMemberships (mkConst ``otherDoc) (mkStrLit "good")
/-- error: tv.read.inventory.unprepared -/
#guard_msgs in
run_cmd liftTermElabM do discard <| EntryGraph.readMemberships (mkConst ``doc) (mkStrLit "bad")
/-- error: tv.reads.unprepared -/
#guard_msgs in
achates_tv_read_inventory_part doc "bad" keys
/-- error: tv.read.inventory.open -/
#guard_msgs in
example (id : String) : True := by
  run_tac do
    discard <| PreparedReadInventory.preparePart (mkConst ``doc)
      (mkFVar (← getLocalDeclFromUserName `id).fvarId) (mkConst ``keys)
/-- error: tv.read.inventory.open -/
#guard_msgs in
example (id : String) : True := by
  run_tac do
    discard <| PreparedReadInventory.prepare (mkConst ``doc)
      (mkFVar (← getLocalDeclFromUserName `id).fvarId) (mkConst ``keys)

-- Packages without an explicit schedule retain their literal reader.
def legacy : Sem.Ir.Doc := {methods := [good]}
run_cmd liftTermElabM do
  let members ← EntryGraph.readMemberships (mkConst ``legacy) (mkStrLit "good")
  unless members.size == 2 do throwError "legacy read membership changed"

#print axioms scalarMember
#print axioms arrayMember
#print axioms complete
#print axioms emptyComplete
end AchatesProof.Tv.PreparedReadInventoryTests
