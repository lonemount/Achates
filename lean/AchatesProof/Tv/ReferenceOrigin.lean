import AchatesProof.Tv.RootPath
import AchatesProof.Tv.ReferenceEval
import Lean

namespace AchatesProof.Tv.ReferenceOrigin
open Lean Meta

abbrev Paths := Std.HashMap Expr Expr
private def key (e : Expr) := e.consumeMData
private def reduce (e : Expr) : MetaM Expr := withTransparency .all <| whnf e

def insert (paths : Paths) (proof : Expr) : MetaM Paths := do
  let raw := (← inferType proof).getAppArgs[5]!
  return (paths.insert (key raw) proof).insert (key (← reduce raw)) proof

/-- Inversion introduces an opaque raw value beside its canonical identity.
Live locals retain the latter; the equality transports that proof back to
the original view without retaining dead aliases in the live inventory. -/
def atRaw (paths : Paths) (raw identity : Expr) : MetaM (Option Expr) := do
  if let some path := paths[key raw]? then return some path
  let canonical := (← inferType identity).getAppArgs[2]!
  let some path := paths[key canonical]? | return none
  return some (← mkAppM ``Sem.Tv.RootPath.raw_eq #[path,← mkEqSymm identity])

def initial (forest : Option Expr) : MetaM Paths := do
  let some forest := forest | return {}
  let a := (← inferType forest).getAppArgs
  let mut rest := a[6]!
  let mut paths := {}
  let mut index := 0
  repeat
    rest ← reduce rest
    if rest.isAppOf ``List.nil then break
    unless rest.isAppOfArity ``List.cons 3 do throwError "live roots are not a finite list"
    let root := rest.getAppArgs[1]!
    let raw ← reduce (← mkAppM ``Sem.Tv.LiveRoot.value #[root])
    unless raw.isAppOf ``Sem.Val.int || raw.isAppOf ``Sem.Val.long ||
        raw.isAppOf ``Sem.Val.bool || raw.isAppOf ``Sem.Val.byte ||
        raw.isAppOf ``Sem.Val.short || raw.isAppOf ``Sem.Val.char do
      let selected ← mkAppM ``getElem? #[a[6]!,mkNatLit index]
      let occurrence ← mkEqRefl selected
      let proof := mkAppN (mkConst ``Sem.Tv.rootPath_root)
        #[a[0]!,a[4]!,a[6]!,mkNatLit index,root,occurrence]
      paths ← insert paths proof
    index := index + 1
    rest := rest.getAppArgs[2]!
  return paths

/-- Index the decoded field graph once from its actual stored slots. Sharing
may choose either containing occurrence; every chosen inclusion is proved.
The queue visits an object view at most once and retains no proof history. -/
def fields (paths : Paths) (objects : Std.HashMap Expr Expr)
    (slots : Std.HashMap (Expr × String × String) Expr) : MetaM Paths := do
  let mut byFields : Std.HashMap Expr (Array Expr) := {}
  for (_,slot) in slots.toArray do
    let a := (← inferType slot).getAppArgs
    byFields := byFields.insert a[2]! ((byFields[a[2]!]?.getD #[]).push slot)
  let mut paths := paths
  let mut queue := #[]
  for (_,view) in objects.toArray do
    let raw := (← inferType view).getAppArgs[1]!
    if (← atRaw paths raw (← mkAppM ``Sem.Tv.ObjectFacts.raw #[view])).isSome then
      queue := queue.push view
  let mut seen : Std.HashSet Expr := {}
  let mut index := 0
  while index < queue.size do
    let view := queue[index]!
    index := index+1
    if seen.contains view then continue
    seen := seen.insert view
    let a := (← inferType view).getAppArgs
    let some path ← atRaw paths a[1]! (← mkAppM ``Sem.Tv.ObjectFacts.raw #[view]) | continue
    for slot in byFields[a[4]!]?.getD #[] do
      let f := (← inferType slot).getAppArgs
      let ref ← mkAppM ``Sem.Ty.isRef #[← mkAppM ``Sem.Ir.Field.ty #[f[5]!]]
      unless (← reduce ref).isConstOf ``Bool.true do continue
      let next ← mkAppM ``Sem.Tv.RootPath.field
        #[path,a[2]!,a[3]!,a[4]!,← mkAppM ``Prod.mk #[f[3]!,f[4]!],f[6]!,
          view,← mkAppM ``Sem.Tv.FieldFacts.stored #[slot]]
      paths ← insert paths next
      if let some child := objects[key f[6]!]? then
        -- The child's raw equation, oriented from the stored value.
        let identity ← mkAppM ``Sem.Tv.ObjectFacts.raw #[child]
        let e := (← inferType identity).getAppArgs
        let oriented ← if ← isDefEq e[1]! f[6]! then pure (some identity)
          else if ← isDefEq e[2]! f[6]! then pure (some (← mkEqSymm identity))
          else pure none
        if let some oriented := oriented then
          paths ← insert paths (← mkAppM ``Sem.Tv.RootPath.raw_eq #[next,oriented])
        queue := queue.push child
  return paths

def live (paths : Paths) (seeds : Array Expr) (locals : Option ReferenceEval.Locals) : Paths := Id.run do
  let mut result := {}
  for raw in seeds ++ (locals.map (·.bindings.map (key ∘ Prod.snd))).getD #[] do
    if let some path := paths[raw]? then result := result.insert raw path
  return result

def sameGraph (paths : Paths) (heap edges : Expr) : MetaM Paths := do
  let mut result := {}
  let mut seen : Std.HashMap Expr Expr := {}
  for (raw,path) in paths.toArray do
    let proof ← if let some proof := seen[path]? then pure proof else do
      let a := (← inferType path).getAppArgs
      pure (mkAppN (mkConst ``Sem.Tv.RootPath.sameGraph)
        #[a[0]!,a[1]!,heap,a[2]!,a[3]!,a[4]!,a[5]!,path,edges])
    result := result.insert raw proof
    seen := seen.insert path proof
  return result

end AchatesProof.Tv.ReferenceOrigin
