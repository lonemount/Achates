import AchatesProof.Tv.Source
import AchatesProof.Tv.KeyCode

namespace AchatesProof.Tv.ActiveLeaf
open Lean Meta
open Sem.Ir (MethodRecord)

def member (active : List String) (record : MethodRecord) : Bool :=
  active.contains record.id

private def recordCode (record : MethodRecord) : Nat := KeyCode.encode record.id

private def recordCodes (records : List MethodRecord) : List Nat :=
  records.map recordCode

private def slice {α : Type} (items : List α) (first count : Nat) : List α :=
  (items.drop first).take count

private def keep {α : Type} (items : List α) (hits : List Bool) : List α :=
  (items.zipWith (fun item hit => if hit then some item else none) hits).filterMap id

private theorem contains_codes (items : List String) (key : String) :
    items.contains key = (items.map KeyCode.encode).contains (KeyCode.encode key) := by
  apply Bool.eq_iff_iff.mpr
  simp only [List.contains_iff_mem, List.mem_map]
  constructor
  · intro member
    exact ⟨key, member, rfl⟩
  · rintro ⟨other, member, same⟩
    simpa only [KeyCode.encode_injective same] using member

private theorem filter_keep {α : Type} (test : α → Bool) (items : List α) :
    items.filter test = keep items (items.map test) := by
  induction items with
  | nil => rfl
  | cons item rest induction =>
    cases testItem : test item <;> simp [keep, testItem, induction]

private theorem recordCodes_slice (records : List MethodRecord) (first count : Nat) :
    recordCodes (slice records first count) = slice (recordCodes records) first count := by
  simp [recordCodes, slice]

private theorem members_mask (records : List MethodRecord) (active : List String) :
    records.map (member active) =
      (recordCodes records).map (fun key => (active.map KeyCode.encode).contains key) := by
  rw [recordCodes, List.map_map]
  apply List.map_congr_left
  intro record _
  exact contains_codes active record.id

private theorem checked_slice (records items : List MethodRecord) (active : List String)
    (keys names : List Nat) (first count : Nat) (hits : List Bool)
    (picked : List MethodRecord)
    (sourceKeys : recordCodes records = keys) (activeNames : active.map KeyCode.encode = names)
    (sliced : slice records first count = items)
    (mask : (slice keys first count).map (fun key => names.contains key) = hits)
    (selection : keep items hits = picked) :
    items.filter (member active) = picked := by
  rw [← sliced, filter_keep, members_mask, recordCodes_slice, sourceKeys, activeNames, mask, sliced, selection]

private inductive Filters (active : List String) :
    List (List MethodRecord) → List (List MethodRecord) → Prop where
  | nil : Filters active [] []
  | cons {items kept : List MethodRecord} {parts picks : List (List MethodRecord)}
      (head : items.filter (member active) = kept) (tail : Filters active parts picks) :
      Filters active (items :: parts) (kept :: picks)

private theorem checked_parts (active : List String) (parts picks : List (List MethodRecord))
    (checked : Filters active parts picks) : parts.flatten.filter (member active) = picks.flatten := by
  induction checked with
  | nil => rfl
  | cons head tail ih =>
    simp only [List.flatten_cons, List.filter_append, head, ih]

private theorem checked_leaf (records : List MethodRecord) (active : List String)
    (parts picks : List (List MethodRecord)) (kept : List MethodRecord)
    (partition : parts.flatten = records) (checked : Filters active parts picks)
    (assembled : picks.flatten = kept) : records.filter (member active) = kept := by
  rw [← partition, ← assembled]
  exact checked_parts active parts picks checked


private theorem map_key_cons {α : Type} (project : α → Nat) (item : α)
    (rest : List α) (key : Nat) (keys : List Nat)
    (head : project item = key) (tail : rest.map project = keys) :
    (item :: rest).map project = key :: keys := by
  simp only [List.map_cons, head, tail]

private structure Key where
  name : String
  value : Expr
  equation : Expr

private initialize keys : EnvExtension (ClosedMetadata.Cache Key) ←
  ClosedMetadata.register Key

private def prepareKey (project item : Expr) (name : String) : MetaM Unit := do
  let query := mkApp project item
  if (← ClosedMetadata.find? keys query).isSome then return
  let value := mkNatLit (KeyCode.encode name)
  let equation ← DocumentFacts.equation query value
  ClosedMetadata.remember keys query {name, value, equation}

def prepareRecordKey (record : Expr) (name : String) : MetaM Unit :=
  prepareKey (mkConst ``recordCode) record name

def prepareActiveKey (active : Expr) (position : Nat) : MetaM Unit := do
  let .leaf items := (← Source.get active).shape | throwError "tv.active.keys.leaf"
  let some item := items[position]? | throwError "tv.active.keys.index"
  let .lit (.strVal name) ← withTransparency .all <| whnf item
    | throwError "tv.active.keys.literal"
  prepareKey (mkConst ``KeyCode.encode) item name

private structure Codes where
  names : Array String
  value : Expr
  equation : Expr

private initialize encoding : EnvExtension (ClosedMetadata.Cache Codes) ←
  ClosedMetadata.register Codes

private def encode (source project : Expr) (items : Array Expr) : MetaM Codes := do
  let query ← mkAppM ``List.map #[project, source]
  if let some cached ← ClosedMetadata.find? encoding query then return cached
  let listType ← inferType source
  let element := listType.appArg!
  let keyType := mkConst ``Nat
  let mut rest ← mkListLit element []
  let mut values ← mkListLit keyType []
  let mut proof ← mkEqRefl values
  let mut names := #[]
  for item in items.reverse do
    let some key ← ClosedMetadata.find? keys (mkApp project item)
      | throwError "tv.active.keys.unprepared"
    proof := mkAppN (mkConst ``map_key_cons) #[element, project, item, rest, key.value,
      values, key.equation, proof]
    rest ← mkAppM ``List.cons #[item, rest]
    values ← mkAppM ``List.cons #[key.value, values]
    names := names.push key.name
  let value ← DocumentFacts.namedValue values
  let equation ← DocumentFacts.proof (mkExpectedPropHint proof (← mkEq query value))
  let result := {names := names.reverse, value, equation}
  ClosedMetadata.remember encoding query result
  return result

private structure Batch where
  items : Expr
  picks : Expr
  records : Array Expr
  equation : Expr
  count : Nat

private initialize batches : EnvExtension (ClosedMetadata.Cache Batch) ←
  ClosedMetadata.register Batch

private def batchKey (source active : Expr) (first : Nat) : MetaM Expr := do
  let tail ← mkAppM ``List.drop #[mkNatLit first, source]
  mkAppM ``List.filter #[mkApp (mkConst ``member) active, tail]

/-- Certify the matches in one scheduled slice. Other active-source shapes
keep their existing prepared membership certificates. -/
def prepare (source active : Expr) (records : Array Expr) (first : Nat) : MetaM Unit := do
  let .leaf names := (← Source.get active).shape | throwError "tv.active.keys.leaf"
  let width := Source.limit / max 1 names.size
  let entries := records.extract first (first + width)
  if entries.isEmpty then return
  let query ← batchKey source active first
  if (← ClosedMetadata.find? batches query).isSome then return
  let sourceCodes ← encode source (mkConst ``recordCode) records
  let activeCodes ← encode active (mkConst ``KeyCode.encode) names
  let hits := (sourceCodes.names.extract first (first + width)).map activeCodes.names.contains
  let picked := (entries.zip hits).filterMap fun (record, hit) => if hit then some record else none
  let recordType := mkConst ``MethodRecord
  let items ← mkListLit recordType entries.toList
  let picks ← mkListLit recordType picked.toList
  let start := mkNatLit first
  let count := mkNatLit entries.size
  let cut ← mkAppM ``slice #[source, start, count]
  let sliced ← DocumentFacts.equation cut items
  let mask := toExpr hits.toList
  let proof := mkAppN (mkConst ``checked_slice) #[source, items, active, sourceCodes.value,
    activeCodes.value, start, count, mask, picks, sourceCodes.equation, activeCodes.equation,
    sliced, ← mkEqRefl mask, ← mkEqRefl picks]
  let equation ← DocumentFacts.proof proof
  ClosedMetadata.remember batches query {items, picks, records := picked, equation, count := entries.size}

structure Selection where
  value : Expr
  equation : Expr

private initialize selections : EnvExtension (ClosedMetadata.Cache Selection) ←
  ClosedMetadata.register Selection

/-- Assemble the existing batches for this writer leaf in source order. -/
def selection (source active : Expr) (size : Nat) : MetaM (Option Selection) := do
  if size == 0 then return none
  let query ← mkAppM ``List.filter #[mkApp (mkConst ``member) active, source]
  if let some cached ← ClosedMetadata.find? selections query then return some cached
  let mut offset := 0
  let mut parts := #[]
  while offset < size do
    let some batch ← ClosedMetadata.find? batches (← batchKey source active offset) | return none
    offset := offset + batch.count
    parts := parts.push batch
  unless offset == size do throwError "tv.active.slice.partition"
  let recordType := mkConst ``MethodRecord
  let listType := mkApp (mkConst ``List [Level.zero]) recordType
  let mut inputs ← mkListLit listType []
  let mut outputs ← mkListLit listType []
  let mut checked := mkApp (mkConst ``Filters.nil) active
  for batch in parts.toList.reverse do
    checked := mkAppN (mkConst ``Filters.cons) #[active, batch.items, batch.picks,
      inputs, outputs, batch.equation, checked]
    inputs ← mkAppM ``List.cons #[batch.items, inputs]
    outputs ← mkAppM ``List.cons #[batch.picks, outputs]
  let partition ← DocumentFacts.equation (← mkAppM ``List.flatten #[inputs]) source
  let value ← DocumentFacts.namedValue (← mkListLit recordType (parts.flatMap (·.records)).toList)
  let assembled ← DocumentFacts.equation (← mkAppM ``List.flatten #[outputs]) value
  let proof := mkAppN (mkConst ``checked_leaf) #[source, active, inputs, outputs, value,
    partition, checked, assembled]
  let equation ← DocumentFacts.proof proof
  let result := {value, equation}
  ClosedMetadata.remember selections query result
  return some result

end AchatesProof.Tv.ActiveLeaf
