import AchatesProof.Tv.PreparedStatic

/-! Exact read-key hints, prepared one bounded node at a time. The inventory
retains only nonempty leaves and branching handles. Reading it never walks
the raw read tree, an erased list, or a chain of empty/unary hint nodes. -/
namespace AchatesProof.Tv.PreparedReadInventory
open Lean Meta

inductive Handle where
  | leaf (members : Array (Expr × Expr))
  | join (children : Array Handle)
  deriving Inhabited

structure Part where
  handle : Option Handle

structure Fact where
  source : Expr
  part : Part
  covered : Expr

private initialize parts : EnvExtension (ClosedMetadata.Cache Part) ←
  ClosedMetadata.register Part
private initialize facts : EnvExtension (ClosedMetadata.Cache Fact) ←
  ClosedMetadata.register Fact

private initialize origins : EnvExtension (ClosedMetadata.Cache Expr) ←
  ClosedMetadata.register Expr

private def originKey (doc id key : Expr) : Expr := mkAppN doc #[id, key]

def certifyOrigin (doc id key proof : Expr) : MetaM Unit := do
  let expected ← mkAppM ``List.Mem #[key, ← mkAppM ``Sem.reads #[doc, id]]
  let certificate ← DocumentFacts.proof (mkExpectedPropHint proof expected)
  ClosedMetadata.remember origins (originKey doc id key) certificate

private def partKey (doc id source : Expr) : Expr := mkAppN doc #[id, source]

def getPart (doc id source : Expr) : CoreM Part := do
  let some part ← ClosedMetadata.find? parts (partKey doc id source)
    | throwError "tv.read.inventory.part.unprepared"
  return part

def get (doc id : Expr) : CoreM Fact := do
  let some fact ← ClosedMetadata.find? facts (mkApp doc id)
    | throwError "tv.read.inventory.unprepared"
  return fact

def ready (doc id : Expr) : CoreM Bool :=
  return (← ClosedMetadata.find? facts (mkApp doc id)).isSome

/-- One leaf's exact raw membership queries, or at most 256 immediate child
handles. No child map is copied and no missing any-query is computed here. -/
def preparePart (doc id source : Expr) : MetaM Part := do
  if #[doc, id, source].any (fun e => e.hasFVar || e.hasMVar || e.hasLooseBVars) then
    throwError "tv.read.inventory.open"
  let key := partKey doc id source
  if let some part ← ClosedMetadata.find? parts key then return part
  let reads ← PreparedReads.get doc id
  let node ← Source.get source
  unless node.element == mkConst ``Sem.FieldKey do throwError "tv.read.inventory.type"
  let handle ← match node.shape with
    | .leaf items =>
      let mut members := #[]
      for item in items do
        -- Only this one key is normalized, never the read source.
        let key ← withTransparency .all <| Meta.reduce item
        let member ← match ← ClosedMetadata.find? origins (originKey doc id key) with
          | some member => pure member
          | none =>
            let found ← SourceAny.get reads.raw.value (← mkAppM ``Sem.Tv.readKeyMatches #[key])
            unless found.value do throwError "tv.read.inventory.not_read"
            DocumentFacts.proof (← mkAppM ``Sem.Tv.read_mem_raw
              #[doc, id, reads.raw.value, key, reads.rawEquation, found.equation])
        members := members.push (key, member)
      pure (if members.isEmpty then none else some (.leaf members))
    | .link child => pure (← getPart doc id child).handle
    | .join children =>
      let mut kept := #[]
      for child in children do
        if let some handle := (← getPart doc id child).handle then
          kept := kept.push handle
      pure (if kept.isEmpty then none else if kept.size == 1 then some kept[0]!
        else some (.join kept))
  let part := {handle}
  ClosedMetadata.remember parts key part
  return part

/-- One raw node, consuming prepared inventory-any results for its leaf
keys, or named immediate raw-child predicates. -/
def prepareCoverage (doc id inventory source : Expr) : MetaM Unit := do
  if #[doc, id, inventory, source].any (fun e => e.hasFVar || e.hasMVar || e.hasLooseBVars) then
    throwError "tv.read.inventory.open"
  discard <| PreparedReads.get doc id
  discard <| Source.get inventory
  let predicate ← mkAppM ``Sem.Tv.readInventoryRow #[inventory]
  discard <| SourcePredicate.prepare source predicate fun row => do
    let key ← withTransparency .all <| Meta.reduce row.appArg!
    let fact ← SourceAny.get inventory (← mkAppM ``Sem.Tv.readKeyMatches #[key])
    return (toExpr fact.value, fact.equation)

/-- Completion consumes a fixed number of root facts. Omitted keys refuse
completion; extra keys already refused their leaf membership preparation. -/
def prepare (doc id source : Expr) : MetaM Fact := do
  if #[doc, id, source].any (fun e => e.hasFVar || e.hasMVar || e.hasLooseBVars) then
    throwError "tv.read.inventory.open"
  if let some fact ← ClosedMetadata.find? facts (mkApp doc id) then
    unless fact.source == source do throwError "tv.read.inventory.conflict"
    return fact
  let reads ← PreparedReads.get doc id
  let part ← getPart doc id source
  let covered ← SourcePredicate.get reads.raw.value
    (← mkAppM ``Sem.Tv.readInventoryRow #[source])
  unless covered.all do throwError "tv.read.inventory.incomplete"
  let covered ← DocumentFacts.proof (← mkAppM ``Sem.Tv.readInventoryCovers_raw
    #[doc, id, reads.raw.value, source, reads.rawEquation, covered.allEquation])
  let fact := {source, part, covered}
  ClosedMetadata.remember facts (mkApp doc id) fact
  return fact

def prepareEmpty (doc id : Expr) : MetaM Unit := do
  let reads ← PreparedReads.get doc id
  unless reads.isEmpty do throwError "tv.read.inventory.nonempty"
  let source ← mkListLit (mkConst ``Sem.FieldKey) []
  if let some fact ← ClosedMetadata.find? facts (mkApp doc id) then
    unless fact.source == source do throwError "tv.read.inventory.conflict"
    return
  let covered ← DocumentFacts.proof (← mkAppM ``Sem.Tv.readInventoryCovers_nil
    #[doc, id, reads.equation])
  ClosedMetadata.remember facts (mkApp doc id) {source, part := {handle := none}, covered}

private partial def collect (handle : Handle) (members : Std.HashMap Expr Expr) :
    Std.HashMap Expr Expr :=
  match handle with
  | .leaf rows => rows.foldl (fun members (key, proof) => members.insert key proof) members
  | .join children => children.foldl (fun members child => collect child members) members

/-- Work is proportional to this method's read-key hints, independently of
unrelated source records and empty branches. Every returned proof is named. -/
def members (doc id : Expr) : CoreM (Std.HashMap Expr Expr) := do
  let fact ← get doc id
  return fact.part.handle.map (collect · {}) |>.getD {}

elab "achates_tv_read_inventory_part " doc:term:max id:str source:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let source ← Elab.Term.elabTermEnsuringType source
      (mkApp (mkConst ``List [Level.zero]) (mkConst ``Sem.FieldKey))
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| preparePart (← instantiateMVars doc) (mkStrLit id.getString)
      (← instantiateMVars source)

elab "achates_tv_read_inventory_coverage " doc:term:max id:str inventory:term:max source:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let type := mkApp (mkConst ``List [Level.zero]) (mkConst ``Sem.FieldKey)
    let inventory ← Elab.Term.elabTermEnsuringType inventory type
    let source ← Elab.Term.elabTermEnsuringType source type
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    prepareCoverage (← instantiateMVars doc) (mkStrLit id.getString)
      (← instantiateMVars inventory) (← instantiateMVars source)

elab "achates_tv_read_inventory " doc:term:max id:str source:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let source ← Elab.Term.elabTermEnsuringType source
      (mkApp (mkConst ``List [Level.zero]) (mkConst ``Sem.FieldKey))
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepare (← instantiateMVars doc) (mkStrLit id.getString)
      (← instantiateMVars source)

end AchatesProof.Tv.PreparedReadInventory
