import AchatesProof.Tv.ClassFacts
import AchatesProof.Tv.FieldLayout
import AchatesProof.Tv.StoreFrame
import Lean

/-! A finite field spine from the existing heap-typing premise. The raw heap
and every reference identity stay unchanged. Canonicalization happens once
at entry; a store then normalizes only the fixed record's fields. -/
namespace AchatesProof.Tv.ReferenceFields
open Lean Meta

/-- Keep slots only for the current object's records. Tag preservation checks
reference acceptance in the new heap; the stored slot value stays unchanged. -/
def transport (doc heap tags : Expr) (objects : Std.HashMap Expr Expr)
    (fields : Std.HashMap (Expr × String × String) Expr) : MetaM (Std.HashMap (Expr × String × String) Expr) := do
  let mut records : Std.HashSet Expr := {}
  for (_,view) in objects.toArray do records := records.insert (← inferType view).getAppArgs[4]!
  let mut result := {}
  for (index,view) in fields.toArray do
    let f := (← inferType view).getAppArgs
    if records.contains f[2]! then
      result := result.insert index (← mkAppM ``Sem.Tv.FieldFacts.tags
        #[doc,f[1]!,heap,f[2]!,f[3]!,f[4]!,f[5]!,f[6]!,view,tags])
  return result

private def reduce (e : Expr) : MetaM Expr := ClassFacts.value e
private def fixed (name : Name) (args : Array Expr) : MetaM Expr := pure (mkAppN (mkConst name) args)

private def defineProof (goal : MVarId) (name : Name) (proof : Expr) :
    MetaM (FVarId × MVarId) := goal.withContext do
  (← goal.define name (← inferType proof) proof).intro name

/-- Expose a finite list and its pairs; values below each pair remain opaque.
An unavailable spine is left as it was, never assumed to be finite. -/
def normalize (value : Expr) : MetaM Expr := do
  let mut rest := value
  let mut pairs := #[]
  repeat
    rest ← reduce rest
    if rest.isAppOf ``List.nil then break
    unless rest.isAppOfArity ``List.cons 3 do return value
    let pair ← reduce rest.getAppArgs[1]!
    let pair ← if pair.isAppOfArity ``Prod.mk 4 then do
      let p := pair.getAppArgs
      let key ← reduce p[2]!
      let key ← if key.isAppOfArity ``Prod.mk 4 then do
        let k := key.getAppArgs
        pure (mkAppN key.getAppFn (k.set! 2 (← reduce k[2]!) |>.set! 3 (← reduce k[3]!)))
      else pure key
      pure (mkAppN pair.getAppFn (p.set! 2 key))
    else pure pair
    pairs := pairs.push pair
    rest := rest.getAppArgs[2]!
  let type ← inferType value
  return ← mkListLit type.getAppArgs[0]! pairs.toList

structure Views where
  objects : Std.HashMap Expr Expr
  fields : Std.HashMap (Expr × String × String) Expr

/-- Retag facts by a proved equality of field lists. Equal object-model
values are not used to match aliases or identify the old field list. -/
def build (goal : MVarId) (doc typed : Expr) (views : Views) : MetaM (MVarId × Views) := do
  let mut goal := goal
  let mut objects := views.objects
  let mut fields := views.fields
  let mut seen : Std.HashSet Expr := {}
  let mut canonical : Std.HashMap (Expr × Expr) (Expr × Expr) := {}
  for (_,obj) in views.objects.toArray do
    unless seen.contains obj do
      seen := seen.insert obj
      let (next,newObj,newFields,newCanonical) ← goal.withContext do
        let o := (← inferType obj).getAppArgs
        let cacheKey := (o[0]!,o[4]!)
        let (goal,current,same,fields) ← if let some (current,same) := canonical[cacheKey]? then
            pure (goal,current,same,fields)
          else do
            let selected ← fixed ``Sem.fieldsOf #[doc,o[2]!]
            let decls ← reduce selected
            unless decls.isAppOfArity ``Option.some 2 do
              return (goal,obj,fields,canonical)
            let pairType ← reduce (← inferType decls.appArg!).getAppArgs[0]!
            let keyFn ← withLocalDeclD `pair pairType fun pair =>
              mkLambdaFVars #[pair] (mkAppN (mkConst ``Prod.fst [Level.zero,Level.zero]) (pairType.getAppArgs ++ #[pair]))
            let keys ← mkAppM ``List.map #[keyFn,decls.appArg!]
            let stored ← fixed ``Sem.Tv.ObjectFacts.stored (o ++ #[obj])
            let keyProof ← fixed ``Sem.Tv.typed_object_keys
              #[doc,o[0]!,o[3]!,o[2]!,o[4]!,decls.appArg!,typed,stored,← ClassFacts.refl selected]
            let value ← fixed ``Sem.Tv.canonicalFields #[keys,o[4]!]
            let value ← normalize value
            let (id,goal) ← (← goal.define `tv_record_fields (← inferType value) value).intro `tv_record_fields
            goal.withContext do
              let current := mkFVar id
              let same ← fixed ``Sem.Tv.canonicalFields_eq #[keys,o[4]!,keyProof]
              let same := mkExpectedPropHint same (← mkEq current o[4]!)
              let (sameId,goal) ← defineProof goal `tv_record_fields_eq same
              goal.withContext do
                let same := mkFVar sameId
                let mut fields := fields
                let mut goal := goal
                for ((original,cls,name),slot) in views.fields.toArray do
                  if original == o[4]! then
                    let (next,proof) ← goal.withContext do
                      let f := (← inferType slot).getAppArgs
                      let proof ← fixed ``Sem.Tv.field_fields_eq
                        #[f[0]!,f[1]!,f[2]!,current,f[3]!,f[4]!,f[5]!,f[6]!,same,slot]
                      let (id,next) ← defineProof goal `tv_record_field proof
                      pure (next,mkFVar id)
                    goal := next
                    fields := (fields.erase (original,cls,name)).insert (current,cls,name) proof
                pure (goal,current,same,fields)
        goal.withContext do
          let proof ← fixed ``Sem.Tv.object_fields_eq
            #[o[0]!,o[1]!,o[2]!,o[3]!,o[4]!,current,same,obj]
          let (id,next) ← defineProof goal `tv_record_object proof
          pure (next,mkFVar id,fields,canonical.insert cacheKey (current,same))
      goal := next
      fields := newFields
      canonical := newCanonical
      for (key,old) in views.objects.toArray do
        if old == obj then objects := objects.insert key newObj
  return (goal,{objects,fields})

end AchatesProof.Tv.ReferenceFields
