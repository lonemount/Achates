import AchatesProof.Tv.ClassFacts
import AchatesProof.Tv.ReferenceAllocation
import AchatesProof.Tv.ObjectStep

/-! Decode only this class's finite declaring records. The zero-field row
does not depend on a heap or identity; each invocation checks its actual
typed heap, successful allocation and building-root insertion separately. -/
namespace AchatesProof.Tv.ReferenceObjectAllocation
open Lean Meta

private def reduce (e : Expr) : MetaM Expr := ClassFacts.value e
private def fixed (name : Name) (args : Array Expr) : Expr := mkAppN (mkConst name) args

private def define (goal : MVarId) (name : Name) (value : Expr) : MetaM (MVarId × Expr) := goal.withContext do
  let (id,next) ← (← goal.define name (← inferType value) value).intro name
  return (next,mkFVar id)

structure Prepared where
  record : Expr
  found : Expr
  kind : Expr
  declarations : Expr
  selected : Expr
  fields : Expr
  rows : Expr

abbrev Cache := Std.HashMap Expr Prepared

private def prepare (goal : MVarId) (doc cls : Expr) : MetaM (MVarId × Prepared) := goal.withContext do
  let found ← mkAppM ``Sem.findClass #[doc,cls]
  let record ← reduce found
  unless record.isAppOfArity ``Option.some 2 do throwError "new has no class record"
  let record := record.appArg!
  let kind ← mkAppM ``Sem.Ir.Class.kind #[record]
  let invalid ← mkAppM ``Bool.and #[← mkAppM ``bne #[kind,mkStrLit "final"],← mkAppM ``bne #[kind,mkStrLit "class"]]
  unless (← reduce invalid).isConstOf ``Bool.false do throwError "new needs a concrete class"
  let selected ← mkAppM ``Sem.fieldsOf #[doc,cls]
  let declarations ← reduce selected
  unless declarations.isAppOfArity ``Option.some 2 do throwError "new has no finite superclass field list"
  let declarations := declarations.appArg!
  let mut rest := declarations
  let mut entries : Array (Expr × Expr × Expr × Expr × Expr) := #[]
  repeat
    rest ← reduce rest
    if rest.isAppOf ``List.nil then break
    unless rest.isAppOfArity ``List.cons 3 do throwError "new field list is not finite"
    let pair ← reduce rest.getAppArgs[1]!
    let key := pair.getAppArgs[2]!
    let field := pair.getAppArgs[3]!
    let zero ← mkAppM ``Sem.zero #[doc,← mkAppM ``Sem.Ir.Field.ty #[field]]
    let value ← reduce zero
    unless value.isAppOfArity ``Option.some 2 do throwError "new field has no supported zero value"
    let suffix := rest.getAppArgs[2]!
    entries := entries.push (key,field,value.appArg!,zero,suffix)
    rest := suffix
  let keyType := mkApp2 (mkConst ``Prod [Level.zero,Level.zero]) (mkConst ``String) (mkConst ``String)
  let valueType := mkApp2 (mkConst ``Prod [Level.zero,Level.zero]) keyType (mkConst ``Sem.Val)
  let mut fields ← mkListLit valueType []
  let mut rows := fixed ``Sem.Tv.ZeroFields.nil #[doc]
  for (key,field,value,zero,suffix) in entries.reverse do
    let keys ← mkAppM ``List.map #[mkApp2 (mkConst ``Prod.fst [Level.zero,Level.zero]) keyType (mkConst ``Sem.Ir.Field),suffix]
    let absent ← mkDecideProof (← mkAppM ``Not #[← mkAppM ``Membership.mem #[keys,key]])
    rows := fixed ``Sem.Tv.ZeroFields.cons #[doc,key,field,value,suffix,fields,← ClassFacts.refl zero,absent,rows]
    fields ← mkAppM ``List.cons #[← mkAppM ``Prod.mk #[key,value],fields]
  let (goal,certificate) ← define goal `tv_object_defaults rows
  return (goal,{
    record := record,found := (← ClassFacts.refl found),kind := (← ClassFacts.refl invalid)
    declarations := declarations,selected := (← ClassFacts.refl selected),fields := fields,rows := certificate})

def build (goal : MVarId) (doc state expr model heapState : Expr) (cache : Cache) :
    MetaM (MVarId × ReferenceAllocation.Update × Cache) := goal.withContext do
  let expr ← reduce expr
  unless expr.isAppOfArity ``Sem.Ir.Expr.new 1 do throwError "not an object allocation"
  let cls ← reduce expr.appArg!
  let (goal,p) ← if let some p := cache[cls]? then pure (goal,p) else prepare goal doc cls
  let cache := cache.insert cls p
  goal.withContext do
    let a := (← inferType heapState).getAppArgs
    let heap := a[4]!
    let object := ← mkAppM ``Sem.Obj.obj #[cls,p.fields]
    let allocatedHeap := fixed ``Sem.Tv.allocationHeap #[heap,object]
    let root := fixed ``Sem.Heap.next #[heap]
    let typed := fixed ``Sem.Tv.HeapState.typed (a ++ #[heapState])
    let allocation := fixed ``Sem.Tv.object_allocate
      #[doc,cls,p.record,p.declarations,p.fields,p.found,p.kind,p.selected,p.rows,heap,typed]
    let evaluation := fixed ``Sem.Tv.object_assign #[doc,state,cls,allocatedHeap,root,allocation]
    let post ← reduce (← inferType evaluation).getAppArgs[2]!.appArg!.getAppArgs[2]!
    let post ← if post.isAppOfArity ``Sem.St.mk 3 then do
        let s := post.getAppArgs
        pure (mkAppN post.getAppFn #[← reduce s[0]!,allocatedHeap,← reduce s[2]!])
      else pure post
    let (goal,post) ← define goal `tv_object_state post
    goal.withContext do
      let heap := fixed ``Sem.St.heap #[post]
      let atHeap (proof : Expr) (index : Nat) : MetaM Expr := do
        let type ← inferType proof
        return mkExpectedPropHint proof (mkAppN type.getAppFn (type.getAppArgs.set! index heap))
      let stateProof ← mkAppM ``Sem.Tv.HeapState.object_allocation #[heapState,cls,p.declarations,p.fields,p.selected,p.rows]
      let allocated ← mkAppM ``Sem.Tv.typed_alloc_success #[doc,a[4]!,object,typed]
      let stored ← mkAppM ``Sem.Tv.heap_alloc_get #[a[4]!,allocatedHeap,object,root,allocated]
      let raw ← mkAppM ``Sem.Val.ref #[← mkAppM ``Option.some #[root]]
      let view ← mkAppM ``Sem.Tv.ObjectFacts.mk #[← ClassFacts.refl raw,stored]
      let extension ← mkAppM ``Sem.Tv.heap_alloc_extension #[a[4]!,allocatedHeap,object,root,allocated]
      let (goal,stateProof) ← define goal `tv_object_heap_state (← atHeap stateProof 4)
      let (goal,view) ← define goal `tv_object_view (← atHeap view 0)
      let (goal,extension) ← define goal `tv_object_extension (← atHeap extension 1)
      return (goal,{post,raw,evaluation,model,equality := (← ClassFacts.refl model),view,heapState := stateProof,allocation,extension},cache)

end AchatesProof.Tv.ReferenceObjectAllocation
