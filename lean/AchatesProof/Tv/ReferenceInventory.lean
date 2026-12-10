import AchatesProof.Tv.ReferencePath

/-! Current reference inventory. The queue starts only at the fixed boundary
and current locals. Aliases, fields, saved parents and root owners supply
indexed edges; a previously decoded row is never itself a seed. -/
namespace AchatesProof.Tv.ReferenceInventory
open Lean Meta

private def key (e : Expr) := e.consumeMData
private def reduce (e : Expr) : MetaM Expr := withTransparency .all <| whnf e

abbrev Edges := Std.HashMap Expr (Array Expr)

def edge (edges : Edges) (source target : Expr) : Edges :=
  edges.insert (key source) ((edges[key source]?.getD #[]).push (key target))

/-- A finite worklist with exact-key membership, including cycles and aliases. -/
def reachable (edges : Edges) (seeds : Array Expr) : Std.HashSet Expr := Id.run do
  let mut queue := seeds
  let mut seen := {}
  let mut index := 0
  while index < queue.size do
    let raw := key queue[index]!
    index := index + 1
    if seen.contains raw then continue
    seen := seen.insert raw
    queue := queue ++ edges[raw]?.getD #[]
  return seen

structure Inventory where
  live : Std.HashSet Expr
  records : Std.HashSet Expr
  arrays : Std.HashSet Expr

def build (fixed : Array Expr) (locals : Option ReferenceEval.Locals)
    (arrays objects : Std.HashMap Expr Expr)
    (fields : Std.HashMap (Expr × String × String) Expr)
    (parents : ReferencePath.Parents) (paths : ReferenceOrigin.Paths)
    (rawEqs : Std.HashMap Expr Expr) (rows : Std.HashMap (Expr × Expr) Expr)
    (equations : Std.HashMap Expr Expr) : MetaM Inventory := do
  let mut edges := {}
  let mut identities : Std.HashMap Expr Expr := {}
  let mut representatives : Std.HashMap Expr Expr := {}
  let mut candidates := fixed ++ (locals.map (·.bindings.map Prod.snd)).getD #[]
  let mut byRecord : Std.HashMap Expr (Array Expr) := {}
  for ((record,_,_),slot) in fields.toArray do
    let value := (← inferType slot).getAppArgs[6]!
    candidates := candidates.push value
    byRecord := byRecord.insert (key record) ((byRecord[key record]?.getD #[]).push value)
  for (index,view) in arrays.toArray ++ objects.toArray do
    let a := (← inferType view).getAppArgs
    let array := (← inferType view).isAppOf ``Sem.Tv.ArrayFacts
    let raw := a[if array then 4 else 1]!
    let identity ← mkAppM (if array then ``Sem.Tv.ArrayFacts.raw else ``Sem.Tv.ObjectFacts.raw) #[view]
    let canonical := (← inferType identity).getAppArgs[2]!
    -- Canonical identities do not point back to every historical spelling.
    -- Only actual locals/fields/parents and one row per carrier need those.
    edges := edge (edge edges index canonical) raw canonical
    identities := (identities.insert (key index) canonical).insert (key raw) canonical
    if !representatives.contains canonical || key index == key canonical then
      representatives := representatives.insert canonical raw
    candidates := candidates ++ #[index,raw,canonical]
    unless array do
      for child in byRecord[key a[4]!]?.getD #[] do
        edges := edge (edge edges raw child) child (← reduce child)
  -- A canonical cache entry may itself be a proof stated at an opaque raw
  -- spelling. Retain that one spelling, not every alias of the identity.
  for (canonical,raw) in representatives.toArray do edges := edge edges canonical raw
  for (raw,equation) in rawEqs.toArray do
    let canonical := (← inferType equation).getAppArgs[2]!
    edges := edge edges raw canonical
    identities := identities.insert (key raw) canonical
  for (raw,parent) in parents.toArray do candidates := candidates ++ #[raw,parent.raw]
  for ((_,raw),_) in rows.toArray do candidates := candidates.push raw
  -- Successful entry/read equations can expose a reference without an
  -- object view (notably an abstract node field). Look up only consumed keys.
  for raw in candidates do
    let normalized ← reduce raw
    let canonical ← if let some same := equations[key raw]? then do
        let rhs ← reduce (← inferType same).getAppArgs[2]!
        pure (if rhs.isAppOf ``Sem.Val.ref then rhs else normalized)
      else pure normalized
    edges := edge edges raw canonical
    if canonical.isAppOf ``Sem.Val.ref then identities := identities.insert (key raw) canonical
  let mut saved : Std.HashMap Expr Expr := {}
  for (raw,_) in parents.toArray do
    let canonical := key (identities[key raw]?.getD raw)
    if !saved.contains canonical || key raw == canonical then saved := saved.insert canonical raw
  for (canonical,raw) in saved.toArray do edges := edge edges canonical raw
  let mut selected : Std.HashMap (Expr × Expr) (Expr × Expr) := {}
  for ((carrier,raw),_) in rows.toArray do
    let canonical := key (identities[key raw]?.getD raw)
    let index := (carrier,canonical)
    -- Prefer a row already stated at the canonical identity.
    if !selected.contains index || key raw == canonical then
      selected := selected.insert index (carrier,raw)
  for ((_,canonical),index) in selected.toArray do
    edges := edge edges canonical index.2
  for (raw,parent) in parents.toArray do
    edges := edge edges raw parent.raw
  for (raw,path) in paths.toArray do
    let owner ← reduce (← mkAppM ``Sem.Tv.LiveRoot.value #[(← inferType path).getAppArgs[4]!])
    edges := edge edges raw owner
  let mut seeds := fixed ++ (locals.map (·.bindings.map Prod.snd)).getD #[]
  for raw in seeds do seeds := seeds.push (← reduce raw)
  let live := reachable edges seeds
  let mut records := {}
  let mut values := {}
  for (raw,view) in objects.toArray do
    if live.contains (key raw) then records := records.insert (key (← inferType view).getAppArgs[4]!)
  for (raw,view) in arrays.toArray do
    if live.contains (key raw) then
      let a := (← inferType view).getAppArgs
      values := values.insert (key a[9]!)
      let model ← if let some same := equations[key a[5]!]?
        then reduce (← inferType same).getAppArgs[2]! else reduce a[5]!
      if model.isAppOf ``Option.some then values := values.insert (key model.appArg!)
  return {live,records,arrays := values}

end AchatesProof.Tv.ReferenceInventory
