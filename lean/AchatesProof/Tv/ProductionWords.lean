import AchatesProof.Tv.PreparedWords

/-! The emitter supplies the number of stages. Each stage checks the next
named dependency of a search and never searches an unprepared source tree. -/
namespace AchatesProof.Tv.ProductionWords
open Lean Meta
open PreparedWordSearch (Kind)

private structure Point where
  todo : Expr
  seen : Expr

private initialize points : EnvExtension (ClosedMetadata.Cache Point) ←
  ClosedMetadata.register Point
private initialize paths : EnvExtension (ClosedMetadata.Cache (List Expr)) ←
  ClosedMetadata.register (List Expr)

private def point (doc : Sem.Ir.Doc) (id kind : String) (step : Nat) :=
  (doc, id, kind, step)

private def path (doc : Sem.Ir.Doc) (id kind : String) (step tick : Nat) :=
  (doc, id, kind, step, tick)

private def pointKey (doc id : Expr) (kind : String) (step : Nat) : Expr :=
  mkApp4 (mkConst ``point) doc id (mkStrLit kind) (mkNatLit step)

private def pathKey (doc id : Expr) (kind : String) (step tick : Nat) : Expr :=
  mkApp5 (mkConst ``path) doc id (mkStrLit kind) (mkNatLit step) (mkNatLit tick)

private def initial (doc id : Expr) : MetaM Point := do
  let scan ← PreparedWords.scanFor doc id
  let seen ← mkListLit (mkConst ``String) []
  discard <| Source.prepare seen
  return {todo := scan.names, seen}

private def start (doc id : Expr) (kind : String) : MetaM Unit := do
  discard <| PreparedWordSearch.parseKind kind
  ClosedMetadata.remember points (pointKey doc id kind 0) (← initial doc id)

private def head (doc id : Expr) (kind : String) (step tick : Nat) : MetaM Unit := do
  let some point ← ClosedMetadata.find? points (pointKey doc id kind step) | return
  if ← SourceUncons.ready point.todo then return
  let path ← if tick == 0 then pure [point.todo] else do
    let some path ← ClosedMetadata.find? paths (pathKey doc id kind step (tick - 1))
      | throwError "tv.words.queue.stage"
    pure path
  let source :: rest := path | throwError "tv.words.queue.stage"
  let next ← if ← SourceUncons.ready source then pure rest
    else if let some child ← SourceUncons.firstChild? source then do
      if ← SourceUncons.ready child then
        discard <| SourceUncons.prepare source
        pure rest
      else pure (child :: path)
    else do
      discard <| SourceUncons.prepare source
      pure rest
  unless next.isEmpty do
    ClosedMetadata.remember paths (pathKey doc id kind step tick) next

private def contains (doc id : Expr) (kind : String) (step prior : Nat) : MetaM Unit := do
  let some point ← ClosedMetadata.find? points (pointKey doc id kind step) | return
  let some (name, _) := (← SourceUncons.get point.todo).headTail | return
  let some earlier ← ClosedMetadata.find? points (pointKey doc id kind prior)
    | throwError "tv.words.seen.stage"
  match (← Source.get earlier.seen).shape with
  | .leaf _ => pure ()
  | .join children =>
    unless children.size == 2 do throwError "tv.words.seen.source"
    let first := children[0]!
    let .leaf items := (← Source.get first).shape | throwError "tv.words.seen.source"
    unless items.size == 1 do throwError "tv.words.seen.source"
    discard <| SourceContains.prepare first name
  | .link _ => throwError "tv.words.seen.source"
  discard <| SourceContains.prepare earlier.seen name

private def advance (doc id : Expr) (kind : String) (index : Nat) : MetaM Unit := do
  let some point ← ClosedMetadata.find? points (pointKey doc id kind index) | return
  let search ← PreparedWordSearch.parseKind kind
  PreparedWordSearch.step search doc point.todo point.seen
  unless ← PreparedWordSearch.isComplete search doc point.todo point.seen do
    let next ← PreparedWordSearch.next search doc point.todo point.seen
    ClosedMetadata.remember points (pointKey doc id kind (index + 1))
      {todo := next.todo, seen := next.seen}

private def close (doc id : Expr) (kind : String) (index : Nat) : MetaM Unit := do
  let some point ← ClosedMetadata.find? points (pointKey doc id kind index) | return
  let search ← PreparedWordSearch.parseKind kind
  discard <| PreparedWordSearch.close search doc point.todo point.seen
  if index == 0 then discard <| PreparedWordSearch.finish search doc point.todo point.seen

private def empty (doc id : Expr) : MetaM Unit := do
  let point ← initial doc id
  unless (← Source.get point.todo).size == 0 do throwError "tv.words.queue.nonempty"
  discard <| SourceUncons.prepare point.todo
  for kind in [Kind.leaf, Kind.node] do
    PreparedWordSearch.step kind doc point.todo point.seen
    discard <| PreparedWordSearch.finish kind doc point.todo point.seen

private def withMethod (doc : Syntax) (id : String) (run : Expr → Expr → MetaM Unit) :
    Elab.Command.CommandElabM Unit :=
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    run (← instantiateMVars doc) (mkStrLit id)

elab "achates_tv_word_empty " doc:term:max id:str : command =>
  withMethod doc id.getString empty

elab "achates_tv_word_start " doc:term:max id:str kind:str : command =>
  withMethod doc id.getString fun doc id => start doc id kind.getString

elab "achates_tv_word_head " doc:term:max id:str kind:str step:num tick:num
    paired:(ppSpace &"pair")? : command =>
  withMethod doc id.getString fun doc id => do
    head doc id kind.getString step.getNat tick.getNat
    if paired.isSome then head doc id kind.getString step.getNat (tick.getNat + 1)

elab "achates_tv_word_seen " doc:term:max id:str kind:str step:num prior:num : command =>
  withMethod doc id.getString fun doc id => contains doc id kind.getString step.getNat prior.getNat

elab "achates_tv_word_advance " doc:term:max id:str kind:str step:num : command =>
  withMethod doc id.getString fun doc id => advance doc id kind.getString step.getNat

elab "achates_tv_word_close " doc:term:max id:str kind:str step:num : command =>
  withMethod doc id.getString fun doc id => close doc id kind.getString step.getNat

end AchatesProof.Tv.ProductionWords
