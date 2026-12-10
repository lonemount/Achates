import AchatesProof.Tv.ClassView
import AchatesProof.Tv.NodeReader
import Lean

/-! Read each component through its actual Abs instance, using indexed heap
views. The library reader determines field names and order. Equal model values
never select an address. No continuation or accumulated context is searched. -/
namespace AchatesProof.Tv.BoundaryRows
open Lean Meta

private def reduce (e : Expr) : MetaM Expr := withTransparency .all <| whnf e
private def key (e : Expr) : Expr := e.consumeMData

structure Views where
  arrays : Std.HashMap Expr Expr := {}
  objects : Std.HashMap Expr Expr := {}
  tags : Std.HashMap Expr Expr := {}
  heapDomains : Array Expr := #[]
  scalarRows : Std.HashMap (Expr × Expr) Expr := {}
  rows : Std.HashMap (Expr × Expr) Expr := {}
  nodeRestrictions : Std.HashMap Expr NodeReader.Restriction := {}
  equations : Std.HashMap Expr Expr := {}
  fields : Std.HashMap (Expr × String × String) Expr := {}

/-- Index a complete row by its actual carrier and raw value. The full
heap, descriptor flags and library instance are checked before reuse. -/
def rowKey? (term : Expr) : MetaM (Option (Expr × Expr)) := do
  unless term.isAppOfArity ``Sem.abstract 7 do return none
  let a := term.getAppArgs
  return some (key (← reduce a[0]!),key (← reduce a[5]!))

/-- Only index actual scalar-row equations. The eventual application is checked
against the complete target, including the instance and boundary flags. -/
def scalarKey? (term : Expr) : MetaM (Option (Expr × Expr)) := do
  unless term.isAppOfArity ``Sem.abstract 7 do return none
  let a := term.getAppArgs
  for scalar in [``JInt,``JLong,``Bool,``JByte,``JShort] do
    if ← isDefEq a[0]! (mkConst scalar) then return some (key (← reduce a[0]!),key (← reduce a[5]!))
  return none

/-- A boundary flag's value: literals, Bool connectives, `isCtor` of a method
record (the id test `isCtor` defines, read off the literal id), and projections
of record literals. This only selects a row; the kernel checks the flags. -/
partial def flagValue (e : Expr) : MetaM (Option Bool) := do
  let e := (← instantiateMVars e).consumeMData
  if e.isConstOf ``Bool.true then return some true
  if e.isConstOf ``Bool.false then return some false
  if e.isAppOfArity ``Sem.isCtor 1 then
    let id ← whnfD (← mkAppM ``Sem.Ir.Method.id #[e.appArg!])
    let .lit (.strVal s) := id | return none
    return some ((s.splitOn "#<init>(").length > 1)
  if e.isAppOfArity ``and 2 then
    let some a ← flagValue e.appFn!.appArg! | return none
    let some b ← flagValue e.appArg! | return none
    return some (a && b)
  if e.isAppOfArity ``or 2 then
    let some a ← flagValue e.appFn!.appArg! | return none
    let some b ← flagValue e.appArg! | return none
    return some (a || b)
  if e.isAppOfArity ``not 1 then
    let some a ← flagValue e.appArg! | return none
    return some (!a)
  if e.isAppOfArity ``BEq.beq 4 then
    let a := e.getAppArgs
    let some x ← getNatValue? (← whnfD a[2]!) | return none
    let some y ← getNatValue? (← whnfD a[3]!) | return none
    return some (x == y)
  -- A projection of a record (literal or constant) is read off the record.
  let fn := e.getAppFn
  if fn.isConst && (← getEnv).isProjectionFn fn.constName! then
    let e' ← whnfD e
    if e' == e then return none
    return ← flagValue e'
  let e' ← whnfCore e
  if e' == e then return none
  flagValue e'

/-- A row is reused only at the same heap and the same boundary flag values,
checked before the rows themselves: a row at another heap or with another
flag is never compared by evaluating both abstractions. -/
private def sameRow (row term : Expr) : MetaM Bool := do
  unless row.isAppOfArity ``Sem.abstract 7 && term.isAppOfArity ``Sem.abstract 7 do return false
  let a := row.getAppArgs
  let b := term.getAppArgs
  unless ← isDefEq a[3]! b[3]! do return false
  let same := fun (x y : Expr) => do
    if (← instantiateMVars x).consumeMData == (← instantiateMVars y).consumeMData then return true
    match ← flagValue x, ← flagValue y with
    | some u, some v => return u == v
    | _, _ => return false
  return (← same a[4]! b[4]!) && (← same a[6]! b[6]!)

/-- A reused row restated at the requested term: every argument but the flags
is unified; equal flag values are left to the kernel's check of the hint. -/
private def atRow (proof term result : Expr) : MetaM (Option Expr) := do
  let a := (← inferType proof).getAppArgs[1]!.getAppArgs
  let b := term.getAppArgs
  for i in [0,1,2,3,5] do
    unless ← isDefEq a[i]! b[i]! do return none
  return some (mkExpectedPropHint proof (← mkEq term result))

private partial def readerHead (e : Expr) : MetaM Expr := do
  let e := e.consumeMData
  if e.isAppOf ``Sem.abstract || e.isAppOf ``Sem.objectFields || e.isAppOf ``Sem.absField ||
      e.isAppOf ``Option.some || e.isAppOf ``Option.bind || e.isAppOf ``Bind.bind ||
      e.isAppOf ``Option.map || e.isAppOf ``Functor.map then return e
  if e.isLet then return ← readerHead (e.letBody!.instantiate1 e.letValue!)
  let fn := e.getAppFn
  if fn.isLambda then return ← readerHead e.headBeta
  if let some f ← reduceProj? fn then return ← readerHead (mkAppN f e.getAppArgs).headBeta
  if let some next ← reduceRecMatcher? e then return ← readerHead next
  if let some next ← unfoldDefinition? e then return ← readerHead next
  throwError "component abstraction has no supported library reader"

private def checked (term value proof : Expr) : MetaM (Expr × Expr) := do
  unless ← isDefEq (← inferType proof) (← mkEq term (← mkAppM ``Option.some #[value])) do
    throwError "component reader has a different abstraction row"
  return (value,proof)

/-- Reuse only a complete current abstraction row. A second lookup may
use a proved raw-reference equation; equal model values never select it. -/
private def cachedRow? (views : Views) (term : Expr) : MetaM (Option (Expr × Expr)) := do
  unless term.isAppOfArity ``Sem.abstract 7 do return none
  let fetch (query : Expr) : MetaM (Option (Expr × Expr)) := do
    let some index ← rowKey? query | return none
    let some proof := views.rows[index]? | return none
    unless ← sameRow (← inferType proof).getAppArgs[1]! query do return none
    let result ← reduce (← inferType proof).getAppArgs[2]!
    unless result.isAppOfArity ``Option.some 2 do return none
    let some proof ← atRow proof query result | return none
    return some (result.appArg!,proof)
  if let some result ← fetch term then return some result
  let a := term.getAppArgs
  let identity? ← match views.equations[key a[5]!]? with
    | some identity => pure (some identity)
    | none =>
      if let some object := views.objects[key a[5]!]? then
        pure (some (← mkAppM ``Sem.Tv.ObjectFacts.raw #[object]))
      else if let some array := views.arrays[key a[5]!]? then
        pure (some (← mkAppM ``Sem.Tv.ArrayFacts.raw #[array]))
      else pure none
  let some identity := identity? | return none
  let t ← inferType identity
  unless t.isAppOfArity ``Eq 3 && t.getAppArgs[0]!.isConstOf ``Sem.Val do return none
  unless ← isDefEq t.getAppArgs[1]! a[5]! do return none
  let canonical := mkAppN term.getAppFn (a.set! 5 t.getAppArgs[2]!)
  let some (value,proof) ← fetch canonical | return none
  let reader ← withLocalDeclD `raw (mkConst ``Sem.Val) fun raw =>
    mkLambdaFVars #[raw] (mkAppN term.getAppFn (a.set! 5 raw))
  let proof ← mkEqTrans (← mkCongrArg reader identity) proof
  return some (← checked term value proof)

/-- A canonical identity key may index a view whose original raw value was
opaque. Retarget its proved storage witness; never equate opaque values by
their model payloads. -/
private def atRaw (raw view : Expr) (array : Bool) : MetaM Expr := do
  let a := (← inferType view).getAppArgs
  if ← isDefEq raw a[if array then 4 else 1]! then return view
  let identity ← mkAppM ``Sem.Val.ref #[← mkAppM ``Option.some #[a[if array then 6 else 3]!]]
  unless ← isDefEq raw identity do throwError "component view has a different raw identity"
  return ← mkAppM (if array then ``Sem.Tv.ArrayFacts.at_identity else ``Sem.Tv.ObjectFacts.at_identity) #[view]

/-- A view indexed by a raw spelling, or one whose own raw value is that
spelling (a view kept under the live local's key only). -/
private def viewAt (views : Std.HashMap Expr Expr) (raw : Expr) (index : Nat) : MetaM (Option Expr) := do
  if let some view := views[key raw]? then return some view
  if let some view ← views.toArray.findSomeM? (fun (_,view) => do
      return if (← inferType view).getAppArgs[index]!.consumeMData == raw.consumeMData then some view else none) then
    return some view
  -- A local definition's spelling: the same value once definitions are unfolded.
  let unfolded := (← zetaReduce raw).consumeMData
  views.toArray.findSomeM? fun (_,view) => do
    let own := (← inferType view).getAppArgs[index]!
    return if (← zetaReduce own).consumeMData == unfolded then some view else none

/-- A stored field reference and its read use the same actual object. The
field-read inversion supplies the equality; a node tag or model never does. -/
private def objectAt (views : Views) (raw : Expr) : MetaM (Option Expr) := do
  if let some view ← viewAt views.objects raw 1 then return some view
  let some read := views.equations[key (← mkAppM ``Sem.fieldRead #[raw])]? | return none
  let value ← reduce (← inferType read).getAppArgs[2]!
  unless value.isAppOfArity ``Option.some 2 do return none
  let some view ← viewAt views.objects value.appArg! 1 | return none
  let view ← atRaw value.appArg! view false
  let v := (← inferType view).getAppArgs
  let identity ← mkEqTrans (← mkAppM ``Sem.Tv.fieldRead_ref_inv #[read])
    (← mkAppM ``Sem.Tv.ObjectFacts.raw #[view])
  return some (← mkAppOptM ``Sem.Tv.ObjectFacts.mk
    #[v[0]!,raw,v[2]!,v[3]!,v[4]!,identity,← mkAppM ``Sem.Tv.ObjectFacts.stored #[view]])

/-- Normalize only a finite library model value. Indexed equations change
array snapshots; constructors visit their value fields. Array contents,
operations, continuations and the local proof context are never traversed. -/
private partial def modelValue (views : Views) (value : Expr) (expandFields : Bool := true) : MetaM (Expr × Expr) := do
  if !expandFields && value.isAppOfArity ``Option.some 2 then return (value,← mkEqRefl value)
  -- Prefer the consumed Option discriminant to a later reader's alias
  -- of the whole match. Both equations are true; this keeps one constructor
  -- form across repeated reads of the same model value.
  let structural := value.isAppOfArity ``Option.map 4 || (← matchMatcherApp? value true).isSome
  if !structural then
    if let some eq := views.equations[key value]? then
      let a := (← inferType eq).getAppArgs
      if a.size == 3 && (← isDefEq a[1]! value) then return (a[2]!,eq)
  -- An array model named by a view's model is its contents.
  if value.isFVar then
    for (_,view) in views.arrays.toArray do
      let t := (← inferType view).getAppArgs
      if t[5]!.consumeMData == value.consumeMData then
        let eq ← mkAppM ``Sem.Tv.ArrayFacts.modelEq #[view]
        return ((← inferType eq).getAppArgs[2]!,eq)
  -- A model object the walk named by a local definition is read through it.
  if value.isFVar then
    if let some definition ← value.fvarId!.getValue? then
      let (next,eq) ← modelValue views definition expandFields
      return (next,mkExpectedPropHint eq (← mkEq value next))
  -- Projections of such a named object are read through its definition too.
  -- Preserve a matcher's original discriminant spelling. Head reduction can
  -- unfold a shared call-result definition and lose its indexed equation.
  let head ← if structural then
      pure value
    else withConfig (fun cfg => {cfg with zetaDelta := true}) <| withTransparency .reducible <| whnf value
  if !expandFields && head.isAppOfArity ``Option.some 2 then
    return (head,mkExpectedPropHint (← mkEqRefl head) (← mkEq value head))
  -- A projection of a named object may reduce to an indexed model value.
  if head != value then
    if let some eq := views.equations[key head]? then
      let a := (← inferType eq).getAppArgs
      if a.size == 3 && (← isDefEq a[1]! head) then
        return (a[2]!,mkExpectedPropHint eq (← mkEq value a[2]!))
    -- A structure projection is indexed under its projection function.
    if let .proj typeName index struct := head then
      if let some field := (getStructureFields (← getEnv) typeName)[index]? then
        let applied ← mkProjection struct field
        if let some eq := views.equations[key applied]? then
          let a := (← inferType eq).getAppArgs
          if a.size == 3 && (← isDefEq a[1]! head) then
            return (a[2]!,mkExpectedPropHint eq (← mkEq value a[2]!))
  if !head.getAppFn.isConst && head != value then
    let (next,eq) ← modelValue views head expandFields
    return (next,mkExpectedPropHint eq (← mkEq value next))
  -- An emitted injection can be a map or an Option matcher over a named
  -- call result. Read only its consumed value, never the alternatives.
  let operand? ← if head.isAppOfArity ``Option.map 4 then pure (some 3)
    else if let some matcher ← matchMatcherApp? head (alsoCasesOn := true) then do
      if matcher.discrs.size != 1 then pure none
      else if (← reduce (← inferType matcher.discrs[0]!)).isAppOfArity ``Option 1 then
        pure (some (matcher.numParams + 1))
      else pure none
    else pure none
  if let some i := operand? then
    let a := head.getAppArgs
    let (next,eq) ← modelValue views a[i]! expandFields
    if next != a[i]! then
      let binder ← withLocalDeclD `payload (← inferType a[i]!) fun payload =>
        mkLambdaFVars #[payload] (mkAppN head.getAppFn (a.set! i payload))
      let injected := mkAppN head.getAppFn (a.set! i next)
      let (result,rest) ← modelValue views (← reduce injected) expandFields
      return (result,← mkEqTrans (← mkCongrArg binder eq) rest)
  if structural then
    if let some eq := views.equations[key value]? then
      let a := (← inferType eq).getAppArgs
      if a.size == 3 && (← isDefEq a[1]! value) then return (a[2]!,eq)
  let .const name _ := head.getAppFn | return (value,← mkEqRefl value)
  let .ctorInfo ctor ← getConstInfo name | return (value,← mkEqRefl value)
  let libraryClass := match getStructureInfo? (← getEnv) ctor.induct with
    | some info => !info.fieldNames.isEmpty && info.fieldNames.all (·.getString!.startsWith "#")
    | none => false
  -- A node constructor contains the actual variant value. Normalize that
  -- payload through its indexed equations just as for a class field; a tag
  -- alone never supplies it. Only the finite node carrier is inspected.
  let libraryNode ← if ctor.numParams == 0 && ctor.numFields == 1 && !libraryClass then do
      let carrier ← mkAppM ``Option #[← inferType head]
      let inst? ← try pure (some (← synthInstance (← mkAppM ``Sem.Abs #[carrier])))
        catch _ => pure none
      match inst? with
      | some inst => pure (← NodeReader.inspect? carrier inst).isSome
      | none => pure false
    else pure false
  unless name == ``Option.some || name == ``Prod.mk || libraryClass || libraryNode do
    return (value,← mkEqRefl value)
  let mut current := head
  let mut equality ← mkEqRefl value
  for i in [ctor.numParams:head.getAppNumArgs] do
    let a := current.getAppArgs
    let (next,eq) ← modelValue views a[i]! expandFields
    if next != a[i]! then
      let binder ← withLocalDeclD `field (← inferType a[i]!) fun field =>
        mkLambdaFVars #[field] (mkAppN current.getAppFn (a.set! i field))
      equality ← mkEqTrans equality (← mkCongrArg binder eq)
      current := mkAppN current.getAppFn (a.set! i next)
  return (current,equality)

/-- Normalize only a consumed model operand through its indexed equations.
Stop when its outer Option constructor is known; its object fields belong to
the getter. The result includes its exact equality, with no heap identity or continuation. -/
def modelOperand (equations : Std.HashMap Expr Expr) (value : Expr) : MetaM (Expr × Expr) :=
  modelValue {equations} value false

/-- Reconstruct one successful Option reader, one bind or field at a time.
An unavailable child row is refused, rather than inferred from its parent's
retained storage or from equality of two object-model values. -/
partial def read (views : Views) (term : Expr) : MetaM (Expr × Expr) := do
  if let some result ← cachedRow? views term then return result
  -- A node reader consumes its variant's strict Abs reader directly. Keep
  -- the callee's successful current row instead of rebuilding fresh fields.
  if term.isAppOfArity ``Sem.Abs.abs 5 || term.isAppOfArity ``Sem.Abs.ctorAbs 5 then
    let a := term.getAppArgs
    let ctor := mkConst (if term.isAppOf ``Sem.Abs.ctorAbs then ``Bool.true else ``Bool.false)
    let row := mkAppN (mkConst ``Sem.abstract)
      #[a[0]!,a[1]!,a[2]!,a[3]!,mkConst ``Bool.false,a[4]!,ctor]
    if let some (value,proof) ← cachedRow? views row then
      let strict := mkAppN (mkConst ``Sem.Tv.abstract_strict)
        #[a[0]!,a[1]!,a[2]!,a[3]!,a[4]!,ctor,value,proof]
      let (current,same) ← modelValue views value
      let someFn := mkApp (mkConst ``Option.some [Level.zero]) a[0]!
      return ← checked term current (← mkEqTrans strict (← mkCongrArg someFn same))
  if let some k ← scalarKey? term then
    if let some proof := views.scalarRows[k]? then
      let result ← reduce (← inferType proof).getAppArgs[2]!
      if result.isAppOfArity ``Option.some 2 then
        if ← sameRow (← inferType proof).getAppArgs[1]! term then
          if let some proof ← atRow proof term result then return (result.appArg!,proof)
        let a := term.getAppArgs
        let old := (← inferType proof).getAppArgs[1]!.getAppArgs
        let nul ← mkAppOptM ``Sem.Abs.nul #[some a[0]!,some a[1]!]
        let none ← mkAppOptM ``Option.none #[some a[0]!]
        let nulProof := mkExpectedPropHint (← mkEqRefl none) (← mkEq nul none)
        let changed ← mkAppOptM ``Sem.Tv.abstract_reflag
          #[some a[0]!,some a[1]!,some a[2]!,some a[3]!,some a[5]!,some old[4]!,some a[4]!,
            some a[6]!,some result.appArg!,some nulProof,some proof]
        return ← checked term result.appArg! changed
    let simple ← reduce term
    if simple.isAppOfArity ``Option.some 2 then
      return ← checked term simple.appArg! (← mkEqRefl term)
    throwError "component scalar needs its descriptor row"
  let head ← readerHead term
  let a := head.getAppArgs
  if head.isAppOfArity ``Option.some 2 then
    return ← checked term head.appArg! (← mkEqRefl term)
  if head.isAppOfArity ``Sem.abstract 7 then
    if let some view ← viewAt views.arrays a[5]! 4 then
      let view ← atRaw a[5]! view true
      let v := (← inferType view).getAppArgs
      let proof := mkAppN (mkConst ``Sem.Tv.array_facts_abstract) (v ++ #[view,a[4]!])
      return ← checked term v[5]! proof
    -- A field's stored reference, named by its field read: the view at the
    -- reference it reads.
    if let some read := views.equations[key (← mkAppM ``Sem.fieldRead #[a[5]!])]? then
      let rhs ← reduce (← inferType read).getAppArgs[2]!
      if rhs.isAppOfArity ``Option.some 2 then
        if let some view ← viewAt views.arrays rhs.appArg! 4 then
          let view ← atRaw rhs.appArg! view true
          let view ← mkAppM ``Sem.Tv.ArrayFacts.reraw #[view,← mkAppM ``Sem.Tv.fieldRead_ref_inv #[read]]
          let v := (← inferType view).getAppArgs
          let proof := mkAppN (mkConst ``Sem.Tv.array_facts_abstract) (v ++ #[view,a[4]!])
          return ← checked term v[5]! proof
    let raw ← reduce a[5]!
    if raw.isAppOfArity ``Sem.Val.ref 1 then
      let identity ← reduce raw.appArg!
      if identity.isAppOf ``Option.none then
        let simple ← reduce term
        if simple.isAppOfArity ``Option.some 2 then
          return ← checked term simple.appArg! (← mkEqRefl term)
    let some view ← objectAt views a[5]! | throwError "component reference needs its current heap view"
    let view ← atRaw a[5]! view false
    let views := {views with objects := views.objects.insert (key a[5]!) view}
    let v := (← inferType view).getAppArgs
    let row ← mkAppOptM (if (← reduce a[6]!).isConstOf ``Bool.true then ``Sem.Abs.ctorAbs else ``Sem.Abs.abs)
      #[some a[0]!,some a[1]!,some a[2]!,some a[3]!,some a[5]!]
    let (model,proof) ← if let some node ← NodeReader.inspect? a[0]! a[1]! then do
        let (selected,same) ← NodeReader.atObject node a[1]! a[2]! a[3]! a[5]! a[6]! view
        let (model,proof) ← read views selected
        pure (model,← mkEqTrans same proof)
      else read views row
    let proof ← mkAppOptM ``Sem.Tv.abstract_reference_row
      #[some a[0]!,some a[1]!,some a[2]!,some a[3]!,some a[5]!,some v[3]!,some a[4]!,some a[6]!,
        some model,some (mkAppN (mkConst ``Sem.Tv.ObjectFacts.raw) (v ++ #[view])),some proof]
    return ← checked term model proof
  if head.isAppOfArity ``Sem.objectFields 3 then
    let some view := views.objects[key a[2]!]? | throwError "component object needs its actual record"
    let view ← atRaw a[2]! view false
    let v := (← inferType view).getAppArgs
    return ← checked term v[4]! (mkAppN (mkConst ``Sem.Tv.ObjectFacts.fields) (v ++ #[view]))
  if head.isAppOfArity ``Sem.absField 9 then
    let slot ← mkAppM ``Sem.lookup #[a[4]!,← mkAppM ``Prod.mk #[a[5]!,a[6]!]]
    let .lit (.strVal cls) ← reduce a[5]! | throwError "component field owner is not literal"
    let .lit (.strVal name) ← reduce a[6]! | throwError "component field name is not literal"
    let (raw,stored) ← if let some field := views.fields[(a[4]!,cls,name)]? then do
        let f := (← inferType field).getAppArgs
        -- A typed slot's value may be an unreduced lookup; read its reference.
        let raw ← if f[6]!.isFVar then pure f[6]! else do
          let reduced ← reduce f[6]!
          pure (if reduced.isAppOf ``Sem.Val.ref then reduced else f[6]!)
        pure (raw,← mkAppM ``Sem.Tv.FieldFacts.stored #[field])
      else if let some saved := views.equations[key slot]? then do
        -- A saved parent slot: the field's stored identity.
        let stored := mkExpectedPropHint saved (← mkEq slot (← inferType saved).getAppArgs[2]!)
        let selected ← reduce (← inferType saved).getAppArgs[2]!
        unless selected.isAppOfArity ``Option.some 2 do throwError "saved field slot has no stored value"
        let raw := selected.appArg!
        let raw ← if raw.isFVar then pure raw else do
          let reduced ← reduce raw
          pure (if reduced.isAppOf ``Sem.Val.ref then reduced else raw)
        pure (raw,stored)
      else do
        let selected ← reduce slot
        unless selected.isAppOfArity ``Option.some 2 do throwError "component field has no current stored value"
        pure (← reduce selected.appArg!,← mkEqRefl slot)
    let abstracted ← mkAppOptM ``Sem.abstract
      #[some a[0]!,some a[1]!,some a[2]!,some a[3]!,some (← mkAppM ``Bool.or #[a[7]!,a[8]!]),some raw,
        some (mkConst ``Bool.false)]
    let (model,proof) ← read views abstracted
    return ← checked term model (mkAppN (mkConst ``Sem.Tv.absField_value)
      (a ++ #[raw,model,stored,proof]))
  let isMap := head.isAppOf ``Option.map || head.isAppOf ``Functor.map
  let isBind := head.isAppOf ``Option.bind || head.isAppOf ``Bind.bind
  unless isMap || isBind do throwError "component reader needs its field row"
  let (x,f) := if head.isAppOf ``Bind.bind then (a[4]!,a[5]!)
    else if head.isAppOf ``Functor.map then (a[5]!,a[4]!)
    else if isMap then (a[3]!,a[2]!) else (a[2]!,a[3]!)
  let (value,input) ← read views x
  if isMap then
    return ← checked term (mkApp f value).headBeta (← mkAppM ``Sem.Tv.option_map_value #[x,f,value,input])
  let (model,output) ← read views (mkApp f value).headBeta
  return ← checked term model (← mkAppM ``Sem.Tv.option_bind_value #[x,f,value,model,input,output])

/-- A model value through its own indexed equation, then with each field
read through its own in turn (a bounded number of levels). -/
private partial def modelValueDeep (views : Views) (value : Expr) (fuel : Nat := 6) : MetaM (Expr × Expr) := do
  let (next,eq) ← modelValue views value
  if fuel == 0 || next == value then return (next,eq)
  let .const name _ := next.getAppFn | return (next,eq)
  let .ctorInfo ctor ← getConstInfo name | return (next,eq)
  let mut current := next
  let mut equality := eq
  for i in [ctor.numParams:next.getAppNumArgs] do
    let a := current.getAppArgs
    let (field,feq) ← modelValueDeep views a[i]! (fuel - 1)
    if field != a[i]! then
      let binder ← withLocalDeclD `field (← inferType a[i]!) fun x =>
        mkLambdaFVars #[x] (mkAppN current.getAppFn (a.set! i x))
      equality ← mkEqTrans equality (← mkCongrArg binder feq)
      current := mkAppN current.getAppFn (a.set! i field)
  return (current,equality)

/-- A model value with its indexed model names replaced by their values. -/
def modelForm (views : Views) (value : Expr) : MetaM Expr :=
  return (← modelValue views value).1

/-- A model value read through its equations a bounded number of levels deep,
with the equality. -/
def modelFormDeep (views : Views) (value : Expr) : MetaM (Expr × Expr) :=
  modelValueDeep views value

/-- Change only a consumed row's model value using indexed equations.
This never traverses a continuation or selects a raw value from model data. -/
def atModel (views : Views) (term value proof wanted : Expr) : MetaM (Expr × Expr) := do
  if ← isDefEq value wanted then return (value,proof)
  -- A closed-tree observation may use the library recursor while the
  -- emitter uses an exhaustive matcher. Check only this scalar value by
  -- ordinary kernel conversion, as at the unchanged-heap boundary.
  if (← scalarKey? term).isSome then
    if ← withOptions (fun opts => opts.setBool `smartUnfolding false) <|
        withTransparency .all <| isDefEq value wanted then
      return (wanted,mkExpectedPropHint proof (← mkEq term (← mkAppM ``Option.some #[wanted])))
  let equality ← if let some eq := views.equations[key value]? then do
      let a := (← inferType eq).getAppArgs
      if ← isDefEq a[2]! wanted then pure (some eq) else pure none
    else if let some eq := views.equations[key wanted]? then do
      let a := (← inferType eq).getAppArgs
      if ← isDefEq a[2]! value then pure (some (← mkEqSymm eq)) else pure none
    else pure none
  let equality ← match equality with
    | some equality => pure (some equality)
    | none => do
      let (left,leftEq) ← modelValue views value
      if ← isDefEq left wanted then return ← checked term wanted (← mkEqTrans proof
        (← mkCongrArg (mkApp (mkConst ``Option.some [Level.zero]) (← inferType value)) leftEq))
      let (right,rightEq) ← modelValue views wanted
      if ← isDefEq left right then
        pure (some (← mkEqTrans leftEq (← mkEqSymm rightEq)))
      else
        -- The wanted value's equation may name an older reading of the same
        -- fields; read those fields through their own equations as well.
        let (deep,deepEq) ← modelValueDeep views wanted
        if ← isDefEq value deep then pure (some (← mkEqSymm deepEq))
        else if ← isDefEq left deep then pure (some (← mkEqTrans leftEq (← mkEqSymm deepEq)))
        else
          let (deepLeft,deepLeftEq) ← modelValueDeep views value
          if ← isDefEq deepLeft wanted then pure (some deepLeftEq)
          else if ← isDefEq deepLeft deep then pure (some (← mkEqTrans deepLeftEq (← mkEqSymm deepEq)))
          else pure none
  let some equality := equality | return (value,proof)
  let someFn := mkApp (mkConst ``Option.some [Level.zero]) (← inferType value)
  checked term wanted (← mkEqTrans proof (← mkCongrArg someFn equality))

/-- Convert a current strict node reader through the actual emitted model
map. The finite reader law checks each payload; it does not infer identity
from equal model values or inspect a method continuation. -/
private def converted? (views : Views) (term wanted : Expr) : MetaM (Option (Expr × Expr)) := do
  unless term.isAppOfArity ``Sem.abstract 7 do return none
  let a := term.getAppArgs
  unless (← flagValue a[6]!) == some false do return none
  let raw ← reduce a[5]!
  let some before := views.tags[key raw]? <|> views.tags[key a[5]!]? | return none
  let carrier ← NodeReader.sourceCarrier before
  if ← isDefEq carrier a[0]! then return none
  let some row := views.rows[(carrier,key raw)]? | return none
  let r := (← inferType row).getAppArgs[1]!.getAppArgs
  unless (← flagValue r[4]!) == some false && (← flagValue r[6]!) == some false do return none
  unless (← isDefEq r[2]! a[2]!) && (← isDefEq r[3]! a[3]!) && (← isDefEq r[5]! a[5]!) do return none
  let some reader ← NodeReader.inspect? r[0]! r[1]! | return none
  let current ← NodeReader.tagged reader row
  let restriction ← match views.nodeRestrictions[(← NodeReader.modelKey current)]? with
    | some restriction =>
      if restriction.possible[0]! then NodeReader.restrictionByTag current current row (some restriction)
      else pure restriction
    | none => NodeReader.strictRestriction current row
  let (model,equality) ← modelValueDeep views wanted
  let proof ← NodeReader.narrow current row model restriction
  let proof ← mkAppM ``Sem.Tv.abstract_nullable_of_strict #[a[2]!,a[3]!,a[5]!,a[4]!,model,proof]
  let someFn := mkApp (mkConst ``Option.some [Level.zero]) (← inferType wanted)
  let proof ← mkEqTrans proof (← mkCongrArg someFn (← mkEqSymm equality))
  return some (← checked term wanted proof)

/-- Read the requested model, also allowing a checked finite conversion
from another successful current node reader at this exact raw reference. -/
def readAt (views : Views) (term wanted : Expr) : MetaM (Expr × Expr) := do
  -- A current tag of a different carrier already identifies the finite
  -- conversion reader. Check that row before asking ordinary conversion
  -- to normalize two different exhaustive model maps.
  let converted ← try converted? views term wanted catch err => do
    if err.isMaxHeartbeat || err.isMaxRecDepth then throw err
    pure none
  if let some result := converted then return result
  let ordinary ← try
      let (value,proof) ← read views term
      pure (Except.ok (← atModel views term value proof wanted))
    catch err =>
      if err.isMaxHeartbeat || err.isMaxRecDepth then throw err
      pure (Except.error err)
  if let .ok (value,proof) := ordinary then
    if ← isDefEq value wanted then return (value,proof)
  match ordinary with
  | .ok result => pure result
  | .error err => throw err

end AchatesProof.Tv.BoundaryRows
