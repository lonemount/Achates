import AchatesProof.Tv.Total
import AchatesProof.Tv.ClassFacts
import AchatesProof.Tv.PreparedTags
import AchatesProof.Tv.PreparedDecoderTags
import AchatesProof.Tv.NodeReader
import Lean

/-! Total-decoding certificates follow the actual finite library reader.
The IR descriptor supplies each field type, including the short/char alias.
No application hypothesis, model body or successful decoding is an input. -/
namespace Sem.Tv
open AchatesProof.Tv.ClassFacts

private theorem string_beq_chars (a b : String) : (a == b) = (a.toList == b.toList) := by
  apply Bool.eq_iff_iff.mpr
  simp [String.toList_inj]

private theorem contains_chars (names : List String) (name : String) :
    names.contains name = (names.map String.toList).contains name.toList := by
  apply Bool.eq_iff_iff.mpr
  simp [String.toList_inj]

theorem exact_tags_prepared (doc : Ir.Doc) (cls : String)
    (checked : doc.classes.all (AchatesProof.Tv.PreparedDecoderTags.exactRow doc cls) = true) :
    doc.classes.all (fun c => !(subclass doc c.name cls).getD false || c.name == cls) = true :=
  checked

theorem node_tags_prepared (doc : Ir.Doc) (cls : String) (names : List String)
    (checked : doc.classes.all (AchatesProof.Tv.PreparedDecoderTags.nodeRow doc cls names) = true) :
    nodeTags doc cls names = true := checked

/-- Reuse complete ancestry without changing the exact-subclass check. -/
theorem exact_tags_column (doc : Ir.Doc) (cls : String) (chars : List Char) (rows : List TagRow)
    (encoding : cls.toList = chars) (found : (findClass doc cls).isSome = true)
    (selected : tagRows doc doc.classes = some rows)
    (checked : rows.all (fun r => !r.parents.contains chars || r.name == chars) = true) :
    doc.classes.all (fun c => !(subclass doc c.name cls).getD false || c.name == cls) = true := by
  calc
    _ = doc.classes.all (fun c => !(subclass doc c.name cls).getD false || c.name.toList == chars) := by
      congr 1
      funext c
      rw [string_beq_chars, encoding]
    _ = _ := by
      simpa only [encoding] using (tag_rows_all doc cls doc.classes rows found selected
        (fun name _ below => !below || name == chars))
    _ = true := checked

/-- Every record is still checked, including those outside a node's traversal. -/
theorem node_tags_column (doc : Ir.Doc) (cls : String) (names : List String)
    (chars : List Char) (variants : List (List Char)) (rows : List TagRow)
    (encoding : cls.toList = chars) (namesEncoding : names.map String.toList = variants)
    (found : (findClass doc cls).isSome = true) (selected : tagRows doc doc.classes = some rows)
    (checked : rows.all (fun r => !r.parents.contains chars || r.marked || variants.contains r.name) = true) :
    nodeTags doc cls names = true := by
  unfold nodeTags
  calc
    _ = doc.classes.all (fun c => !(subclass doc c.name cls).getD false ||
        (c.kind == "abstract" && c.sealed.isSome) || variants.contains c.name.toList) := by
      congr 1
      funext c
      rw [contains_chars, namesEncoding]
    _ = _ := by
      simpa only [encoding] using (tag_rows_all doc cls doc.classes rows found selected
        (fun name marked below => !below || marked || variants.contains name))
    _ = true := checked

end Sem.Tv

namespace AchatesProof.Tv.TotalReader
open Lean Meta

private partial def head (e : Expr) : MetaM Expr := do
  let e := e.consumeMData
  if e.isAppOf ``Option.some || e.isAppOf ``Option.bind || e.isAppOf ``Bind.bind ||
      e.isAppOf ``Option.map || e.isAppOf ``Functor.map ||
      e.isAppOf ``Sem.objectFields || e.isAppOf ``Sem.absField then return e
  if e.isLet then return ← head (e.letBody!.instantiate1 e.letValue!)
  if e.getAppFn.isLambda then return ← head e.headBeta
  if let some f ← reduceProj? e.getAppFn then return ← head (mkAppN f e.getAppArgs).headBeta
  if let some next ← unfoldDefinition? e then return ← head next
  throwError "unsupported totality reader"

private def split (e : Expr) : Expr × Expr :=
  let xs := e.getAppArgs
  if e.isAppOf ``Bind.bind then (xs[4]!,xs[5]!)
  else if e.isAppOf ``Functor.map then (xs[5]!,xs[4]!)
  else if e.isAppOf ``Option.map then (xs[3]!,xs[2]!) else (xs[2]!,xs[3]!)

private def checked (proof expected : Expr) : MetaM Expr := do
  unless ← isDefEq (← inferType proof) expected do
    throwError "totality law requires the actual library instance"
  return mkExpectedPropHint proof expected

private def existsSome (term value equation : Expr) : MetaM Expr := do
  let ty ← whnf (← inferType term)
  unless ty.isAppOfArity ``Option 1 do throwError "totality reader must return Option"
  let predicate ← withLocalDeclD `value ty.appArg! fun a => do
    mkLambdaFVars #[a] (← mkEq term (← mkAppM ``Option.some #[a]))
  mkAppOptM ``Exists.intro #[some ty.appArg!,some predicate,some value,some equation]

def nullValue (carrier inst nullable : Expr) : MetaM Expr := do
  if (← ClassFacts.value nullable).isConstOf ``Bool.false then
    return ← mkAppOptM ``Sem.Tv.nullValue_false #[some carrier,some inst]
  let nul ← mkAppOptM ``Sem.Abs.nul #[some carrier,some inst]
  let value ← withTransparency .all <| whnf nul
  unless value.isAppOfArity ``Option.some 2 do
    throwError "nullable totality requires the library null value"
  mkAppOptM ``Sem.Tv.nullValue_some
    #[some carrier,some inst,some value.appArg!,some (← mkEqRefl nul),some nullable]

private def tagCheck? (doc cls : Expr) (names? : Option Expr := none) : MetaM (Option Expr) := do
  let source ← mkAppM ``Sem.Ir.Doc.classes #[doc]
  let prepared := (← Source.find? source).isSome
  let writer := (← Source.findWriter? source).isSome
  let some (rows,selected) ← (if writer then pure none else ClassFacts.completeTagColumn? doc) | do
    if !prepared then return none
    let names ← if writer then names?.mapM fun expected => do
      let target ← withTransparency .all <| whnf cls
      let variants ← PreparedVariants.get doc target
      unless variants.value.isAppOfArity ``Option.some 2 do throwError "tv.decoder.tags.variants"
      let names := variants.value.appArg!
      unless ← withTransparency .all <| isDefEq names expected do
        throwError "tv.decoder.tags.variant.order"
      pure names
    else pure names?
    let fact ← PreparedDecoderTags.get doc cls names
    unless fact.all do throwError "tv.decoder.tags.refused"
    let proof ← match names with
      | none => mkAppM ``Sem.Tv.exact_tags_prepared #[doc, cls, fact.allEquation]
      | some names => mkAppM ``Sem.Tv.node_tags_prepared #[doc, cls, names, fact.allEquation]
    return some (← DocumentFacts.proof proof)
  let query ← mkAppM ``String.toList #[cls]
  let (chars,encoding) ← if prepared then PreparedTags.characters cls else do
    let chars ← DocumentFacts.namedValue (← withTransparency .all <| Meta.reduce query)
    pure (chars, ← DocumentFacts.equation query chars)
  let found ← ClassFacts.eq (← mkAppM ``Option.isSome #[← mkAppM ``Sem.findClass #[doc,cls]])
    (mkConst ``Bool.true)
  let variants? ← names?.mapM fun names => do
    if prepared then
      let fact ← PreparedTags.getNames names
      return (fact.value, fact.equation)
    let query ← mkAppM ``List.map #[mkConst ``String.toList,names]
    let variants ← DocumentFacts.namedValue (← withTransparency .all <| Meta.reduce query)
    return (variants, ← DocumentFacts.equation query variants)
  let predicate ← if prepared then PreparedTags.predicate cls (variants?.map (·.1)) else
    withLocalDeclD `row (mkConst ``ClassFacts.TagRow) fun row => do
      let parents ← mkAppM ``ClassFacts.TagRow.parents #[row]
      let below ← mkAppM ``List.contains #[parents,chars]
      let name ← mkAppM ``ClassFacts.TagRow.name #[row]
      let test ← match variants? with
        | none => mkAppM ``Bool.or #[← mkAppM ``Bool.not #[below],← mkAppM ``BEq.beq #[name,chars]]
        | some (variants,_) => do
          let marked ← mkAppM ``ClassFacts.TagRow.marked #[row]
          mkAppM ``Bool.or #[← mkAppM ``Bool.or #[← mkAppM ``Bool.not #[below],marked],
            ← mkAppM ``List.contains #[variants,name]]
      mkLambdaFVars #[row] test
  let checked ← ClassFacts.eq (← mkAppM ``List.all #[rows,predicate]) (mkConst ``Bool.true)
  let proof ← match names?,variants? with
    | none,none => mkAppM ``Sem.Tv.exact_tags_column #[doc,cls,chars,rows,encoding,found,selected,checked]
    | some names,some (variants,namesEncoding) =>
      mkAppM ``Sem.Tv.node_tags_column #[doc,cls,names,chars,variants,rows,encoding,namesEncoding,found,selected,checked]
    | _,_ => throwError "totality tag column has inconsistent variant metadata"
  return some (← DocumentFacts.proof proof)

private structure ObjectContext where
  doc : Expr
  heap : Expr
  address : Expr
  cls : Expr
  fields : Expr
  decls : Expr
  selected : Expr
  typed : Expr
  closed : Option Expr := none
  stored : Expr
  below : Option Expr := none
  ctor : Bool := false
  nulls : Option Expr := none

private def ctorField (ty carrier inst : Expr) : MetaM Expr := do
  let expected ← mkAppOptM ``Sem.Tv.CtorFieldTotal #[some ty,some carrier,some inst]
  let kind ← ClassFacts.value ty
  let proof ← if kind.isAppOf ``Sem.Ty.arr || kind.isAppOf ``Sem.Ty.cls then do
      let check ← ClassFacts.eq (← mkAppM ``Sem.Ty.isRef #[ty]) (mkConst ``Bool.true)
      let nullLaw ← nullValue carrier inst (mkConst ``Bool.true)
      let present := mkApp nullLaw (← mkEqRefl (mkConst ``Bool.true))
      mkAppM ``Sem.Tv.ctorFieldTotal_ref #[ty,check,present]
    else do
      let .const name _ := kind.getAppFn | throwError "constructor totality requires a closed IR type"
      let law ← match name with
        | ``Sem.Ty.I => pure ``Sem.Tv.ctorFieldTotal_int
        | ``Sem.Ty.J => pure ``Sem.Tv.ctorFieldTotal_long
        | ``Sem.Ty.Z => pure ``Sem.Tv.ctorFieldTotal_bool
        | ``Sem.Ty.B => pure ``Sem.Tv.ctorFieldTotal_byte
        | ``Sem.Ty.S => pure ``Sem.Tv.ctorFieldTotal_short
        | ``Sem.Ty.C => pure ``Sem.Tv.ctorFieldTotal_char
        | _ => throwError "constructor totality has no field law for this type"
      pure (mkConst law)
  checked proof expected

private initialize certificates : EnvExtension (ClosedMetadata.Cache Expr) ←
  ClosedMetadata.register Expr
private initialize preparedCertificates : EnvExtension (ClosedMetadata.Cache Expr) ←
  ClosedMetadata.register Expr

private def certificateCache (doc : Expr) : MetaM (EnvExtension (ClosedMetadata.Cache Expr)) := do
  if (← Source.find? (← mkAppM ``Sem.Ir.Doc.classes #[doc])).isSome then
    return preparedCertificates
  return certificates

private def saveCertificate (doc proof expected : Expr) : MetaM Expr := do
  let proof ← DocumentFacts.proof (← checked proof expected)
  ClosedMetadata.remember (← certificateCache doc) expected proof
  return proof

mutual
  /-- The supplied instance is part of the checked certificate type. -/
  partial def build (doc ty carrier inst : Expr) : MetaM Expr := do
    let expected ← mkAppOptM ``Sem.Tv.AbsTotal
      #[some doc,some ty,some carrier,some inst]
    if let some proof ← ClosedMetadata.find? (← certificateCache doc) expected then return proof
    let kind ← ClassFacts.value ty
    let proof ← if kind.isAppOfArity ``Sem.Ty.arr 1 then do
        let option ← whnf carrier
        unless option.isAppOfArity ``Option 1 do
          throwError "totality requires the library array carrier"
        let array := option.appArg!
        unless array.isAppOfArity ``JArray 1 do
          throwError "totality requires the library array carrier"
        let element := array.appArg!
        let childInst ← synthInstance (← mkAppM ``Sem.Abs #[element])
        let child ← build doc kind.appArg! element childInst
        let descr ← mkAppOptM ``Sem.Abs.descr #[some element,some childInst]
        let check ← mkAppM ``Sem.carrierMatches
          #[kind.appArg!,← mkAppM ``Sem.Descr.ty #[descr]]
        let checked ← ClassFacts.eq check (mkConst ``Bool.true)
        mkAppM ``Sem.Tv.absTotal_array #[doc,kind.appArg!,child,checked]
      else if kind.isAppOfArity ``Sem.Ty.cls 1 then
        if let some node ← NodeReader.inspect? carrier inst then
          nodeReader doc kind.appArg! node inst
        else objectReader doc kind.appArg! carrier inst false
      else do
        let .const name _ := kind.getAppFn |
          throwError "totality requires a closed IR descriptor"
        let law ← match name with
          | ``Sem.Ty.I => pure ``Sem.Tv.absTotal_int
          | ``Sem.Ty.J => pure ``Sem.Tv.absTotal_long
          | ``Sem.Ty.Z => pure ``Sem.Tv.absTotal_bool
          | ``Sem.Ty.B => pure ``Sem.Tv.absTotal_byte
          | ``Sem.Ty.S => pure ``Sem.Tv.absTotal_short
          | ``Sem.Ty.C => pure ``Sem.Tv.absTotal_char
          | _ => throwError "totality reader has no certificate for this type"
        mkAppM law #[doc]
    saveCertificate doc proof expected

  private partial def spine (c : ObjectContext) (term : Expr) : MetaM Expr := do
    let e ← head term
    if e.isAppOfArity ``Option.some 2 then
      return ← existsSome term e.appArg! (← mkEqRefl e)
    if e.isAppOfArity ``Sem.absField 9 then
      let a := e.getAppArgs
      unless (← ClassFacts.value a[8]!).isConstOf (if c.ctor then ``Bool.true else ``Bool.false) do
        throwError "totality reader uses the wrong field mode"
      unless ← isDefEq a[5]! c.cls do
        throwError "totality field's declaring class differs from the stored object"
      let key ← mkAppM ``Prod.mk #[c.cls,a[6]!]
      let mut rest ← ClassFacts.value c.decls
      let mut earlier : Array Expr := #[]
      repeat
        rest ← withTransparency .all <| whnf rest
        unless rest.isAppOfArity ``List.cons 3 do
          throwError "totality reader field is absent from the IR layout"
        let decl := rest.getAppArgs[1]!
        let actualKey ← mkAppM ``Prod.fst #[decl]
        if ← isDefEq actualKey key then
          let field ← mkAppM ``Prod.snd #[decl]
          let ty ← mkAppM ``Sem.Ir.Field.ty #[field]
          let nullable ← mkAppM ``Sem.Ir.Field.nullable #[field]
          unless ← isDefEq nullable a[7]! do
            throwError "totality reader field nullability differs from the IR"
          let mut member := mkAppN (mkConst ``List.mem_cons_self [Level.zero])
            #[← inferType decl,decl,rest.getAppArgs[2]!]
          for prior in earlier.reverse do
            member ← mkAppM ``List.mem_cons_of_mem #[prior,member]
          if c.ctor then
            let some nulls := c.nulls | throwError "constructor fields have no entry fact"
            let law ← ctorField ty a[0]! a[1]!
            let nullField ← mkAppM ``Sem.Tv.ctor_fields_at
              #[c.doc,c.cls,c.heap,c.address,c.fields,c.decls,field,nulls,c.stored,c.selected,member]
            return ← mkAppM ``Sem.Tv.ctor_field_total
              #[c.doc,c.heap,c.address,c.cls,a[6]!,c.fields,c.decls,field,
                law,c.typed,c.stored,c.selected,member,nullField]
          else
            let some closed := c.closed | throwError "ordinary fields have no closed-tag fact"
            let some below := c.below | throwError "ordinary fields have no non-null-reach fact"
            let law ← build c.doc ty a[0]! a[1]!
            let nullLaw ← nullValue a[0]! a[1]! nullable
            return ← mkAppM ``Sem.Tv.field_total
              #[c.doc,c.heap,c.address,c.cls,a[6]!,c.fields,c.decls,field,
                law,nullLaw,c.typed,closed,c.stored,c.selected,member,below]
        earlier := earlier.push decl
        rest := rest.getAppArgs[2]!
    let isMap := e.isAppOf ``Option.map || e.isAppOf ``Functor.map
    unless isMap || e.isAppOf ``Option.bind || e.isAppOf ``Bind.bind do
      throwError "unsupported totality reader spine"
    let (first,next) := split e
    let total ← spine c first
    if isMap then return ← mkAppM ``Sem.Tv.option_map_total #[first,next,total]
    let sourceType := (← whnf (← inferType first)).appArg!
    let tail ← withLocalDeclD `field sourceType fun a => do
      mkLambdaFVars #[a] (← spine c (mkApp next a).headBeta)
    mkAppM ``Sem.Tv.option_bind_total #[first,next,total,tail]

  private partial def objectReader (doc cls carrier inst : Expr) (ctor : Bool) : MetaM Expr := do
    let fieldsQuery ← mkAppM ``Sem.fieldsOf #[doc,cls]
    let (layout,selected) ← ClassFacts.equation fieldsQuery
    unless layout.isAppOfArity ``Option.some 2 do
      throwError "totality requires the object's complete IR layout"
    let decls := layout.appArg!
    let classRecord ← mkAppM ``Sem.findClass #[doc,cls]
    let interfaceTest ← withLocalDeclD `c (mkConst ``Sem.Ir.Class) fun c => do
      mkLambdaFVars #[c] (← mkAppM ``BEq.beq
        #[← mkAppM ``Sem.Ir.Class.kind #[c],mkStrLit "interface"])
    let notInterface ← ClassFacts.eq (← mkAppM ``Option.any #[interfaceTest,classRecord]) (mkConst ``Bool.false)
    let tags ← withLocalDeclD `c (mkConst ``Sem.Ir.Class) fun c => do
      let name ← mkAppM ``Sem.Ir.Class.name #[c]
      let sub ← mkAppM ``Sem.subclass #[doc,name,cls]
      let present ← mkAppM ``Option.getD #[sub,mkConst ``Bool.false]
      let test ← mkAppM ``Bool.or #[← mkAppM ``Bool.not #[present],← mkAppM ``BEq.beq #[name,cls]]
      mkLambdaFVars #[c] test
    let classes ← mkAppM ``Sem.Ir.Doc.classes #[doc]
    let exactTags ← match ← tagCheck? doc cls with
      | some proof => pure proof
      | none => ClassFacts.eq (← mkAppM ``List.all #[classes,tags]) (mkConst ``Bool.true)
    let exactTag ← mkAppM ``Sem.Tv.subclass_exact #[doc,cls,exactTags]
    let fieldType ← mkAppM ``List #[← mkAppM ``Prod #[mkConst ``Sem.InstanceKey,mkConst ``Sem.Val]]
    let operation := if ctor then ``Sem.Abs.ctorAbs else ``Sem.Abs.abs
    let reader ← withLocalDeclD `heap (mkConst ``Sem.Heap) fun heap => do
      withLocalDeclD `raw (mkConst ``Sem.Val) fun raw => do
        let ordinary ← mkAppOptM operation #[some carrier,some inst,some doc,some heap,some raw]
        let mapped ← head ordinary
        unless mapped.isAppOf ``Option.map || mapped.isAppOf ``Functor.map do
          throwError "object totality requires the library structure reader"
        let (source,projection) := split mapped
        let source ← head source
        unless source.isAppOf ``Bind.bind || source.isAppOf ``Option.bind do
          throwError "object totality requires the library structure reader"
        let (root,next) := split source
        let root ← head root
        unless root.isAppOfArity ``Sem.objectFields 3 && (← isDefEq root.getAppArgs[1]! cls) do
          throwError "object totality reader has a different dynamic class"
        let body ← withLocalDeclD `fields fieldType fun fields => do
          let body ← mkAppM ``Option.map #[projection,mkApp next fields]
          if body.containsFVar raw.fvarId! then throwError "object field reader depends on the raw reference"
          mkLambdaFVars #[fields] body
        mkLambdaFVars #[heap] body
    let equation ← withLocalDeclD `heap (mkConst ``Sem.Heap) fun heap => do
      withLocalDeclD `raw (mkConst ``Sem.Val) fun raw => do
        let ordinary ← mkAppOptM operation #[some carrier,some inst,some doc,some heap,some raw]
        let (source,projection) := split (← head ordinary)
        let (root,next) := split (← head source)
        mkLambdaFVars #[heap,raw] (← mkAppM ``Sem.Tv.option_bind_map #[root,next,projection])
    let law ← mkAppM (if ctor then ``Sem.Tv.ctorTotal_object else ``Sem.Tv.absTotal_object)
      #[doc,cls,notInterface,exactTag,reader,equation]
    let pending ← inferType law
    unless pending.isForall do throwError "object totality has no field obligation"
    let fieldsTotal ← forallTelescope pending.bindingDomain! fun a _ => do
      let context : ObjectContext := {
        doc := doc, heap := a[0]!, address := a[1]!, fields := a[2]!,
        cls := cls, decls := decls, selected := selected, typed := a[3]!,
        closed := if ctor then none else some a[4]!,
        stored := a[if ctor then 4 else 5]!, below := if ctor then none else some a[6]!,
        ctor, nulls := if ctor then some a[5]! else none}
      mkLambdaFVars a (← spine context (mkAppN reader #[a[0]!,a[2]!]))
    return mkApp law fieldsTotal

  private partial def nodeReader (doc cls : Expr) (reader : NodeReader.Reader) (inst : Expr) : MetaM Expr := do
    let names ← mkListLit (mkConst ``String) (reader.names.toList.map mkStrLit)
    let classRecord ← mkAppM ``Sem.findClass #[doc,cls]
    let interfaceTest ← withLocalDeclD `c (mkConst ``Sem.Ir.Class) fun c => do
      mkLambdaFVars #[c] (← mkAppM ``BEq.beq
        #[← mkAppM ``Sem.Ir.Class.kind #[c],mkStrLit "interface"])
    let notInterface ← ClassFacts.eq (← mkAppM ``Option.any #[interfaceTest,classRecord]) (mkConst ``Bool.false)
    let tags ← match ← tagCheck? doc cls names with
      | some proof => pure proof
      | none => ClassFacts.eq (← mkAppM ``Sem.Tv.nodeTags #[doc,cls,names]) (mkConst ``Bool.true)
    let mut tail ← mkListLit (mkConst ``String) []
    let mut branches ← mkAppOptM ``Sem.Tv.nodeObjects_nil #[some doc,some reader.carrier,some inst]
    for i in (List.range reader.names.size).reverse do
      let name := mkStrLit reader.names[i]!
      let payload ← mkAppM ``Option #[reader.payloads[i]!]
      let payloadInst ← synthInstance (← mkAppM ``Sem.Abs #[payload])
      let payloadTy ← mkAppM ``Sem.Ty.cls #[name]
      let child ← build doc payloadTy payload payloadInst
      let target ← mkAppOptM ``Sem.Tv.NodeObjectTotal
        #[some doc,some reader.carrier,some inst,some name]
      let branch ← forallTelescopeReducing target fun a _ => do
        let heap := a[0]!
        let address := a[1]!
        let fields := a[2]!
        let typed := a[3]!
        let closed := a[4]!
        let stored := a[5]!
        let below := a[6]!
        let raw ← mkAppM ``Sem.Val.ref #[← mkAppM ``Option.some #[address]]
        let declared ← ClassFacts.eq
          (← mkAppM ``Option.isNone #[← mkAppM ``Sem.findClass #[doc,name]]) (mkConst ``Bool.false)
        let self ← ClassFacts.eq (← mkAppM ``Sem.subclass #[doc,name,name])
          (← mkAppM ``Option.some #[mkConst ``Bool.true])
        let accepted ← mkAppM ``Sem.Tv.object_self_accepts #[doc,heap,name,address,fields,declared,self,stored]
        let nonnull ← mkDecideProof (mkNot (← mkEq raw (← mkAppM ``Sem.Val.ref
          #[← mkAppOptM ``Option.none #[some (mkConst ``Nat)]])))
        let total := mkAppN child #[heap,raw,typed,closed,accepted,nonnull,below]
        let source ← mkAppOptM ``Sem.Abs.abs #[some payload,some payloadInst,some doc,some heap,some raw]
        let mapped ← head source
        unless mapped.isAppOf ``Option.map || mapped.isAppOf ``Functor.map do
          throwError "node totality requires the actual variant's structure reader"
        let (values,_) := split mapped
        let present ← mkAppM ``Sem.Tv.map_some_ne_none #[values]
        let expected := mkNot (← mkEq source (← mkAppM ``Option.some
          #[← mkAppOptM ``Option.none #[some reader.payloads[i]!]]))
        let present ← checked present expected
        let total ← mkAppM ``Sem.Tv.nodeBranch_total #[source,mkConst reader.constructors[i]!,total,present]
        let view ← mkAppM ``Sem.Tv.ObjectFacts.mk #[← mkEqRefl raw,stored]
        let (selected,equation) ← NodeReader.atObject reader inst doc heap raw (mkConst ``Bool.false) view
        let actual ← mkAppOptM ``Sem.Abs.abs
          #[some reader.carrier,some inst,some doc,some heap,some raw]
        mkLambdaFVars a (← mkAppM ``Sem.Tv.option_total_of_eq #[actual,selected,equation,total])
      branches ← mkAppM ``Sem.Tv.nodeObjects_cons #[doc,reader.carrier,name,tail,branch,branches]
      tail ← mkAppM ``List.cons #[name,tail]
    return ← mkAppM ``Sem.Tv.absTotal_node #[doc,cls,names,notInterface,tags,branches]
end

/-- Constructor entry is deliberately separate from ordinary non-null reach.
Only the receiver's immediate placeholders use the constructor operation. -/
def buildCtor (doc ty carrier inst : Expr) : MetaM Expr := do
  let kind ← ClassFacts.value ty
  unless kind.isAppOfArity ``Sem.Ty.cls 1 do throwError "constructor receiver is not a class type"
  if (← NodeReader.inspect? carrier inst).isSome then
    throwError "totality has no node-constructor certificate yet"
  let expected ← mkAppOptM ``Sem.Tv.CtorTotal #[some doc,some kind.appArg!,some carrier,some inst]
  if let some proof ← ClosedMetadata.find? (← certificateCache doc) expected then return proof
  saveCertificate doc (← objectReader doc kind.appArg! carrier inst true) expected

end AchatesProof.Tv.TotalReader
