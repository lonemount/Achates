import AchatesProof.Tv.SlotOrigin
import AchatesProof.Tv.ReferenceFrame
import AchatesProof.Tv.ClassView
import Lean

/-! Fixed entry-slot certificates and their current views. A heap change
refreshes these finite slot entries from the forest's preservation clauses;
it never decodes the constant records or searches the method again. -/
namespace AchatesProof.Tv.StaticContext
open Lean Meta

private def reduce (e : Expr) : MetaM Expr := withTransparency .all <| whnf e

structure Cache where
  anchor : Option Expr := none
  agrees : Option Expr := none
  values : Array Expr := #[]
  index : Std.HashMap Expr Expr := {}
  views : Std.HashMap Expr Expr := {}
  origins : Std.HashMap Expr Expr := {}
  staticsEq : Option Expr := none
  points : Std.HashMap Expr (Expr × Expr) := {}
  active : Std.HashMap Expr (Array Expr) := {}
  deriving Inhabited

def map (f : Expr → Expr) (cache : Cache) : Cache :=
  {anchor := cache.anchor.map f,agrees := cache.agrees.map f,values := cache.values.map f,
    index := cache.index.fold (init := {}) fun acc k v => acc.insert (f k) (f v),
    views := cache.views.fold (init := {}) fun acc raw view => acc.insert (f raw) (f view),
    origins := cache.origins.fold (init := {}) fun acc raw origin => acc.insert (f raw) (f origin),
    staticsEq := cache.staticsEq.map f,
    points := cache.points.fold (init := {}) fun acc k (h,st) => acc.insert (f k) (f h,f st),
    active := cache.active.fold (init := {}) fun acc k terms => acc.insert (f k) (terms.map f)}

/-- Inspect only this node's operands. A branch or loop's child statements
belong to their own steps; a local is resolved through the current index. -/
def keys (stmt : Expr) (locals : Option ReferenceEval.Locals) : MetaM (Array Expr) := do
  let a := stmt.getAppArgs
  let operands := match stmt.getAppFn.constName! with
    | ``Sem.Ir.Stmt.ite | ``Sem.Ir.Stmt.switch => #[a[0]!]
    | ``Sem.Ir.Stmt.block | ``Sem.Ir.Stmt.loop => #[]
    | ``Sem.Ir.Stmt.assign => #[a[1]!]
    | _ => a
  let rec visit (e : Expr) (found : Std.HashSet Expr) : MetaM (Std.HashSet Expr) := do
    if e.isAppOfArity ``Sem.Ir.Place.static 3 then
      return found.insert (← reduce (← mkAppM ``Sem.FieldKey.mk e.getAppArgs))
    if e.isAppOfArity ``Sem.Ir.Place.local 1 then
      let some locals := locals | return found
      let .lit (.strVal name) ← reduce e.appArg! | return found
      let some i := locals.index[name]? | return found
      return found.insert (← reduce locals.bindings[i]!.2)
    match e with
    | .app f x => visit x (← visit f found)
    | .mdata _ body => visit body found
    | _ => return found
  let mut found := {}
  for operand in operands do found ← visit operand found
  return found.toArray

def refresh (cache : Cache) (needed : Array Expr) (forest state : Expr)
    (facts : ReferenceEval.Facts) : MetaM (Cache × ReferenceEval.Facts) := do
  let some anchor := cache.anchor | return (cache,facts)
  let heap ← reduce (← mkAppM ``Sem.St.heap #[state])
  let statics ← reduce (← mkAppM ``Sem.St.statics #[state])
  let some staticsEq := cache.staticsEq | throwError "static slots lost their statics frame"
  let mut equations := facts.equations
  let mut arrays := facts.arrays
  let mut active := cache.active
  let mut points := cache.points
  for key in needed do
    let some value := cache.index[key]? | do
      let some origin := cache.origins[key]? | continue
      let some view := cache.views[key]? | continue
      if points[key]? == some (heap,statics) && arrays.contains key then continue
      let t := (← inferType view).getAppArgs
      let some law ← ReferenceFrame.arrayLaw t[0]! | throwError "static row lacks its array frame law"
      let frame ← mkAppM ``Sem.Tv.SlotOrigin.reach_frame #[origin,anchor,forest]
      let framed := mkAppN (mkConst ``Sem.Tv.ArrayFacts.frame)
        (t.extract 0 2 ++ #[law,t[2]!,t[3]!,heap] ++ t.extract 4 10 ++ #[view,frame])
      arrays := arrays.insert key framed
      points := points.insert key (heap,statics)
      continue
    let retained := (active.getD value #[]).all facts.equations.contains
    let mut terms := #[]
    let v := (← inferType value).getAppArgs
    let raw := (← reduce v[4]!).consumeMData
    let retained ← if cache.views.contains raw then do
        match arrays[raw]? with
        | some view => pure (retained && (← isDefEq (← inferType view).getAppArgs[3]! heap))
        | none => pure false
      else pure retained
    if points[value]? == some (heap,statics) && retained then continue
    equations := (active.getD value #[]).foldl (fun m k => m.erase k) equations
    let current ← mkAppM ``Sem.Tv.StaticValue.current #[value,anchor,forest,staticsEq]
    for proof in #[← mkAppM ``And.left #[current],← mkAppM ``And.right #[current]] do
      let equality := (← inferType proof).getAppArgs
      let lhs := equality[1]!
      let term ← if lhs.isAppOfArity ``Sem.lookup 5 then do
          let a := lhs.getAppArgs
          pure (mkAppN lhs.getAppFn ((a.set! (a.size-2) statics).set! (a.size-1) (← reduce v[3]!)))
        else if lhs.isAppOfArity ``Sem.accepts 4 then do
          let a := lhs.getAppArgs
          pure (mkAppN lhs.getAppFn #[a[0]!,heap,← reduce a[2]!,← reduce a[3]!])
        else throwError "unexpected static-slot equation"
      let proof := mkExpectedPropHint proof (← mkEq term equality[2]!)
      let term := term.consumeMData
      equations := equations.insert term proof
      terms := terms.push term
    if let some view := cache.views[raw]? then
      let t := (← inferType view).getAppArgs
      let some law ← ReferenceFrame.arrayLaw t[0]! | throwError "static array lacks a frame law"
      let frame ← mkAppM ``Sem.Tv.SlotAnchor.reach_frame
        #[anchor,forest,v[3]!,v[4]!,← mkAppM ``Sem.Tv.StaticValue.read #[value],
          ← mkAppM ``Sem.Tv.StaticValue.slot #[value]]
      let framed := mkAppN (mkConst ``Sem.Tv.ArrayFacts.frame)
        (t.extract 0 2 ++ #[law,t[2]!,t[3]!,heap] ++ t.extract 4 10 ++ #[view,frame])
      arrays := arrays.insert raw framed
    active := active.insert value terms
    points := points.insert value (heap,statics)
  return ({cache with active,points},{facts with equations,arrays})

/-- An original slot-origin certificate, transported only when consumed. -/
def currentOrigin? (cache : Cache) (forest raw : Expr) : MetaM (Option Expr) := do
  let some origin := cache.origins[raw.consumeMData]? <|>
      cache.origins[(← reduce raw).consumeMData]? | return none
  let some anchor := cache.anchor | throwError "static origin lost its entry anchor"
  let some same := cache.staticsEq | throwError "static origin lost its statics frame"
  return some (← mkAppM ``Sem.Tv.SlotOrigin.current #[origin,anchor,forest,same])

/-- Register the actual child read at this node. The fixed view is framed
back to the original slot heap, so later nodes can refresh it by indexed raw
identity without inspecting any earlier assignment. -/
def element (cache : Cache) (forest parent child index slot : Expr) : MetaM Cache := do
  let p := (← inferType parent).getAppArgs
  let c := (← inferType child).getAppArgs
  let some origin ← currentOrigin? cache forest p[4]! | return cache
  let some anchor := cache.anchor | throwError "static child lost its entry anchor"
  let some same := cache.staticsEq | throwError "static child lost its statics frame"
  let read ← mkAppM ``Sem.Tv.SlotOrigin.element
    #[origin,p[5]!,p[6]!,p[7]!,p[8]!,p[9]!,index,c[4]!,parent,slot]
  let identity ← mkAppM ``Sem.Tv.ArrayFacts.raw #[child]
  let original ← mkAppM ``Sem.Tv.SlotOrigin.original #[read,anchor,forest,same,c[6]!,identity]
  let reverse ← mkAppM ``Sem.Tv.SlotOrigin.reverse_frame #[original,anchor,forest]
  let before := (← inferType anchor).getAppArgs[2]!
  let heap ← mkAppM ``Sem.Entry.heap #[before]
  let some law ← ReferenceFrame.arrayLaw c[0]! | throwError "static child lacks its array frame law"
  let view := mkAppN (mkConst ``Sem.Tv.ArrayFacts.frame)
    (c.extract 0 2 ++ #[law,c[2]!,c[3]!,heap] ++ c.extract 4 10 ++ #[child,reverse])
  let canonical ← mkAppM ``Sem.Tv.ArrayFacts.at_identity #[view]
  let raw := (← inferType identity).getAppArgs[2]!.consumeMData
  return {cache with
    views := (cache.views.insert c[4]!.consumeMData view).insert raw canonical
    origins := (cache.origins.insert c[4]!.consumeMData original).insert raw
      (← mkAppM ``Sem.Tv.SlotOrigin.raw_eq #[original,identity])}

end AchatesProof.Tv.StaticContext
