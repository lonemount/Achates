import AchatesProof.Tv.ClassFacts
import AchatesProof.Tv.ValueGraph
import AchatesProof.Tv.ClosedTree
import AchatesProof.Tv.Readiness
import AchatesProof.Tv.ImmutableReader
import Lean

/-! Reify only the finite achates_node reader. Every reified decoder is
checked against the actual Abs instance before its tag observation is used.
No method body or continuation is included in these certificates. -/
namespace AchatesProof.Tv.NodeReader
open Lean Meta

private def reduce (e : Expr) : MetaM Expr := ClassFacts.value e

/-- Canonicalize only the two kernel product projections in a consumed
model expression. This reads its syntax without unfolding any definition. -/
private partial def productProjections (term : Expr) : Expr :=
  term.replace fun e =>
    if e.isAppOfArity ``Prod.fst 3 then
      some (mkProj ``Prod 0 (productProjections e.appArg!))
    else if e.isAppOfArity ``Prod.snd 3 then
      some (mkProj ``Prod 1 (productProjections e.appArg!))
    else none

/-- Match a consumed model in either product-projection spelling. Ordinary
key-filtered definitional abstraction still handles every actual match. -/
def abstractModel (term source : Expr) : MetaM Expr :=
  kabstract (productProjections term) (productProjections source)

private def reflAt (left right : Expr) : MetaM Expr := do
  if ClassFacts.containsMetadata left && !left.hasFVar && !right.hasFVar then
    let (value,proof) ← ClassFacts.equation left
    let (expected,checked) ← ClassFacts.equation right
    unless ← isDefEq value expected do throwError "class metadata disagrees"
    return ← mkEqTrans proof (← mkEqSymm checked)
  -- Smart unfolding leaves sparse matchers with unknown discriminants
  -- opaque. Kernel conversion unfolds them; use that same reduction here.
  unless ← withOptions (fun opts => opts.setBool `smartUnfolding false) <|
      withTransparency .all <| isDefEq left right do
    throwError "closed-tree reader differs from the library shape"
  return mkExpectedPropHint (← ClassFacts.refl left) (← mkEq left right)

/-- Align just a Boolean observation with the model's guard. The arms and
their continuations are never part of this conversion. -/
def alignCondition (value proof guard : Expr) : MetaM (Expr × Expr) := do
  unless guard.isAppOfArity ``Eq 3 && guard.getAppArgs[0]!.isConstOf ``Bool &&
      guard.getAppArgs[2]!.isConstOf ``Bool.true do return (value,proof)
  let expected := guard.getAppArgs[1]!
  if ← isDefEq value expected then return (value,proof)
  unless ← withOptions (fun opts => opts.setBool `smartUnfolding false) <|
      withTransparency .all <| isDefEq value expected do return (value,proof)
  let same := mkExpectedPropHint (← ClassFacts.refl value) (← mkEq value expected)
  let someFn ← mkAppOptM ``Option.some #[some (mkConst ``Bool)]
  return (expected,← mkEqTrans proof (← mkCongrArg someFn same))

structure Reader where
  carrier : Expr
  node : Expr
  names : Array String
  constructors : Array Name
  payloads : Array Expr
  tag : Expr

/-- The node's ordinary inductive has no parameters or indices and one
payload per constructor. Its class names come from the same Abs descriptor.
The later decoder equality checks their association, including their order. -/
def inspect? (carrier inst : Expr) : MetaM (Option Reader) := do
  let carrier ← whnfR carrier
  unless carrier.isAppOfArity ``Option 1 do return none
  let node := carrier.appArg!
  let .const name levels := node | return none
  let .inductInfo info ← getConstInfo name | return none
  if info.numParams != 0 || info.numIndices != 0 || info.isRec then return none
  let descr ← mkAppOptM ``Sem.Abs.descr #[some carrier,some inst]
  let shapes ← reduce (← mkAppM ``Sem.Descr.shapes #[descr])
  unless shapes.isAppOfArity ``List.cons 3 do return none
  let shape ← reduce shapes.getAppArgs[1]!
  unless shape.isAppOfArity ``Sem.Shape.node 2 do return none
  let mut names := #[]
  let mut rest := shape.appArg!
  repeat
    rest ← reduce rest
    if rest.isAppOf ``List.nil then break
    unless rest.isAppOfArity ``List.cons 3 do throwError "closed-tree variant names are not a literal list"
    let .lit (.strVal cls) ← reduce rest.getAppArgs[1]! | throwError "closed-tree variant name is not literal"
    names := names.push cls
    rest := rest.getAppArgs[2]!
  unless info.ctors.length == names.size do throwError "closed-tree reader has a different variant count"
  let mut payloads := #[]
  let mut alternatives := #[]
  for ctor in info.ctors, cls in names do
    let c ← getConstInfoCtor ctor
    unless c.numFields == 1 do throwError "closed-tree constructor has a different payload shape"
    let (ty,alt) ← forallTelescope c.type fun fields _ => do
      unless fields.size == 1 do throwError "closed-tree constructor has extra binders"
      return (← inferType fields[0]!,← mkLambdaFVars fields (mkStrLit cls))
    payloads := payloads.push ty
    alternatives := alternatives.push alt
  let classify ← withLocalDeclD `variant node fun variant => do
    let motive ← mkLambdaFVars #[variant] (mkConst ``String)
    mkLambdaFVars #[variant] (mkAppN (mkConst (name ++ `casesOn) (.one :: levels))
      (#[motive,variant] ++ alternatives))
  let tag ← withLocalDeclD `model carrier fun model => do
    mkLambdaFVars #[model] (← mkAppM ``Option.map #[classify,model])
  return some {carrier,node,names,constructors := info.ctors.toArray,payloads,tag}

private def decoder (reader : Reader) (doc heap raw : Expr) : MetaM (Expr × Expr) := do
  withLocalDeclD `actual (mkConst ``String) fun actual => do
    let mut tail ← mkAppOptM ``Option.none #[some reader.carrier]
    let mut law ← withLocalDeclD `model reader.carrier fun model => do
      withLocalDeclD `row (← mkEq tail (← mkAppM ``Option.some #[model])) fun row => do
        mkLambdaFVars #[model,row] (← mkAppM ``Sem.Tv.node_tag_none #[reader.tag,actual,model,row])
    for i in (List.range reader.names.size).reverse do
      let cls := mkStrLit reader.names[i]!
      let payloadType ← mkAppM ``Option #[reader.payloads[i]!]
      let source ← mkAppOptM ``Sem.Abs.abs #[some payloadType,none,some doc,some heap,some raw]
      let inject := mkConst reader.constructors[i]!
      let left ← mkAppM ``Sem.Tv.nodeBranch #[source,inject]
      let branchLaw ← withLocalDeclD `payload reader.payloads[i]! fun payload => do
        let built ← mkAppM ``Option.some #[mkApp inject payload]
        mkLambdaFVars #[payload] (← reflAt (mkApp reader.tag built) (← mkAppM ``Option.some #[cls]))
      let leftLaw ← withLocalDeclD `model reader.carrier fun model => do
        withLocalDeclD `row (← mkEq left (← mkAppM ``Option.some #[model])) fun row => do
          mkLambdaFVars #[model,row] (← mkAppM ``Sem.Tv.nodeBranch_tag
            #[source,inject,reader.tag,cls,branchLaw,model,row])
      let test ← mkAppM ``BEq.beq #[actual,cls]
      let next ← mkAppM ``ite #[← mkEq test (mkConst ``Bool.true),left,tail]
      let nextLaw ← withLocalDeclD `model reader.carrier fun model => do
        withLocalDeclD `row (← mkEq next (← mkAppM ``Option.some #[model])) fun row => do
          mkLambdaFVars #[model,row] (← mkAppM ``Sem.Tv.node_tag_if
            #[actual,cls,left,tail,reader.tag,leftLaw,law,model,row])
      tail := next
      law := nextLaw
    return (← mkLambdaFVars #[actual] tail,← mkLambdaFVars #[actual] law)

/-- A node's payloads are read by the actual variant instances. A tag alone
cannot supply this law: every child must carry its full abstraction frame. -/
def frame (reader : Reader) (inst : Expr) (children : Array Expr) : MetaM Expr := do
  let expected ← mkAppOptM ``Sem.Tv.AbsFrame #[some reader.carrier,some inst]
  forallTelescopeReducing expected fun a _ => do
    let doc := a[0]!
    let heap := a[1]!
    let after := a[2]!
    let raw := a[3]!
    let hf := a[4]!
    let (beforeDecode,_) ← decoder reader doc heap raw
    let (afterDecode,_) ← decoder reader doc after raw
    let same ← withLocalDeclD `actual (mkConst ``String) fun actual => do
      let mut before ← mkAppOptM ``Option.none #[some reader.carrier]
      let mut afterRow := before
      let mut proof ← ClassFacts.refl before
      for i in (List.range reader.names.size).reverse do
        let payload ← mkAppM ``Option #[reader.payloads[i]!]
        let source ← mkAppOptM ``Sem.Abs.abs #[some payload,none,some doc,some heap,some raw]
        let newSource ← mkAppOptM ``Sem.Abs.abs #[some payload,none,some doc,some after,some raw]
        let child := mkAppN children[i]! #[doc,heap,after,raw,hf]
        let sameSource ← mkAppM ``And.left #[child]
        let branch ← withLocalDeclD `source (← inferType source) fun x => do
          mkLambdaFVars #[x] (← mkAppM ``Sem.Tv.nodeBranch #[x,mkConst reader.constructors[i]!])
        let oldBranch := mkApp branch source
        let newBranch := mkApp branch newSource
        let branchEq ← mkCongrArg branch sameSource
        let test ← mkEq (← mkAppM ``BEq.beq #[actual,mkStrLit reader.names[i]!]) (mkConst ``Bool.true)
        let left ← withLocalDeclD `left (← inferType oldBranch) fun left => do
          mkLambdaFVars #[left] (← mkAppM ``ite #[test,left,afterRow])
        let right ← withLocalDeclD `right (← inferType before) fun right => do
          mkLambdaFVars #[right] (← mkAppM ``ite #[test,oldBranch,right])
        proof ← mkEqTrans (← mkCongrArg left branchEq) (← mkCongrArg right proof)
        before ← mkAppM ``ite #[test,oldBranch,before]
        afterRow ← mkAppM ``ite #[test,newBranch,afterRow]
      let target ← mkEq (mkApp afterDecode actual) (mkApp beforeDecode actual)
      return ← mkLambdaFVars #[actual] (mkExpectedPropHint proof target)
    let framed ← mkAppM ``Sem.Tv.nodeRead_frame #[heap,after,raw,beforeDecode,afterDecode,hf,same]
    let mut proofs := #[]
    for projection in [``Sem.Abs.abs,``Sem.Abs.ctorAbs] do
      let before ← mkAppOptM projection #[some reader.carrier,some inst,some doc,some heap,some raw]
      let next ← mkAppOptM projection #[some reader.carrier,some inst,some doc,some after,some raw]
      let newRead ← mkAppM ``Sem.Tv.nodeRead #[after,raw,afterDecode]
      let oldRead ← mkAppM ``Sem.Tv.nodeRead #[heap,raw,beforeDecode]
      proofs := proofs.push (← mkEqTrans (← reflAt next newRead)
        (← mkEqTrans framed (← mkEqSymm (← reflAt before oldRead))))
    mkLambdaFVars a (← mkAppM ``And.intro proofs)

/-- A node's readiness follows from every actual variant reader. This
certificate mentions no model body, heap walk or method continuation. -/
def ready (reader : Reader) (doc inst : Expr) (children : Array Expr) : MetaM Expr := do
  let type ← mkAppOptM ``Sem.Tv.ReaderReady #[some doc,some reader.carrier,some inst]
  forallTelescopeReducing type fun a _ => do
    let heap := a[0]!
    let raw := a[1]!
    let model := a[2]!
    let typed := a[3]!
    let (decode,law) ← withLocalDeclD `actual (mkConst ``String) fun actual => do
      let mut tail ← mkAppOptM ``Option.none #[some reader.carrier]
      let mut law ← withLocalDeclD `model reader.carrier fun m => do
        withLocalDeclD `row (← mkEq tail (← mkAppM ``Option.some #[m])) fun row => do
          mkLambdaFVars #[m,row] (← mkAppM ``Sem.Tv.node_ready_none #[doc,heap,raw,m,row])
      for i in (List.range reader.names.size).reverse do
        let cls := mkStrLit reader.names[i]!
        let source ← mkAppOptM ``Sem.Abs.abs
          #[some (← mkAppM ``Option #[reader.payloads[i]!]),none,some doc,some heap,some raw]
        let inject := mkConst reader.constructors[i]!
        let left ← mkAppM ``Sem.Tv.nodeBranch #[source,inject]
        let leftLaw ← withLocalDeclD `model reader.carrier fun m => do
          withLocalDeclD `row (← mkEq left (← mkAppM ``Option.some #[m])) fun row => do
            mkLambdaFVars #[m,row] (← mkAppM ``Sem.Tv.nodeBranch_ready
              #[doc,heap,raw,inject,children[i]!,typed,m,row])
        let test ← mkAppM ``BEq.beq #[actual,cls]
        let next ← mkAppM ``ite #[← mkEq test (mkConst ``Bool.true),left,tail]
        let nextLaw ← withLocalDeclD `model reader.carrier fun m => do
          withLocalDeclD `row (← mkEq next (← mkAppM ``Option.some #[m])) fun row => do
            mkLambdaFVars #[m,row] (← mkAppM ``Sem.Tv.node_ready_if
              #[doc,heap,raw,test,left,tail,leftLaw,law,m,row])
        tail := next
        law := nextLaw
      return (← mkLambdaFVars #[actual] tail,← mkLambdaFVars #[actual] law)
    let ordinary ← mkAppOptM ``Sem.Abs.abs
      #[some reader.carrier,some inst,some doc,some heap,some raw]
    let reified ← mkAppM ``Sem.Tv.nodeRead #[heap,raw,decode]
    let same ← reflAt ordinary reified
    let proof ← mkAppM ``Sem.Tv.nodeRead_ready
      #[doc,heap,raw,decode,law,model,← mkEqTrans (← mkEqSymm same) a[4]!]
    mkLambdaFVars a proof

/-! The same finite decoder supplies immutable reach only when every
actual payload reader proves the corresponding property. -/
def immutable (reader : Reader) (doc inst : Expr) (children : Array Expr) : MetaM Expr := do
  -- Stop before unfolding ImmutableReach into its own reachability binders.
  let type ← mkAppOptM ``Sem.Tv.ReaderImmutable #[some doc,some reader.carrier,some inst]
  forallBoundedTelescope type (some 5) (fun a _ => do
    let heap := a[0]!
    let raw := a[1]!
    let model := a[2]!
    let typed := a[3]!
    let (decode,law) ← withLocalDeclD `actual (mkConst ``String) fun actual => do
      let mut tail ← mkAppOptM ``Option.none #[some reader.carrier]
      let mut law ← withLocalDeclD `model reader.carrier fun m => do
        withLocalDeclD `row (← mkEq tail (← mkAppM ``Option.some #[m])) fun row => do
          mkLambdaFVars #[m,row] (← mkAppM ``Sem.Tv.node_immutable_none #[doc,heap,raw,m,row])
      for i in (List.range reader.names.size).reverse do
        let cls := mkStrLit reader.names[i]!
        let source ← mkAppOptM ``Sem.Abs.abs
          #[some (← mkAppM ``Option #[reader.payloads[i]!]),none,some doc,some heap,some raw]
        let inject := mkConst reader.constructors[i]!
        let left ← mkAppM ``Sem.Tv.nodeBranch #[source,inject]
        let leftLaw ← withLocalDeclD `model reader.carrier fun m => do
          withLocalDeclD `row (← mkEq left (← mkAppM ``Option.some #[m])) fun row => do
            mkLambdaFVars #[m,row] (← mkAppM ``Sem.Tv.nodeBranch_immutable
              #[doc,heap,raw,inject,children[i]!,typed,m,row])
        let test ← mkAppM ``BEq.beq #[actual,cls]
        let next ← mkAppM ``ite #[← mkEq test (mkConst ``Bool.true),left,tail]
        let nextLaw ← withLocalDeclD `model reader.carrier fun m => do
          withLocalDeclD `row (← mkEq next (← mkAppM ``Option.some #[m])) fun row => do
            mkLambdaFVars #[m,row] (← mkAppM ``Sem.Tv.node_immutable_if
              #[doc,heap,raw,test,left,tail,leftLaw,law,m,row])
        tail := next
        law := nextLaw
      return (← mkLambdaFVars #[actual] tail,← mkLambdaFVars #[actual] law)
    let ordinary ← mkAppOptM ``Sem.Abs.abs
      #[some reader.carrier,some inst,some doc,some heap,some raw]
    let reified ← mkAppM ``Sem.Tv.nodeRead #[heap,raw,decode]
    let same ← reflAt ordinary reified
    let proof ← mkAppM ``Sem.Tv.nodeRead_immutable
      #[doc,heap,raw,decode,law,model,← mkEqTrans (← mkEqSymm same) a[4]!]
    mkLambdaFVars a proof) (whnfType := true)

/-- Select a node's variant only from its actual current object record.
The selected payload still has to be read through its own library instance. -/
def atObject (reader : Reader) (inst doc heap raw ctor view : Expr) : MetaM (Expr × Expr) := do
  let (decode,_) ← decoder reader doc heap raw
  let ordinary ← mkAppOptM ``Sem.Abs.abs
    #[some reader.carrier,some inst,some doc,some heap,some raw]
  let receiver ← mkAppOptM ``Sem.Abs.ctorAbs
    #[some reader.carrier,some inst,some doc,some heap,some raw]
  let row ← mkAppM ``ite #[← mkEq ctor (mkConst ``Bool.true),receiver,ordinary]
  let reified ← mkAppM ``Sem.Tv.nodeRead #[heap,raw,decode]
  let same ← reflAt row reified
  let v := (← inferType view).getAppArgs
  let .lit (.strVal actual) ← reduce v[2]! | throwError "node injection needs its literal stored class"
  let some i := reader.names.findIdx? (· == actual) | throwError "stored class is not a node variant"
  let source ← mkAppOptM ``Sem.Abs.abs
    #[some (← mkAppM ``Option #[reader.payloads[i]!]),none,some doc,some heap,some raw]
  let branch ← mkAppM ``Sem.Tv.nodeBranch #[source,mkConst reader.constructors[i]!]
  let selected ← mkAppM ``Sem.Tv.nodeRead_object #[heap,raw,v[2]!,v[3]!,v[4]!,decode,view]
  return (branch,← mkEqTrans same (← mkEqTrans selected (← reflAt (mkApp decode v[2]!) branch)))

/-- A tag observation of this exact successful boundary row. -/
def tagged (reader : Reader) (row : Expr) : MetaM Expr := do
  let eq := (← inferType row).getAppArgs
  let a := eq[1]!.getAppArgs
  let doc := a[2]!
  let heap := a[3]!
  let raw := a[5]!
  let model := (← reduce eq[2]!).appArg!
  let (decode,law) ← decoder reader doc heap raw
  let readTag ← withLocalDeclD `model reader.carrier fun model => do
    let ordinary ← mkAppOptM ``Sem.Abs.abs #[some a[0]!,some a[1]!,some doc,some heap,some raw]
    let receiver ← mkAppOptM ``Sem.Abs.ctorAbs #[some a[0]!,some a[1]!,some doc,some heap,some raw]
    let read ← mkAppM ``ite #[← mkEq a[6]! (mkConst ``Bool.true),receiver,ordinary]
    let reified ← mkAppM ``Sem.Tv.nodeRead #[heap,raw,decode]
    let same ← reflAt read reified
    withLocalDeclD `row (← mkEq read (← mkAppM ``Option.some #[model])) fun row => do
      mkLambdaFVars #[model,row] (← mkAppM ``Sem.Tv.nodeRead_tagged #[heap,raw,decode,reader.tag,law,model,← mkEqTrans (← mkEqSymm same) row])
  let nullTag ← withLocalDeclD `model reader.carrier fun model => do
    let nul ← mkAppOptM ``Sem.Abs.nul #[some a[0]!,some a[1]!]
    withLocalDeclD `row (← mkEq nul (← mkAppM ``Option.some #[model])) fun row => do
      let none ← mkAppOptM ``Option.none #[some reader.node]
      let empty ← mkAppOptM ``Option.none #[some (mkConst ``String)]
      mkLambdaFVars #[model,row] (← mkAppM ``Sem.Tv.node_null_tag
        #[reader.tag,← reflAt (mkApp reader.tag none) empty,model,row])
  mkAppM ``Sem.Tv.abstract_tagged #[doc,heap,raw,a[4]!,a[6]!,reader.tag,nullTag,readTag,model,row]

/-- Recover exactly the library observation carried by this tag. -/
private def taggedModel (view : Expr) : MetaM (Reader × Expr) := do
  let tag := (← inferType view).getAppArgs[2]!
  let mapped := tag.consumeMData.headBeta
  unless mapped.isAppOfArity ``Option.map 4 do throwError "tag has no library node model"
  let model := mapped.appArg!
  let carrier ← reduce (← inferType model)
  let inst ← synthInstance (← mkAppM ``Sem.Abs #[carrier])
  let some reader ← inspect? carrier inst | throwError "tag has no library node carrier"
  let _ ← reflAt tag (mkApp reader.tag model)
  return (reader,model)

def modelKey (view : Expr) : MetaM Expr := do
  return (← taggedModel view).2.consumeMData

def sourceCarrier (view : Expr) : MetaM Expr := do
  return (← reduce (← taggedModel view).1.carrier).consumeMData

/-- A finite set of still possible model arms. The proof refers only to
the source model, so heap updates cannot change its meaning. -/
structure Restriction where
  possible : Array Bool
  predicate : Expr
  proof : Expr

private def boolFunction (reader : Reader) (possible : Array Bool) : MetaM Expr := do
  let mut alternatives := #[]
  for payload in reader.payloads, i in [:reader.payloads.size] do
    alternatives := alternatives.push (← withLocalDeclD `payload payload fun p =>
      mkLambdaFVars #[p] (mkConst (if possible[i+1]! then ``Bool.true else ``Bool.false)))
  let someCase ← withLocalDeclD `variant reader.node fun variant => do
    let motive ← mkLambdaFVars #[variant] (mkConst ``Bool)
    mkLambdaFVars #[variant] (mkAppN (mkConst (reader.node.constName! ++ `casesOn) [.one])
      (#[motive,variant] ++ alternatives))
  withLocalDeclD `model reader.carrier fun model => do
    let motive ← mkLambdaFVars #[model] (mkConst ``Bool)
    mkLambdaFVars #[model] (mkAppN (mkConst ``Option.casesOn [.one,.zero])
      #[reader.node,motive,model,mkConst (if possible[0]! then ``Bool.true else ``Bool.false),someCase])

/-- These case splits occur only in a finite reader certificate, never over
a method's state, continuation, or accumulated local context. -/
private def modelCases (goal : MVarId) (model : Expr)
    (close : MVarId → Nat → Array Expr → (Expr → Expr) → MetaM Unit) : MetaM Unit := do
  for branch in ← goal.cases model.fvarId! do
    if branch.ctorName == some ``Option.none then close branch.mvarId 0 #[] branch.subst.apply
    else
      for variant in ← branch.mvarId.cases branch.fields[0]!.fvarId! do
        let some ctor := variant.ctorName | throwError "closed-tree arm has no constructor"
        let info ← getConstInfoCtor ctor
        close variant.mvarId (info.cidx+1) variant.fields (fun e => variant.subst.apply (branch.subst.apply e))

/-- A disallowed finite arm uses only its own checked mask equation.
No unrelated caller hypothesis is searched or reduced. -/
private def disallowed (goal : MVarId) (allowed : Expr) : MetaM Unit := do
  let impossible ← withOptions (fun opts => opts.setBool `smartUnfolding false) <|
    withTransparency .all <| mkAppM ``Bool.false_ne_true #[allowed]
  goal.assign (← mkAppOptM ``False.elim #[some (← goal.getType),some impossible])

/-- The finite nonnull mask of a successful strict source row. This is a
reader certificate; no method context or continuation is split. -/
def strictRestriction (view row : Expr) : MetaM Restriction := do
  let (reader,model) ← taggedModel view
  let a := (← inferType row).getAppArgs[1]!.getAppArgs
  unless (← reduce a[4]!).isConstOf ``Bool.false do
    throwError "node conversion needs a strict successful source row"
  let classify ← withLocalDeclD `variant reader.node fun variant => do
    let tag ← reduce (mkApp reader.tag (← mkAppM ``Option.some #[variant]))
    unless tag.isAppOfArity ``Option.some 2 do throwError "node reader has no nonnull classifier"
    mkLambdaFVars #[variant] tag.appArg!
  let nonnull ← mkAppM ``Sem.Tv.Tagged.strict_model_nonnull
    #[a[2]!,a[3]!,a[5]!,a[6]!,model,classify,view,row]
  let possible := (Array.replicate (reader.names.size+1) true).set! 0 false
  let predicate ← boolFunction reader possible
  let build := withLocalDeclD `model reader.carrier fun m => do
    let empty ← mkAppOptM ``Option.none #[some reader.node]
    withLocalDeclD `nonnull (mkNot (← mkEq m empty)) fun nonnull => do
      let goal ← mkFreshExprMVar (← mkEq (mkApp predicate m) (mkConst ``Bool.true))
      modelCases goal.mvarId! m fun g i _ subst => g.withContext do
        if i == 0 then
          let impossible := mkApp (subst nonnull) (← ClassFacts.refl empty)
          g.assign (← mkFalseElim (← g.getType) impossible)
        else g.assign (← reflAt (mkConst ``Bool.true) (mkConst ``Bool.true))
      mkLambdaFVars #[m,nonnull] (← instantiateMVars goal)
  let law ← if #[reader.carrier,predicate].all (fun e => !e.hasFVar) then
      withLCtx {} #[] build else build
  return {possible,predicate,proof := mkAppN law #[model,nonnull]}

/-- Refine the possible arms using this exact ordered branch observation.
Unknown or payload-dependent guards remain unsupported. -/
def restrict? (view condition branch : Expr) (previous : Option Restriction) : MetaM (Option Restriction) := do
  let (reader,source) ← taggedModel view
  let condition ← reduce condition
  let owner := match condition.getAppFn with
    | .proj _ _ holder => holder.getAppFn.constName?
    | fn => fn.constName?
  let operation := [``Java.icmpeq,``Java.icmpne,``Java.icmplt,``Java.icmple,``Java.icmpgt,``Java.icmpge].find?
    (fun name => owner.any (name.isPrefixOf ·))
  let (condition,branch) ← if let some name := operation then do
    let equation ← mkAppM (name.getPrefix ++ Name.mkSimple (name.getString! ++ "_def")) condition.getAppArgs
    pure ((← inferType equation).getAppArgs[2]!,← mkEqTrans (← mkEqSymm equation) branch)
    else pure (condition,branch)
  let function := mkLambda `model .default reader.carrier (← abstractModel condition source)
  if function.hasFVar then return none
  let truth := (← inferType branch).getAppArgs[2]!
  let expected ← reduce truth
  unless expected.isConstOf ``Bool.true || expected.isConstOf ``Bool.false do return none
  let mut possible := previous.map (·.possible) |>.getD (Array.replicate (reader.names.size+1) true)
  let empty ← mkAppOptM ``Option.none #[some reader.node]
  for i in [:possible.size] do
    let value ← if i == 0 then pure empty else
      withLocalDeclD `payload reader.payloads[i-1]! fun payload =>
        mkAppM ``Option.some #[mkApp (mkConst reader.constructors[i-1]!) payload]
    let observed ← reduce (mkApp function value)
    unless observed.isConstOf ``Bool.true || observed.isConstOf ``Bool.false do return none
    possible := possible.set! i (possible[i]! && observed == expected)
  let predicate ← boolFunction reader possible
  let before ← match previous with
    | some old => pure old.predicate
    | none => withLocalDeclD `model reader.carrier fun m => mkLambdaFVars #[m] (mkConst ``Bool.true)
  let build := withLocalDeclD `model reader.carrier fun m => do
    withLocalDeclD `before (← mkEq (mkApp before m) (mkConst ``Bool.true)) fun old => do
      withLocalDeclD `branch (← mkEq (mkApp function m) expected) fun h => do
        let goal ← mkFreshExprMVar (← mkEq (mkApp predicate m) (mkConst ``Bool.true))
        modelCases goal.mvarId! m fun g _ _ _ => g.withContext do
          withOptions (fun opts => opts.setBool `smartUnfolding false) <| withTransparency .all do
            try g.refl catch _ => g.contradiction
        mkLambdaFVars #[m,old,h] (← instantiateMVars goal)
  let law ← if #[reader.carrier,before,function,predicate,expected].all (fun e => !e.hasFVar) then
      withLCtx {} #[] build else build
  let old ← match previous with
    | some old => pure old.proof
    | none => pure (mkExpectedPropHint (← ClassFacts.refl (mkConst ``Bool.true))
        (← mkEq (mkApp before source) (mkConst ``Bool.true)))
  return some {possible,predicate,proof := mkAppN law #[source,old,branch]}

/-- Transport only a finite variant mask between two successful readers at
the same actual tag. This asserts nothing about equality of their payloads. -/
def restrictionAt (before after : Expr) (restriction : Restriction) : MetaM Restriction := do
  let (reader,old) ← taggedModel before
  let (nextReader,next) ← taggedModel after
  unless ← isDefEq reader.carrier nextReader.carrier do throwError "node masks use different carriers"
  if old.consumeMData == next.consumeMData then return restriction
  let same ← mkAppM ``Sem.Tv.Tagged.unique #[before,after]
  let build : MetaM Expr := withLocalDeclD `old reader.carrier fun old => do
    withLocalDeclD `next reader.carrier fun next => do
      withLocalDeclD `same (← mkEq (mkApp reader.tag old) (mkApp reader.tag next)) fun same => do
        withLocalDeclD `allowed (← mkEq (mkApp restriction.predicate old) (mkConst ``Bool.true)) fun allowed => do
          let goal ← mkFreshExprMVar (← mkEq (mkApp restriction.predicate next) (mkConst ``Bool.true))
          modelCases goal.mvarId! old fun g i _ substOld => g.withContext do
            modelCases g next fun g j _ substNext => g.withContext do
              withOptions (fun opts => opts.setBool `smartUnfolding false) <| withTransparency .all do
                if i == j then
                  try g.refl catch _ => g.contradiction
                else
                  let same := substNext (substOld same)
                  let a := (← inferType same).getAppArgs
                  let closedTag := fun term => do
                    let term ← reduce term
                    if term.isAppOfArity ``Option.some 2 then
                      mkAppM ``Option.some #[← reduce term.appArg!]
                    else pure term
                  let proposition ← mkEq (← closedTag a[1]!) (← closedTag a[2]!)
                  unless !proposition.hasFVar do throwError "node tags are not literal observations"
                  let negative := mkNot proposition
                  let decision ← reduce (← mkDecide negative)
                  unless decision.isConstOf ``Bool.true do throwError "node variants have indistinguishable tags"
                  let impossible := mkApp (← mkDecideProof negative) (mkExpectedPropHint same proposition)
                  g.assign (← mkFalseElim (← g.getType) impossible)
          mkLambdaFVars #[old,next,same,allowed] (← instantiateMVars goal)
  unless #[reader.carrier,reader.tag,restriction.predicate].all (fun e => !e.hasFVar) do
    throwError "node mask is not a finite library observation"
  let law ← withLCtx {} #[] build
  return {restriction with proof := mkAppN law #[old,next,same,restriction.proof]}

/-- An empty finite mask is impossible even when its matcher is stuck on
an unknown model value. The contradiction is checked once by variant cases. -/
def impossible? (view : Expr) (restriction : Restriction) : MetaM (Option Expr) := do
  if restriction.possible.any id then return none
  let (reader,source) ← taggedModel view
  unless #[reader.carrier,restriction.predicate].all (fun e => !e.hasFVar) do return none
  let law ← withLCtx {} #[] <| withLocalDeclD `source reader.carrier fun source => do
    withLocalDeclD `allowed (← mkEq (mkApp restriction.predicate source) (mkConst ``Bool.true)) fun allowed => do
      let goal ← mkFreshExprMVar (mkConst ``False)
      modelCases goal.mvarId! source fun g _ _ subst => g.withContext do
        disallowed g (subst allowed)
      mkLambdaFVars #[source,allowed] (← instantiateMVars goal)
  return some (mkAppN law #[source,restriction.proof])

/-- Restate the consumed projection at another successful model row. It is
only a requested term: `narrow` must still prove its actual payload row. -/
def projectionAt (before after model : Expr) : MetaM (Option Expr) := do
  let (reader,source) ← taggedModel before
  let (target,next) ← taggedModel after
  unless ← isDefEq reader.carrier target.carrier do return none
  let body ← abstractModel model source
  unless body.hasLooseBVar 0 do return none
  return some (mkApp (mkLambda `source .default reader.carrier body) next).headBeta

/-- A narrowed snapshot's null check uses just its finite variant mask.
It does not read, or claim to preserve, the snapshot's payload at this heap. -/
def projectionNonnull? (view model : Expr) (restriction : Restriction) : MetaM (Option Expr) := do
  let (reader,source) ← taggedModel view
  let body ← abstractModel model source
  unless body.hasLooseBVar 0 do return none
  let project := mkLambda `source .default reader.carrier body
  let build : MetaM Expr := withLocalDeclD `source reader.carrier fun source => do
    withLocalDeclD `allowed (← mkEq (mkApp restriction.predicate source) (mkConst ``Bool.true)) fun allowed => do
      let goal ← mkFreshExprMVar (← mkEq (← mkAppM ``Java.checkNonnull #[source])
        (← mkAppM ``Java.checkNonnull #[(mkApp project source).headBeta]))
      modelCases goal.mvarId! source fun g i _ subst => g.withContext do
        if !restriction.possible[i]! then
          disallowed g (subst allowed)
        else do
          let eq := (← g.getType).getAppArgs
          let left ← mkAppM ``Java.checkNonnull_def #[eq[1]!.appArg!]
          let right ← mkAppM ``Java.checkNonnull_def #[eq[2]!.appArg!]
          g.assign (← mkEqTrans left (← mkEqSymm right))
      mkLambdaFVars #[source,allowed] (← instantiateMVars goal)
  unless #[reader.carrier,restriction.predicate,project].all (fun e => !e.hasFVar) do return none
  let law ← withLCtx {} #[] build
  return some (mkAppN law #[source,restriction.proof])

/-- Rebuild a model from its single allowed constructor and the checked
equation for that constructor's exact projection. Only finite reader/model
metadata enters this certificate, never a method or its continuation. -/
def rebuildProjection? (view model equation : Expr) (restriction : Restriction) : MetaM (Option Expr) := do
  let (reader,source) ← taggedModel view
  let possible := restriction.possible.toList.zipIdx |>.filter (·.1)
  let [(_,index)] := possible | return none
  if index == 0 then return none
  let target ← whnfR (← inferType model)
  unless target.isAppOfArity ``Option 1 do return none
  unless ← isDefEq target.appArg! reader.payloads[index-1]! do return none
  let e := (← inferType equation).getAppArgs
  unless ← isDefEq e[1]! model do return none
  unless (← reduce e[2]!).isAppOfArity ``Option.some 2 do return none
  let project := mkLambda `source .default reader.carrier (← abstractModel model source)
  let inject := mkConst reader.constructors[index-1]!
  let restore ← withLocalDeclD `payload target fun payload => do
    mkLambdaFVars #[payload] (← mkAppM ``Option.map #[inject,payload])
  unless #[reader.carrier,restriction.predicate,project,restore].all (fun e => !e.hasFVar) do return none
  let law ← withLCtx {} #[] <| withLocalDeclD `source reader.carrier fun source => do
    withLocalDeclD `allowed (← mkEq (mkApp restriction.predicate source) (mkConst ``Bool.true)) fun allowed => do
      let goal ← mkFreshExprMVar (← mkEq source (mkApp restore (mkApp project source)))
      modelCases goal.mvarId! source fun g i _ _ => g.withContext do
        withOptions (fun opts => opts.setBool `smartUnfolding false) <| withTransparency .all do
          if i == index then g.refl else g.contradiction
      mkLambdaFVars #[source,allowed] (← instantiateMVars goal)
  let selected := mkAppN law #[source,restriction.proof]
  return some (← mkEqTrans selected (← mkCongrArg restore equation))

/-- Recover a variant's actual current payload from its successful source
reader and the finite ordered-branch certificate. The caller supplies the
exact emitted projection; a different payload cannot satisfy this row. -/
def narrow (view sourceRow model : Expr) (restriction : Restriction) : MetaM Expr := do
  let (reader,source) ← taggedModel view
  let rowArgs := (← inferType sourceRow).getAppArgs[1]!.getAppArgs
  let doc := rowArgs[2]!
  let target ← inferType model
  let targetInst ← synthInstance (← mkAppM ``Sem.Abs #[target])
  let targetReader ← inspect? target targetInst
  unless restriction.possible.size == reader.names.size+1 do
    throwError "node restriction has a different variant count"
  if restriction.possible[0]! then throwError "narrowed payload may still be null"
  -- These are the same branch carrier checks the law below requires.
  -- Refuse an impossible map before constructing any reader case proof.
  for cls in reader.names, i in [:reader.names.size] do
    if restriction.possible[i+1]! then
      if let some next := targetReader then
        let some j := next.names.findIdx? (· == cls) |
          throwError "narrowed variant is absent from the target reader"
        unless ← isDefEq reader.payloads[i]! next.payloads[j]! do
          throwError "narrowed variant has a different payload carrier"
      else
        unless ← isDefEq (← mkAppM ``Option #[reader.payloads[i]!]) target do
          throwError "narrowed variant has a different payload carrier"
  let project := mkLambda `model .default reader.carrier (← abstractModel model source)
  let build := withLocalDeclD `heap (mkConst ``Sem.Heap) fun heap => do
    withLocalDeclD `raw (mkConst ``Sem.Val) fun raw => do
      withLocalDeclD `model reader.carrier fun m => do
        withLocalDeclD `allowed (← mkEq (mkApp restriction.predicate m) (mkConst ``Bool.true)) fun allowed => do
          let read ← mkAppOptM ``Sem.abstract
            #[some reader.carrier,some rowArgs[1]!,some doc,some heap,some rowArgs[4]!,some raw,some rowArgs[6]!]
          withLocalDeclD `row (← mkEq read (← mkAppM ``Option.some #[m])) fun row => do
            let result ← mkAppOptM ``Sem.abstract
              #[some target,some targetInst,some doc,some heap,some (mkConst ``Bool.false),some raw,some (mkConst ``Bool.false)]
            let goal ← mkFreshExprMVar (← mkEq result (← mkAppM ``Option.some #[mkApp project m]))
            modelCases goal.mvarId! m fun g i fields subst => g.withContext do
              if !restriction.possible[i]! then
                disallowed g (subst allowed)
              else do
                if i == 0 then throwError "narrowed payload may still be null"
                let payload := fields[0]!
                let projected ← reduce (mkApp project (← mkAppM ``Option.some
                  #[mkApp (mkConst reader.constructors[i-1]!) payload]))
                let wanted ← mkAppM ``Option.some #[payload]
                let expected ← if let some targetReader := targetReader then do
                    let some index := targetReader.names.findIdx? (· == reader.names[i-1]!) |
                      throwError "narrowed variant is absent from the target reader"
                    mkAppM ``Option.some #[mkApp (mkConst targetReader.constructors[index]!) payload]
                  else pure wanted
                let _ ← reflAt projected expected
                let row := subst row
                let tagged ← tagged reader row
                let cls := mkStrLit reader.names[i-1]!
                let tagged := mkExpectedPropHint tagged (← mkAppM ``Sem.Tv.Tagged #[heap,raw,← mkAppM ``Option.some #[cls]])
                let currentModel := (← inferType row).getAppArgs[2]!.appArg!
                let strict ← mkAppM ``Sem.Tv.Tagged.abstract_read #[tagged,doc,rowArgs[4]!,rowArgs[6]!,currentModel,row]
                let (decode,_) ← decoder reader doc heap raw
                let ordinary := (← inferType strict).getAppArgs[1]!
                let reified ← mkAppM ``Sem.Tv.nodeRead #[heap,raw,decode]
                let readRow ← mkEqTrans (← mkEqSymm (← reflAt ordinary reified)) strict
                let selected ← mkAppM ``Sem.Tv.Tagged.decode #[tagged,decode,currentModel,readRow]
                let payloadType ← mkAppM ``Option #[reader.payloads[i-1]!]
                let payloadInst ← synthInstance (← mkAppM ``Sem.Abs #[payloadType])
                let variant ← mkAppOptM ``Sem.Abs.abs
                  #[some payloadType,some payloadInst,some doc,some heap,some raw]
                let inject := mkConst reader.constructors[i-1]!
                let branch ← mkAppM ``Sem.Tv.nodeBranch #[variant,inject]
                let selected ← mkEqTrans (← mkEqSymm (← reflAt (mkApp decode cls) branch)) selected
                let inverse ← withLocalDeclD `value reader.node fun value => do
                  let mut alternatives := #[]
                  for ty in reader.payloads, j in [:reader.payloads.size] do
                    alternatives := alternatives.push (← withLocalDeclD `payload ty fun p => do
                      let out ← if j+1 == i then mkAppM ``Option.some #[p]
                        else mkAppOptM ``Option.none #[some reader.payloads[i-1]!]
                      mkLambdaFVars #[p] out)
                  let motive ← mkLambdaFVars #[value] (← mkAppM ``Option #[reader.payloads[i-1]!])
                  mkLambdaFVars #[value] (mkAppN (mkConst (reader.node.constName! ++ `casesOn) [.one])
                    (#[motive,value] ++ alternatives))
                let inverseLaw ← withLocalDeclD `payload reader.payloads[i-1]! fun p => do
                  mkLambdaFVars #[p] (← reflAt (mkApp inverse (mkApp inject p)) (← mkAppM ``Option.some #[p]))
                let payloadRow ← mkAppM ``Sem.Tv.nodeBranch_payload #[variant,inject,inverse,inverseLaw,payload,selected]
                let targetRow ← if let some targetReader := targetReader then do
                    let some index := targetReader.names.findIdx? (· == reader.names[i-1]!) |
                      throwError "narrowed variant is absent from the target reader"
                    let inject := mkConst targetReader.constructors[index]!
                    let transform ← withLocalDeclD `row (← inferType variant) fun source => do
                      mkLambdaFVars #[source] (← mkAppM ``Sem.Tv.nodeBranch #[source,inject])
                    let selected ← mkCongrArg transform payloadRow
                    let (targetDecode,_) ← decoder targetReader doc heap raw
                    let decoded ← mkEqTrans (← reflAt (mkApp targetDecode cls) (mkApp transform variant)) selected
                    let actual ← mkAppOptM ``Sem.Abs.abs
                      #[some target,some targetInst,some doc,some heap,some raw]
                    let reified ← mkAppM ``Sem.Tv.nodeRead #[heap,raw,targetDecode]
                    let read ← mkAppM ``Sem.Tv.Tagged.node_read_at #[tagged,targetDecode]
                    mkEqTrans (← reflAt actual reified) (← mkEqTrans read decoded)
                  else pure payloadRow
                let result ← mkAppM ``Sem.Tv.Tagged.abstract_of_read #[tagged,doc,expected,targetRow]
                g.assign (mkExpectedPropHint result (← g.getType))
            mkLambdaFVars #[heap,raw,m,allowed,row] (← instantiateMVars goal)
  let dependencies := #[doc,target,targetInst,reader.carrier,rowArgs[1]!,rowArgs[4]!,rowArgs[6]!,project,restriction.predicate]
  let law ← if dependencies.all (fun e => !e.hasFVar) then withLCtx {} #[] build else build
  let proof := mkAppN law #[rowArgs[3]!,rowArgs[5]!,source,restriction.proof,sourceRow]
  let result ← mkAppOptM ``Sem.abstract
    #[some target,some targetInst,some doc,some rowArgs[3]!,some (mkConst ``Bool.false),some rowArgs[5]!,some (mkConst ``Bool.false)]
  return mkExpectedPropHint proof (← mkEq result (← mkAppM ``Option.some #[model]))

/-- Only the optional model belonging to this exact tag can commute with
the actual reference's null check. No variant payload is selected. -/
def nonnull? (view raw model : Expr) : MetaM (Option Expr) := do
  let a := (← inferType view).getAppArgs
  let mapped := a[2]!.consumeMData.headBeta
  unless mapped.isAppOfArity ``Option.map 4 && raw.isAppOfArity ``Sem.Val.ref 1 do return none
  let (_,source) ← taggedModel view
  unless ← isDefEq source model do return none
  unless ← isDefEq a[1]! raw do return none
  return some (← mkAppM ``Sem.Tv.node_check_nonnull
    #[a[0]!,raw.appArg!,source,mapped.getAppArgs[2]!,view])

/-- Check a class property for every variant, then prove its finite tag law
outside the growing method context. A false or unknown property gives none. -/
private def tagAll (reader : Reader) (model predicate : Expr)
    (restriction : Option Restriction := none) : MetaM (Option Expr) := do
  let possible := restriction.map (·.possible) |>.getD (Array.replicate (reader.names.size+1) true)
  unless possible.size == reader.names.size+1 do throwError "tag restriction has a different variant count"
  let mut properties : Array (Option Expr) := #[]
  for cls in reader.names, i in [:reader.names.size] do
    if !possible[i+1]! then properties := properties.push none
    else
      let property := mkApp predicate (mkStrLit cls)
      let (value,proof) ← if property.isAppOfArity ``Sem.valueClass 2 then
          ValueGraph.classEquation property
        else do
          let value ← reduce property
          pure (value,← ClassFacts.eq property value)
      unless value.isConstOf ``Bool.true do return none
      properties := properties.push (some proof)
  let build : MetaM Expr := withLocalDeclD `model reader.carrier fun m => do
    let prove (allowed : Option Expr) : MetaM Expr := do
      let valid ← mkAppM ``Option.all #[predicate,mkApp reader.tag m]
      let proof ← mkFreshExprMVar (← mkEq valid (mkConst ``Bool.true))
      modelCases proof.mvarId! m fun goal i _ _ => goal.withContext do
        if !possible[i]! then
          withOptions (fun opts => opts.setBool `smartUnfolding false) <| withTransparency .all <| goal.contradiction
        else if i == 0 then
          withOptions (fun opts => opts.setBool `smartUnfolding false) <| withTransparency .all <| goal.refl
        else goal.assign (mkExpectedPropHint properties[i-1]!.get! (← goal.getType))
      mkLambdaFVars (#[m] ++ allowed.toArray) (← instantiateMVars proof)
    match restriction with
    | none => prove none
    | some r => withLocalDeclD `allowed (← mkEq (mkApp r.predicate m) (mkConst ``Bool.true)) fun h => prove (some h)
  let deps := #[reader.carrier,reader.tag,predicate] ++ (restriction.map (·.predicate)).toArray
  let law ← if deps.all (fun e => !e.hasFVar) then withLCtx {} #[] build else build
  return some (mkAppN law (#[model] ++ (restriction.map (·.proof)).toArray))

/-- The possible classes of a prior observation restrict a current successful
reader at the same heap and raw identity. Payload equality is not used. -/
def restrictionByTag (before after row : Expr) (restriction : Option Restriction := none) :
    MetaM Restriction := do
  let (reader,model) ← taggedModel after
  let strict ← strictRestriction after row
  let tag ← reduce (← inferType before).getAppArgs[2]!
  let (classes,source) ← if tag.isAppOfArity ``Option.some 2 then do
      let .lit (.strVal cls) ← reduce tag.appArg! | throwError "prior object tag is not literal"
      pure (#[cls],none)
    else if tag.isAppOf ``Option.none then pure (#[],none)
    else do
      let (sourceReader,sourceModel) ← taggedModel before
      let possible := restriction.map (·.possible) |>.getD
        (Array.replicate (sourceReader.names.size+1) true)
      unless possible.size == sourceReader.names.size+1 do throwError "prior tag mask has a different variant count"
      let mut classes := #[]
      for cls in sourceReader.names, i in [:sourceReader.names.size] do
        if possible[i+1]! then classes := classes.push cls
      pure (classes,some (sourceReader,sourceModel))
  let predicate ← withLocalDeclD `cls (mkConst ``String) fun cls => do
    let mut test := mkConst ``Bool.false
    for name in classes do
      test ← mkAppM ``Bool.or #[test,← mkAppM ``BEq.beq #[cls,mkStrLit name]]
    mkLambdaFVars #[cls] test
  let valid ← if let some (sourceReader,sourceModel) := source then do
      let some valid ← tagAll sourceReader sourceModel predicate restriction |
        throwError "prior tag mask does not prove its class set"
      pure valid
    else reflAt (← mkAppM ``Option.all #[predicate,tag]) (mkConst ``Bool.true)
  let same ← mkAppM ``Sem.Tv.Tagged.unique #[before,after]
  let observe ← withLocalDeclD `tag (← inferType tag) fun tag => do
    mkLambdaFVars #[tag] (← mkAppM ``Option.all #[predicate,tag])
  let valid ← mkEqTrans (← mkCongrArg observe (← mkEqSymm same)) valid
  let possible := #[false] ++ reader.names.map classes.contains
  let mask ← boolFunction reader possible
  let build := withLocalDeclD `model reader.carrier fun m => do
    withLocalDeclD `allowed (← mkEq (← mkAppM ``Option.all #[predicate,mkApp reader.tag m])
        (mkConst ``Bool.true)) fun allowed => do
      withLocalDeclD `nonnull (← mkEq (mkApp strict.predicate m) (mkConst ``Bool.true)) fun nonnull => do
        let goal ← mkFreshExprMVar (← mkEq (mkApp mask m) (mkConst ``Bool.true))
        modelCases goal.mvarId! m fun g i _ subst => g.withContext do
          if i == 0 then g.assign (mkExpectedPropHint (subst nonnull) (← g.getType))
          else if possible[i]! then g.assign (← reflAt (mkConst ``Bool.true) (mkConst ``Bool.true))
          else g.assign (mkExpectedPropHint (subst allowed) (← g.getType))
        mkLambdaFVars #[m,allowed,nonnull] (← instantiateMVars goal)
  unless #[reader.carrier,reader.tag,predicate,strict.predicate,mask].all (fun e => !e.hasFVar) do
    throwError "tag mask is not a finite library observation"
  let law ← withLCtx {} #[] build
  return {possible,predicate := mask,proof := mkAppN law #[model,valid,strict.proof]}

/-- Accept a node reference from its actual heap tag and the existing ordered
branch restriction, including the null descriptor's class chain. -/
def accepted (view doc expected : Expr) (restriction : Option Restriction := none) : MetaM Expr := do
  let (reader,model) ← taggedModel view
  let predicate ← withLocalDeclD `actual (mkConst ``String) fun actual => do
    mkLambdaFVars #[actual] (← mkAppM ``Option.getD
      #[← mkAppM ``Sem.subclass #[doc,actual,expected],mkConst ``Bool.false])
  let some valid ← tagAll reader model predicate restriction |
    throwError "closed-tree variant is not accepted by the descriptor"
  let declared ← mkAppM ``Option.isNone #[← mkAppM ``Sem.findClass #[doc,expected]]
  let chain ← mkAppM ``Option.isSome #[← mkAppM ``Sem.classChain #[doc,expected]]
  mkAppM ``Sem.Tv.Tagged.return_accepts #[view,doc,expected,← reflAt declared (mkConst ``Bool.false),
    ← reflAt chain (mkConst ``Bool.true),valid]

/-- A node's actual variants can justify the root of an immutable reach
proof. The caller still proves the original global layout certificate. -/
def immutable? (view doc typed layout : Expr) : MetaM (Option Expr) := do
  let (reader,model) ← taggedModel view
  let predicate ← mkAppM ``Sem.valueClass #[doc]
  let some valid ← tagAll reader model predicate | return none
  return some (← mkAppM ``Sem.Tv.Tagged.immutableReach #[view,doc,typed,layout,valid])

private def intLiteral (n : Nat) : Expr :=
  mkApp2 (mkConst ``BitVec.ofNat) (mkNatLit 32) (mkNatLit n)

/-- The model's exhaustive test expression, in the reader's variant order.
Only literal class relations of this document are evaluated here. -/
private def testFunction (reader : Reader) (doc target : Expr) : MetaM Expr := do
  let mut alternatives := #[]
  for cls in reader.names, payload in reader.payloads do
    let relation ← reduce (← mkAppM ``Sem.subclass #[doc,mkStrLit cls,target])
    unless relation.isAppOfArity ``Option.some 2 do throwError "closed-tree test has no class relation"
    let yes ← reduce relation.appArg!
    unless yes.isConstOf ``Bool.true || yes.isConstOf ``Bool.false do
      throwError "closed-tree test has no literal class relation"
    alternatives := alternatives.push (← withLocalDeclD `payload payload fun p =>
      mkLambdaFVars #[p] (intLiteral (if yes.isConstOf ``Bool.true then 1 else 0)))
  let someCase ← withLocalDeclD `variant reader.node fun variant => do
    let motive ← mkLambdaFVars #[variant] (mkConst ``JInt)
    mkLambdaFVars #[variant] (mkAppN (mkConst (reader.node.constName! ++ `casesOn) [.one])
      (#[motive,variant] ++ alternatives))
  withLocalDeclD `model reader.carrier fun model => do
    let motive ← mkLambdaFVars #[model] (mkConst ``JInt)
    mkLambdaFVars #[model] (mkAppN (mkConst ``Option.casesOn [.one,.zero])
      #[reader.node,motive,model,intLiteral 0,someCase])

/-- Close only the two finite model discriminants of a reader observation.
The goal contains neither raw heap operations nor a method continuation. -/
private def testAgreement (reader : Reader) (doc target function : Expr) : MetaM Expr := do
  let build : MetaM Expr := do
    withLocalDeclD `model reader.carrier fun model => do
      let observed ← mkAppM ``Sem.Tv.tagTest #[doc,target,mkApp reader.tag model]
      let expected ← mkAppM ``Option.some #[← mkAppM ``Sem.Val.int #[mkApp function model]]
      let proof ← mkFreshExprMVar (← mkEq observed expected)
      for branch in ← proof.mvarId!.cases model.fvarId! do
        if branch.ctorName == some ``Option.none then withTransparency .all <| branch.mvarId.refl
        else
          for variant in ← branch.mvarId.cases branch.fields[0]!.fvarId! do
            variant.mvarId.withContext do
              let some ctor := variant.ctorName | throwError "closed-tree test has an unnamed variant"
              let info ← getConstInfoCtor ctor
              let cls := mkStrLit reader.names[info.cidx]!
              let relation ← mkAppM ``Sem.subclass #[doc,cls,target]
              let value ← reduce relation
              unless value.isAppOfArity ``Option.some 2 do throwError "closed-tree variant has no class relation"
              let proof ← mkAppM ``Sem.Tv.tagTest_known #[doc,target,cls,value.appArg!,← reflAt relation value]
              let expected ← variant.mvarId.getType
              let _ ← reflAt (← inferType proof) expected
              variant.mvarId.assign (mkExpectedPropHint proof expected)
      mkLambdaFVars #[model] (← instantiateMVars proof)
  -- Emitted documents and carriers are closed. Keep the two finite case
  -- splits outside the growing method context. A manually open document
  -- retains only the ordinary generic API behavior.
  if #[doc,target,reader.carrier,reader.tag,function].all (fun e => !e.hasFVar) then
    withLCtx {} #[] build
  else build

/-- Consume a recorded tag at one test expression. -/
def test (doc state target arg raw operand view : Expr) : MetaM (Expr × Expr) := do
  let a := (← inferType view).getAppArgs
  let tag := a[2]!
  let mapped := tag.headBeta
  let record ← mkAppM ``Sem.findClass #[doc,target]
  let found ← reduce record
  unless found.isAppOfArity ``Option.some 2 do throwError "closed-tree target has no class record"
  let observed ← mkAppM ``Sem.Tv.expr_test_tagged
    #[doc,state,target,found.appArg!,arg,raw,tag,← reflAt record found,operand,view]
  if mapped.isAppOfArity ``Option.map 4 then
    let model := mapped.appArg!
    let carrier ← reduce (← inferType model)
    let inst ← synthInstance (← mkAppM ``Sem.Abs #[carrier])
    let some reader ← inspect? carrier inst | throwError "tag does not come from a closed-tree reader"
    let function ← testFunction reader doc target
    let agreed ← testAgreement reader doc target function
    let expected ← mkAppM ``Sem.Tv.tagTest #[doc,target,mkApp reader.tag model]
    let original ← mkAppM ``Sem.Tv.tagTest #[doc,target,tag]
    let same ← reflAt original expected
    let proof ← mkEqTrans observed (← mkEqTrans same (mkApp agreed model))
    return (← mkAppM ``Sem.Val.int #[mkApp function model],proof)
  let concrete ← reduce tag
  if concrete.isAppOfArity ``Option.some 2 then
    let relation ← mkAppM ``Sem.subclass #[doc,concrete.appArg!,target]
    let result ← reduce relation
    unless result.isAppOfArity ``Option.some 2 do throwError "closed-tree variant has no class relation"
    let proof ← mkAppM ``Sem.Tv.tagTest_known #[doc,target,concrete.appArg!,result.appArg!,← reflAt relation result]
    let result ← reduce (← inferType proof).getAppArgs[2]!
    return (result.appArg!,← mkEqTrans observed proof)
  let value ← reduce (← mkAppM ``Sem.Tv.tagTest #[doc,target,tag])
  unless value.isAppOfArity ``Option.some 2 do throwError "closed-tree tag has no successful test"
  return (value.appArg!,← mkEqTrans observed (← reflAt (← mkAppM ``Sem.Tv.tagTest #[doc,target,tag]) value))

end AchatesProof.Tv.NodeReader
