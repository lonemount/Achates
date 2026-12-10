import AchatesProof.Tv.PreparedActivation

/-! Flags choose automation for an already checked activation source.
Every selected builder still proves its actual goal. -/
namespace AchatesProof.Tv.PreparedRoutes
open Lean Meta

structure Flags where
  heap : Bool := false
  writes : Bool := false

def Flags.merge (left right : Flags) : Flags :=
  {heap := left.heap || right.heap, writes := left.writes || right.writes}

private initialize records : EnvExtension (ClosedMetadata.Cache Flags) ←
  ClosedMetadata.register Flags
private initialize parts : EnvExtension (ClosedMetadata.Cache Flags) ←
  ClosedMetadata.register Flags

private initialize callees : EnvExtension (ClosedMetadata.Cache Flags) ←
  ClosedMetadata.register Flags

def rememberRecord (doc id : Expr) (flags : Flags) : CoreM Unit :=
  ClosedMetadata.remember records (mkApp doc id) flags

def record (doc id : Expr) : CoreM Flags := do
  let some flags ← ClosedMetadata.find? records (mkApp doc id)
    | throwError "tv.route.record.unprepared"
  return flags

def rememberCallee (doc id : Expr) (flags : Flags) : CoreM Unit :=
  ClosedMetadata.remember callees (mkApp doc id) flags

def part (doc source : Expr) : CoreM Flags := do
  let some flags ← ClosedMetadata.find? parts (mkApp doc source)
    | throwError "tv.route.part.unprepared"
  return flags

def preparePart (doc source : Expr) : MetaM Unit := do
  let key := mkApp doc source
  if key.hasFVar || key.hasMVar || key.hasLooseBVars then throwError "tv.route.open"
  if (← ClosedMetadata.find? parts key).isSome then return
  let node ← Source.get source
  unless node.element == mkConst ``String do throwError "tv.route.part.type"
  let flags ← match node.shape with
    | .leaf ids => ids.foldlM (init := {}) fun flags id => do
        pure (flags.merge (← record doc id))
    | .link child => part doc child
    | .join children => children.foldlM (init := {}) fun flags child => do
        pure (flags.merge (← part doc child))
  ClosedMetadata.remember parts key flags

def forMethod (doc method : Expr) : MetaM Flags := do
  let id ← withTransparency .all <| whnf (← mkAppM ``Sem.Ir.Method.id #[method])
  if let some flags ← ClosedMetadata.find? callees (mkApp doc id) then return flags
  part doc (← PreparedActivation.get doc id).active

def enabled (doc : Expr) : MetaM Bool := do
  let methods ← mkAppM ``Sem.Ir.Doc.methods #[doc]
  return (← Source.findWriter? methods).isSome

elab "achates_tv_route_part " doc:term:max source:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let source ← Elab.Term.elabTermEnsuringType source (← mkAppM ``List #[mkConst ``String])
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    preparePart (← instantiateMVars doc) (← instantiateMVars source)

end AchatesProof.Tv.PreparedRoutes
