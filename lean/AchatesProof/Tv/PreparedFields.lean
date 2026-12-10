import AchatesProof.Tv.PreparedClassChain

/-! Inherited fields are joined from a record-local source and an already
prepared parent source. No command enumerates the ancestor result. -/
namespace AchatesProof.Tv.PreparedFields
open Lean Meta

def ownFields (c : Sem.Ir.Class) : List (Sem.InstanceKey × Sem.Ir.Field) :=
  c.fields.map fun f => ((c.name, f.name), f)

def fields (chain : Option (List Sem.Ir.Class)) : Option (List (Sem.InstanceKey × Sem.Ir.Field)) :=
  chain.map (List.flatMap ownFields)

theorem fields_step (c : Sem.Ir.Class) (rest chain : Option (List Sem.Ir.Class))
    (own : List (Sem.InstanceKey × Sem.Ir.Field))
    (tail result : Option (List (Sem.InstanceKey × Sem.Ir.Field)))
    (mapped : rest.map (c :: ·) = chain) (row : ownFields c = own)
    (prior : fields rest = tail)
    (joined : tail.map (fun inherited => [own, inherited].flatten) = result) :
    fields chain = result := by
  rw [← mapped]
  cases rest with
  | none =>
    have empty : tail = none := by simpa [fields] using prior.symm
    simpa [empty, fields] using joined
  | some cs =>
    change some (cs.flatMap ownFields) = tail at prior
    simpa [fields, List.flatMap_cons, row, ← prior] using joined

theorem fields_selected (doc : Sem.Ir.Doc) (name : String)
    (chain : Option (List Sem.Ir.Class))
    (result : Option (List (Sem.InstanceKey × Sem.Ir.Field)))
    (selected : Sem.classChain doc name = chain) (checked : fields chain = result) :
    Sem.fieldsOf doc name = result := by
  unfold Sem.fieldsOf
  rw [selected]
  cases chain <;> exact checked

structure Fact where
  chain : Expr
  value : Expr
  foldEquation : Expr
  equation : Expr

private initialize facts : EnvExtension (ClosedMetadata.Cache Fact) ←
  ClosedMetadata.register Fact

private def key (doc name : Expr) : MetaM Expr := mkAppM ``Sem.fieldsOf #[doc, name]

def get (doc name : Expr) : MetaM Fact := do
  let some fact ← ClosedMetadata.find? facts (← key doc name)
    | throwError "tv.class.fields.unprepared"
  return fact

def prepare (doc name : Expr) : MetaM Fact := do
  if #[doc, name].any (fun e => e.hasFVar || e.hasMVar || e.hasLooseBVars) then
    throwError "tv.class.fields.open"
  let .lit (.strVal text) := name | throwError "tv.class.fields.name"
  let source ← mkAppM ``Sem.Ir.Doc.classes #[doc]
  discard <| Source.getStaged source
  let query ← key doc name
  if let some fact ← ClosedMetadata.find? facts query then return fact
  let chain ← PreparedClassChain.get doc name
  let element ← mkAppM ``Prod #[mkConst ``Sem.InstanceKey, mkConst ``Sem.Ir.Field]
  let listType := mkApp (mkConst ``List [Level.zero]) element
  let call ← mkAppM ``fields #[chain.value]
  let (value, checked) ← if chain.value.isAppOfArity ``Option.none 1 then do
      let value ← mkAppOptM ``Option.none #[some listType]
      pure (value, ← DocumentFacts.equation call value)
    else if text == "java.lang.Object" || text == "java.lang.Record" then do
      let empty ← Source.namedRecordList element #[]
      let value ← mkAppM ``Option.some #[empty]
      pure (value, ← DocumentFacts.equation call value)
    else do
      unless chain.value.isAppOfArity ``Option.some 2 do throwError "tv.class.fields.chain"
      let selected ← SourceSelect.get source
        (← SourceSelect.predicate (mkConst ``Sem.Ir.Class) name)
      unless selected.value.isAppOfArity ``Option.some 2 do throwError "tv.class.fields.lookup"
      let c := selected.value.appArg!
      let parent ← withTransparency .all <| whnf (← mkAppM ``Sem.Ir.Class.super #[c])
      let .lit (.strVal _) := parent | throwError "tv.class.fields.parent"
      let tail ← get doc parent
      unless tail.value.isAppOfArity ``Option.some 2 do throwError "tv.class.fields.parent.result"
      let ownQuery ← mkAppM ``ownFields #[c]
      -- Reduction is confined to this one class record's own fields.
      let ownLiteral ← withTransparency .all <| Meta.reduce ownQuery
      let some (_, items) := ownLiteral.listLit? | throwError "tv.class.fields.row"
      let own ← Source.namedRecordList element items.toArray
      let row ← DocumentFacts.equation ownQuery own
      let children ← mkListLit listType [own, tail.value.appArg!]
      let joined ← DocumentFacts.namedValue (← mkAppM ``List.flatten #[children])
      discard <| Source.prepare joined
      let value ← mkAppM ``Option.some #[joined]
      let mapper ← withLocalDeclD `cs (← mkAppM ``List #[mkConst ``Sem.Ir.Class]) fun cs => do
        mkLambdaFVars #[cs] (← mkAppM ``List.cons #[c, cs])
      let mapped ← DocumentFacts.equation (← mkAppM ``Option.map #[mapper, tail.chain]) chain.value
      let combine ← withLocalDeclD `inherited listType fun inherited => do
        mkLambdaFVars #[inherited] (← mkAppM ``List.flatten
          #[← mkListLit listType [own, inherited]])
      let final ← DocumentFacts.equation (← mkAppM ``Option.map #[combine, tail.value]) value
      pure (value, ← mkAppM ``fields_step #[c, tail.chain, chain.value,
        own, tail.value, value, mapped, row, tail.foldEquation, final])
  let foldEquation ← DocumentFacts.proof checked
  let equation ← DocumentFacts.proof (← mkAppM ``fields_selected
    #[doc, name, chain.value, value, chain.equation, foldEquation])
  let fact := {chain := chain.value, value, foldEquation, equation}
  ClosedMetadata.remember facts query fact
  return fact

elab "achates_tv_class_fields " doc:term:max name:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepare (← instantiateMVars doc) (mkStrLit name.getString)

end AchatesProof.Tv.PreparedFields
