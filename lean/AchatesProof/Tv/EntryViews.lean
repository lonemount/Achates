import AchatesProof.Tv.ClassFacts
import AchatesProof.Tv.ReadView
import AchatesProof.Tv.ReadBoundary
import AchatesProof.Tv.ArrayView
import AchatesProof.Tv.NodeReader
import AchatesProof.Tv.Nullable
import Lean

/-! Invert the library's generated object reader once at the entry boundary.
The reader's binders supply the field keys, types and model projections. The
resulting facts keep raw values, so equal trees never merge heap identities. -/
namespace AchatesProof.Tv.EntryViews
open Lean Meta Elab Tactic

private def reduce (e : Expr) : MetaM Expr := ClassFacts.value e

/-- A syntactically known nonnull reference needs no new existential
address witness. Its identity is checked by definitional reduction. -/
private def knownReference? (value : Expr) : MetaM (Option Expr) := do
  let raw ← reduce value
  unless raw.isAppOfArity ``Sem.Val.ref 1 do return none
  let address ← reduce raw.appArg!
  unless address.isAppOfArity ``Option.some 2 do return none
  let canonical ← mkAppM ``Sem.Val.ref #[← mkAppM ``Option.some #[address.appArg!]]
  return some (mkExpectedPropHint (← ClassFacts.refl canonical) (← mkEq value canonical))

private def note (name : Name) (proof : Expr) : TacticM Expr := do
  let (id,next) ← (← getMainGoal).note name proof
  setGoals [next]
  return mkFVar id

private def unpack (proof : Expr) : TacticM (Array Expr) := do
  let type ← inferType proof
  if type.isAppOfArity ``And 2 then
    let args := type.getAppArgs ++ #[proof]
    return #[mkAppN (mkConst ``And.left) args,mkAppN (mkConst ``And.right) args]
  let h ← note `tv_view_data proof
  let branches ← (← getMainGoal).cases h.fvarId!
  let [branch] := branches.toList | throwError "object row expected one successful branch"
  setGoals [branch.mvarId]
  return branch.fields

private partial def readerHead (e : Expr) : MetaM Expr := do
  let e := e.consumeMData
  if e.isAppOf ``Option.some || e.isAppOf ``Option.bind || e.isAppOf ``Bind.bind ||
      e.isAppOf ``Option.map || e.isAppOf ``Functor.map then return e
  if e.isLet then return ← readerHead (e.letBody!.instantiate1 e.letValue!)
  let fn := e.getAppFn
  if fn.isLambda then return ← readerHead e.headBeta
  if let some f ← reduceProj? fn then return ← readerHead (mkAppN f e.getAppArgs).headBeta
  if let some next ← unfoldDefinition? e then return ← readerHead next
  throwError "object abstraction has no supported library reader"

private def array (doc heap ty value model abstraction : Expr) (accepted : Option Expr) : TacticM (Expr × Expr × Expr × Array Expr) := do
  let a := (← inferType abstraction).getAppArgs[1]!.getAppArgs
  let inv ← mkAppM ``Sem.Tv.abstract_array_facts #[doc,heap,value,model,a[6]!,abstraction]
  let mut fields ← unpack inv
  for _ in [:3] do fields ← (← getMainGoal).withContext do unpack fields[1]!
  (← getMainGoal).withContext do
    let proof := fields[1]!
    let raw ← mkAppM ``Sem.Tv.ArrayFacts.raw #[proof]
    let stored ← mkAppM ``Sem.Tv.ArrayFacts.stored #[proof]
    let t := (← inferType proof).getAppArgs
    let mut equations := #[]
    if let some accepted := accepted then
      let shape ← mkAppM ``Sem.Tv.accepted_array_shape
        #[doc,heap,ty.appArg!,t[7]!,value,t[6]!,t[8]!,raw,stored,accepted]
      let _ ← note `tv_array_shape shape
      let element ← note `tv_array_element (← mkAppM ``Sem.Tv.accepted_array_element
        #[doc,heap,ty.appArg!,t[7]!,value,t[6]!,t[8]!,raw,stored,accepted])
      equations := equations.push element
    else
      let descriptor ← mkAppOptM ``Sem.Abs.descr #[some t[0]!,some t[1]!]
      let expected ← reduce (← mkAppM ``Sem.Descr.ty #[descriptor])
      let shape ← mkAppM ``Option.isSome #[← mkAppM ``Sem.Ty.arrayShape #[← mkAppM ``Sem.Ty.arr #[expected]]]
      let proof ← mkAppM ``Sem.Tv.carrier_arrayShape
        #[t[7]!,expected,← mkAppM ``Sem.Tv.ArrayFacts.carrier #[proof],← ClassFacts.refl shape]
      equations := equations.push (← note `tv_array_shape proof)
    return (raw,← mkAppM ``Sem.Tv.ArrayFacts.modelEq #[proof],proof,equations)

private structure Context where
  doc : Expr
  heap : Expr
  typed : Expr

private structure Declaration where
  field : Expr
  member : Expr

private structure ClassFields where
  declarations : Expr
  selected : Expr
  fields : Std.HashMap (String × String) Declaration

/-- Decode the declaring records once. Membership witnesses use their
positions in that exact list; no field repeats a string search over it. -/
private def classFields (doc actual : Expr) : MetaM ClassFields := do
  let selected ← mkAppM ``Sem.fieldsOf #[doc,actual]
  let result ← reduce selected
  unless result.isAppOfArity ``Option.some 2 do throwError "object has no declaring records"
  let mut rest := result.appArg!
  let mut pairs : Array Expr := #[]
  let mut keys : Array (String × String) := #[]
  repeat
    rest ← reduce rest
    if rest.isAppOf ``List.nil then break
    unless rest.isAppOfArity ``List.cons 3 do throwError "invalid field declaration list"
    let pair ← reduce rest.getAppArgs[1]!
    let key ← reduce pair.getAppArgs[2]!
    let .lit (.strVal cls) ← reduce key.getAppArgs[2]! | throwError "nonliteral declaring class"
    let .lit (.strVal name) ← reduce key.getAppArgs[3]! | throwError "nonliteral field name"
    pairs := pairs.push pair
    keys := keys.push (cls,name)
    rest := rest.getAppArgs[2]!
  let pairType ← mkAppM ``Prod #[mkConst ``Sem.InstanceKey,mkConst ``Sem.Ir.Field]
  let declarations ← mkListLit pairType pairs.toList
  let selectedProof ← ClassFacts.eq selected (← mkAppM ``Option.some #[declarations])
  let mut fields := {}
  for i in [:pairs.size] do
    let indexed ← mkAppM ``getElem? #[declarations,mkNatLit i]
    let somePair ← mkAppM ``Option.some #[pairs[i]!]
    let atProof := mkExpectedPropHint (← ClassFacts.refl somePair) (← mkEq indexed somePair)
    let member ← mkAppM ``List.mem_of_getElem? #[atProof]
    if !fields.contains keys[i]! then
      fields := fields.insert keys[i]! {field := pairs[i]!.getAppArgs[3]!,member}
  return {declarations,selected := selectedProof,fields}

/-- Only facts produced by this reader. A call node must not scan the
caller's accumulated local context to recover its new post-heap views. -/
structure Decoded where
  arrays : Array Expr := #[]
  objects : Array Expr := #[]
  fields : Array Expr := #[]
  equations : Array Expr := #[]
  tags : Array Expr := #[]

private structure Views where
  objects : Std.HashMap Expr Expr := {}
  classes : Std.HashMap Expr ClassFields := {}
  equations : Array Expr := #[]
  decoded : Decoded := {}

/-- A decoded record equal to a record literal of its structure: each decoded
field variable equals the literal's field, by that field's projection of the
equality (under `some` when both are). -/
private def fieldEquations (built model equality : Expr) : MetaM (Array Expr) := do
  let b ← whnfR built
  let m ← whnfR model
  let (b,m,eq) ← if b.isAppOfArity ``Option.some 2 && m.isAppOfArity ``Option.some 2 then
      pure (b.appArg!,m.appArg!,← mkAppM ``Option.some.inj #[mkExpectedPropHint equality (← mkEq b m)])
    else pure (b,m,mkExpectedPropHint equality (← mkEq b m))
  let .const name _ := b.getAppFn | return #[]
  let .ctorInfo ctor ← getConstInfo name | return #[]
  unless m.isAppOfArity name b.getAppNumArgs do return #[]
  let some info := getStructureInfo? (← getEnv) ctor.induct | return #[]
  let _ := info
  let type ← inferType b
  let mut out := #[]
  for i in [ctor.numParams:b.getAppNumArgs] do
    let field := b.getAppArgs[i]!
    unless field.consumeMData.isFVar do continue
    let target := m.getAppArgs[i]!
    let projection ← withLocalDeclD `record type fun x =>
      mkLambdaFVars #[x] (Expr.proj ctor.induct (i - ctor.numParams) x)
    let same ← mkCongrArg projection eq
    out := out.push (mkExpectedPropHint same (← mkEq field target))
  return out

mutual
  private partial def reference (c : Context) (views : Views)
      (ty value model abstraction : Expr) (accepted : Option Expr) : TacticM (Views × Option Expr) := do
    (← getMainGoal).withContext do
      let ty ← reduce ty
      let app := (← inferType abstraction).getAppArgs[1]!.getAppArgs
      let views ← if ty.isAppOf ``Sem.Ty.arr && (← reduce app[4]!).isConstOf ``Bool.true then do
          let nullness ← mkAppM ``Sem.Tv.nullable_array_isnull
            #[c.doc,c.heap,value,app[6]!,model,abstraction]
          let raw ← reduce value
          if raw.isAppOfArity ``Sem.Val.ref 1 then
            pure {views with decoded := {views.decoded with
              equations := views.decoded.equations ++ #[nullness]}}
          else do
            let reference ← mkAppM ``Sem.Tv.nullable_array_reference
              #[c.doc,c.heap,value,app[6]!,model,abstraction]
            let fields ← unpack reference
            (← getMainGoal).withContext do
              let test := (← inferType nullness).getAppArgs[2]!
              let atRaw ← withLocalDeclD `raw (mkConst ``Sem.Val) fun raw =>
                mkLambdaFVars #[raw] (mkAppN test.getAppFn (test.getAppArgs.set! 2 raw))
              let canonicalNullness ← mkEqTrans nullness (← mkCongrArg atRaw fields[1]!)
              pure {views with decoded := {views.decoded with
                equations := views.decoded.equations ++ #[nullness,canonicalNullness,fields[1]!,abstraction]}}
        else pure views
      if ty.isAppOf ``Sem.Ty.cls then
        if let some reader ← NodeReader.inspect? app[0]! app[1]! then
          let tagged ← note `tv_node_tag (← NodeReader.tagged reader abstraction)
          let _ ← note `tv_node_row abstraction
          let identity ← (← getMainGoal).withContext do
            if let some identity ← knownReference? value then return identity
            let parts ← if (← reduce app[4]!).isConstOf ``Bool.false then
              unpack (← mkAppOptM ``Sem.Tv.Tagged.strict_reference
                ((#[app[0]!,app[1]!,c.doc,c.heap,value,(← inferType tagged).getAppArgs[2]!,app[6]!,model,
                  tagged,abstraction]).map some))
              else unpack (← mkAppM ``Sem.Tv.Tagged.reference #[tagged])
            return parts[1]!
          return ← (← getMainGoal).withContext do
            let canonical ← note `tv_node_tag (← mkAppM ``Sem.Tv.Tagged.raw_eq #[tagged,identity])
            let atRaw ← withLocalDeclD `raw (mkConst ``Sem.Val) fun raw =>
              mkLambdaFVars #[raw] (mkAppN (mkConst ``Sem.abstract) (app.set! 5 raw))
            let nextRaw := (← inferType identity).getAppArgs[2]!
            let nextTerm := mkAppN (mkConst ``Sem.abstract) (app.set! 5 nextRaw)
            let canonicalRow ← note `tv_node_row (mkExpectedPropHint
              (← mkEqTrans (← mkEqSymm (← mkCongrArg atRaw identity)) abstraction)
              (← mkEq nextTerm (← mkAppM ``Option.some #[model])))
            return ({views with decoded := {views.decoded with
              tags := views.decoded.tags ++ #[tagged,canonical]
              equations := views.decoded.equations ++ #[abstraction,canonicalRow,identity] }},some identity)
      -- A nullable post-call row retains its raw identity. At a known null,
      -- its model is the library null value; at a known nonnull reference,
      -- decode the strict row in this same heap. An opaque raw reference is
      -- left opaque, never selected through the model value.
      unless (← reduce app[4]!).isConstOf ``Bool.false do
        let raw ← reduce value
        unless raw.isAppOfArity ``Sem.Val.ref 1 do return (views,none)
        let identity ← reduce raw.appArg!
        if identity.isAppOfArity ``Option.some 2 then
          let strict ← mkAppOptM ``Sem.Tv.nullable_nonnull
            #[some (← reduce app[0]!),some app[1]!,some c.doc,some c.heap,
              some identity.appArg!,some app[6]!,some model,some abstraction]
          let (views,canonical) ← reference c views ty value model strict accepted
          return ({views with decoded := {views.decoded with
            equations := views.decoded.equations.push strict}},canonical)
        unless identity.isAppOf ``Option.none do return (views,none)
        let carrier ← reduce (← inferType model)
        unless carrier.isAppOfArity ``Option 1 do return (views,none)
        let nul ← mkAppOptM ``Sem.Abs.nul #[some app[0]!,some app[1]!]
        let expected ← mkAppM ``Option.some #[← mkAppOptM ``Option.none #[some carrier.appArg!]]
        unless ← isDefEq nul expected do return (views,none)
        let proof ← mkAppOptM ``Sem.Tv.nullable_null
          #[some carrier.appArg!,some app[1]!,some c.doc,some c.heap,some app[6]!,some model,
            some (mkExpectedPropHint (← ClassFacts.refl nul) (← mkEq nul expected)),some abstraction]
        return ({views with decoded := {views.decoded with
          equations := views.decoded.equations.push proof}},none)
      if ty.isAppOf ``Sem.Ty.arr then
        let (raw,eq,view,extra) ← array c.doc c.heap ty value model abstraction accepted
        return ({views with
          equations := views.equations.push eq
          decoded := {views.decoded with
            arrays := views.decoded.arrays.push view
            equations := views.decoded.equations ++ extra}},some raw)
      if ty.isAppOf ``Sem.Ty.cls then
        let strict := mkAppN (mkConst ``Sem.Tv.abstract_strict)
          #[app[0]!,app[1]!,c.doc,c.heap,value,app[6]!,model,abstraction]
        let ctor ← reduce app[6]!
        let row ← mkAppOptM (if ctor.isConstOf ``Bool.true then ``Sem.Abs.ctorAbs else ``Sem.Abs.abs)
          #[some app[0]!,some app[1]!,some c.doc,some c.heap,some value]
        let (views,built,equality) ← spine c views row model strict
        return ← (← getMainGoal).withContext do
          let fields ← fieldEquations built model equality
          let views := {views with equations := views.equations.push (← mkAppM ``Eq.symm #[equality]) ++ fields}
          if let some view := views.objects[value]? then
            return (views,some (← mkAppM ``Sem.Tv.ObjectFacts.raw #[view]))
          return (views,none)
      return (views,none)

  private partial def atomic (c : Context) (views : Views)
      (term value proof : Expr) : TacticM Views := do
    (← getMainGoal).withContext do
      if term.isAppOfArity ``Sem.objectFields 3 then
        let a := term.getAppArgs
        let fields ← unpack (← mkAppM ``Sem.Tv.object_facts #[c.heap,a[2]!,a[1]!,value,proof])
        return {views with
          objects := (views.objects.insert value fields[1]!).insert a[2]! fields[1]!
          decoded := {views.decoded with objects := views.decoded.objects.push fields[1]!}}
      unless term.isAppOfArity ``Sem.absField 9 do throwError "unsupported object reader binder"
      let a := term.getAppArgs
      let raw ← unpack (mkAppN (mkConst ``Sem.Tv.absField_inv) (a ++ #[value,proof]))
      let parts ← (← getMainGoal).withContext do unpack raw[1]!
      (← getMainGoal).withContext do
        let some parent := views.objects[a[4]!]? | throwError "field has no actual parent object"
        let parentType := (← inferType parent).getAppArgs
        let (views,metadata) ← match views.classes[parentType[2]!]? with
          | some metadata => pure (views,metadata)
          | none => do
            let metadata ← classFields c.doc parentType[2]!
            pure ({views with classes := views.classes.insert parentType[2]! metadata},metadata)
        let .lit (.strVal cls) ← reduce a[5]! | throwError "nonliteral declaring class"
        let .lit (.strVal name) ← reduce a[6]! | throwError "nonliteral field name"
        let some declaration := metadata.fields[(cls,name)]? | throwError "field key absent from its declaring records"
        let field := declaration.field
        let key ← mkAppM ``Prod.mk #[a[5]!,a[6]!]
        let accepts := mkAppN (mkConst ``Sem.Tv.typed_field_accepts)
          #[c.doc,c.heap,parentType[3]!,parentType[2]!,a[4]!,metadata.declarations,key,field,raw[0]!,c.typed,
            ← mkAppM ``Sem.Tv.ObjectFacts.stored #[parent],metadata.selected,declaration.member,parts[0]!]
        let slot := mkAppN (mkConst ``Sem.Tv.FieldFacts.mk)
          #[c.doc,c.heap,a[4]!,a[5]!,a[6]!,field,raw[0]!,parts[0]!,accepts]
        let slot ← note `tv_field_slot slot
        let row ← note `tv_field_abstraction parts[1]!
        let views := {views with decoded := {views.decoded with
          fields := views.decoded.fields.push slot
          equations := views.decoded.equations.push row}}
        let ty ← reduce (← mkAppM ``Sem.Ir.Field.ty #[field])
        let tag := ty.getAppFn.constName!.getString!
        if tag ∈ ["I","J","Z","B","S","C"] then
          let abstractArgs := (← inferType parts[1]!).getAppArgs[1]!.getAppArgs
          let mut args := #[c.doc,c.heap,raw[0]!,value,abstractArgs[4]!,abstractArgs[6]!]
          if tag == "S" || tag == "C" then args := args.push accepts
          let read := mkAppN (mkConst (Name.str `Sem.Tv ("field_read_" ++ tag))) (args.push parts[1]!)
          let read ← note `tv_field_read read
          return {views with decoded := {views.decoded with equations := views.decoded.equations.push read}}
        let (views,rawEq) ← reference c views ty raw[0]! value parts[1]! (some accepts)
        (← getMainGoal).withContext do
          if let some rawEq := rawEq then
            let rhs := (← inferType rawEq).getAppArgs[2]!
            let read ← mkAppM ``Eq.trans #[← mkAppM ``congrArg #[mkConst ``Sem.fieldRead,rawEq],
              ← mkAppM ``Sem.Tv.field_read_ref #[rhs.appArg!]]
            let read ← note `tv_field_read read
            return {views with decoded := {views.decoded with equations := views.decoded.equations.push read}}
          return views

  private partial def spine (c : Context) (views : Views)
      (term value proof : Expr) : TacticM (Views × Expr × Expr) := do
    (← getMainGoal).withContext do
      let head ← readerHead term
      if head.isAppOfArity ``Option.some 2 then
        return (views,head.appArg!,← mkAppM ``Option.some.inj #[proof])
      let a := head.getAppArgs
      let isMap := head.isAppOf ``Option.map || head.isAppOf ``Functor.map
      let (x,f) := if head.isAppOf ``Bind.bind then (a[4]!,a[5]!)
        else if head.isAppOf ``Functor.map then (a[5]!,a[4]!)
        else if isMap then (a[3]!,a[2]!) else (a[2]!,a[3]!)
      let inputType ← reduce (← inferType x)
      let outputType ← inferType value
      let raw ← unpack (mkAppN (mkConst (if isMap then ``Sem.Tv.option_map_inv else ``Sem.Tv.option_bind_inv))
        #[inputType.appArg!,outputType,x,f,value,proof])
      let parts ← (← getMainGoal).withContext do unpack raw[1]!
      (← getMainGoal).withContext do
        if isMap then
          let (views,built,hb) ← spine c views x raw[0]! parts[0]!
          (← getMainGoal).withContext do
            let eq ← mkEqTrans (← mkAppM ``congrArg #[f,hb]) parts[1]!
            return (views,(mkApp f built).headBeta,eq)
        else
          let views ← atomic c views x raw[0]! parts[0]!
          spine c views (mkApp f raw[0]!).headBeta value parts[1]!
end

/-- Decode a reference row with the real typed heap as its source of field
checks. This runs once per entry direction, before the indexed node walk. -/
def build (doc heap ty value model accepted abstraction : Expr) : TacticM Unit := do
  (← getMainGoal).withContext do
    let typed := mkFVar (← getLocalDeclFromUserName `tv_heap_typed).fvarId
    let (views,_) ← reference {doc,heap,typed} {} ty value model abstraction (some accepted)
    (← getMainGoal).withContext do
      let mut theorems : SimpTheoremsArray := #[]
      for i in [:views.equations.size] do
        let h ← note `tv_view_model views.equations[i]!
        theorems ← (← getMainGoal).withContext do
          theorems.addTheorem (.other (.num `tv_view_model i)) h
      let (next,_) ← simpTarget (← getMainGoal) (← Simp.mkContext {} theorems) (mayCloseGoal := false)
      let some next := next | throwError "reference entry unexpectedly closed by model inversion"
      setGoals [next]

/-- Keep a known raw address by the reader's proved reference equality. -/
private def atAddress (lemma : Name) (index : Nat) (view : Expr) : MetaM Expr := do
  let raw ← reduce (← inferType view).getAppArgs[index]!
  unless raw.isAppOfArity ``Sem.Val.ref 1 do return view
  unless (← reduce raw.appArg!).isAppOfArity ``Option.some 2 do return view
  mkAppM lemma #[view]

/-- Invert an actual post-heap row with an explicit typing certificate.
Known raw addresses stay canonical, as in call-output decoding. The
reader's proved raw equality reconciles its fresh storage witness. Without
a separate descriptor-acceptance proof, an array exports storage and
pairwise abstraction without asserting a stored element tag. -/
def buildFacts (doc heap typed ty value model abstraction : Expr) : TacticM Decoded := do
  let (views,_) ← reference {doc,heap,typed} {} ty value model abstraction none
  (← getMainGoal).withContext do
    return {views.decoded with
      arrays := ← views.decoded.arrays.mapM fun view => do return ← atAddress ``Sem.Tv.ArrayFacts.at_address 4 view
      objects := ← views.decoded.objects.mapM fun view => do return ← atAddress ``Sem.Tv.ObjectFacts.at_address 1 view
      equations := views.decoded.equations ++ views.equations}

end AchatesProof.Tv.EntryViews
