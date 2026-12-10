import AchatesProof.Tv.Source

/-! Entry/helper rows are untrusted proof hints. Preparation parses one bounded
source node; public readers require both complete roots and select one id.
No parent copies or unions its children's maps. Each nonempty child has one
incoming edge across both roots, so reusing a part cannot hide duplicate rows.
Signature and body proofs still check every hint they use. -/
namespace AchatesProof.Tv.PreparedMetadata
open Lean Meta

abbrev Row := String × List Nat × List Sem.Word

structure Metadata where
  writes : Expr
  words : Expr
  helper : Bool := false

private initialize rows : EnvExtension (ClosedMetadata.Cache Metadata) ←
  ClosedMetadata.register Metadata
private initialize completed : EnvExtension (ClosedMetadata.Cache Unit) ←
  ClosedMetadata.register Unit
private initialize visited : EnvExtension (ClosedMetadata.Cache Unit) ←
  ClosedMetadata.register Unit
private initialize reachable : EnvExtension (ClosedMetadata.Cache Unit) ←
  ClosedMetadata.register Unit
private initialize claimed : EnvExtension (ClosedMetadata.Cache Unit) ←
  ClosedMetadata.register Unit

private def reduce (e : Expr) : MetaM Expr := withTransparency .all <| whnf e

private structure Tables where
  key : Expr
  entries : Expr
  helpers : Option Expr

/-- Include optional helper presence in every key. A later declaration in
a handwritten package cannot reuse an earlier table or completed marker. -/
private def tables (doc : Expr) : CoreM Tables := do
  let .const name _ := doc.consumeMData | throwError "tv.metadata.document"
  let entries := name.getPrefix ++ `entries
  let helpers := name.getPrefix ++ `helpers
  unless (← getEnv).contains entries do throwError "tv.metadata.entries"
  let entries := mkConst entries
  let helpers := if (← getEnv).contains helpers then some (mkConst helpers) else none
  let key := mkAppN doc #[entries, helpers.getD (mkConst ``Unit.unit)]
  return {key, entries, helpers}

private def nodeKey (tables : Tables) (helper : Bool) (source : Expr) : Expr :=
  mkAppN tables.key #[toExpr helper, source]

private def rowKey (tables : Tables) (id : String) : Expr := mkApp tables.key (mkStrLit id)

def registered (doc : Expr) : CoreM Bool := do
  let some name := doc.consumeMData.constName? | return false
  return (← Source.find? (mkConst (name.getPrefix ++ `entries))).isSome

private def ready (tables : Tables) (helper : Bool) (source : Expr) : CoreM Unit := do
  unless (← ClosedMetadata.find? completed (nodeKey tables helper source)).isSome do
    throwError "tv.metadata.unprepared"

/-- Top-down connectivity, one bounded node at a time. Only the actual table
root or a child of a visited node may be visited. This prevents a preparer
from installing surplus hints from lists outside the entries/helpers roots. -/
def visit (doc : Expr) (helper : Bool) (source : Expr) : MetaM Unit := do
  if #[doc, source].any (fun e => e.hasFVar || e.hasMVar || e.hasLooseBVars) then
    throwError "tv.metadata.open"
  let tables ← tables doc
  if helper && tables.helpers.isNone then throwError "tv.metadata.helpers"
  let key := nodeKey tables helper source
  if (← ClosedMetadata.find? visited key).isSome then return
  let root := if helper then tables.helpers.getD tables.entries else tables.entries
  unless source == root || (← ClosedMetadata.find? reachable key).isSome do
    throwError "tv.metadata.unreachable"
  let node ← Source.get source
  unless ← isDefEq node.element (mkConst ``Row) do throwError "tv.metadata.type"
  let children := match node.shape with
    | .leaf _ => #[]
    | .join children => children
    | .link child => #[child]
  let mut seen : Std.HashSet Expr := {}
  for child in children do
    if (← Source.get child).size != 0 then
      if seen.contains child || (← ClosedMetadata.find? claimed (mkApp tables.key child)).isSome then
        throwError "tv.metadata.repeated_part"
      seen := seen.insert child
  for child in children do
    ClosedMetadata.remember reachable (nodeKey tables helper child) ()
    if (← Source.get child).size != 0 then
      ClosedMetadata.remember claimed (mkApp tables.key child) ()
  ClosedMetadata.remember visited key ()

/-- One bottom-up source node. Leaf writes are committed only after every
local/global duplicate check; parents require completed immediate children.
Every installed row belongs to one of the actual table roots by `visit`. -/
def prepare (doc : Expr) (helper : Bool) (source : Expr) : MetaM Unit := do
  if #[doc, source].any (fun e => e.hasFVar || e.hasMVar || e.hasLooseBVars) then
    throwError "tv.metadata.open"
  let tables ← tables doc
  let key := nodeKey tables helper source
  unless (← ClosedMetadata.find? visited key).isSome do throwError "tv.metadata.unvisited"
  if (← ClosedMetadata.find? completed key).isSome then return
  let node ← Source.get source
  match node.shape with
  | .leaf items =>
    let mut pending : Array (String × Metadata) := #[]
    let mut ids : Std.HashSet String := {}
    for item in items do
      let item ← reduce item
      unless item.isAppOfArity ``Prod.mk 4 do throwError "invalid reference callee metadata"
      let .lit (.strVal id) ← reduce item.getAppArgs[2]! | throwError "nonliteral metadata method id"
      let pair ← reduce item.getAppArgs[3]!
      unless pair.isAppOfArity ``Prod.mk 4 do throwError "invalid reference callee metadata rows"
      if ids.contains id || (← ClosedMetadata.find? rows (rowKey tables id)).isSome then
        throwError "duplicate reference callee metadata for {id}"
      ids := ids.insert id
      pending := pending.push (id, {writes := pair.getAppArgs[2]!, words := pair.getAppArgs[3]!, helper})
    for (id, row) in pending do ClosedMetadata.remember rows (rowKey tables id) row
  | .join children =>
    for child in children do ready tables helper child
  | .link child => ready tables helper child
  ClosedMetadata.remember completed key ()

/-- A fixed number of completion checks followed by one exact point query.
Missing preparation never parses a table on the reader's behalf. -/
def find? (doc : Expr) (id : String) : CoreM (Option Metadata) := do
  let tables ← tables doc
  ready tables false tables.entries
  if let some helpers := tables.helpers then ready tables true helpers
  ClosedMetadata.find? rows (rowKey tables id)

def get (doc : Expr) (id : String) : CoreM Metadata := do
  let some row ← find? doc id
    | throwError "missing reference callee metadata for {id}"
  return row

private def inlineChildren (source : Expr) : CoreM (Array Expr) := do
  let .join children := (← Source.get source).shape | return #[]
  return children.filter (fun child => !child.consumeMData.isConst)

elab "achates_tv_metadata_source " source:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let source ← Elab.Term.elabTermEnsuringType source
      (mkApp (mkConst ``List [Level.zero]) (mkConst ``Row))
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    Source.prepareInlineChildren (← instantiateMVars source)

elab "achates_tv_metadata " doc:term:max helper:str source:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let helper ← match helper.getString with
      | "entries" => pure false
      | "helpers" => pure true
      | _ => throwError "tv.metadata.kind"
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let source ← Elab.Term.elabTermEnsuringType source
      (mkApp (mkConst ``List [Level.zero]) (mkConst ``Row))
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    let doc ← instantiateMVars doc
    let source ← instantiateMVars source
    commitIfNoEx do
      for child in ← inlineChildren source do prepare doc helper child
      prepare doc helper source

elab "achates_tv_metadata_visit " doc:term:max helper:str source:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let helper ← match helper.getString with
      | "entries" => pure false
      | "helpers" => pure true
      | _ => throwError "tv.metadata.kind"
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let source ← Elab.Term.elabTermEnsuringType source
      (mkApp (mkConst ``List [Level.zero]) (mkConst ``Row))
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    let doc ← instantiateMVars doc
    let source ← instantiateMVars source
    commitIfNoEx do
      visit doc helper source
      for child in ← inlineChildren source do visit doc helper child

end AchatesProof.Tv.PreparedMetadata
