import AchatesProof.Tv.ReferenceCall
import AchatesProof.Tv.ReferenceCallOutput

/-! Scalar slot frames use the callee's actual nonwritten output row and
the execution's descriptor-preserving domain extension. Lookup is indexed
by the raw argument; no caller root occurrence is invented. -/
namespace AchatesProof.Tv.ReferenceSlotCall
open Lean Meta

private def reduce (e : Expr) : MetaM Expr := withTransparency .all <| whnf e
private def key (e : Expr) : Expr := e.consumeMData

private def atRaw (raw view : Expr) : MetaM Expr := do
  if ← isDefEq (← inferType view).getAppArgs[4]! raw then return view
  let canonical ← mkAppM ``Sem.Tv.ArrayFacts.at_identity #[view]
  unless ← isDefEq (← inferType canonical).getAppArgs[4]! raw do
    throwError "scalar slot row has a different actual identity"
  return canonical

def apart? (slots : StaticContext.Cache) (forest root member raw : Expr) : MetaM (Option Expr) := do
  let some origin ← StaticContext.currentOrigin? slots forest raw | return none
  return some (← mkAppM ``Sem.Tv.root_slot_origin_apart #[forest,root,member,raw,origin])

def notBuilding? (slots : StaticContext.Cache) (forest root member raw building n identity : Expr) :
    MetaM (Option Expr) := do
  let some origin ← StaticContext.currentOrigin? slots forest raw | return none
  return some (← mkAppM ``Sem.Tv.building_slot_origin_not_reached
    #[forest,root,member,raw,origin,building,n,identity])

def frames (call : ReferenceCall.Call) (decoded : EntryViews.Decoded)
    (views : BoundaryRows.Views) (slots : StaticContext.Cache) (domain : Expr) :
    MetaM (Std.HashMap Expr Expr) := do
  let mut candidates : Array Nat := #[]
  for i in [:call.input.arguments.size] do
    let raw := call.input.arguments[i]!.value
    if slots.origins.contains (key raw) || slots.origins.contains (key (← reduce raw)) then
      candidates := candidates.push i
  if candidates.isEmpty then return {}
  let mut after : Std.HashMap Expr Expr := {}
  for view in decoded.arrays do
    let t := (← inferType view).getAppArgs
    after := after.insert (key t[4]!) view
    let canonical ← mkAppM ``Sem.Tv.ArrayFacts.at_identity #[view]
    after := after.insert (key (← inferType canonical).getAppArgs[4]!) canonical
  let mut frames : Std.HashMap Expr Expr := {}
  for i in candidates do
    let arg := call.input.arguments[i]!
    let written ← reduce (← mkAppM ``List.contains #[call.metadata.writes,mkNatLit i])
    unless written.isConstOf ``Bool.false do throwError "scalar slot argument is listed as written"
    let some prior := views.arrays[key arg.value]? <|> views.arrays[key (← reduce arg.value)]?
      | throwError "scalar slot argument lost its input array view"
    let some later := after[key arg.value]? <|> after[key (← reduce arg.value)]?
      | throwError "scalar slot argument needs its nonwritten output row"
    let prior ← mkAppM ``Sem.Tv.ArrayFacts.canonical #[← atRaw arg.value prior]
    let later ← atRaw arg.value later
    let p := (← inferType prior).getAppArgs
    let ty ← reduce (← mkAppM ``Sem.Ir.Param.ty #[arg.param])
    unless ty.isAppOfArity ``Sem.Ty.arr 1 do throwError "scalar slot argument has no array descriptor"
    let tag := ty.appArg!
    let name ← match (← reduce tag).getAppFn.constName! with
      | ``Sem.Ty.I => pure "I" | ``Sem.Ty.J => pure "J" | ``Sem.Ty.Z => pure "Z"
      | ``Sem.Ty.B => pure "B" | ``Sem.Ty.S => pure "S" | ``Sem.Ty.C => pure "C"
      | _ => throwError "slot argument has reference elements"
    let oldTag ← mkAppM ``Sem.Tv.accepted_array_element
      #[p[2]!,p[3]!,tag,p[7]!,arg.value,p[6]!,p[8]!,
        ← mkAppM ``Sem.Tv.ArrayFacts.raw #[prior],← mkAppM ``Sem.Tv.ArrayFacts.stored #[prior],arg.accepted]
    let newTag ← mkEqTrans (← mkAppM ``Sem.Tv.ArrayFacts.tag_after #[prior,later,domain]) oldTag
    let oldCell ← mkAppM (Name.str `Sem.Tv.ArrayFacts ("cell_" ++ name)) #[prior,oldTag]
    let newCell ← mkAppM (Name.str `Sem.Tv.ArrayFacts ("cell_" ++ name)) #[later,newTag]
    let scalar ← mkAppM ``Sem.Tv.ArrayFacts.scalarArray #[prior,oldTag,← mkEqRefl (mkConst ``Bool.false)]
    let cell := (← inferType oldCell).getAppArgs[2]!.appArg!.getAppArgs[1]!
    let encode := cell.getAppFn
    let frame ← mkAppM ``Sem.Tv.ArrayFacts.scalar_cell_frame #[prior,later,tag,encode,scalar,oldCell,newCell]
    frames := (frames.insert (key arg.value) frame).insert (key (← reduce arg.value)) frame
  return frames

end AchatesProof.Tv.ReferenceSlotCall
