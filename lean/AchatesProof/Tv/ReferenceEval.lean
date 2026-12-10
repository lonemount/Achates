import AchatesProof.Tv.ClassFacts
import AchatesProof.Tv.ReadBoundary
import AchatesProof.Tv.ReadView
import AchatesProof.Tv.Static
import AchatesProof.Tv.ArrayView
import AchatesProof.Tv.AccessEntry
import AchatesProof.Tv.LoopInduction
import AchatesProof.Tv.NodeReader
import AchatesProof.Tv.Nullable
import AchatesProof.Tv.BoundaryRows
import Lean

/-! Local and array expression certificates for the relational walk. The
local spine and supplied array views are indexed once. Reads use that index;
a binding replaces its live name rather than retaining assignment history. -/
namespace AchatesProof.Tv.ReferenceEval
open Lean Meta

private def reduce (e : Expr) : MetaM Expr := ClassFacts.value e

private def fixed (name : Name) (args : Array Expr) : MetaM Expr :=
  pure (mkAppN (mkConst name) args)

structure Locals where
  names : Expr
  sim : Expr
  bindings : Array (String × Expr)
  index : Std.HashMap String Nat

structure Facts where
  arrays : Std.HashMap Expr Expr := {}
  /-- Fixed extracted-constant views, indexed by their actual raw identities. -/
  fixedArrays : Std.HashMap Expr Expr := {}
  objects : Std.HashMap Expr Expr := {}
  tags : Std.HashMap Expr Expr := {}
  heapDomain : Option Expr := none
  heapState : Option Expr := none
  fields : Std.HashMap (Expr × String × String) Expr := {}
  equations : Std.HashMap Expr Expr := {}
  heapTyped : Option Expr := none
  /-- Contents of one array identity after a store, by their content term:
  a proof `x.val.length = anchor.val.length`. Each proof is a chain of the
  stores' own length equations; a content absent here is its own anchor. -/
  lengths : Std.HashMap Expr Expr := {}
  /-- Checked model divisions bound so far: the operation, its quotient and
  `op = .ok quotient`. -/
  divisions : Array (Expr × Expr × Expr) := #[]

private def lengthOf (x : Expr) : MetaM Expr := do
  mkAppM ``List.length #[← mkAppM ``Subtype.val #[x]]

/-- A decision proof only when the decision evaluates to `true`; a false or
undecided proposition gives none (`mkDecideProof` itself checks nothing). -/
def decideTrue? (p : Expr) : MetaM (Option Expr) := do
  if p.hasFVar || p.hasMVar then return none
  let decision ← mkDecide p
  let value ← withTransparency .all <| whnf decision
  unless value.isConstOf ``Bool.true do return none
  return some (← mkDecideProof p)

/-- An accepted array shape: its decoded fact, or, for a literal element
tag, its evaluation. -/
def shapeFact (facts : Facts) (shape : Expr) : MetaM Expr := do
  if let some hs := facts.equations[shape.consumeMData]? then return hs
  -- A decoded element tag is read through its indexed equation.
  if shape.isAppOfArity ``Option.isSome 2 then
    let shapeArg := shape.appArg!
    if shapeArg.isAppOfArity ``Sem.Ty.arrayShape 1 && shapeArg.appArg!.isAppOfArity ``Sem.Ty.arr 1 then
      let tag := shapeArg.appArg!.appArg!
      if let some known := facts.equations[tag.consumeMData]? then
        let shapeOf ← withLocalDeclD `tag (mkConst ``Sem.Ty) fun x => do
          mkLambdaFVars #[x] (← mkAppM ``Option.isSome #[← mkAppM ``Sem.Ty.arrayShape #[← mkAppM ``Sem.Ty.arr #[x]]])
        let rewritten ← mkCongrArg shapeOf known
        let literal := (← inferType rewritten).getAppArgs[2]!
        if (← reduce literal).isConstOf ``Bool.true then
          return ← mkEqTrans rewritten
            (mkExpectedPropHint (← ClassFacts.refl literal) (← mkEq literal (mkConst ``Bool.true)))
  unless (← reduce shape).isConstOf ``Bool.true do throwError "missing accepted array shape"
  return mkExpectedPropHint (← ClassFacts.refl shape) (← mkEq shape (mkConst ``Bool.true))

/-- The recorded length anchor of an array content, with its proof
`x.val.length = anchor.val.length`. -/
def lengthAnchor (facts : Facts) (x : Expr) : MetaM (Expr × Expr) := do
  if let some proof := facts.lengths[x.consumeMData]? then
    let eq := (← inferType proof).getAppArgs
    return (eq[2]!.appArg!.appArg!,proof)
  return (x,← ClassFacts.refl (← lengthOf x))

/-- Relate the lengths of two contents of one array identity through their
common anchor. Different anchors relate nothing. -/
def sameLength (facts : Facts) (x y : Expr) : MetaM (Option Expr) := do
  let (ax,px) ← lengthAnchor facts x
  let (ay,py) ← lengthAnchor facts y
  unless ax.consumeMData == ay.consumeMData || (← withReducible <| isDefEq ax ay) do return none
  return some (← mkEqTrans px (← mkEqSymm py))

/-- A failure to expose an initial local spine leaves the supplied evaluator
facts available; it does not assert anything about an opaque state. -/
def locals (doc state : Expr) : MetaM (Option Locals) := do
  let names := mkAppN (mkConst ``Sem.St.locals) #[state]
  let mut rest := names
  let mut bindings := #[]
  let mut index := {}
  repeat
    rest ← reduce rest
    if rest.isAppOf ``List.nil then break
    unless rest.isAppOfArity ``List.cons 3 do return none
    let pair ← reduce rest.getAppArgs[1]!
    unless pair.isAppOfArity ``Prod.mk 4 do return none
    let .lit (.strVal name) ← reduce pair.getAppArgs[2]! | return none
    if !index.contains name then index := index.insert name bindings.size
    bindings := bindings.push (name,pair.getAppArgs[3]!)
    rest := rest.getAppArgs[2]!
  return some {names,sim := ← mkAppM ``Sem.sim_entry #[doc,state],bindings,index}

/-- Transfer the local simulation across a node with unchanged locals. The
kernel checks that actual post-state equation before any name can be read. -/
def after (doc before post : Expr) (env : Option Locals) : MetaM (Option Locals) := do
  let some env := env | return none
  if before == post then return some env
  let old := mkAppN (mkConst ``Sem.St.locals) #[before]
  let new := mkAppN (mkConst ``Sem.St.locals) #[post]
  unless ← isDefEq old new do return none
  let sim := mkAppN (mkConst ``Sem.Tv.sim_locals_eq) #[doc,before,post,env.names,env.sim,← ClassFacts.refl new]
  return some {env with sim}

def bind (doc state name value : Expr) (env : Option Locals) : MetaM (Option Locals) := do
  let some env := env | return none
  let .lit (.strVal key) ← reduce name | throwError "nonliteral assigned name"
  let mut bindings := env.bindings
  let mut index := env.index
  if let some i := index[key]? then
    bindings := bindings.set! i (key,value)
  else
    index := index.insert key bindings.size
    bindings := bindings.push (key,value)
  let pairType := mkApp2 (mkConst ``Prod [Level.zero,Level.zero]) (mkConst ``String) (mkConst ``Sem.Val)
  let mut pairs := []
  for (key,value) in bindings.reverse do
    pairs := mkAppN (mkConst ``Prod.mk [Level.zero,Level.zero])
      #[mkConst ``String,mkConst ``Sem.Val,mkStrLit key,value]::pairs
  let names ← mkListLit pairType pairs
  let sim := mkAppN (mkConst ``Sem.Tv.sim_bind_names)
    #[doc,state,env.names,names,name,value,env.sim,← ClassFacts.refl names]
  return some {names,sim,bindings,index}

private def supplied (facts : Facts) (term : Expr) : MetaM (Option (Expr × Expr)) := do
  if let some h := facts.equations[term.consumeMData]? then
    let rhs := (← inferType h).getAppArgs[2]!
    let rhs ← reduce rhs
    if rhs.isAppOfArity ``Option.some 2 then return some (rhs.appArg!,h)
  return none

private def rawFor (value proof : Expr) : MetaM Expr := do
  let eq := (← inferType proof).getAppArgs
  if ← isDefEq value eq[1]! then return proof
  if ← isDefEq value eq[2]! then return ← ClassFacts.refl value
  throwError "heap view belongs to a different raw reference"

private def successful (term : Expr) : MetaM (Expr × Expr) := do
  let value ← reduce term
  unless value.isAppOfArity ``Option.some 2 do
    throwError "no successful evaluator fact for {term.getAppFn.constName!}"
  return (← reduce value.appArg!,← ClassFacts.refl term)

/-- Class-null evaluation needs only the selected class's presence. Keeping
the evaluator behind this transport prevents reduction of its document. -/
theorem const_class_selected (doc : Sem.Ir.Doc) (state : Sem.St)
    (name text : String) (selected : Option Sem.Ir.Class)
    (found : Sem.findClass doc name = selected) :
    Sem.evalE doc state (.const (.cls name) text) =
      (if text == "null" then
        if selected.isSome then some (.ref none) else none
      else none) := by
  simp only [Sem.evalE, Sem.evalConst, Sem.zero, found]

private def registered (doc : Expr) : MetaM Bool := do
  for field in [``Sem.Ir.Doc.methods, ``Sem.Ir.Doc.classes, ``Sem.Ir.Doc.constants] do
    let source ← mkAppM field #[doc]
    if (← Source.find? source).isSome || (← Source.findWriter? source).isSome then return true
  return false

private def classConstant (doc state name text : Expr) : MetaM (Expr × Expr) := do
  let source ← mkAppM ``Sem.Ir.Doc.classes #[doc]
  discard <| Source.getStaged source
  let predicate ← SourceSelect.predicate (mkConst ``Sem.Ir.Class) (← reduce name)
  let selected ← SourceSelect.get source predicate
  let step ← mkAppM ``const_class_selected #[doc, state, name, text, selected.value, selected.equation]
  let rhs := (← inferType step).getAppArgs[2]!
  let value ← reduce rhs
  unless value.isAppOfArity ``Option.some 2 do
    throwError "no successful evaluator fact for Sem.evalE"
  return (value.appArg!, ← mkEqTrans step (← DocumentFacts.equation rhs value))

/-- Prove only this expression from its children and current local/array
views. No part of the remaining method or its proof is searched. -/
partial def expression (doc state e : Expr) (env : Option Locals) (facts : Facts) : MetaM (Expr × Expr) := do
  let term := mkAppN (mkConst ``Sem.evalE) #[doc,state,e]
  if let some result ← supplied facts term then return result
  let e ← reduce e
  let a := e.getAppArgs
  match e.getAppFn.constName! with
  | ``Sem.Ir.Expr.const =>
    let ty ← reduce a[0]!
    if ty.isAppOfArity ``Sem.Ty.cls 1 && (← registered doc) then
      return ← classConstant doc state ty.appArg! a[1]!
    successful term
  | ``Sem.Ir.Expr.test =>
    let (raw,operand) ← expression doc state a[1]! env facts
    let view ← if let some view := facts.tags[raw.consumeMData]? then pure view
      else if let some view := facts.objects[raw.consumeMData]? then
        mkAppM ``Sem.Tv.ObjectFacts.tagged #[view]
      else do
        let null ← mkAppM ``Sem.Val.ref #[← mkAppOptM ``Option.none #[some (mkConst ``Nat)]]
        unless ← isDefEq raw null do throwError "closed-tree test needs its actual tag observation"
        let tag ← mkAppOptM ``Option.none #[some (mkConst ``String)]
        let type ← mkAppM ``Sem.Tv.Tagged #[← mkAppM ``Sem.St.heap #[state],raw,tag]
        pure (mkExpectedPropHint (← ClassFacts.refl raw) type)
    let current ← mkAppM ``Sem.St.heap #[state]
    let old := (← inferType view).getAppArgs[0]!
    let view ← if ← isDefEq old current then pure view else do
      let domain ← if let some domain := facts.heapDomain then pure domain
        else if let some heapState := facts.heapState then mkAppM ``Sem.Tv.HeapState.domain #[heapState]
        else throwError "closed-tree tag needs its heap-domain certificate"
      mkAppM ``Sem.Tv.Tagged.domain #[view,domain]
    NodeReader.test doc state a[0]! a[1]! raw operand view
  | ``Sem.Ir.Expr.load =>
    let p ← reduce a[0]!
    unless p.isAppOfArity ``Sem.Ir.Place.local 1 do return ← successful term
    let some env := env | return ← successful term
    let .lit (.strVal name) ← reduce p.appArg! | throwError "nonliteral local name"
    let some i := env.index[name]? | throwError "missing local {name}"
    let v := env.bindings[i]!.2
    let lookup ← mkAppM ``Sem.lookup #[env.names,p.appArg!]
    return (v,mkAppN (mkConst ``Sem.Tv.load_local) #[doc,state,env.names,p.appArg!,v,env.sim,← ClassFacts.refl lookup])
  | ``Sem.Ir.Expr.unop | ``Sem.Ir.Expr.conv =>
    let (v,hv) ← expression doc state a[1]! env facts
    let unary := e.isAppOf ``Sem.Ir.Expr.unop
    let op ← mkAppM (if unary then ``Sem.evalUnop else ``Sem.evalConv) #[a[0]!,v]
    let (w,hw) ← successful op
    return (w,← mkAppM (if unary then ``Sem.Tv.expr_unop else ``Sem.Tv.expr_conv)
      #[doc,state,a[0]!,a[1]!,v,w,hv,hw])
  | ``Sem.Ir.Expr.binop =>
    let (v,hv) ← expression doc state a[1]! env facts
    let (w,hw) ← expression doc state a[2]! env facts
    let .lit (.strVal opName) ← reduce a[0]! | throwError "nonliteral operator"
    if opName ∈ ["idiv","irem","ldiv","lrem"] then
      -- A division's value is the model's checked quotient for it.
      let v' ← reduce v
      let w' ← reduce w
      let op ← mkAppM (Name.str `Java opName) #[v'.appArg!,w'.appArg!]
      let mut found := none
      for (call,q,hq) in facts.divisions.reverse do
        if call == op || (← isDefEq call op) then
          found := some (q,hq)
          break
      let some (q,hq) := found | throwError "no checked model binding for {opName}"
      let r ← mkAppM (if opName.startsWith "i" then ``Sem.Val.int else ``Sem.Val.long) #[q]
      let hr ← mkAppM (Name.str `Sem.Tv ("expr_" ++ opName)) #[v'.appArg!,w'.appArg!,q,hq]
      return (r,← fixed ``Sem.Tv.expr_binop #[doc,state,a[0]!,a[1]!,a[2]!,v,w,r,hv,hw,hr])
    let (r,hr) ← successful (mkAppN (mkConst ``Sem.evalBinop) #[a[0]!,v,w])
    return (r,← fixed ``Sem.Tv.expr_binop #[doc,state,a[0]!,a[1]!,a[2]!,v,w,r,hv,hw,hr])
  | ``Sem.Ir.Expr.alen =>
    let p ← reduce a[0]!
    unless p.isAppOfArity ``Sem.Ir.Place.local 1 do return ← successful term
    let (v,hv) ← expression doc state (mkAppN (mkConst ``Sem.Ir.Expr.load) #[p]) env facts
    let some view := facts.arrays[v.consumeMData]? | return ← successful term
    let t := (← inferType view).getAppArgs
    let raw ← rawFor v (← mkAppM ``Sem.Tv.ArrayFacts.raw #[view])
    let hl ← mkEqTrans hv (← mkAppM ``congrArg #[← mkAppOptM ``Option.some #[some (mkConst ``Sem.Val)],raw])
    let stored ← mkAppM ``Sem.Tv.ArrayFacts.stored #[view]
    let typeOk ← mkAppM ``Sem.Tv.ArrayFacts.typeOk #[view]
    let shape ← mkAppM ``Option.isSome #[← mkAppM ``Sem.Ty.arrayShape #[← mkAppM ``Sem.Ty.arr #[t[7]!]]]
    let hs ← shapeFact facts shape
    let arrayAt ← mkAppM ``Sem.Tv.arrayAt_local #[state,p.appArg!,t[6]!,t[7]!,t[8]!,hl,stored,typeOk,hs]
    let length ← mkAppM ``Sem.Tv.array_length_abs
      #[doc,← mkAppM ``Sem.St.heap #[state],t[8]!,t[9]!,← mkAppM ``Sem.Tv.ArrayFacts.pairwise #[view]]
    -- State the length by the content's anchor, the form the model's
    -- earlier handles of this array reduce to.
    let length ← if facts.lengths.contains t[9]!.consumeMData then do
        let (_,same) ← lengthAnchor facts t[9]!
        let width ← withLocalDeclD `n (mkConst ``Nat) fun n => do
          mkLambdaFVars #[n] (← mkAppOptM ``JResult.ok #[some (mkConst ``JInt),
            some (mkApp2 (mkConst ``BitVec.ofNat) (mkNatLit 32) n)])
        mkEqTrans length (← mkCongrArg width same)
      else pure length
    let len := (← inferType length).getAppArgs[2]!.appArg!
    return (← mkAppM ``Sem.Val.int #[len],← mkAppM ``Sem.Tv.expr_alen #[doc,state,p,t[6]!,t[7]!,t[8]!,len,arrayAt,length])
  | _ => successful term

/-- The view of an array value: indexed by it, or a view whose identity names
it (`.ref (some n)`), restated there. -/
def identityView (facts : Facts) (v : Expr) : MetaM (Option Expr) := do
  if let some view := facts.arrays[v.consumeMData]? then return some view
  unless (← whnfR v).isAppOfArity ``Sem.Val.ref 1 do return none
  for (_,view) in facts.arrays.toArray do
    let raw ← mkAppM ``Sem.Tv.ArrayFacts.raw #[view]
    if ← isDefEq (← inferType raw).getAppArgs[2]! v then
      return some (← mkAppM `Sem.Tv.ArrayFacts.at_identity #[view])
  return none

/-- Resolve an indexed array from its actual raw local, without searching
other names or using equality of model arrays as identity. -/
def arrayAt (doc state p : Expr) (env : Option Locals) (facts : Facts) : MetaM (Expr × Expr) := do
  let p ← reduce p
  unless p.isAppOfArity ``Sem.Ir.Place.local 1 do throwError "array base is not a local"
  let (v,hv) ← expression doc state (mkAppN (mkConst ``Sem.Ir.Expr.load) #[p]) env facts
  let some view ← identityView facts v | throwError "missing raw array view"
  let t := (← inferType view).getAppArgs
  let raw ← rawFor v (← mkAppM ``Sem.Tv.ArrayFacts.raw #[view])
  let hl ← mkEqTrans hv (← mkAppM ``congrArg #[← mkAppOptM ``Option.some #[some (mkConst ``Sem.Val)],raw])
  let shape ← mkAppM ``Option.isSome #[← mkAppM ``Sem.Ty.arrayShape #[← mkAppM ``Sem.Ty.arr #[t[7]!]]]
  let hs ← shapeFact facts shape
  let atArray ← mkAppM ``Sem.Tv.arrayAt_local
    #[state,p.appArg!,t[6]!,t[7]!,t[8]!,hl,← mkAppM ``Sem.Tv.ArrayFacts.stored #[view],
      ← mkAppM ``Sem.Tv.ArrayFacts.typeOk #[view],hs]
  return (view,atArray)

/-- Recover a slot from the current finite record and heap typing. Stores
keep that record's actual values, including fields other than their target.
Only this class's declarations are visited, never the method or its history. -/
def typedSlot (doc : Expr) (facts : Facts) (obj cls name : Expr) (stored? : Option Expr := none) :
    MetaM Expr := do
  let some typed := facts.heapTyped | throwError "missing declaring-class field slot"
  let o := (← inferType obj).getAppArgs
  let selected ← fixed ``Sem.fieldsOf #[doc,o[2]!]
  let decls ← reduce selected
  unless decls.isAppOfArity ``Option.some 2 do throwError "missing declaring-class field slot"
  let key ← mkAppM ``Prod.mk #[cls,name]
  let mut rest := decls.appArg!
  let mut before : Array Expr := #[]
  repeat
    rest ← reduce rest
    unless rest.isAppOfArity ``List.cons 3 do throwError "missing declaring-class field slot"
    let pair ← reduce rest.getAppArgs[1]!
    let tail := rest.getAppArgs[2]!
    unless pair.isAppOfArity ``Prod.mk 4 do throwError "invalid field declaration pair"
    let p := pair.getAppArgs
    if ← isDefEq p[2]! key then
      let field := p[3]!
      let lookup ← mkAppM ``Sem.lookup #[o[4]!,key]
      let found ← reduce lookup
      -- A record known only by its field facts: their lookup, which no heap
      -- changes.
      let (value,lookupProof) ← if found.isAppOfArity ``Option.some 2 then pure (found.appArg!,← ClassFacts.refl lookup)
        else match stored? with
          | some stored => do
            let rhs ← reduce (← inferType stored).getAppArgs[2]!
            unless rhs.isAppOfArity ``Option.some 2 do throwError "missing current record field value"
            pure (rhs.appArg!,mkExpectedPropHint stored (← mkEq lookup rhs))
          | none => throwError "missing current record field value"
      let mut member := mkAppN (mkConst ``List.mem_cons_self [Level.zero])
        #[rest.getAppArgs[0]!,pair,tail]
      for prior in before.reverse do member ← mkAppM ``List.mem_cons_of_mem #[prior,member]
      let accepted ← fixed ``Sem.Tv.typed_field_accepts
        #[doc,o[0]!,o[3]!,o[2]!,o[4]!,decls.appArg!,key,field,value,typed,
          ← fixed ``Sem.Tv.ObjectFacts.stored (o ++ #[obj]),← ClassFacts.refl selected,member,lookupProof]
      return ← fixed ``Sem.Tv.FieldFacts.mk #[doc,o[0]!,o[4]!,cls,name,field,value,lookupProof,accepted]
    before := before.push pair
    rest := tail
  throwError "unreachable field declaration"

/-- Resolve exactly the indexed declaring-class slot, or certify that slot
from the current typed record. Loads and stores use the same address. -/
def fieldAt (doc state p : Expr) (env : Option Locals) (facts : Facts) :
    MetaM (Expr × Expr × Expr) := do
  let p ← reduce p
  unless p.isAppOfArity ``Sem.Ir.Place.field 3 do throwError "not a field place"
  let a := p.getAppArgs
  let base ← reduce a[0]!
  unless base.isAppOfArity ``Sem.Ir.Place.local 1 do throwError "field base is not a local"
  let (parent,hl) ← expression doc state (mkAppN (mkConst ``Sem.Ir.Expr.load) #[base]) env facts
  let some obj := facts.objects[parent.consumeMData]? | throwError "missing raw object view"
  -- A reader's address witness may differ syntactically from its known raw
  -- address. Use its proved reference equality before capturing this node's
  -- store target or its saved parent path.
  let ownRaw ← reduce (← inferType obj).getAppArgs[1]!
  let obj ← if ownRaw.isAppOfArity ``Sem.Val.ref 1 then do
      if (← reduce ownRaw.appArg!).isAppOfArity ``Option.some 2 then
        mkAppM ``Sem.Tv.ObjectFacts.at_address #[obj]
      else pure obj
    else pure obj
  let o := (← inferType obj).getAppArgs
  let .lit (.strVal cls) ← reduce a[1]! | throwError "nonliteral declaring class"
  let .lit (.strVal name) ← reduce a[2]! | throwError "nonliteral field name"
  let slot ← match facts.fields[(o[4]!,cls,name)]? with
    | some slot => pure slot
    | none => typedSlot doc facts obj a[1]! a[2]!
  let f := (← inferType slot).getAppArgs
  let raw ← rawFor parent (← fixed ``Sem.Tv.ObjectFacts.raw (o ++ #[obj]))
  let hl ← mkEqTrans hl (← mkAppM ``congrArg #[← mkAppOptM ``Option.some #[some (mkConst ``Sem.Val)],raw])
  let selected ← fixed ``Sem.findClass #[doc,a[1]!]
  let selectedValue ← reduce selected
  unless selectedValue.isAppOfArity ``Option.some 2 do throwError "missing declaring class"
  let declaration := selectedValue.appArg!
  let members ← fixed ``Sem.Ir.Class.fields #[declaration]
  let found ← withLocalDeclD `field (mkConst ``Sem.Ir.Field) fun field => do
    let test ← mkAppM ``BEq.beq #[← fixed ``Sem.Ir.Field.name #[field],a[2]!]
    mkAppM ``List.find? #[← mkLambdaFVars #[field] test,members]
  let subclass ← fixed ``Sem.subclass #[doc,o[2]!,a[1]!]
  let resolved := mkAppN (mkConst ``Sem.Tv.objectField_local)
    #[doc,state,base.appArg!,o[3]!,o[2]!,a[1]!,a[2]!,o[4]!,declaration,f[5]!,f[6]!,hl,
      ← fixed ``Sem.Tv.ObjectFacts.stored (o ++ #[obj]),← ClassFacts.refl subclass,← ClassFacts.refl selected,
      ← ClassFacts.refl found,← fixed ``Sem.Tv.FieldFacts.stored (f ++ #[slot]),
      ← fixed ``Sem.Tv.FieldFacts.accepted (f ++ #[slot])]
  return (obj,slot,resolved)

/-- Whole-assignment field reads use the same indexed address certificate as
stores. The sealed field operation supplies descriptor widening. -/
def place (doc state p : Expr) (env : Option Locals) (facts : Facts) : MetaM (Expr × Expr) := do
  let p ← reduce p
  let term := mkAppN (mkConst ``Sem.readPlace) #[doc,state,p]
  if let some result ← supplied facts term then return result
  if p.isAppOfArity ``Sem.Ir.Place.static 3 then
    let a := p.getAppArgs
    let statics ← reduce (← mkAppM ``Sem.St.statics #[state])
    let key ← mkAppM ``Sem.FieldKey.mk a
    let lookup ← mkAppM ``Sem.lookup #[statics,key]
    let some (raw,slot) ← supplied facts lookup | throwError "static slot has no indexed value"
    let accepted ← mkAppM ``Sem.accepts #[doc,← reduce (← mkAppM ``Sem.St.heap #[state]),a[2]!,raw]
    let acceptedProof ← match facts.equations[accepted.consumeMData]? with
      | some proof => pure proof
      | none => do
        unless (← reduce accepted).isConstOf ``Bool.true do throwError "static value has no descriptor certificate"
        pure (← ClassFacts.refl accepted)
    let read ← mkAppM ``Sem.Tv.fieldRead_widen #[raw]
    let value ← reduce (← inferType read).getAppArgs[2]!.appArg!
    return (value,← mkAppM ``Sem.Tv.read_static
      #[doc,state,a[0]!,a[1]!,a[2]!,raw,value,slot,acceptedProof,read])
  unless p.isAppOfArity ``Sem.Ir.Place.field 3 do return ← successful term
  let (obj,slot,resolved) ← fieldAt doc state p env facts
  let a := p.getAppArgs
  let o := (← inferType obj).getAppArgs
  let f := (← inferType slot).getAppArgs
  let base := a[0]!
  let (value,read) ← if let some result ← supplied facts (mkApp (mkConst ``Sem.fieldRead) f[6]!) then
      pure result
    else do
      let read ← fixed ``Sem.Tv.fieldRead_widen #[f[6]!]
      pure (← reduce (← inferType read).getAppArgs[2]!.appArg!,read)
  return (value,mkAppN (mkConst ``Sem.Tv.read_field)
    #[doc,state,base,a[1]!,a[2]!,o[3]!,o[2]!,o[4]!,f[5]!,f[6]!,value,resolved,read])

def assignment (doc state e : Expr) (env : Option Locals) (facts : Facts) : MetaM (Expr × Expr) := do
  let term := mkAppN (mkConst ``Sem.evalAssign) #[doc,state,e]
  if let some result ← supplied facts term then return result
  let e ← reduce e
  if e.isAppOfArity ``Sem.Ir.Expr.load 1 then
    let p ← reduce e.appArg!
    if p.isAppOf ``Sem.Ir.Place.static ||
        (p.isAppOf ``Sem.Ir.Place.field && !facts.objects.isEmpty) then
      let (value,read) ← place doc state p env facts
      return (← mkAppM ``Prod.mk #[state,value],
        mkAppN (mkConst ``Sem.Tv.read_assign) #[doc,state,p,value,read])
  let scalar := mkAppN (mkConst ``Sem.Tv.scalarAssignment) #[e]
  if e.isAppOfArity ``Sem.Ir.Expr.alen 1 || (← reduce scalar).isConstOf ``Bool.true then
    let (v,hv) ← expression doc state e env facts
    let proof ← if e.isAppOf ``Sem.Ir.Expr.alen then
        fixed ``Sem.Tv.alen_assign #[doc,state,e.appArg!,v,hv]
      else fixed ``Sem.Tv.scalar_assign #[doc,state,e,v,← ClassFacts.refl scalar,hv]
    return (← mkAppM ``Prod.mk #[state,v],proof)
  successful term

/-- Recover only a definitionally identical result bind exposed as its
three-arm matcher. Probe only the three constructors;
throw and divergence must remain the monad's original propagation arms. -/
private def resultBind? (e : Expr) : MetaM (Option Expr) := do
  let some matcher ← matchMatcherApp? e (alsoCasesOn := true) | return none
  unless matcher.discrs.size == 1 && matcher.alts.size == 3 do return none
  let type ← inferType matcher.discrs[0]!
  unless type.isAppOfArity ``JResult 1 do return none
  let select := fun known => do
    let selected := ({matcher with discrs := #[known]} : MatcherApp).toExpr
    return ((← reduceRecMatcher? selected).getD selected).consumeMData.headBeta
  -- Refuse other failure behavior before conversion can unfold a later call.
  let propagates ← withLocalDeclD `exception (mkConst ``JExn) fun exception => do
    let known ← mkAppOptM ``JResult.throw #[some type.appArg!,some exception]
    let branch ← select known
    return branch.isAppOfArity ``JResult.throw 2 && branch.appArg!.consumeMData == exception
  unless propagates do return none
  let branch ← select (← mkAppOptM ``JResult.div #[some type.appArg!])
  unless branch.isAppOfArity ``JResult.div 1 do return none
  let next ← withLocalDeclD `value type.appArg! fun value => do
    mkLambdaFVars #[value] (← select (← mkAppM ``JResult.ok #[value]))
  -- Compare only the three-case spine at an unknown operation result. The
  -- actual operation and every continuation remain fixed and unopened.
  let identical ← withLocalDeclD `result type fun result => do
    let actual := ({matcher with discrs := #[result]} : MatcherApp).toExpr
    let some expected ← observing? (mkAppM ``Bind.bind #[result,next]) | return false
    withOptions (fun opts => opts.setBool `smartUnfolding false) <|
      withTransparency .all <| isDefEq actual expected
  unless identical do return none
  observing? (mkAppM ``Bind.bind #[matcher.discrs[0]!,next])

/-- Expose a model operation syntactically: metadata, lets and beta redexes,
and let-bound local functions. Another model definition is never unfolded. -/
partial def exposeOp (e : Expr) : MetaM Expr := do
  let e := e.consumeMData
  if e.isLet then return ← exposeOp (e.letBody!.instantiate1 e.letValue!)
  if e.getAppFn.isLambda then return ← exposeOp e.headBeta
  if e.getAppFn.isMData then return ← exposeOp (mkAppN e.getAppFn.consumeMData e.getAppArgs)
  let fn := e.getAppFn
  if fn.isFVar then
    if let some value := (← fn.fvarId!.getDecl).value? then
      if value.isLambda || value.isLet || value.isMData then
        return ← exposeOp (mkAppN value e.getAppArgs).headBeta
  if let some bound ← resultBind? e then return bound
  -- A tuple pattern over a constructed exit tuple selects its one arm.
  if let some reduced ← reduceRecMatcher? e then return ← exposeOp reduced
  return e

/-- Reassociate only the model's head bind whose operation is a bind, a
branch or an explicit result: one monad law or `ite` congruence at a time,
returning `model = result`. The continuation and other model definitions are
not opened. -/
partial def normalizeBind (model : Expr) : MetaM (Expr × Expr) := do
  let head ← exposeOp model
  unless head.isAppOfArity ``Bind.bind 6 do return (model,← ClassFacts.refl model)
  let a := head.getAppArgs
  let op ← exposeOp a[4]!
  let next := a[5]!
  let step? : Option (Expr × Expr) ← if op.isAppOfArity ``Bind.bind 6 then do
      let b := op.getAppArgs
      let eq ← mkAppM ``Sem.Tv.model_bind_assoc #[b[4]!,b[5]!,next]
      -- The inner continuation is applied to its bound value directly, so
      -- the next node sees its own head operation.
      let inner ← withLocalDeclD `bound b[2]! fun x => do
        mkLambdaFVars #[x] (mkAppN head.getAppFn (a.set! 4 (mkApp b[5]! x).headBeta))
      pure (some (mkAppN op.getAppFn (b.set! 3 a[3]! |>.set! 5 inner),eq))
    else if op.isAppOfArity ``ite 5 then do
      let b := op.getAppArgs
      let eq ← mkAppOptM ``Sem.Tv.model_bind_if #[none,none,b[1]!,b[2]!,b[3]!,b[4]!,next]
      pure (some ((← inferType eq).getAppArgs[2]!,eq))
    else if op.isAppOfArity ``JResult.ok 2 then do
      let result := (mkApp next op.appArg!).headBeta
      pure (some (result,mkExpectedPropHint (← ClassFacts.refl head) (← mkEq head result)))
    else if op.isAppOfArity ``JResult.throw 2 then do
      let result ← mkAppOptM ``JResult.throw #[some a[3]!,some op.appArg!]
      pure (some (result,mkExpectedPropHint (← ClassFacts.refl head) (← mkEq head result)))
    else if op.isAppOfArity ``JResult.div 1 then do
      let result ← mkAppOptM ``JResult.div #[some a[3]!]
      pure (some (result,mkExpectedPropHint (← ClassFacts.refl head) (← mkEq head result)))
    else pure none
  let some (result,eq) := step? | return (model,← ClassFacts.refl model)
  let eq := mkExpectedPropHint eq (← mkEq model result)
  let (final,rest) ← normalizeBind result
  return (final,← mkEqTrans eq rest)

partial def modelHead (e : Expr) : MetaM Expr := do
  let e := e.consumeMData
  -- A closed test of a loop's exit tag (a `Nat`) selects its branch by its decision.
  let tagTest := fun (c : Expr) => c.isAppOfArity ``Eq 3 && c.getAppArgs[0]!.isConstOf ``Nat
  if e.isAppOfArity ``ite 5 && tagTest e.getAppArgs[1]! && !e.getAppArgs[1]!.hasFVar &&
      !e.getAppArgs[1]!.hasMVar then
    let decision ← withTransparency .all <| whnf e.getAppArgs[2]!
    if decision.isAppOf ``Decidable.isTrue then return ← modelHead e.getAppArgs[3]!
    if decision.isAppOf ``Decidable.isFalse then return ← modelHead e.getAppArgs[4]!
  if e.isAppOf ``Bind.bind || e.isAppOf ``ite || e.isAppOf ``JResult.ok ||
      e.isAppOf ``JResult.throw || e.isAppOf ``JResult.div || e.isAppOf ``Java.arraylength ||
      e.getAppFn.constName? ∈ [some ``Java.checkIndex,some ``Java.checkNonnull,some ``Java.checkNewsize] ||
      e.getAppFn.constName? ∈ [some ``Java.getfield,some ``Java.getfieldZ,some ``Java.getfieldB,
        some ``Java.getfieldS,some ``Java.getfieldC,some ``Java.iaload,some ``Java.laload,
        some ``Java.zaload,some ``Java.baload,some ``Java.saload,some ``Java.caload,some ``Java.aaload,
        some ``Java.iastore,some ``Java.lastore,some ``Java.zastore,some ``Java.bastore,
        some ``Java.sastore,some ``Java.castore,some ``Java.putfield,some ``Java.putfieldZ,
        some ``Java.putfieldB,some ``Java.putfieldS,some ``Java.putfieldC] then
    return e
  let fn := e.getAppFn
  if fn.isFVar then
    if let some value := (← fn.fvarId!.getDecl).value? then
      return ← modelHead (mkAppN value e.getAppArgs).headBeta
  if e.isLet then return ← modelHead (e.letBody!.instantiate1 e.letValue!)
  if e.getAppFn.isLambda then return ← modelHead e.headBeta
  if let some name := e.getAppFn.constName? then
    if (Lean.Elab.PartialFixpoint.eqnInfoExt.find? (← getEnv) name).isSome then return e
  if let some bound ← resultBind? e then return bound
  if let some reduced ← reduceRecMatcher? e then return ← modelHead reduced
  if let some exposed ← unfoldDefinition? e then return ← modelHead exposed
  return e

/-- Select one consumed matcher by its indexed constructor equation.
No alternative body or method continuation is traversed. -/
private def constructorHead (facts : Facts) (term : Expr) : MetaM (Expr × Expr) := do
  let head ← exposeOp term
  let some matcher ← matchMatcherApp? head (alsoCasesOn := true) | return (term,← ClassFacts.refl term)
  for i in [:matcher.discrs.size] do
    let source := matcher.discrs[i]!
    let some same := facts.equations[source.consumeMData]? <|>
      facts.equations[(← whnfR source).consumeMData]? | continue
    let value := (← inferType same).getAppArgs[2]!
    unless (← reduce value).isAppOfArity ``Option.some 2 do continue
    if ← isDefEq source value then continue
    let replace ← withLocalDeclD `source (← inferType source) fun x => do
      mkLambdaFVars #[x] (({matcher with discrs := matcher.discrs.set! i x} : MatcherApp).toExpr)
    let next := (mkApp replace value).headBeta
    let same := mkExpectedPropHint same (← mkEq source value)
    return (next,mkExpectedPropHint (← mkCongrArg replace same) (← mkEq term next))
  return (term,← ClassFacts.refl term)

/-- Select only the head operation of a bind, carrying its continuation
unchanged. Constructor equations come from actual successful reader rows. -/
def constructorBind (facts : Facts) (model : Expr) : MetaM (Expr × Expr) := do
  let head ← exposeOp model
  unless head.isAppOfArity ``Bind.bind 6 do return (model,← ClassFacts.refl model)
  let a := head.getAppArgs
  let (operation,equality) ← constructorHead facts a[4]!
  if operation == a[4]! then return (model,← ClassFacts.refl model)
  let bind ← withLocalDeclD `operation (← inferType a[4]!) fun op =>
    mkLambdaFVars #[op] (mkAppN head.getAppFn (a.set! 4 op))
  let next := (mkApp bind operation).headBeta
  return (next,mkExpectedPropHint (← mkCongrArg bind equality) (← mkEq model next))

/-- Resolve a raw reference from its indexed view, including a literal null.
Only the view's proved raw equality can replace an opaque entry value. -/
def rawReference (facts : Facts) (v : Expr) : MetaM (Expr × Expr) := do
  let value ← reduce v
  if value.isAppOfArity ``Sem.Val.ref 1 then return (value,← ClassFacts.refl v)
  if let some proof := facts.equations[v.consumeMData]? then
    let rhs ← reduce (← inferType proof).getAppArgs[2]!
    if rhs.isAppOfArity ``Sem.Val.ref 1 then return (rhs,proof)
  -- A view kept under another key still names its own raw spelling.
  let byRaw := fun (views : Std.HashMap Expr Expr) (index : Nat) => views.toArray.findSomeM? fun (_,view) => do
    return if (← inferType view).getAppArgs[index]!.consumeMData == v.consumeMData then some view else none
  let raw ← if let some view := facts.arrays[v.consumeMData]? then
      mkAppM ``Sem.Tv.ArrayFacts.raw #[view]
    else if let some view := facts.objects[v.consumeMData]? then
      mkAppM ``Sem.Tv.ObjectFacts.raw #[view]
    else if let some view ← byRaw facts.arrays 4 then
      mkAppM ``Sem.Tv.ArrayFacts.raw #[view]
    else if let some view ← byRaw facts.objects 1 then
      mkAppM ``Sem.Tv.ObjectFacts.raw #[view]
    else throwError "reference has no raw identity view"
  let proof ← rawFor v raw
  return ((← inferType proof).getAppArgs[2]!,proof)

/-- Normalize only a null test in this branch's condition. Its arms are
carried unchanged; no traversal of their model or proof occurs. -/
def nullBranch (model : Expr) : MetaM (Expr × Expr) := do
  let head ← modelHead model
  unless head.isAppOfArity ``ite 5 do return (model,← ClassFacts.refl model)
  let a := head.getAppArgs
  let cond := a[1]!
  unless cond.isAppOfArity ``Eq 3 do return (model,← ClassFacts.refl model)
  let op := cond.getAppArgs[1]!
  let some name := op.getAppFn.constName? | return (model,← ClassFacts.refl model)
  unless name ∈ [``Java.isnull,``Java.notnull] do return (model,← ClassFacts.refl model)
  let eq ← mkAppM (Name.str name.getPrefix (name.getString! ++ "_def")) #[op.appArg!]
  let result ← reduce (← inferType eq).getAppArgs[2]!
  let replace ← withLocalDeclD `nullTest (mkConst ``Bool) fun b => do
    let cond := mkAppN cond.getAppFn (cond.getAppArgs.set! 1 b)
    let condInst ← synthInstance (← mkAppM ``Decidable #[cond])
    mkLambdaFVars #[b] (mkAppN head.getAppFn (a.set! 1 cond |>.set! 2 condInst))
  return ((mkApp replace result).headBeta,← mkAppM ``congrArg #[replace,eq])

/-- A selector arm may contain the elaborator's one successful bind before
its explicit success. Inspect that spine alone, without opening a call. -/
private def pureSuccess? (term : Expr) : MetaM (Option Expr) := do
  let head ← exposeOp term
  if head.isAppOfArity ``JResult.ok 2 then return some head
  unless head.isAppOfArity ``Bind.bind 6 do return none
  let a := head.getAppArgs
  let value ← exposeOp a[4]!
  unless value.isAppOfArity ``JResult.ok 2 do return none
  let tail ← exposeOp (mkApp a[5]! value.appArg!).headBeta
  return if tail.isAppOfArity ``JResult.ok 2 then some tail else none

/-- Normalize only a pure nullable selector. Both arms must expose `ok`
without unfolding another model function; the selected operand is read only
through its indexed equation or the generic Option identity. -/
def nullableResult (facts : Facts) (model : Expr) : MetaM (Expr × Expr) := do
  let head ← exposeOp model
  unless head.isAppOfArity ``ite 5 do return (model,← ClassFacts.refl model)
  let a := head.getAppArgs
  unless (← pureSuccess? a[3]!).isSome && (← pureSuccess? a[4]!).isSome do
    return (model,← ClassFacts.refl model)
  let condition := a[1]!
  unless condition.isAppOfArity ``Eq 3 && condition.getAppArgs[0]!.isConstOf ``Bool do
    return (model,← ClassFacts.refl model)
  let op := condition.getAppArgs[1]!
  unless op.isAppOf ``Java.isnull || op.isAppOf ``Java.notnull do return (model,← ClassFacts.refl model)
  let operand := op.appArg!
  let identity ← mkAppM (if op.isAppOf ``Java.isnull then ``Sem.Tv.model_nullable_selector
    else ``Sem.Tv.model_nullable_selector_notnull) #[operand]
  if ← isDefEq (← inferType identity).getAppArgs[1]! head then
    return ((← inferType identity).getAppArgs[2]!,mkExpectedPropHint identity
      (← mkEq model (← inferType identity).getAppArgs[2]!))
  -- Written nullable arrays keep their raw reference's nullness, even when
  -- both model values are opaque call results. Only those two indexed
  -- nullness equations are read; the selector's continuation is absent.
  if op.isAppOf ``Java.isnull then
    let some no ← pureSuccess? a[4]! | throwError "pure selector lost its successful arm"
    let after := no.appArg!
    let carrier ← reduce (← inferType after)
    if carrier.isAppOfArity ``Option 1 then
      let right ← mkAppM ``Java.isnull #[after]
      if let (some leftEq,some rightEq) :=
          (facts.equations[op.consumeMData]?,facts.equations[right.consumeMData]?) then
        if ← isDefEq (← inferType leftEq).getAppArgs[2]! (← inferType rightEq).getAppArgs[2]! then
          let same ← mkEqTrans leftEq (← mkEqSymm rightEq)
          for name in [``Sem.Tv.model_nullable_writeback,``Sem.Tv.model_nullable_argument] do
            let eq ← mkAppM name #[operand,after,same]
            let t := (← inferType eq).getAppArgs
            if ← isDefEq t[1]! head then
              return (t[2]!,mkExpectedPropHint eq (← mkEq model t[2]!))
  let (selected,selection) ← nullBranch head
  if let some result ← pureSuccess? (← reduce selected) then
    return (result,mkExpectedPropHint selection (← mkEq model result))
  let some known := facts.equations[operand.consumeMData]? | return (model,← ClassFacts.refl model)
  let eq := (← inferType known).getAppArgs
  unless ← isDefEq eq[1]! operand do return (model,← ClassFacts.refl model)
  let value ← reduce eq[2]!
  unless value.isAppOf ``Option.some || value.isAppOf ``Option.none do return (model,← ClassFacts.refl model)
  let context ← withLocalDeclD `nullableValue (← inferType operand) fun x => do
    let newOp := mkAppN op.getAppFn (op.getAppArgs.set! (op.getAppNumArgs-1) x)
    let cond := mkAppN condition.getAppFn (condition.getAppArgs.set! 1 newOp)
    let inst ← synthInstance (← mkAppM ``Decidable #[cond])
    mkLambdaFVars #[x] (mkAppN head.getAppFn (a.set! 1 cond |>.set! 2 inst))
  let changed := (mkApp context value).headBeta
  let rewritten := mkExpectedPropHint (← mkCongrArg context known) (← mkEq model changed)
  let (selected,testEq) ← nullBranch changed
  let selected ← reduce selected
  return (selected,mkExpectedPropHint (← mkEqTrans rewritten testEq) (← mkEq model selected))

/-- Consume only immediate pure nullable selectors before reassociating
binds. The actual call and the remaining computation stay fixed. -/
partial def nullableBind (facts : Facts) (model : Expr) : MetaM (Expr × Expr) := do
  let head ← exposeOp model
  -- Lean lowers a conditional do-bind to two arms sharing the same
  -- continuation. Recover that exact bind, without abstracting or opening
  -- the continuation, only when its operation is a pure nullable selector.
  if head.isAppOfArity ``ite 5 then
    let a := head.getAppArgs
    let yes ← exposeOp a[3]!
    let no ← exposeOp a[4]!
    unless yes.isAppOfArity ``Bind.bind 6 && no.isAppOfArity ``Bind.bind 6 do
      return (model,← ClassFacts.refl model)
    let y := yes.getAppArgs
    let n := no.getAppArgs
    unless y[5]! == n[5]! do return (model,← ClassFacts.refl model)
    let selector := mkAppN head.getAppFn
      (a.set! 0 (← inferType y[4]!) |>.set! 3 y[4]! |>.set! 4 n[4]!)
    let (value,selected) ← nullableResult facts selector
    unless value.isAppOfArity ``JResult.ok 2 do return (model,← ClassFacts.refl model)
    let factor ← mkEqSymm (← mkAppOptM ``Sem.Tv.model_bind_if
      #[none,none,a[1]!,a[2]!,y[4]!,n[4]!,y[5]!])
    let next := (mkApp y[5]! value.appArg!).headBeta
    let context ← withLocalDeclD `selector (← inferType selector) fun x =>
      mkLambdaFVars #[x] (mkAppN yes.getAppFn (y.set! 4 x))
    let changed := mkExpectedPropHint (← mkEqTrans factor (← mkCongrArg context selected))
      (← mkEq model next)
    let (result,rest) ← nullableBind facts next
    return (result,← mkEqTrans changed rest)
  unless head.isAppOfArity ``Bind.bind 6 do return (model,← ClassFacts.refl model)
  let a := head.getAppArgs
  let (value,selected) ← nullableResult facts a[4]!
  let value ← exposeOp value
  unless value.isAppOfArity ``JResult.ok 2 do return (model,← ClassFacts.refl model)
  let next := (mkApp a[5]! value.appArg!).headBeta
  let context ← withLocalDeclD `selector (← inferType a[4]!) fun x =>
    mkLambdaFVars #[x] (mkAppN head.getAppFn (a.set! 4 x))
  let changed := mkExpectedPropHint (← mkCongrArg context selected) (← mkEq model next)
  let (result,rest) ← nullableBind facts next
  return (result,← mkEqTrans changed rest)

def condition (doc state cond : Expr) (env : Option Locals) (facts : Facts) : MetaM (Expr × Expr) := do
  let term := mkAppN (mkConst ``Sem.evalC) #[doc,state,cond]
  if let some result ← supplied facts term then return result
  let cond ← reduce cond
  let a := cond.getAppArgs
  if cond.isAppOfArity ``Sem.Ir.Cond.nullcmp 2 then
    let (v,hv) ← expression doc state a[1]! env facts
    let (raw,he) ← rawReference facts v
    let hv ← mkEqTrans hv (← mkAppM ``congrArg #[← mkAppOptM ``Option.some #[some (mkConst ``Sem.Val)],he])
    let .lit (.strVal op) ← reduce a[0]! | throwError "nonliteral null comparison"
    let name ← match op with
      | "isnull" => pure ``Java.isnull | "notnull" => pure ``Java.notnull
      | _ => throwError "unsupported null comparison"
    let eq ← mkAppM (Name.str name.getPrefix (name.getString! ++ "_def")) #[raw.appArg!]
    let b ← reduce (← inferType eq).getAppArgs[2]!
    let hc ← mkAppM ``congrArg #[← mkAppOptM ``Option.some #[some (mkConst ``Bool)],eq]
    return (b,← mkAppM ``Sem.Tv.expr_nullcmp #[doc,state,a[0]!,a[1]!,raw.appArg!,b,hv,hc])
  if cond.isAppOfArity ``Sem.Ir.Cond.cmp 3 then
    let (left,hl) ← expression doc state a[1]! env facts
    let (right,hr) ← expression doc state a[2]! env facts
    let left ← reduce left
    let right ← reduce right
    unless left.isAppOf ``Sem.Val.int && right.isAppOf ``Sem.Val.int do
      throwError "comparison needs int carriers"
    let (value,hv) ← successful (mkAppN (mkConst ``Sem.evalCmp) #[a[0]!,left.appArg!,right.appArg!])
    return (value,← fixed ``Sem.Tv.expr_cmp
      #[doc,state,a[0]!,a[1]!,a[2]!,left.appArg!,right.appArg!,value,hl,hr,hv])
  successful term

/-- Expose a model result by equations of the operations actually at its
head. This does not unfold a recursive model or normalize its continuation
before that operation's successful value has been checked. -/
private partial def arrayCarrier (ty : Expr) : MetaM Expr := do
  for scalar in [``JInt,``JLong,``Bool,``JByte,``JShort] do
    if ← isDefEq ty (mkConst scalar) then return mkConst scalar
  let ref ← reduce ty
  unless ref.isAppOfArity ``Option 1 do return ty
  let array ← reduce ref.appArg!
  unless array.isAppOfArity ``Subtype 2 do return ty
  let list ← reduce array.getAppArgs[0]!
  unless list.isAppOfArity ``List 1 do return ty
  mkAppM ``JArrayRef #[← arrayCarrier list.appArg!]

/-- Canonicalize only this operation's carrier, array and index. Model
allocators can leave a finite dimension length in a type argument; two
definitionally equal carriers must select the same indexed read certificate. -/
def modelKey (term : Expr) : MetaM Expr := do
  let head ← modelHead term
  if head.getAppFn.constName? ∈ [some ``Java.iaload,some ``Java.laload,
      some ``Java.zaload,some ``Java.baload,some ``Java.saload,some ``Java.caload,some ``Java.aaload] then
    let mut a := head.getAppArgs
    a := a.set! (a.size-2) (← reduce a[a.size-2]!) |>.set! (a.size-1) (← reduce a.back!)
    if a[a.size-2]!.isAppOfArity ``Option.some 2 then
      a := a.set! (a.size-2) (← mkAppM ``Option.some #[a[a.size-2]!.appArg!])
    if let some literal ← getNatValue? (← reduce (← mkAppM ``BitVec.toNat #[a.back!])) then
      a := a.set! (a.size-1) (mkApp2 (mkConst ``BitVec.ofNat) (mkNatLit 32) (mkNatLit literal))
    if head.isAppOf ``Java.aaload then a := a.set! 0 (← arrayCarrier a[0]!)
    return mkAppN head.getAppFn a
  return head

/-- An array model operand that is a view's own model (a decoded record's
field model): its contents by the view's model equation. -/
def viewModel (facts : Facts) (operand reduced : Expr) : MetaM (Option Expr) := do
  for (raw,view) in facts.arrays.toArray do
    let t := (← inferType view).getAppArgs
    let model := t[5]!.consumeMData
    let transparency := if facts.fixedArrays.contains raw then TransparencyMode.default else .reducible
    if model == reduced.consumeMData || model == operand.consumeMData ||
        (← withTransparency transparency <| isDefEq model operand) then
      let modelEq := mkAppN (mkConst ``Sem.Tv.ArrayFacts.modelEq) (t.push view)
      return some (mkExpectedPropHint modelEq (← mkEq operand (← inferType modelEq).getAppArgs[2]!))
  return none

partial def modelEquation (facts : Facts) (term : Expr) : MetaM (Expr × Expr) := do
  let head ← modelHead term
  -- Reduce only the array and index operands. An emitted class projection
  -- can be definitionally the indexed array without being the same syntax.
  let head ← modelKey head
  if let some proof := facts.equations[term.consumeMData]? then
    return ((← inferType proof).getAppArgs[2]!,proof)
  if let some proof := facts.equations[head.consumeMData]? then
    return ((← inferType proof).getAppArgs[2]!,proof)
  -- A read beside a moved slot reads the array before the move.
  if head.isAppOfArity ``Java.aaload 3 then
    let a := head.getAppArgs
    let operand ← whnfR a[1]!
    if operand.isAppOfArity ``Option.some 2 then
      let written := operand.appArg!.consumeMData
      if written.isAppOfArity ``JArray.withElem 4 then
        let w := written.getAppArgs
        if let some different ← decideTrue? (← mkAppM ``Ne #[← mkAppM ``BitVec.toNat #[a[2]!],w[2]!]) then
          let beside ← mkAppM ``Sem.Tv.aaload_withElem_ne #[w[1]!,w[2]!,w[3]!,a[2]!,different]
          let beside := mkExpectedPropHint beside (← mkEq head (← inferType beside).getAppArgs[2]!)
          let (result,read) ← modelEquation facts (← inferType beside).getAppArgs[2]!
          return (result,← mkEqTrans beside read)
        -- The moved slot itself: its read-back was recorded at the move under
        -- the walk's spelling of the index; the model's index is equal to it.
        for (recorded,proof) in facts.equations.toArray do
          unless recorded.isAppOfArity ``Java.aaload 3 do continue
          let r := recorded.getAppArgs
          unless (← whnfR r[1]!).consumeMData == operand.consumeMData do continue
          unless ← isDefEq r[2]! a[2]! do continue
          let value := (← inferType proof).getAppArgs[2]!
          return (value,mkExpectedPropHint proof (← mkEq head value))
  -- A read recorded under the walk's spelling of its index (an IR literal
  -- inside an index that is not one, at a loop point's row): the same array,
  -- and an index equal to the model's.
  if let some op := head.getAppFn.constName? then
    if op ∈ [``Java.iaload,``Java.laload,``Java.zaload,``Java.baload,``Java.saload,``Java.caload,
        ``Java.aaload] then
      let a := head.getAppArgs
      for (recorded,proof) in facts.equations.toArray do
        unless recorded.getAppFn.constName? == some op do continue
        let r := recorded.getAppArgs
        unless r.size == a.size && r[r.size-2]!.consumeMData == a[a.size-2]!.consumeMData do continue
        unless ← isDefEq recorded head do continue
        let value := (← inferType proof).getAppArgs[2]!
        return (value,mkExpectedPropHint proof (← mkEq head value))
  -- A call's result row can expose the current model reference only after
  -- the call has returned. Rewrite that read operand by its indexed equality;
  -- the rest of the model continuation is never traversed here.
  if let some op := head.getAppFn.constName? then
    if op ∈ [``Java.putfield,``Java.putfieldZ,``Java.putfieldB,``Java.putfieldS,``Java.putfieldC] then
      let a := head.getAppArgs
      let proof ← mkAppM (Name.str op.getPrefix (op.getString! ++ "_def"))
        #[a[a.size-3]!,a[a.size-2]!,a.back!]
      return (← reduce (← inferType proof).getAppArgs[2]!,proof)
  if let some op := head.getAppFn.constName? then
    if op ∈ [``Java.getfield,``Java.getfieldZ,``Java.getfieldB,``Java.getfieldS,``Java.getfieldC,
        ``Java.arraylength,``Java.iaload,``Java.laload,``Java.zaload,``Java.baload,
        ``Java.saload,``Java.caload,``Java.aaload] then
      let a := head.getAppArgs
      let index := if op == ``Java.arraylength then a.size-1 else a.size-2
      -- A projected model object operand is read at its reduced spelling.
      let known ← match facts.equations[a[index]!.consumeMData]? with
        | some known => pure (some known)
        | none => do
          let reduced ← whnfR a[index]!
          match (if reduced == a[index]! then none else facts.equations[reduced.consumeMData]?) with
          | some known => pure (some (mkExpectedPropHint known
              (← mkEq a[index]! (← inferType known).getAppArgs[2]!)))
          | none => viewModel facts a[index]! reduced
      -- An equation that makes no progress gives way to a view's own model.
      let known ← match known with
        | some known => do
          if ← isDefEq (← inferType known).getAppArgs[2]! a[index]! then
            viewModel facts a[index]! (← whnfR a[index]!)
          else pure (some known)
        | none => pure none
      let known ← match known with
        | some known => pure (some known)
        | none => do
          let (value,same) ← BoundaryRows.modelOperand facts.equations a[index]!
          pure (if value == a[index]! then none else some same)
      if let some known := known then
        let value := (← inferType known).getAppArgs[2]!
        -- Definitionally equal constant contents can carry different proof
        -- fields. Try the view's exact operand in the read index before
        -- deciding that its equality makes no semantic progress.
        if !facts.fixedArrays.isEmpty && value.consumeMData != a[index]!.consumeMData then
          let rewritten ← modelKey (mkAppN head.getAppFn (a.set! index value))
          if let some read := facts.equations[rewritten.consumeMData]? then
            let operand ← withLocalDeclD `readOperand (← inferType a[index]!) fun operand =>
              mkLambdaFVars #[operand] (mkAppN head.getAppFn (a.set! index operand))
            let change ← mkAppM ``congrArg #[operand,known]
            return ((← inferType read).getAppArgs[2]!,← mkEqTrans change read)
        unless ← isDefEq value a[index]! do
          let operand ← withLocalDeclD `readOperand (← inferType a[index]!) fun operand =>
            mkLambdaFVars #[operand] (mkAppN head.getAppFn (a.set! index operand))
          let change ← mkAppM ``congrArg #[operand,known]
          let (result,read) ← modelEquation facts (mkAppN head.getAppFn (a.set! index value))
          return (result,← mkEqTrans change read)
  if head.isAppOfArity ``Java.arraylength 2 then
    -- An earlier handle of a stored array reads its length by its anchor;
    -- the value is stated as the IR's `alen` states it.
    let operand ← whnfR head.appArg!
    if operand.isAppOfArity ``Option.some 2 then
      let content := operand.appArg!
      let (anchor,change) ← if facts.lengths.contains content.consumeMData then do
          let (anchor,same) ← lengthAnchor facts content
          let change ← mkAppM ``Sem.Tv.arraylength_length #[content,anchor,same]
          pure (anchor,mkExpectedPropHint change
            (← mkEq head (← mkAppM ``Java.arraylength #[← mkAppM ``Option.some #[anchor]])))
        else pure (content,← ClassFacts.refl head)
      let proof ← mkAppM ``Java.arraylength_def #[← mkAppM ``Option.some #[anchor]]
      let value ← mkAppOptM ``JResult.ok #[some (mkConst ``JInt),
        some (mkApp2 (mkConst ``BitVec.ofNat) (mkNatLit 32) (← lengthOf anchor))]
      let proof := mkExpectedPropHint proof (← mkEq (← inferType proof).getAppArgs[1]! value)
      return (value,← mkEqTrans change proof)
    let proof ← mkAppM ``Java.arraylength_def #[head.appArg!]
    return (← reduce (← inferType proof).getAppArgs[2]!,proof)
  if let some op := head.getAppFn.constName? then
    if op ∈ [``Java.getfield,``Java.getfieldZ,``Java.getfieldB,``Java.getfieldS,``Java.getfieldC] then
      let a := head.getAppArgs
      let proof ← mkAppM (Name.str op.getPrefix (op.getString! ++ "_def")) #[a[a.size-2]!,a.back!]
      return (← reduce (← inferType proof).getAppArgs[2]!,proof)
  let (selected,selection) ← constructorHead facts head
  if selected != head then
    let (result,read) ← modelEquation facts selected
    return (result,← mkEqTrans selection read)
  if head.isAppOfArity ``Bind.bind 6 then
    let a := head.getAppArgs
    let (value,hv) ← modelEquation facts a[4]!
    let value ← reduce value
    unless value.isAppOf ``JResult.ok || value.isAppOf ``JResult.throw || value.isAppOf ``JResult.div do
      return (head,← ClassFacts.refl term)
    let bindFn ← withLocalDeclD `op (← inferType a[4]!) fun op =>
      mkLambdaFVars #[op] (mkAppN head.getAppFn (a.set! 4 op))
    let change ← mkAppM ``congrArg #[bindFn,hv]
    let next ← if value.isAppOf ``JResult.ok then
        pure (mkApp a[5]! value.appArg!).headBeta
      else pure value
    -- Only the successful bind's continuation is opened. Throw/div need no
    -- continuation and retain the result carrier of this bind.
    let next ← if value.isAppOf ``JResult.throw then
        mkAppOptM ``JResult.throw #[some a[1]!,some value.appArg!]
      else if value.isAppOf ``JResult.div then
        mkAppOptM ``JResult.div #[some a[1]!]
      else pure next
    let (result,hr) ← modelEquation facts next
    return (result,← mkEqTrans change hr)
  return (head,← ClassFacts.refl term)

/-- Advance one emitted field or element operation at its assignment. The equation
rewrites only that head operation and its successful bind. The remaining
model and the proof of the next node are left unopened. -/
def advanceRead (facts : Facts) (model value : Expr) : MetaM (Expr × Expr) := do
  let head ← modelHead model
  let bound := head.isAppOfArity ``Bind.bind 6
  let op := if bound then head.getAppArgs[4]! else head
  unless op.getAppFn.constName? ∈ [some ``Java.getfield,some ``Java.getfieldZ,
      some ``Java.getfieldB,some ``Java.getfieldS,some ``Java.getfieldC,some ``Java.iaload,some ``Java.laload,
      some ``Java.zaload,some ``Java.baload,some ``Java.saload,some ``Java.caload,some ``Java.aaload] do
    return (model,← ClassFacts.refl model)
  let (result,equality) ← modelEquation facts op
  let result ← reduce result
  let (result,equality) ← if result.isAppOfArity ``JResult.ok 2 then do
    if let some view := facts.arrays[value.consumeMData]? then
      let row ← mkAppM ``Sem.Tv.ArrayFacts.modelEq #[view]
      let eq := (← inferType row).getAppArgs
      if ← isDefEq result.appArg! eq[1]! then
        let change ← mkAppM ``congrArg #[← mkAppOptM ``JResult.ok #[some (← inferType eq[1]!)],row]
        pure (← mkAppM ``JResult.ok #[eq[2]!],← mkEqTrans equality change)
      else if ← isDefEq result.appArg! eq[2]! then pure (result,equality)
      else throwError "array model read a different reference row"
    else if let some row := facts.equations[(← whnfR result.appArg!).consumeMData]? then
      let same ← mkAppM ``congrArg #[← mkAppOptM ``JResult.ok #[some (← inferType result.appArg!)],row]
      pure (← mkAppM ``JResult.ok #[(← inferType row).getAppArgs[2]!],← mkEqTrans equality same)
    else pure (result,equality)
  else pure (result,equality)
  let label := if op.getAppFn.constName? ∈ [some ``Java.getfield,some ``Java.getfieldZ,
      some ``Java.getfieldB,some ``Java.getfieldS,some ``Java.getfieldC] then "field" else "array"
  unless result.isAppOfArity ``JResult.ok 2 do throwError "{label} model did not read a value"
  let value ← reduce value
  let (result,equality) ← if value.isAppOf ``Sem.Val.int || value.isAppOf ``Sem.Val.long then do
    let scalar := value.appArg!
    if ← isDefEq scalar result.appArg! then pure (result,equality)
    else
      let some same := facts.equations[scalar.consumeMData]?
        | throwError "{label} model read a different value"
      let type ← inferType same
      unless type.isAppOfArity ``Eq 3 && (← isDefEq type.getAppArgs[1]! scalar) &&
          (← isDefEq type.getAppArgs[2]! result.appArg!) do
        throwError "{label} model read a different value"
      let encode ← mkAppOptM ``JResult.ok #[some (← inferType scalar)]
      let change ← mkCongrArg encode (← mkEqSymm same)
      pure (← mkAppM ``JResult.ok #[scalar],← mkEqTrans equality change)
  else pure (result,equality)
  unless bound do return (result,equality)
  let a := head.getAppArgs
  let binder := mkLambda `fieldResult .default (← inferType op)
    (mkAppN head.getAppFn (a.set! 4 (mkBVar 0)))
  let next := (mkApp a[5]! result.appArg!).headBeta
  return (next,← mkAppM ``congrArg #[binder,equality])

end AchatesProof.Tv.ReferenceEval
