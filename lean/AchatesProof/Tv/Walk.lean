import AchatesProof.Tv.ClassFacts
import AchatesProof.Tv.MethodLookup
import AchatesProof.Tv.PreparedHelperOrder
import AchatesProof.Tv.ContextualComponent
import AchatesProof.Tv.PreparedFixedPoint
import AchatesProof.Tv.MethodAssociations
import AchatesProof.Tv.ProofConjunction
import AchatesProof.Tv.PreparedForward
import AchatesProof.Tv.NodeDiagnostic
import AchatesProof.Tv.ScalarFrame
import AchatesProof.Tv.Induction
import AchatesProof.Tv.WithCalls
import Lean

namespace Sem.Tv
open Ir

/-- A last statement passes every completion to the existing continuation. -/
private theorem exec_single {R : Type} (doc : Doc) (m : Method) (s : St)
    (stmt : Stmt) (k : St → Compl → JResult (Out R)) :
    exec doc m s [stmt] k = after (runStmt doc m s stmt) k := by
  rw [exec_cons]
  have h : next doc m [] k = k := by
    funext st completion
    cases completion <;> first | rfl | exact exec_nil doc m st k
  rw [h]

end Sem.Tv

/-! A syntax-directed proof builder. Each call consumes one IR node and the
corresponding model text. Model lets remain lets; `Sim` supplies local reads.
The builder constructs proofs only from the generic library, and never changes
Lean's proof limits or enumerates a method's argument values. -/
namespace AchatesProof.Tv.Walk
open Lean Meta Elab Tactic

private def headName (e : Expr) : Name := e.getAppFn.constName?.getD .anonymous

private def missingBackwardRecordTag : Name := `achates.tv.missingBackwardRecord

private structure Binding where
  name : String
  value : Expr
  modelName : Name := .anonymous
  deriving Inhabited

private structure Repeat where
  model : Expr
  perm : Lean.Elab.FixedParamPerm
  proof : Option Expr
  names : Std.HashSet String := {}

private inductive Kont where
  | finish
  | seq (body : Expr) (path : String) (index : Nat) (outer : Kont) (semantic : Expr)
  | block (id : Expr) (outer : Kont) (semantic : Expr)
  | loop (id body : Expr) (outer : Kont) (semantic : Expr)
  | repeat (id recur : Expr) (edge : Repeat) (outer : Kont) (semantic : Expr)

/-- Fixed parameters can disappear from an approximant's explicit arguments.
Keep its recorded Sim inputs across local joins without inspecting its proof. -/
private partial def repeatNames : Kont → Std.HashSet String
  | .finish => {}
  | .seq _ _ _ outer _ | .block _ outer _ | .loop _ _ outer _ => repeatNames outer
  | .repeat _ _ edge outer _ => edge.names.fold (fun names name => names.insert name) (repeatNames outer)

private structure Join where
  model : Expr
  proof : Expr
  proofType : Expr
  parameterNames : Array Name
  captures : Array FVarId
  initProof : Array (Option (String × Name)) → Expr → Kont → String → Nat →
    (Expr → MetaM Expr) → MetaM Unit

private structure MethodEdge where
  index : Nat
  model : Expr
  proof : Expr

private structure RegionSource where
  method : Expr
  encode : Expr
  bindings : Array Binding
  outlines : Std.HashMap Nat (Expr × Nat)
  heap : Expr
  statics : Expr
  edges : Array MethodEdge

/-- A named helper in a loop's mutual group. Its program point is fixed on
first use, before its proof is built; subsequent jumps check that same point. -/
private structure RegionJoin where
  model : Expr
  perm : Lean.Elab.FixedParamPerm
  proof : Expr
  initProof : RegionSource → Expr → Expr → Kont → String → Nat → MetaM Unit
  frame : Bool := false
  scalarCount : MetaM Nat := pure 0
  extraCount : MetaM Nat := pure 0
  isLoop : MetaM Bool := pure false
  isArray : MetaM Bool := pure true
  initLoop : Option (RegionSource → Expr → Expr → Expr → Kont → String → MetaM Unit) := none

private structure Context where
  doc : Expr
  method : Expr
  state : Expr
  names : Expr
  sim : Expr
  encode : Expr
  heap : Expr
  statics : Expr
  backward : Bool
  converging : Bool := false
  calls : Option Expr := none
  edges : Array MethodEdge := #[]
  arrayScopes : Std.HashMap Name (Option Name) := {}
  bindings : Array Binding := #[]
  /-- Local updates since the last generalization of the continuation. -/
  localSteps : Nat := 0
  joinNeeds : Std.HashSet String := {}
  checks : Array (Expr × Expr) := #[]
  divisions : Array (Expr × Expr × Expr) := #[]
  joins : Array Join := #[]
  regions : Std.HashMap Expr RegionJoin := {}
  suffixes : Array FVarId := #[]
  closedSuffixes : Std.HashSet Name := {}
  outlines : Std.HashMap Nat (Expr × Nat) := {}
  recordRegion : Name → Option Name → MetaM Unit := fun _ _ => pure ()
  findCallee : String → MetaM Expr := fun _ => throwError "no call lookup context"
  proveCallee : Bool → Expr → Expr → MetaM Expr := fun _ _ _ => throwError "no call proof context"

private def direction (c : Context) : Expr :=
  mkConst (if c.backward then ``Sem.Tv.Direction.backward else ``Sem.Tv.Direction.forward)

private def rule (c : Context) (stem : String) : Name :=
  Name.str (if c.converging then `Sem.Tv.Convergence else `Sem.Tv)
    (stem ++ if c.backward then "_backward" else "_forward")

private def transport (c : Context) (stem : String) : Name :=
  Name.str (if c.converging then `Sem.Tv.Convergence else `Sem.Tv) stem

private def irWhnf (e : Expr) : MetaM Expr := withTransparency .all <| whnf e

/-- Select the abstract-call version only inside semantic method induction.
Pure scalar operations and observation transports retain their existing rules. -/
private def semApp (c : Context) (name : Name) (args : Array Expr) : MetaM Expr := do
  if let some calls := c.calls then
    let ns := name.getPrefix
    let candidate :=
      if ns == `Sem then Name.str `Sem.Tv.WithCalls name.getString!
      else if ns == `Sem.Tv then Name.str `Sem.Tv.WithCalls name.getString!
      else if ns == `Sem.Tv.Convergence then Name.str `Sem.Tv.WithCalls.Convergence name.getString!
      else .anonymous
    if (← getEnv).contains candidate then
      return ← mkAppM candidate (#[args[0]!,calls] ++ args.extract 1 args.size)
  mkAppM name args

private def packed (c : Context) (model : Expr) : MetaM Expr :=
  semApp c ``Sem.Tv.pack #[c.encode, c.heap, c.statics, model]

/-- Continuation expressions are built once per structural frame. Reusing the
outer expression keeps node construction independent of continuation depth. -/
private def kontExpr (c : Context) : Kont → MetaM Expr
  | .finish => semApp c ``Sem.Tv.finish #[c.doc,c.method]
  | .seq _ _ _ _ semantic | .block _ _ semantic |
      .loop _ _ _ semantic | .repeat _ _ _ _ semantic => pure semantic

private def blockKont (c : Context) (id : Expr) (k : Kont) : MetaM Kont := do
  return .block id k (← semApp c ``Sem.Tv.blockNext #[id,← kontExpr c k])

private def loopKont (c : Context) (id body : Expr) (k : Kont) : MetaM Kont := do
  return .loop id body k (← semApp c ``Sem.Tv.loopNext #[c.doc,c.method,id,body,← kontExpr c k])

private def repeatKont (c : Context) (id recur : Expr) (edge : Repeat) (k : Kont) : MetaM Kont := do
  return .repeat id recur edge k (← semApp c ``Sem.Tv.loopNextWith #[recur,id,← kontExpr c k])

private def execExpr (c : Context) (body : Expr) (k : Kont) : MetaM Expr := do
  semApp c ``Sem.Tv.exec #[c.doc, c.method, c.state, body, ← kontExpr c k]

private def relation (c : Context) (sem model : Expr) : MetaM Expr :=
  mkAppM (if c.converging then ``Sem.Tv.Convergence.Simulates else ``Sem.Tv.Corresponds)
    #[direction c, sem, model]

/-- Reduce only an outer model definition or a jump to a local join point.
Do not reduce bind, sealed operations, or let-bound scalar values. -/
private partial def modelHead (e : Expr) (joins : Array Expr := #[]) : MetaM Expr := do
  let e := e.consumeMData
  if joins.contains e.getAppFn then return e
  -- A partial fixed point is opened by its equation under the two induction
  -- motives, never by chasing the implementation of Order.fix in whnf.
  if let some name := e.getAppFn.constName? then
    if (Lean.Elab.PartialFixpoint.eqnInfoExt.find? (← getEnv) name).isSome then return e
  if e.isAppOfArity ``ite 5 && e.getAppArgs[1]!.isAppOfArity ``Eq 3 &&
      e.getAppArgs[1]!.getAppArgs[0]!.isConstOf ``Nat then
    -- Reduce only the tag decision. Reducing the whole conditional would
    -- also enter the selected bind, losing the next loop/call's syntax.
    let decision ← withConfig (fun cfg => {cfg with zeta := false, zetaDelta := false}) <|
      whnf e.getAppArgs[2]!
    if decision.isAppOf ``Decidable.isTrue then return ← modelHead e.getAppArgs[3]! joins
    if decision.isAppOf ``Decidable.isFalse then return ← modelHead e.getAppArgs[4]! joins
  if e.isLet || e.isAppOf ``Bind.bind || e.isAppOf ``ite ||
      e.isAppOf ``JResult.ok || e.isAppOf ``JResult.throw || e.isAppOf ``JResult.div then
    return e
  if e.getAppFn.isFVar then
    if let some v := (← e.getAppFn.fvarId!.getDecl).value? then
      return ← modelHead (mkAppN v e.getAppArgs).headBeta joins
  if e.getAppFn.isLambda then return ← modelHead e.headBeta joins
  if isMatcherCore (← getEnv) (headName e) || isCasesOnLike (← getEnv) (headName e) then
    -- Select the constructor alternative without normalizing its body. In
    -- particular a tuple exit may select a branch that starts another loop.
    if let some reduced ← withConfig (fun cfg => {cfg with zeta := false, zetaDelta := false}) <|
        reduceRecMatcher? e then
      if reduced != e then return ← modelHead reduced joins
    if !(isMatcherCore (← getEnv) (headName e)) then
      if let some exposed ← unfoldDefinition? e then return ← modelHead exposed joins
    return e
  if let some e' ← unfoldDefinition? e then return ← modelHead e' joins
  return e

private def valuePayload (v : Expr) : MetaM Expr := do
  unless (headName v) ∈ [``Sem.Val.int, ``Sem.Val.long, ``Sem.Val.bool,
      ``Sem.Val.byte, ``Sem.Val.short, ``Sem.Val.char] do
    throwError "expected a scalar value, got {v}"
  return v.appArg!

/-- Inspect the explicit name spine without evaluating its scalar payloads.
Local aliases retain their values; unexpected expressions use ordinary whnf. -/
private partial def nameHead (e : Expr) : MetaM Expr := do
  let e := e.consumeMData
  if e.isFVar then
    if let some value := (← e.fvarId!.getDecl).value? then return ← nameHead value
  if e.isAppOf ``List.cons || e.isAppOf ``List.nil || e.isAppOf ``Prod.mk || e.isLit then
    return e
  irWhnf e

/-- The same first-match selection as `Sem.lookup`, over literal local names.
The load still supplies the original lookup equality to the kernel. -/
private partial def localValue (names : Expr) (name : String) : MetaM (Option Expr) := do
  let mut rest := names
  repeat
    let ns ← nameHead rest
    if ns.isAppOf ``List.nil then return none
    unless ns.isAppOfArity ``List.cons 3 do throwError "nonliteral simulated names"
    let pair ← nameHead ns.getAppArgs[1]!
    unless pair.isAppOfArity ``Prod.mk 4 do throwError "invalid simulated name binding"
    let .lit (.strVal key) ← nameHead pair.getAppArgs[2]!
      | throwError "nonliteral simulated local name"
    if key == name then return some pair.getAppArgs[3]!
    rest := ns.getAppArgs[2]!
  return none

private def inlineRegion (model : Expr) : MetaM Expr := do
  unless model.isAppOfArity ``Bind.bind 6 do return model
  let a := model.getAppArgs
  let op ← modelHead a[4]!
  return ← mkAppM ``Bind.bind #[op,a[5]!]

/-- Collect syntactic destinations once when a loop boundary is introduced.
Names overwritten without being inputs need no stale entry binding in its
induction invariant. Every read is still justified by `Sim`. -/
private partial def assignedIn (c : Context) (body : Expr)
    (seen : Std.HashSet Nat := {}) : MetaM (Std.HashSet String) := do
  let mut rest := body
  let mut names : Std.HashSet String := {}
  repeat
    rest ← irWhnf rest
    if rest.isAppOf ``List.nil then break
    unless rest.isAppOfArity ``List.cons 3 do throwError "invalid region body"
    let stmt ← irWhnf rest.getAppArgs[1]!
    rest := rest.getAppArgs[2]!
    let a := stmt.getAppArgs
    let mut children := #[]
    match headName stmt with
    | ``Sem.Ir.Stmt.assign =>
      let .lit (.strVal name) := a[0]! | throwError "nonliteral region destination"
      names := names.insert name
    | ``Sem.Ir.Stmt.ite => children := #[a[1]!,a[2]!]
    | ``Sem.Ir.Stmt.loop | ``Sem.Ir.Stmt.block => children := #[a[1]!]
    | ``Sem.Ir.Stmt.switch =>
      children := #[a[2]!]
      let mut cases := a[1]!
      repeat
        cases ← irWhnf cases
        if cases.isAppOf ``List.nil then break
        unless cases.isAppOfArity ``List.cons 3 do throwError "invalid region switch"
        let pair ← irWhnf cases.getAppArgs[1]!
        children := children.push pair.getAppArgs[3]!
        cases := cases.getAppArgs[2]!
    | ``Sem.Ir.Stmt.outlined =>
      let some id := (← irWhnf a[0]!).rawNatLit? | throwError "nonliteral region outline"
      if !seen.contains id then
        let some (outline,_) := c.outlines[id]? | throwError "missing region outline"
        let writes ← assignedIn c (← semApp c ``Sem.Ir.Outline.body #[outline]) (seen.insert id)
        for name in writes do names := names.insert name
    | _ => pure ()
    for child in children do
      for name in ← assignedIn c child seen do names := names.insert name
  return names

/-- Local reads of a scalar expression, when its entire shape is known. -/
private partial def scalarReads? (e : Expr) (names : Std.HashSet String) :
    MetaM (Option (Std.HashSet String)) := do
  let e ← irWhnf e
  let args := e.getAppArgs
  match headName e with
  | ``Sem.Ir.Expr.const => return some names
  | ``Sem.Ir.Expr.load =>
    let place ← irWhnf args[0]!
    unless place.isAppOfArity ``Sem.Ir.Place.local 1 do return none
    let .lit (.strVal name) := place.appArg! | return none
    return some (names.insert name)
  | ``Sem.Ir.Expr.unop | ``Sem.Ir.Expr.conv => scalarReads? args[1]! names
  | ``Sem.Ir.Expr.binop =>
    let some names ← scalarReads? args[1]! names | return none
    scalarReads? args[2]! names
  | _ => return none

private def scalarArgumentReads? (args : Expr) : MetaM (Option (Std.HashSet String)) := do
  let mut rest := args
  let mut reads : Std.HashSet String := {}
  repeat
    rest ← irWhnf rest
    if rest.isAppOf ``List.nil then return some reads
    unless rest.isAppOfArity ``List.cons 3 do return none
    let cells := rest.getAppArgs
    let some next ← scalarReads? cells[1]! reads | return none
    reads := next
    rest := cells[2]!

private structure JoinFlow where
  normal : Std.HashSet String
  breaks : Std.HashMap Nat (Std.HashSet String) := {}
  continues : Std.HashMap Nat (Std.HashSet String) := {}

private def JoinFlow.withBreakTarget (flow : JoinFlow) (id : Expr) : MetaM JoinFlow := do
  let some label := (← irWhnf id).rawNatLit? | return {flow with breaks := {}}
  return {flow with breaks := flow.breaks.insert label flow.normal}

private def JoinFlow.withLoopTarget (flow : JoinFlow) (id : Nat)
    (repeatInputs : Std.HashSet String) : JoinFlow :=
  {normal := repeatInputs, breaks := flow.breaks.insert id flow.normal,
    continues := flow.continues.insert id repeatInputs}

/-- Names read before being bound along a scalar join's entry paths.
An opaque statement keeps all lexical names live. Completions use the
requirements of their respective continuations. An outlined statement runs
its outline's body in place. -/
private partial def joinInputNames (c : Context) (body : Expr) (flow : JoinFlow)
    (lexicalNames : Std.HashSet String) (seen : Std.HashSet Nat := {}) :
    MetaM (Std.HashSet String) := do
  let body ← irWhnf body
  if body.isAppOf ``List.nil then return flow.normal
  unless body.isAppOfArity ``List.cons 3 do return lexicalNames
  let stmt ← irWhnf body.getAppArgs[1]!
  let rest := body.getAppArgs[2]!
  let args := stmt.getAppArgs
  let next := joinInputNames c rest flow lexicalNames seen
  match headName stmt with
  | ``Sem.Ir.Stmt.ret =>
    let value ← irWhnf args[0]!
    if value.isAppOf ``Option.none then return {}
    unless value.isAppOfArity ``Option.some 2 do return lexicalNames
    return (← scalarReads? value.appArg! {}).getD lexicalNames
  | ``Sem.Ir.Stmt.throw => return {}
  | ``Sem.Ir.Stmt.brk =>
    let some label := (← irWhnf args[0]!).rawNatLit? | return lexicalNames
    return flow.breaks[label]?.getD lexicalNames
  | ``Sem.Ir.Stmt.cont =>
    let some label := (← irWhnf args[0]!).rawNatLit? | return lexicalNames
    return flow.continues[label]?.getD lexicalNames
  | ``Sem.Ir.Stmt.assign =>
    let .lit (.strVal name) := args[0]! | return lexicalNames
    let value ← irWhnf args[1]!
    let reads ← if value.isAppOfArity ``Sem.Ir.Expr.call 3 then
      scalarArgumentReads? value.getAppArgs[1]!
    else scalarReads? value {}
    let some reads := reads | return lexicalNames
    return (← next).erase name ∪ reads
  | ``Sem.Ir.Stmt.call =>
    let some reads ← scalarArgumentReads? args[1]! | return lexicalNames
    return (← next) ∪ reads
  | ``Sem.Ir.Stmt.checkDivisor =>
    let some reads ← scalarReads? args[0]! {} | return lexicalNames
    return (← next) ∪ reads
  | ``Sem.Ir.Stmt.ite =>
    let cond ← irWhnf args[0]!
    unless cond.isAppOfArity ``Sem.Ir.Cond.cmp 3 do return lexicalNames
    let operands := cond.getAppArgs
    let some reads ← scalarReads? operands[1]! {} | return lexicalNames
    let some reads ← scalarReads? operands[2]! reads | return lexicalNames
    let armFlow := {flow with normal := ← next}
    let yes ← joinInputNames c args[1]! armFlow lexicalNames seen
    let no ← joinInputNames c args[2]! armFlow lexicalNames seen
    return yes ∪ no ∪ reads
  | ``Sem.Ir.Stmt.switch =>
    let some reads ← scalarReads? args[0]! {} | return lexicalNames
    let armFlow := {flow with normal := ← next}
    let mut live := reads ∪ (← joinInputNames c args[2]! armFlow lexicalNames seen)
    let mut cases := args[1]!
    repeat
      cases ← irWhnf cases
      if cases.isAppOf ``List.nil then return live
      unless cases.isAppOfArity ``List.cons 3 do return lexicalNames
      let cells := cases.getAppArgs
      let row ← irWhnf cells[1]!
      unless row.isAppOfArity ``Prod.mk 4 do return lexicalNames
      live := live ∪ (← joinInputNames c row.getAppArgs[3]! armFlow lexicalNames seen)
      cases := cells[2]!
  | ``Sem.Ir.Stmt.block =>
    let nested ← JoinFlow.withBreakTarget {flow with normal := ← next} args[0]!
    joinInputNames c args[1]! nested lexicalNames seen
  | ``Sem.Ir.Stmt.loop =>
    let some label := (← irWhnf args[0]!).rawNatLit? | return lexicalNames
    let afterLoop ← next
    -- Every path to a first read either occurs within an iteration or exits
    -- the loop. Repeating can carry an input forward, but cannot add a read
    -- absent from the first-iteration analysis. A name the statements after
    -- the loop read is an input only along a path to this loop's break that
    -- does not bind it: the break target carries those names.
    let iter := {flow with normal := afterLoop}.withLoopTarget label {}
    joinInputNames c args[1]! iter lexicalNames seen
  | ``Sem.Ir.Stmt.outlined =>
    let some id := (← irWhnf args[0]!).rawNatLit? | return lexicalNames
    if seen.contains id then return lexicalNames
    let some (outline,_) := c.outlines[id]? | return lexicalNames
    joinInputNames c (← semApp c ``Sem.Ir.Outline.body #[outline]) {flow with normal := ← next}
      lexicalNames (seen.insert id)
  | _ => return lexicalNames

private def joinContinuation (c : Context) (lexicalNames : Std.HashSet String) : Kont → MetaM JoinFlow
  | .finish => pure {normal := lexicalNames}
  | .seq body _ _ outer _ => do
    let flow ← joinContinuation c lexicalNames outer
    return {flow with normal := ← joinInputNames c body flow lexicalNames}
  | .block id outer _ => do
    (← joinContinuation c lexicalNames outer).withBreakTarget id
  | .loop id _ outer _ | .repeat id _ _ outer _ => do
    let flow ← joinContinuation c lexicalNames outer
    let some label := (← irWhnf id).rawNatLit?
      | return {normal := lexicalNames}
    return flow.withLoopTarget label lexicalNames

private def joinInputs (c : Context) (body : Expr) (k : Kont) : MetaM (Std.HashSet String) := do
  let lexicalNames := Std.HashSet.ofArray (c.bindings.map (·.name))
  joinInputNames c body (← joinContinuation c lexicalNames k) lexicalNames

/-- Evaluate one expression by congruence of its children. Sealed operations
stay sealed. Division values are the model's abstract monadic bindings. -/
private partial def expression (c : Context) (e : Expr) : MetaM (Expr × Expr) := do
  let e ← irWhnf e
  let as := e.getAppArgs
  let evaluation ← semApp c ``Sem.evalE #[c.doc, c.state, e]
  match (headName e) with
  | ``Sem.Ir.Expr.const =>
    let result ← irWhnf evaluation
    unless result.isAppOfArity ``Option.some 2 do throwError "undefined constant {e}"
    return (← irWhnf result.appArg!, ← mkEqRefl evaluation)
  | ``Sem.Ir.Expr.load =>
    let place ← irWhnf as[0]!
    unless place.isAppOfArity ``Sem.Ir.Place.local 1 do throwError "non-local load"
    let .lit (.strVal name) := place.appArg! | throwError "nonliteral local name"
    let some b := c.bindings.findRev? (·.name == name) | throwError "missing model name {name}"
    let lookup ← semApp c ``Sem.lookup #[c.names, place.appArg!]
    let some selected ← localValue c.names name
      | throwError "model local {name} is absent from the simulated state"
    unless ← isDefEq selected b.value do
      throwError "model local {name} differs from the simulated state"
    return (b.value, mkAppN (mkConst ``Sem.Tv.load_local)
      #[c.doc, c.state, c.names, place.appArg!, b.value, c.sim, ← mkEqRefl lookup])
  | ``Sem.Ir.Expr.unop | ``Sem.Ir.Expr.conv =>
    let (a, ha) ← expression c as[1]!
    let unary := e.isAppOf ``Sem.Ir.Expr.unop
    let op ← mkAppM (if unary then ``Sem.evalUnop else ``Sem.evalConv) #[as[0]!, a]
    let result ← irWhnf op
    unless result.isAppOfArity ``Option.some 2 do throwError "undefined scalar operation {op}"
    let v ← irWhnf result.appArg!
    return (v, ← mkAppM (if unary then ``Sem.Tv.expr_unop else ``Sem.Tv.expr_conv)
      #[c.doc, c.state, as[0]!, as[1]!, a, v, ha, ← mkEqRefl op])
  | ``Sem.Ir.Expr.binop =>
    let (a, ha) ← expression c as[1]!
    let (b, hb) ← expression c as[2]!
    let .lit (.strVal opName) := as[0]! | throwError "nonliteral operator"
    let mut v : Expr := default
    let mut hop : Expr := default
    if opName ∈ ["idiv", "irem", "ldiv", "lrem"] then
      let op ← mkAppM (Name.str `Java opName) #[← valuePayload a, ← valuePayload b]
      let mut found := false
      let divisions := c.divisions.reverse
      let divisions := match divisions.find? (fun (call, _, _) => call == op) with
        | some d => #[d] | none => divisions
      for (call, q, hq) in divisions do
        if call == op || (← isDefEq call op) then
          v ← mkAppM (if opName.startsWith "i" then ``Sem.Val.int else ``Sem.Val.long) #[q]
          hop ← mkAppM (Name.str `Sem.Tv ("expr_" ++ opName))
            #[← valuePayload a, ← valuePayload b, q, hq]
          found := true
          break
      unless found do throwError "no checked model binding for {op}"
    else
      let op ← semApp c ``Sem.evalBinop #[as[0]!, a, b]
      let result ← irWhnf op
      unless result.isAppOfArity ``Option.some 2 do throwError "undefined binary operation {op}"
      v ← irWhnf result.appArg!
      hop ← mkEqRefl op
    return (v, ← semApp c ``Sem.Tv.expr_binop
      #[c.doc, c.state, as[0]!, as[1]!, as[2]!, a, b, v, ha, hb, hop])
  | _ => throwError "unsupported expression {e.getAppFn}"

/-- The argument list is visited once; each expression has its own certificate. -/
private partial def arguments (c : Context) (args : Expr) : MetaM (Expr × Expr) := do
  let node ← irWhnf args
  if node.isAppOf ``List.nil then
    return (← mkListLit (mkConst ``Sem.Val) [],
      ← semApp c ``Sem.Tv.Convergence.args_nil #[c.doc,c.state])
  unless node.isAppOfArity ``List.cons 3 do throwError "invalid call argument list"
  let a := node.getAppArgs
  let (value, head) ← expression c a[1]!
  let (values, tail) ← arguments c a[2]!
  return (← mkAppM ``List.cons #[value,values],
    ← semApp c ``Sem.Tv.Convergence.args_cons #[c.doc,c.state,a[1]!,a[2]!,value,values,head,tail])

private def condition (c : Context) (cond : Expr) : MetaM (Expr × Expr) := do
  let cond ← irWhnf cond
  unless cond.isAppOfArity ``Sem.Ir.Cond.cmp 3 do throwError "unsupported condition {cond}"
  let as := cond.getAppArgs
  let (a, ha) ← expression c as[1]!
  let (b, hb) ← expression c as[2]!
  let a' ← valuePayload a
  let b' ← valuePayload b
  let op ← semApp c ``Sem.evalCmp #[as[0]!, a', b']
  let result ← irWhnf op
  unless result.isAppOfArity ``Option.some 2 do throwError "undefined condition {op}"
  return (result.appArg!, ← semApp c ``Sem.Tv.expr_cmp
    #[c.doc, c.state, as[0]!, as[1]!, as[2]!, a', b', result.appArg!, ha, hb, ← mkEqRefl op])

private def modelChanged (c : Context) (sem h p : Expr) : MetaM Expr := do
  let ty ← inferType h
  mkAppM (transport c "model_eq") #[direction c, sem, ty.getAppArgs[1]!, ty.getAppArgs[2]!, h, p]

private def kind (stmt : Expr) : String :=
  match (headName stmt).getString! with
  | "ret" => "return" | "ite" => "if" | "brk" => "break" | "cont" => "continue"
  | "checkDivisor" => "check.divisor" | k => k

private partial def projectSim (c : Context) (names : Expr) : MetaM Expr := do
  let ns ← irWhnf names
  if ns.isAppOf ``List.nil then return ← semApp c ``Sem.sim_nil #[c.doc,c.state]
  unless ns.isAppOfArity ``List.cons 3 do throwError "invalid join names"
  let pair ← irWhnf ns.getAppArgs[1]!
  let name := pair.getAppArgs[2]!
  let value := pair.getAppArgs[3]!
  let lookup ← semApp c ``Sem.lookup #[c.names,name]
  unless ← isDefEq lookup (← mkAppM ``Option.some #[value]) do
    throwError "join local {name} differs from the simulated state"
  let h := mkAppN c.sim #[name,value,← mkEqRefl lookup]
  return mkAppN (mkConst ``Sem.sim_cons) #[c.doc,c.state,ns.getAppArgs[2]!,name,value,h,
    ← projectSim c ns.getAppArgs[2]!]

/-- The literal `replaceName name value names` evaluates to: the pair of `name` replaced in place. -/
private partial def replacedNames (names name value : Expr) : MetaM Expr := do
  let ns ← irWhnf names
  unless ns.isAppOfArity ``List.cons 3 do throwError "shadowed name is not bound"
  let pair ← irWhnf ns.getAppArgs[1]!
  let rest := ns.getAppArgs[2]!
  if pair.getAppArgs[2]! == name then
    return ← mkAppM ``List.cons #[← mkAppM ``Prod.mk #[name, value], rest]
  return ← mkAppM ``List.cons #[ns.getAppArgs[1]!, ← replacedNames rest name value]

private def useJoin (c : Context) (join : Join) (model : Expr)
    (body : Expr) (k : Kont) (path : String) (index : Nat) : MetaM Expr := do
  let bound := model.isAppOfArity ``Bind.bind 6
  let op := if bound then model.getAppArgs[4]! else model
  let wrap := fun value => if bound then mkAppM ``Bind.bind #[value,model.getAppArgs[5]!] else pure value
  unless ← join.proofType.mvarId!.isAssigned do
    let mut info := #[]
    for n in join.parameterNames do
      if let some binding := c.bindings.findRev? (·.modelName == n) then
        info := info.push (some (binding.name,headName binding.value))
      else
        -- The emitter gives an otherwise nullary local join a Unit argument.
        info := info.push none
    join.initProof info body k path index wrap
  let p := mkAppN join.proof (op.getAppArgs.push (← semApp c ``Sem.St.locals #[c.state]))
  let ty ← whnf (← inferType p)
  unless ty.isForall && ty.bindingDomain!.isAppOfArity ``Sem.Sim 3 do
    throwError "invalid join proof boundary"
  return mkApp p (← projectSim c ty.bindingDomain!.getAppArgs[2]!)

private def regionOp (model : Expr) : Expr :=
  if model.isAppOfArity ``Bind.bind 6 then model.getAppArgs[4]! else model

private def regionSource (c : Context) : RegionSource :=
  ⟨c.method,c.encode,c.bindings,c.outlines,c.heap,c.statics,c.edges⟩

/-- Instantiate generalized captured function/IH pairs at a checked helper
boundary. Model functions are inferred from that boundary, and their proofs
come only from this step's explicitly bound induction edges. -/
private def applyRegion (c : Context) (join : RegionJoin) (model expected : Expr) : MetaM Expr := do
  let args := join.perm.pickVarying (regionOp model).getAppArgs
  let args := if join.frame then args ++ #[c.heap,c.statics] else args
  let mut proof := mkAppN join.proof args
  for _ in [:← join.scalarCount] do
    let ty ← whnf (← inferType proof)
    unless ty.isForall do throwError "missing captured scalar binder"
    proof := mkApp proof (← mkFreshExprMVar ty.bindingDomain!)
  let mut extras := #[]
  for _ in [:← join.extraCount] do
    let ty ← whnf (← inferType proof)
    unless ty.isForall do throwError "missing captured model binder"
    let model ← mkFreshExprMVar ty.bindingDomain!
    proof := mkApp proof model
    let ty ← whnf (← inferType proof)
    unless ty.isForall do throwError "missing captured induction binder"
    let ih ← mkFreshExprMVar ty.bindingDomain!
    proof := mkApp proof ih
    extras := extras.push (model,ih)
  proof := mkApp proof (← semApp c ``Sem.St.locals #[c.state])
  let ty ← whnf (← inferType proof)
  unless ty.isForall && ty.bindingDomain!.isAppOfArity ``Sem.Sim 3 do
    throwError "invalid mutual-helper boundary"
  proof := mkApp proof (← projectSim c ty.bindingDomain!.getAppArgs[2]!)
  unless ← isDefEq (← inferType proof) expected do
    throwError "mutual-helper continuation differs from its checked program point"
  for (model,ih) in extras do
    let model ← instantiateMVars model
    let mut found := none
    for edge in c.edges do
      if edge.model == model then found := some edge.proof; break
    if found.isNone then
      for edge in c.edges do
        if ← isDefEq edge.model model then found := some edge.proof; break
    let some value := found | throwError "captured model has no induction edge in this step"
    unless ← isDefEq (← inferType value) (← inferType ih) do
      throwError "captured model has a different induction motive"
    ih.mvarId!.assign value
  instantiateMVars proof

private def useRegion (c : Context) (join : RegionJoin) (model body : Expr)
    (k : Kont) (path : String) (index : Nat) : MetaM Expr := do
  join.initProof (regionSource c) model body k path index
  applyRegion c join model (← relation c (← execExpr c body k) (← packed c model))

private def helperContext (c : Context) (assigned : Std.HashSet String)
    (parameterNames : Array Name) (perm : Lean.Elab.FixedParamPerm)
    (fixed : Array Expr) (source : Array Binding) (xs : Array Expr) (locals : Expr) :
    MetaM (Context × Array Expr) := do
  let args := perm.buildArgs fixed xs
  let mut bindings := c.bindings.filter fun b => !assigned.contains b.name
  for i in [:args.size] do
    -- Bind associativity may name a call result `x`; helper parameter names
    -- denote IR locals even when an unrelated temporary has that model name.
    let binding := (source.findRev? (·.name == parameterNames[i]!.getString!)).orElse
      (fun _ => source.findRev? (·.modelName == parameterNames[i]!))
    if let some b := binding then
      let b := {b with value := ← mkAppM (headName b.value) #[args[i]!]}
      bindings := bindings.filter (·.name != b.name) |>.push b
    else unless ← isDefEq (← inferType args[i]!) (mkConst ``Unit) do
      throwError "no IR local for mutual-helper parameter {parameterNames[i]!}"
  let pairTy ← mkAppM ``Prod #[mkConst ``String,mkConst ``Sem.Val]
  let pairs ← bindings.reverse.toList.mapM fun b => mkAppM ``Prod.mk #[mkStrLit b.name,b.value]
  let names ← mkListLit pairTy pairs
  let state ← semApp c ``Sem.St.mk #[locals,c.heap,c.statics]
  return ({c with bindings,names,state},args)

private def helperModel (model : Expr) (perm : Lean.Elab.FixedParamPerm)
    (xs : Array Expr) (op : Expr) : MetaM Expr := do
  if !model.isAppOfArity ``Bind.bind 6 then return op
  let old := perm.pickVarying (regionOp model).getAppArgs
  let cont := model.getAppArgs[5]!.replace fun e =>
    (old.findIdx? (· == e)).map fun i => xs[i]!
  return mkAppN model.getAppFn (model.getAppArgs.set! 4 op |>.set! 5 cont)

/-- Move a shared model continuation into the helper's older lexical scope.
Expand foreign function lets and zero-argument result suffixes. The helper
parameters generalize its scalar inputs. This traverses goal syntax. -/
private def closeHelperAliases (lctx : LocalContext) (model : Expr) : MetaM Expr :=
  Meta.transform model (pre := fun e => do
    let .fvar fvar := e.getAppFn | return .continue
    if lctx.contains fvar then return .continue
    let decl ← fvar.getDecl
    let some value := decl.value? | return .continue
    unless decl.type.isForall || decl.type.isAppOfArity ``JResult 1 do return .continue
    return .visit (value.beta e.getAppArgs))

private partial def replaceRepeat (k : Kont) (id : Expr) (edge : Repeat) : Kont :=
  match k with
  | .finish => .finish
  | .seq body path index outer semantic => .seq body path index (replaceRepeat outer id edge) semantic
  | .block label outer semantic => .block label (replaceRepeat outer id edge) semantic
  | .loop label body outer semantic => .loop label body (replaceRepeat outer id edge) semantic
  | .repeat label recur old outer semantic =>
    .repeat label recur (if label == id then edge else old) (replaceRepeat outer id edge) semantic

private structure RegionPoint where
  context : Array Expr → Expr → MetaM (Context × Array Expr)
  model : Expr → Array Expr → MetaM Expr
  body : Expr
  kont : Kont
  path : String
  index : Nat

private def helperDependencies (info : Lean.Elab.PartialFixpoint.EqnInfo) : MetaM (Array (Array Nat)) := do
  let indices : Std.HashMap Name Nat := .ofArray info.declNames.zipIdx
  info.declNames.mapM fun name => do
    let some member := Lean.Elab.PartialFixpoint.eqnInfoExt.find? (← getEnv) name
      | throwError "missing mutual-helper metadata"
    return member.value.getUsedConstants.filterMap (indices[·]?)

/-- Remove the loop's repeat vertex and order its remaining join DAG once.
A remaining cycle requires a separate loop program point, never a proof cache. -/
private partial def helperOrder (dependencies : Array (Array Nat)) (root i : Nat)
    (marks : Array Nat) (order : Array Nat) : MetaM (Array Nat × Array Nat) := do
  if marks[i]! == 2 then return (marks,order)
  if marks[i]! == 1 then throwError "mutual helper cycle has no loop program point"
  let mut marks := marks.set! i 1
  let mut order := order
  for j in dependencies[i]! do
    if j == root then continue
    let (marks',order') ← helperOrder dependencies root j marks order
    marks := marks'
    order := order'
  return (marks.set! i 2,if i == root then order else order.push i)

/-- Use a completed order when available. The document registration requires
one; unregistered inputs can still discover their remaining mixed regions. -/
private def regionOrder (doc root : Expr) (info : Lean.Elab.PartialFixpoint.EqnInfo)
    (rootIndex : Nat) (mode : PreparedHelperOrder.Mode)
    (scopes : Std.HashMap Name (Option Name)) : MetaM (List Nat) := do
  if let some order ← PreparedHelperOrder.find? doc root mode then return order
  if ← PreparedComponent.registered doc then throwError "tv.helper.order.unprepared"
  let dependencies ← helperDependencies info
  let dependencies := if mode == .all then dependencies else dependencies.mapIdx fun i ds =>
    let scope := if mode == .method then none else some root.constName!
    if i == rootIndex || scopes[info.declNames[i]!]? == some scope then
      ds.filter fun j => scopes[info.declNames[j]!]? == some scope
    else #[]
  let (_,order) ← helperOrder dependencies rootIndex rootIndex
    (Array.replicate info.declNames.size 0) #[]
  return order.toList

/-- Assign the current node before building any continuation. The metavariable
is still unassigned when Lean constructs the application and its binders. -/
private def refine (goal : MVarId) (node : MetaM Expr) : MetaM MVarId := do
  let fn ← node
  let ty ← whnf (← inferType fn)
  unless ty.isForall do throwError "expected a continuation obligation"
  let next ← mkFreshExprMVar ty.bindingDomain!
  goal.assign (mkApp fn next)
  return next.mvarId!

/-- Construct only the node application, leaving its typed proof obligations
unassigned. `mkAppM` intentionally cannot infer types of older metavariables. -/
private def obligations (fn : Expr) (count : Nat) : MetaM (Expr × Array MVarId) := do
  let mut fn := fn
  let mut goals := #[]
  for _ in [:count] do
    let ty ← whnf (← inferType fn)
    unless ty.isForall do throwError "missing node obligation"
    let next ← mkFreshExprMVar ty.bindingDomain!
    fn := mkApp fn next
    goals := goals.push next.mvarId!
  return (fn, goals)

private def semChange (c : Context) (h model : Expr) : MetaM Expr := do
  let ty ← inferType h
  mkAppM (transport c "sem_eq") #[direction c,ty.getAppArgs[1]!,ty.getAppArgs[2]!,model,h]

private def modelChange (c : Context) (sem h : Expr) : MetaM Expr := do
  let ty ← inferType h
  mkAppM (transport c "model_eq") #[direction c,sem,ty.getAppArgs[1]!,ty.getAppArgs[2]!,h]

/-- Expose one node under a region's result continuation. Only the outer
bind is moved; no recursive function or rest-of-proof term is reduced. -/
private def pushModelBind (goal : MVarId) (c : Context) (model : Expr) :
    MetaM (Option (MVarId × Expr)) := do
  unless model.isAppOfArity ``Bind.bind 6 do return none
  let a := model.getAppArgs
  let op := a[4]!.consumeMData
  let next := a[5]!
  if isMatcherCore (← getEnv) (headName op) || isCasesOnLike (← getEnv) (headName op) ||
      op.getAppFn.isFVar || op.getAppFn.isLambda || op.isAppOf ``ite then
    let exposed ← modelHead op (c.joins.map (·.model))
    if exposed != op then
      return some (goal,← mkAppM ``Bind.bind #[exposed,next])
  let changed? ← if let .letE n ty value tail nondep := op then do
      let inner := mkAppN model.getAppFn (a.set! 4 tail |>.set! 5 (next.liftLooseBVars 0 1))
      -- Only a join moved out of this operator captures this bind's
      -- continuation. A join originally outside the bind does not.
      let value := if ty.isForall then .mdata (KVMap.empty.setBool `achatesTvBoundJoin true) value else value
      pure (some (.letE n ty value inner nondep, none))
    else if op.isAppOfArity ``ite 5 then do
      let b := op.getAppArgs
      let eq ← semApp c ``Sem.Tv.model_bind_if #[b[1]!,b[3]!,b[4]!,next]
      pure (some ((← inferType eq).getAppArgs[2]!,some eq))
    else if op.isAppOfArity ``Bind.bind 6 then do
      let b := op.getAppArgs
      let eq ← semApp c ``Sem.Tv.model_bind_assoc #[b[4]!,b[5]!,next]
      pure (some ((← inferType eq).getAppArgs[2]!,some eq))
    else if op.isAppOf ``JResult.ok then
      pure (some ((mkApp next op.appArg!).headBeta,none))
    else if op.isAppOf ``JResult.throw || op.isAppOf ``JResult.div then do
      pure (some (← whnf model,none))
    else pure none
  let some (changed,eq?) := changed? | return none
  if let some eq := eq? then
    let packFn ← withLocalDeclD `result (← inferType model) fun x => do
      mkLambdaFVars #[x] (← packed c x)
    let eq ← mkAppM ``congrArg #[packFn,eq]
    let sem := (← goal.getType).getAppArgs[2]!
    let goal ← refine goal do modelChange c sem eq
    return some (goal,changed)
  return some (goal,changed)

/-- Expose one model node under result binds, without entering an operation
or inspecting the remaining proof. Used at a narrow callee's widening let. -/
private partial def modelNode (goal : MVarId) (c : Context) (model : Expr) : MetaM (MVarId × Expr) := do
  let model ← modelHead model (c.joins.map (·.model))
  if let some (next,model) ← pushModelBind goal c model then
    return ← modelNode next c model
  return (goal,model)

private def introduceLet (goal : MVarId) (name : Name) (ty value : Expr) :
    MetaM (Expr × MVarId) := do
  let (x, next) ← (← goal.define name ty value).intro name
  return (mkFVar x, next)

/-- Keep short update histories concrete, then generalize the continuation
under its checked `Sim` premise. This bounds repeated reduction of updates
without introducing a universal continuation at every small branch. -/
private def abstractLocals (goal : MVarId) (c : Context) (post names sim model ke : Expr) :
    MetaM (Expr × Expr × MVarId) := do
  if c.localSteps < 8 then return (post,sim,goal)
  let predicate ← withLocalDeclD `state (mkConst ``Sem.St) fun st => do
    mkLambdaFVars #[st] (← relation c (mkApp2 ke st (mkConst ``Sem.Compl.normal))
      (← packed c model))
  let goal ← refine goal do
    semApp c ``Sem.sim_locals #[c.doc,post,names,predicate,sim]
  let (locals,goal) ← goal.intro `tvLocals
  goal.withContext do
    let state ← semApp c ``Sem.St.mk #[mkFVar locals,c.heap,c.statics]
    let (st,goal) ← introduceLet goal `tvState (mkConst ``Sem.St) state
    goal.withContext do
      let simType ← semApp c ``Sem.Sim #[c.doc,st,names]
      let goal ← goal.change (mkForall `sim .default simType (mkApp predicate st))
      let (sim,goal) ← goal.intro `sim
      return (st,mkFVar sim,goal)

private structure ModelSuffix where
  name : Name
  type : Expr
  value : Expr

/-- Factor a scalar let spine into small local functions, from its end. Each
function takes only the spine's values its suffix uses. Original parameters
remain captured in the enclosing goal's context. Placeholder constants are
replaced by actual let variables before any expression is used as a proof.
This prevents copying an open model suffix into every node lemma. -/
private partial def factorSpine (model resultType : Expr) (locals : Std.HashSet FVarId) :
    MetaM (Array ModelSuffix × Expr) := do
  let (defs, code) ← match model with
    | .letE n ty value tail nondep =>
      if ty.isForall then pure (#[], model)
      else withLocalDeclD n ty fun x => do
        let (defs, tail) ← factorSpine (tail.instantiate1 x) resultType (locals.insert x.fvarId!)
        return (defs, .letE n ty value (tail.abstract #[x]) nondep)
    | _ =>
      -- A division or a check binds its result for the rest of the spine: share the rest the same way.
      if model.isAppOfArity ``Bind.bind 6 then
        let args := model.getAppArgs
        match args[5]! with
        | .lam n ty body bi =>
          withLocalDeclD n ty fun q => do
            let (defs, tail) ← factorSpine (body.instantiate1 q) resultType (locals.insert q.fvarId!)
            return (defs, mkAppN model.getAppFn (args.set! 5 (.lam n ty (tail.abstract #[q]) bi)))
        | _ => pure (#[], model)
      else pure (#[], model)
  let used := (collectFVars {} code).fvarIds
  let params := used.filter (locals.contains ·)
  let indexed ← params.mapM fun id => return ((← id.getDecl).index, id)
  let params := (indexed.qsort (fun a b => a.1 < b.1)).map (·.2)
  let xs := params.map mkFVar
  let mut value := code.abstract xs
  let mut type := resultType
  for id in params.reverse do
    let decl ← id.getDecl
    value := mkLambda decl.userName .default decl.type value
    type := mkForall decl.userName .default decl.type type
  let name ← mkFreshUserName `tvModelSuffix
  return (defs.push {name,type,value}, mkAppN (mkConst name) xs)

private def shareSpine (goal : MVarId) (model : Expr) : MetaM (MVarId × Expr × Array FVarId) := do
  let (defs, code) ← factorSpine model (← inferType model) {}
  let mut replacements : Std.HashMap Name Expr := {}
  let replace := fun (e : Expr) (replacements : Std.HashMap Name Expr) =>
    e.replace fun e => if let .const name _ := e then replacements[name]? else none
  let mut goal := goal
  let mut suffixes := #[]
  for decl in defs do
    let (value, next) ← goal.withContext do
      introduceLet goal decl.name decl.type (replace decl.value replacements)
    replacements := replacements.insert decl.name value
    suffixes := suffixes.push value.fvarId!
    goal := next
  return (goal, replace code replacements, suffixes)

private def stepStatement (goal : MVarId) (c : Context) (stmt rest model : Expr)
    (path : String) (index : Nat) (k : Kont) : MetaM (MVarId × Kont) := do
  let ke ← kontExpr c k
  let (eq, continuation) ← if c.calls.isNone && (← irWhnf rest).isAppOf ``List.nil then
      pure (← mkAppM ``Sem.Tv.exec_single #[c.doc,c.method,c.state,stmt,ke], k)
    else do
      let eq ← semApp c ``Sem.Tv.exec_cons #[c.doc,c.method,c.state,stmt,rest,ke]
      let tail ← semApp c ``Sem.Tv.next #[c.doc,c.method,rest,ke]
      pure (eq, .seq rest path (index+1) k tail)
  let next ← refine goal do semChange c eq (← packed c model)
  return (next, continuation)

mutual
  private partial def walk (goal : MVarId) (c : Context) (body : Expr) (model : Expr) (k : Kont)
      (path : String) (index : Nat) : MetaM Unit := goal.withContext do
    let body' ← irWhnf body
    if body'.isAppOf ``List.nil then
      let eq ← semApp c ``Sem.Tv.exec_nil #[c.doc, c.method, c.state, ← kontExpr c k]
      let next ← refine goal do
        semChange c eq (← packed c model)
      return ← complete next c (mkConst ``Sem.Compl.normal) model k
    unless body'.isAppOfArity ``List.cons 3 do throwError "expected a statement array"
    let stmt ← irWhnf body'.getAppArgs[1]!
    let rest := body'.getAppArgs[2]!
    let point := s!"{path}/{index}"
    tryCatchRuntimeEx (do
      if let some (next,model') ← pushModelBind goal c model then
        return ← walk next c body model' k path index
      -- These nodes have no model text. Prove their semantic steps before
      -- associating a jump with a program point, including nested blocks and
      -- breaks that skip several enclosing arrays.
      if stmt.isAppOf ``Sem.Ir.Stmt.block || stmt.isAppOf ``Sem.Ir.Stmt.brk ||
          stmt.isAppOf ``Sem.Ir.Stmt.cont then
        let (next,k) ← stepStatement goal c stmt rest model path index k
        return ← statement next c stmt model k point
      let isCall := (← irWhnf (← semApp c ``Sem.callNode #[stmt])).isAppOf ``Option.some
      if let some join := c.regions[(regionOp model).getAppFn]? then
        if (!(isCall && model.isAppOfArity ``Bind.bind 6) || (← join.isArray)) &&
            !(stmt.isAppOf ``Sem.Ir.Stmt.loop && join.initLoop.isSome) then
          let p ← useRegion c join model body k path index
          unless ← isDefEq (← inferType p) (← goal.getType) do
            throwError "mutual-helper continuation differs from the statement array"
          return ← goal.assign p
      if let some join := c.joins.findRev? (·.model == (regionOp model).getAppFn) then
        let p ← useJoin c join model body k path index
        unless ← isDefEq (← inferType p) (← relation c (← execExpr c body k) (← packed c model)) do
          throwError "join continuation differs from the statement array"
        return ← goal.assign p
      let model' ← modelHead model (c.joins.map (·.model))
      if !(stmt.isAppOf ``Sem.Ir.Stmt.loop) then
        if let some join := c.regions[(regionOp model').getAppFn]? then
          if !(isCall && model'.isAppOfArity ``Bind.bind 6) || (← join.isArray) then
            return ← walk goal c body model' k path index
      if let some (next,model'') ← pushModelBind goal c model' then
        return ← walk next c body model'' k path index
      if c.joins.any (·.model == (regionOp model').getAppFn) then
        return ← walk goal c body model' k path index
      if !model.getAppFn.isFVar && stmt.isAppOf ``Sem.Ir.Stmt.assign then
        if let .letE _ ty _ _ _ := model' then
          if !ty.isForall then
            let (next, shared, suffixes) ← shareSpine goal model'
            return ← walk next {c with suffixes := c.suffixes ++ suffixes} body shared k path index
      -- Non-statement lets are selector snapshots and local join definitions.
      if let .letE n ty value tail _ := model' then
        if c.closedSuffixes.contains n then
          let (x,next) ← introduceLet goal n ty value
          return ← next.withContext do
            walk next {c with suffixes := c.suffixes.push x.fvarId!} body (tail.instantiate1 x) k path index
        -- Naming's switch row emits a selector snapshot only with cases
        -- and a computed selector. An empty-case switch emits its default
        -- in place, so its first scalar let belongs to that default's node.
        let selectorSnapshot ← if stmt.isAppOf ``Sem.Ir.Stmt.switch then do
          let selector ← irWhnf stmt.getAppArgs[0]!
          let cases ← irWhnf stmt.getAppArgs[1]!
          pure (cases.isAppOfArity ``List.cons 3 &&
            !(selector.isAppOf ``Sem.Ir.Expr.load || selector.isAppOf ``Sem.Ir.Expr.const))
        else pure false
        if stmt.isAppOf ``Sem.Ir.Stmt.ite || selectorSnapshot || ty.isForall then
          let (x, next) ← introduceLet goal n ty value
          return ← next.withContext do
            if ty.isForall then
              let model := tail.instantiate1 x
              let underBind := match value with
                | .mdata data _ => data.getBool `achatesTvBoundJoin
                | _ => false
              let continuation := if underBind && model.isAppOfArity ``Bind.bind 6 then some model.getAppArgs[5]! else none
              let required := (repeatNames k).fold (fun names name => names.insert name) c.joinNeeds
              withJoin next c x value continuation required fun next c' =>
                walk next c' body model k path index
            else
              walk next c body (tail.instantiate1 x) k path index
      -- An expression's divisions precede the statement that contains it.
      if model'.isAppOfArity ``Bind.bind 6 then
        let op := model'.getAppArgs[4]!
        if (headName op) ∈ [``Java.idiv, ``Java.irem, ``Java.ldiv, ``Java.lrem] then
          let cont := model'.getAppArgs[5]!
          -- Share the proved result of a definitionally equal operation, even
          -- when a copied local gives the second bind different syntax.
          let repeated ← match c.divisions.find? (fun (prior, _, _) => prior == op) with
            | some d => pure (some d)
            | none => c.divisions.findM? fun (prior, _, _) =>
              if prior.getAppFn == op.getAppFn then isDefEq prior op else pure false
          if let some (_, q, hq) := repeated then
            let next ← refine goal do
              semApp c (rule c "bind_repeat")
                #[c.encode,c.heap,c.statics,← execExpr c body k,op,cont,q,hq]
            return ← walk next c body (mkApp cont q).headBeta k path index
          let args := op.getAppArgs
          let divisor := args[1]!
          let mut hc? := none
          for (d, h) in c.checks.reverse do
            if d == divisor then hc? := some h; break
          if hc?.isNone then
            for (d, h) in c.checks.reverse do
              if ← isDefEq d divisor then hc? := some h; break
          let some hc := hc? | throwError "division has no preceding successful check"
          let success ← mkAppM (Name.str `Sem.Tv ((headName op).getString! ++ "_checked"))
            #[args[0]!, divisor, hc]
          let next ← refine goal do
            semApp c (rule c "bind_known")
              #[c.encode,c.heap,c.statics,← execExpr c body k,op,cont,success]
          let (q, next) ← next.intro `q
          let (hq, next) ← next.intro `hq
          let c := {c with divisions := c.divisions.push (op,mkFVar q,mkFVar hq)}
          return ← walk next c body (mkApp cont (mkFVar q)).headBeta k path index
      let (next,k) ← stepStatement goal c stmt rest model path index k
      statement next c stmt model' k point) fun err => do
        if err.isRuntime || NodeDiagnostic.marked err then
          return ← NodeDiagnostic.rethrow (← getRef)
            s!"stuck at statement {point} ({kind stmt}), {if c.backward then "backward" else "forward"}" err
        -- A nested walk already owns its exact point; preserve that diagnostic.
        let msg ← err.toMessageData.toString
        if msg.startsWith "stuck at statement " then throw err
        throwError "stuck at statement {point} ({kind stmt}), {if c.backward then "backward" else "forward"}\n{err.toMessageData}"

  private partial def statement (goal : MVarId) (c : Context) (stmt model : Expr) (k : Kont)
      (path : String) : MetaM Unit := goal.withContext do
    let as := stmt.getAppArgs
    let ke ← kontExpr c k
    let call ← irWhnf (← semApp c ``Sem.callNode #[stmt])
    if call.isAppOfArity ``Option.some 2 then
      return ← callStatement goal c stmt call.appArg! model k path
    match (headName stmt) with
    | ``Sem.Ir.Stmt.assign =>
      let .letE n ty value tail _ := model | throwError "model has no assignment binding"
      let (v, he) ← expression c as[1]!
      unless ← isDefEq (← valuePayload v) value do throwError "assignment expression differs from the model binding"
      let (x, goal) ← introduceLet goal n ty value
      goal.withContext do
        let v' ← mkAppM (headName v) #[x]
        let shape ← semApp c ``Sem.Tv.scalarAssignment #[as[1]!]
        let shapeProof ← mkEqRefl shape
        let hn ← semApp c ``Sem.Tv.scalar_not_call #[as[1]!, as[0]!, as[2]!, shapeProof]
        let ha ← semApp c ``Sem.Tv.scalar_assign #[c.doc, c.state, as[1]!, v', shapeProof, he]
        let pair ← mkAppM ``Prod.mk #[as[0]!, v']
        let names ← mkAppM ``List.cons #[pair, c.names]
        let .lit (.strVal name) := as[0]! | throwError "nonliteral assignment name"
        let (ns, goal) ← introduceLet goal `tvNames (← inferType names) names
        goal.withContext do
          let next ← refine goal do
            semApp c (rule c "assign")
              #[c.doc,c.method,c.state,c.names,as[0]!,as[1]!,as[2]!,v',ke,
                ← packed c (tail.instantiate1 x),c.sim,hn,ha]
          let (sim,next) ← next.intro `assignedSim
          next.withContext do
            let post ← semApp c ``Sem.St.bind #[c.state,as[0]!,v']
            let (st,sim,next) ← abstractLocals next c post ns (mkFVar sim) (tail.instantiate1 x) ke
            next.withContext do
              let shadowed := c.bindings.any (·.name == name)
              let bindings := if shadowed then c.bindings.map (fun b => if b.name == name then ⟨name,v',n⟩ else b)
                else c.bindings.push ⟨name,v',n⟩
              let full := {c with
                localSteps := if c.localSteps < 8 then c.localSteps + 1 else 0
                state := st, names := ns, sim, bindings}
              if !shadowed then
                return ← complete next full (mkConst ``Sem.Compl.normal) (tail.instantiate1 x) k
              let compact ← replacedNames c.names as[0]! v'
              let (names, next) ← introduceLet next `tvLiveNames (← inferType compact) compact
              next.withContext do
                let hs := mkAppN (mkConst ``Sem.sim_replace) #[c.doc,st,c.names,as[0]!,v',sim]
                let (sim, next) ← introduceLet next `tvLiveSim (← semApp c ``Sem.Sim #[c.doc,st,names]) hs
                complete next {full with names,sim} (mkConst ``Sem.Compl.normal) (tail.instantiate1 x) k
    | ``Sem.Ir.Stmt.checkDivisor =>
      let (v, he) ← expression c as[0]!
      let d ← valuePayload v
      unless model.isAppOfArity ``Bind.bind 6 do throwError "model has no divisor-check step"
      let ma := model.getAppArgs
      let check ← mkAppM ``Java.checkDivisor #[d]
      unless ← isDefEq ma[4]! check do throwError "model divisor-check differs"
      let cont := ma[5]!
      let tail := (mkApp cont (mkConst ``Unit.unit)).headBeta
      -- Keep the continuation opaque while constructing the one binder.
      let packedTail ← packed c tail
      let packedFn := packedTail.getAppFn
      let packedArgs := packedTail.getAppArgs
      let packedCont := mkLambda `u .default (mkConst ``Unit)
        (mkAppN packedFn (packedArgs.set! 4 (mkApp cont (mkBVar 0))))
      let stem := if v.isAppOf ``Sem.Val.int then "check_int" else "check_long"
      let eq ← semApp c ``Sem.Tv.pack_bind #[c.encode, c.heap, c.statics, check, cont]
      let inner ← refine goal do
        modelChange c
          (← semApp c ``Sem.Tv.after #[← semApp c ``Sem.runStmt #[c.doc,c.method,c.state,stmt],ke]) eq
      let next ← refine inner do
        semApp c (rule c stem)
          #[c.doc,c.method,c.state,as[0]!,d,ke,packedCont,he]
      let (checked, next) ← next.intro `checked
      complete next {c with checks := c.checks.push (d,mkFVar checked)} (mkConst ``Sem.Compl.normal) tail k
    | ``Sem.Ir.Stmt.ret =>
      let value ← irWhnf as[0]!
      if value.isAppOf ``Option.none then
        let compl ← semApp c ``Sem.Compl.ret #[← mkAppOptM ``Option.none #[some (mkConst ``Sem.Val)]]
        let next ← refine goal do
          semApp c (rule c "return_void")
            #[c.doc,c.method,c.state,ke,← packed c model]
        complete next c compl model k
      else
        let e := value.appArg!
        let (v,he) ← expression c e
        let compl ← semApp c ``Sem.Compl.ret #[← mkAppM ``Option.some #[v]]
        let next ← refine goal do
          semApp c (rule c "return")
            #[c.doc,c.method,c.state,e,v,ke,← packed c model,he]
        complete next c compl model k
    | ``Sem.Ir.Stmt.throw =>
      unless model.isAppOf ``JResult.throw do throwError "model has no throw"
      let exn := model.appArg!
      let eo ← semApp c ``Sem.exnOf #[c.doc,as[0]!]
      let he ← ClassFacts.refl eo
      goal.assign (← semApp c (rule c "throw") #[c.doc,c.method,c.state,as[0]!,exn,ke,he])
    | ``Sem.Ir.Stmt.ite =>
      let (b,hb) ← condition c as[0]!
      unless model.isAppOfArity ``ite 5 do throwError "model has no if"
      let ma := model.getAppArgs
      unless ← isDefEq ma[1]! (← mkEq b (mkConst ``Bool.true)) do throwError "model condition differs"
      let fn ← semApp c (rule c "if") #[c.doc,c.method,c.state,as[0]!,as[1]!,as[2]!,b,ke,
        ← packed c ma[3]!,← packed c ma[4]!,hb]
      let (p, branches) ← obligations fn 2
      let eq ← semApp c ``Sem.Tv.pack_if #[c.encode,c.heap,c.statics,b,ma[3]!,ma[4]!]
      goal.assign (← modelChanged c
        (← semApp c ``Sem.Tv.after #[← semApp c ``Sem.runStmt #[c.doc,c.method,c.state,stmt],ke]) eq p)
      let (_, yes) ← branches[0]!.intro `condition
      walk yes c as[1]! ma[3]! k (path ++ "/then") 0
      let (_, no) ← branches[1]!.intro `condition
      walk no c as[2]! ma[4]! k (path ++ "/else") 0
    | ``Sem.Ir.Stmt.switch =>
      let (v,he) ← expression c as[0]!
      let selector ← valuePayload v
      let eq ← semApp c ``Sem.Tv.switch_start #[c.doc,c.method,c.state,as[0]!,as[1]!,as[2]!,selector,ke,he]
      let next ← refine goal do
        semChange c eq (← packed c model)
      switchCases next c selector as[1]! as[2]! model k path 0
    | ``Sem.Ir.Stmt.block =>
      let next ← refine goal do
        semApp c (rule c "block")
          #[c.doc,c.method,c.state,as[0]!,as[1]!,ke,← packed c model]
      walk next c as[1]! model (← blockKont c as[0]! k) (path ++ "/body") 0
    | ``Sem.Ir.Stmt.brk =>
      let next ← refine goal do
        semApp c (rule c "break")
          #[c.doc,c.method,c.state,as[0]!,ke,← packed c model]
      complete next c (← semApp c ``Sem.Compl.brk #[as[0]!]) model k
    | ``Sem.Ir.Stmt.cont =>
      let next ← refine goal do
        semApp c (rule c "continue")
          #[c.doc,c.method,c.state,as[0]!,ke,← packed c model]
      complete next c (← semApp c ``Sem.Compl.cont #[as[0]!]) model k
    | ``Sem.Ir.Stmt.loop =>
      let next ← refine goal do
        semApp c (rule c "loop")
          #[c.doc,c.method,c.state,as[0]!,as[1]!,ke,← packed c model]
      if model.isAppOfArity ``Bind.bind 6 then
        let op := model.getAppArgs[4]!
        if let some join := c.regions[op.getAppFn]? then
          if let some init := join.initLoop then
            init (regionSource c) as[0]! as[1]! model k path
            let target ← relation c
              (← semApp c ``Sem.Tv.after #[← semApp c ``Sem.runLoop #[c.doc,c.method,c.state,as[0]!,as[1]!],ke])
              (← packed c model)
            return ← next.assign (← applyRegion c join model target)
        if let some name := op.getAppFn.constName? then
          if let some info := Lean.Elab.PartialFixpoint.eqnInfoExt.find? (← getEnv) name then
            return ← repeatingLoop next c as[0]! as[1]! model k path info
      let eq ← semApp c ``Sem.Tv.loop_unfold #[c.doc,c.method,c.state,as[0]!,as[1]!,ke]
      let next ← refine next do semChange c eq (← packed c model)
      let model ← inlineRegion model
      walk next c as[1]! model (← loopKont c as[0]! as[1]! k) (path ++ "/body") 0
    | ``Sem.Ir.Stmt.outlined =>
      let some id := (← irWhnf as[0]!).rawNatLit? | throwError "nonliteral outline id"
      let some (outline,index) := c.outlines[id]? | throwError "missing outline {id}"
      let os ← semApp c ``Sem.Ir.Method.outlines #[c.method]
      let pred ← withLocalDeclD `outline (mkConst ``Sem.Ir.Outline) fun o => do
        mkLambdaFVars #[o] (← mkAppM ``BEq.beq #[← semApp c ``Sem.Ir.Outline.id #[o],as[0]!])
      let selected ← mkAppM ``List.find? #[pred,os]
      let fn ← semApp c (rule c "outlined")
        #[c.doc,c.method,c.state,as[0]!,outline,ke,← packed c model]
      -- The cached record chooses the target in Meta. Its first-match lookup
      -- is checked by the kernel, without a second Meta scan of the list.
      let next ← refine goal do pure (mkApp fn (← mkEqRefl selected))
      let model ← inlineRegion model
      walk next c (← semApp c ``Sem.Ir.Outline.body #[outline]) model k s!"/outlines/{index}/body" 0
    | _ => throwError "no step lemma for {kind stmt}"

  /-- Generalize the loop's varying scalar inputs before creating its proof.
  The two directions use different induction hypotheses, never an equality
  hypothesis about an approximant. -/
  private partial def repeatingLoop (goal : MVarId) (c : Context) (id body model : Expr)
      (k : Kont) (path : String) (info : Lean.Elab.PartialFixpoint.EqnInfo) : MetaM Unit := do
    unless c.converging do throwError "loop induction requires convergence simulation"
    if c.backward && info.declNames.size > 1 then
      return ← mutualLoop goal c id body model k path info
    let op := model.getAppArgs[4]!
    let continuation := model.getAppArgs[5]!
    let fn := op.getAppFn
    let rootIndex ← PreparedComponent.memberIndex c.doc fn info
    let perm := info.fixedParamPerms.perms[rootIndex]!
    let fixed := perm.pickFixed op.getAppArgs
    let varyingType ← perm.instantiateForall (← inferType fn) fixed
    let parameterNames ← PreparedComponent.modelParameterNames c.doc fn
    let assigned ← assignedIn c body
    let bindings := c.bindings.filter fun b =>
      !assigned.contains b.name || parameterNames.contains b.modelName
    let ke ← kontExpr c k
    let varyCount := perm.pickVarying op.getAppArgs |>.size
    let context := fun (xs : Array Expr) (locals : Expr) => do
      let args := perm.buildArgs fixed xs
      let mut bindings := bindings
      for i in [:args.size] do
        if let some j := bindings.findIdx? (·.modelName == parameterNames[i]!) then
          let b := bindings[j]!
          bindings := bindings.set! j {b with value := ← mkAppM (headName b.value) #[args[i]!]}
        else unless ← isDefEq (← inferType args[i]!) (mkConst ``Unit) do
          throwError "no IR local for loop parameter {parameterNames[i]!}"
      let pairTy ← mkAppM ``Prod #[mkConst ``String,mkConst ``Sem.Val]
      let pairs ← bindings.reverse.toList.mapM fun b => mkAppM ``Prod.mk #[mkStrLit b.name,b.value]
      let names ← mkListLit pairTy pairs
      let state ← semApp c ``Sem.St.mk #[locals,c.heap,c.statics]
      let old := perm.pickVarying op.getAppArgs
      let cont := continuation.replace fun e =>
        if e.isFVar then (old.findIdx? (· == e)).map fun i => xs[i]! else none
      -- Retain facts about fixed inputs from before the loop. Facts about
      -- an old varying input cannot match its fresh generalized variable;
      -- all uses still require the original typed expression equality.
      pure (({c with bindings,names,state} : Context),args,cont)
    let runType ← inferType (← semApp c ``Sem.runLoop #[c.doc])
    let motive ← withLocalDeclD `approx (if c.backward then varyingType else runType) fun approx => do
      forallTelescope varyingType fun xs _ => do
        withLocalDeclD `locals (mkConst ``Sem.Locals) fun locals => do
          let (c',args,cont) ← context xs locals
          withLocalDeclD `sim (← semApp c ``Sem.Sim #[c.doc,c'.state,c'.names]) fun sim => do
            let sem ← if c.backward then semApp c ``Sem.runLoop #[c.doc,c.method,c'.state,id,body]
              else pure (mkAppN approx #[c.method,c'.state,id,body])
            let model := if c.backward then mkAppN approx xs else mkAppN fn args
            let model ← mkAppM ``Bind.bind #[model,cont]
            let target ← relation c' (← semApp c ``Sem.Tv.after #[sem,ke]) (← packed c' model)
            mkLambdaFVars #[approx] (← mkForallFVars (xs ++ #[locals,sim]) target)
    let adm ← Induction.admissible motive
    let induction ← if c.backward then do
        let name ← realizeGlobalConstNoOverloadCore (fn.constName! ++ `fixpoint_induct)
        pure (mkAppN (mkConst name) (fixed ++ #[motive,adm]))
      else semApp c ``Sem.Tv.loop_induct #[c.doc,motive,adm]
    let ty ← whnf (← inferType induction)
    unless ty.isForall do throwError "invalid loop induction principle"
    let step ← mkFreshExprMVar ty.bindingDomain!
    let proof := mkApp induction step
    let applied := mkAppN proof ((perm.pickVarying op.getAppArgs).push (← semApp c ``Sem.St.locals #[c.state]))
    let appliedType ← whnf (← inferType applied)
    let sim ← projectSim c appliedType.bindingDomain!.getAppArgs[2]!
    unless ← isDefEq (← inferType (mkApp applied sim)) (← goal.getType) do
      throwError "initial loop state differs from the model call"
    goal.assign (mkApp applied sim)
    let (approx,step) ← step.mvarId!.intro `approx
    let (ih,step) ← step.intro `loopIH
    let (xs,step) ← step.introNP varyCount
    let (locals,step) ← step.intro `locals
    let (sim,step) ← step.intro `sim
    step.withContext do
      let approx := mkFVar approx
      let (c',args,cont) ← context (xs.map mkFVar) (mkFVar locals)
      let c' := {c' with sim := mkFVar sim}
      let actual := mkAppN fn args
      let equation ← if c.backward then pure none else
        some <$> PreparedFixedPoint.unfold c.doc fn args
      let expanded ← if let some eq := equation then
          pure (← inferType eq).getAppArgs[2]!
        else do
          let value := info.value.beta args
          pure (value.replace fun e =>
            if e.getAppFn == fn then some (mkAppN approx (perm.pickVarying e.getAppArgs)) else none)
      let expanded ← mkAppM ``Bind.bind #[expanded,cont]
      let rawModel ← mkAppM ``Bind.bind #[actual,cont]
      let recur ← withLocalDeclD `state (mkConst ``Sem.St) fun s => do
        let run ← if c.backward then semApp c ``Sem.runLoop #[c.doc,c.method,s,id,body]
          else pure (mkAppN approx #[c.method,s,id,body])
        mkLambdaFVars #[s] run
      let eq ← if c.backward then semApp c ``Sem.Tv.loop_unfold #[c.doc,c.method,c'.state,id,body,ke]
        else semApp c ``Sem.Tv.loopStep_exec #[c.doc,approx,c.method,c'.state,id,body,ke]
      let step ← refine step do semChange c' eq (← packed c' (if c.backward then expanded else rawModel))
      let step ← if let some eq := equation then do
        let wrap ← withLocalDeclD `result (← inferType actual) fun r => do
          mkLambdaFVars #[r] (← packed c' (← mkAppM ``Bind.bind #[r,cont]))
        let eq ← mkAppM ``congrArg #[wrap,eq]
        let sem := (← step.getType).getAppArgs[2]!
        refine step do modelChange c' sem eq
      else pure step
      let edge : Repeat := {
        model := (if c.backward then approx else fn)
        perm := (if c.backward then Array.replicate varyCount none else perm)
        proof := some (mkFVar ih)
        names := .ofArray (c'.bindings.map (·.name)) }
      let action := fun step c' => do
        walk step c' body expanded (← repeatKont c' id recur edge k) (path ++ "/body") 0
      if info.declNames.size == 1 then action step c'
      else forwardRegions step c' info fn rootIndex fixed assigned action

  /-- Forward helper proofs are ordinary shared continuations under the
  semantic loop IH. They unfold one equation, and never chase the fixed point. -/
  private partial def forwardRegions (goal : MVarId) (c : Context)
      (info : Lean.Elab.PartialFixpoint.EqnInfo) (root : Expr) (rootIndex : Nat)
      (fixed : Array Expr) (assigned : Std.HashSet String)
      (action : MVarId → Context → MetaM Unit) : MetaM Unit := do
    let mode := if c.calls.isSome then PreparedHelperOrder.Mode.loop else .all
    let order ← regionOrder c.doc root info rootIndex mode c.arrayScopes
    forwardRegion goal c info root fixed assigned order
      (if c.calls.isSome then some (some root.constName!) else none) action

  private partial def forwardRegion (goal : MVarId) (c : Context)
      (info : Lean.Elab.PartialFixpoint.EqnInfo) (root : Expr) (fixed : Array Expr)
      (assigned : Std.HashSet String) (order : List Nat)
      (scope : Option (Option Name))
      (action : MVarId → Context → MetaM Unit) : MetaM Unit := do
    match order with
    | [] => action goal c
    | i :: order =>
      let fn := mkConst info.declNames[i]! root.constLevels!
      if ← PreparedComponent.registered c.doc then
        if let some expected := scope then
          let some recorded := c.arrayScopes[fn.constName!]?
            | throwError (MessageData.tagged missingBackwardRecordTag "tv.helper.scope.mismatch")
          unless recorded == expected do throwError "tv.helper.scope.mismatch"
          PreparedHelperOrder.checkScope c.doc fn expected
      let perm := info.fixedParamPerms.perms[i]!
      let ty ← perm.instantiateForall (← inferType fn) fixed
      let parameterNames ← PreparedComponent.modelParameterNames c.doc fn
      let proofType ← mkFreshExprMVar (mkSort .zero)
      let proofValue ← mkFreshExprMVar proofType
      let (proof,next) ← introduceLet goal `tvRegion proofType proofValue
      let lctx ← getLCtx
      let instances ← getLocalInstances
      let initProof := fun source model rest k path index => do
        if ← proofValue.mvarId!.isAssigned then return
        let model ← closeHelperAliases lctx model
        withLCtx lctx instances do
          let incoming ← joinInputs c rest k
          let outerBindings := c.bindings.filter (fun b => incoming.contains b.name)
          let context := helperContext {c with bindings := outerBindings} assigned
            parameterNames perm fixed source.bindings
          let target ← forallTelescope ty fun xs _ => do
            withLocalDeclD `locals (mkConst ``Sem.Locals) fun locals => do
              let (c',args) ← context xs locals
              withLocalDeclD `sim (← semApp c ``Sem.Sim #[c.doc,c'.state,c'.names]) fun sim => do
                let model ← helperModel model perm xs (mkAppN fn args)
                mkForallFVars (xs ++ #[locals,sim])
                  (← relation c' (← execExpr c' rest k) (← packed c' model))
          proofType.mvarId!.assign target
          let (xs,step) ← proofValue.mvarId!.introNP (← forallTelescope ty fun xs _ => pure xs.size)
          let (locals,step) ← step.intro `locals
          let (sim,step) ← step.intro `sim
          step.withContext do
            let xs := xs.map mkFVar
            let (c',args) ← context xs (mkFVar locals)
            let c' := {c' with sim := mkFVar sim,joinNeeds := .ofArray (c'.bindings.map (·.name))}
            let eq ← PreparedFixedPoint.unfold c.doc fn args
            let actual := mkAppN fn args
            let expanded ← helperModel model perm xs (← inferType eq).getAppArgs[2]!
            let wrap ← withLocalDeclD `result (← inferType actual) fun r => do
              mkLambdaFVars #[r] (← packed c' (← helperModel model perm xs r))
            let eq ← mkAppM ``congrArg #[wrap,eq]
            let step ← refine step do modelChange c' (← execExpr c' rest k) eq
            walk step c' rest expanded k path index
      let regions := c.regions.insert fn {model := fn,perm,proof,initProof}
      next.withContext <| forwardRegion next {c with regions} info root fixed assigned order scope action
      unless ← proofValue.mvarId!.isAssigned do throwError "unused mutual helper"

  /-- Each backward helper has its own admissible motive and step. Program
  points are learned at checked jumps; only IHs, never unfinished proofs, are
  used along cycles. Lean's step masks follow the used recursive constants. -/
  private partial def mutualLoop (goal : MVarId) (c : Context) (id body model : Expr)
      (k : Kont) (path : String) (info : Lean.Elab.PartialFixpoint.EqnInfo) : MetaM Unit := do
    let fn := (regionOp model).getAppFn
    let rootIndex ← PreparedComponent.memberIndex c.doc fn info
    let perms := info.fixedParamPerms.perms
    let fixed := perms[rootIndex]!.pickFixed (regionOp model).getAppArgs
    let layout ← PreparedComponentLayout.get c.doc fn info
    let fns := layout.model
    let types := layout.typeAt fixed
    let parameters := layout.parameters
    let obligations ← ContextualComponent.create c.doc layout fixed
    let assigned ← assignedIn c body
    let points ← IO.mkRef ({} : PersistentHashMap Nat RegionPoint)
    let pending ← IO.mkRef (#[] : Array Nat)
    let lctx ← getLCtx
    let instances ← getLocalInstances
    let initPoint := fun i source sourcePerm model rest k path index => do
      if ((← points.get).find? i).isSome then return
      if c.backward && i != rootIndex then c.recordRegion info.declNames[i]! (some info.declNames[rootIndex]!)
      let model ← closeHelperAliases lctx model
      withLCtx lctx instances do
        let context := helperContext c assigned (parameters i) perms[i]! fixed source
        let modelAt := fun f xs => do helperModel model sourcePerm xs (mkAppN f xs)
        let motive ← withLocalDeclD `approx (types i) fun approx => do
          forallTelescope (types i) fun xs _ => do
            withLocalDeclD `locals (mkConst ``Sem.Locals) fun locals => do
              let (c',_) ← context xs locals
              withLocalDeclD `sim (← semApp c ``Sem.Sim #[c.doc,c'.state,c'.names]) fun sim => do
                let sem ← if i == rootIndex then
                    semApp c ``Sem.Tv.after #[← semApp c ``Sem.runLoop #[c.doc,c.method,c'.state,id,body],← kontExpr c k]
                  else execExpr c' rest k
                mkLambdaFVars #[approx] (← mkForallFVars (xs ++ #[locals,sim])
                  (← relation c' sem (← packed c' (← modelAt approx xs))))
        obligations.assignMotive i motive
        points.modify (·.insert i {context,model := modelAt,body := rest,kont := k,path,index})
        pending.modify (·.push i)
    initPoint rootIndex c.bindings perms[rootIndex]! model body k (path ++ "/body") 0
    let some rootPoint := (← points.get).find? rootIndex | throwError "missing loop root point"
    let rootNames ← forallTelescope (types rootIndex) fun xs _ =>
      withLocalDeclD `locals (mkConst ``Sem.Locals) fun locals => do
        let (rootContext,_) ← rootPoint.context xs locals
        pure (Std.HashSet.ofArray (rootContext.bindings.map (·.name)))
    let mut cursor := 0
    while cursor < (← pending.get).size do
      let i := (← pending.get)[cursor]!
      cursor := cursor + 1
      let some point := (← points.get).find? i | throwError "missing mutual-helper point"
      let step ← obligations.step i
      let some member := Lean.Elab.PartialFixpoint.eqnInfoExt.find? (← getEnv) info.declNames[i]!
        | throwError "missing mutual-helper metadata"
      let used ← PreparedComponent.usedMembers c.doc (fns i) member
      let count := used.size
      let (approxIds,step) ← step.mvarId!.introNP count
      let (ihIds,step) ← step.introNP count
      let mut approxs : PersistentHashMap Nat Expr := {}
      let mut ihs := approxs
      for pos in [:used.size] do
        let j := used[pos]!
        approxs := approxs.insert j (mkFVar approxIds[pos]!)
        ihs := ihs.insert j (mkFVar ihIds[pos]!)
      let varyCount ← forallTelescope (types i) fun xs _ => pure xs.size
      let (xs,step) ← step.introNP varyCount
      let (locals,step) ← step.intro `locals
      let (sim,step) ← step.intro `sim
      step.withContext do
        let xs := xs.map mkFVar
        let (c',args) ← point.context xs (mkFVar locals)
        let edge : Repeat := {
          model := (approxs.find? rootIndex).getD fn
          perm := Array.replicate (← forallTelescope (types rootIndex) fun xs _ => pure xs.size) none
          proof := (ihs.find? rootIndex)
          names := rootNames }
        let k := replaceRepeat point.kont id edge
        let mut regions := c.regions
        for j in used do
          if j == rootIndex then continue
          if let (some approx,some ih) := ((approxs.find? j),(ihs.find? j)) then
            let varyingPerm := Array.replicate (← forallTelescope (types j) fun xs _ => pure xs.size) none
            let initProof := fun source model rest k path index => initPoint j source.bindings varyingPerm model rest k path index
            regions := regions.insert approx {model := approx,perm := varyingPerm,proof := ih,initProof}
        let c' := {c' with sim := mkFVar sim,regions,joinNeeds := .ofArray (c'.bindings.map (·.name))}
        let value := (member.value.beta args).replace fun e =>
          if let some j := layout.indices.find? (e.getAppFn.constName?.getD .anonymous) then
            (approxs.find? j).map fun approx => mkAppN approx (perms[j]!.pickVarying e.getAppArgs)
          else none
        let expanded ← point.model (← mkLambdaFVars xs value) xs
        if i == rootIndex then
          let ke ← kontExpr c' k
          let eq ← semApp c ``Sem.Tv.loop_unfold #[c.doc,c.method,c'.state,id,body,ke]
          let step ← refine step do semChange c' eq (← packed c' expanded)
          let recur ← withLocalDeclD `state (mkConst ``Sem.St) fun s => do
            mkLambdaFVars #[s] (← semApp c ``Sem.runLoop #[c.doc,c.method,s,id,body])
          walk step c' body expanded (← repeatKont c' id recur edge k) point.path point.index
        else walk step c' point.body expanded k point.path point.index
    unless cursor == layout.size do throwError "unreachable helper in mutual loop group"
    let induction ← if ← PreparedFixedPoint.isPrepared c.doc fn then
        obligations.assemblePacked rootIndex
      else do
        let name ← realizeGlobalConstNoOverloadCore (fn.constName! ++ `fixpoint_induct)
        obligations.assemble (mkConst name fn.constLevels!)
    let initial := perms[rootIndex]!.pickVarying (regionOp model).getAppArgs
    let applied := mkAppN induction (initial.push (← semApp c ``Sem.St.locals #[c.state]))
    let ty ← whnf (← inferType applied)
    let applied := mkApp applied (← projectSim c ty.bindingDomain!.getAppArgs[2]!)
    unless ← isDefEq (← inferType applied) (← goal.getType) do
      throwError "initial mutual loop state differs from the model call"
    goal.assign applied

  /-- A lifted scalar call. The callee certificate is universally quantified;
  no caller branch fact or selected test input can enter its proof. -/
  private partial def callStatement (goal : MVarId) (c : Context) (stmt call model : Expr)
      (k : Kont) (_path : String) : MetaM Unit := goal.withContext do
    unless c.converging do throwError "calls require convergence simulation"
    let destination ← irWhnf (← mkAppM ``Prod.fst #[call])
    let pair ← mkAppM ``Prod.snd #[call]
    let target ← irWhnf (← mkAppM ``Prod.fst #[pair])
    let args ← mkAppM ``Prod.snd #[pair]
    let .lit (.strVal targetId) := target | throwError "nonliteral call target"
    let callee ← c.findCallee targetId
    unless model.isAppOfArity ``Bind.bind 6 do throwError "model has no call binding"
    let ma := model.getAppArgs
    let op := ma[4]!
    let cont := ma[5]!
    let fn := op.getAppFn
    unless fn.isConst || fn.isFVar do throwError "callee is not a model function or induction approximant"
    let fnType ← whnf (← inferType fn)
    let dummy := fnType.isForall && fnType.bindingDomain!.isConstOf ``Unit
    let calleeModel := if dummy then mkApp fn (mkConst ``Unit.unit) else fn
    let xs := if dummy then #[] else op.getAppArgs
    if dummy then
      unless ← isDefEq op calleeModel do throwError "nullary callee dummy argument differs"
    let certificate ← tryCatchRuntimeEx (c.proveCallee c.backward callee calleeModel) fun err => do
      let message := err.toMessageData
      throwError "{message}\nin callee {targetId}"
    let applied := mkAppN certificate (xs ++ #[c.heap,c.statics])
    let certificateType := (← inferType applied).headBeta
    unless certificateType.isAppOfArity ``Sem.Tv.Convergence.Simulates 4 do
      throwError "invalid one-way callee simulation"
    unless ← isDefEq certificateType.getAppArgs[1]! (direction c) do
      throwError "callee simulation has the wrong direction"
    let sem := certificateType.getAppArgs[2]!
    let result := certificateType.getAppArgs[3]!
    let entry := sem.getAppArgs[sem.getAppNumArgs - 2]!
    let encode := result.getAppArgs[1]!
    let (vs,ha) ← arguments c args
    let selected ← semApp c ``Sem.findMethod #[c.doc,target]
    let selectedProof ← if (← Source.find? (← mkAppM ``Sem.Ir.Doc.methods #[c.doc])).isSome then
        MethodLookup.proof c.doc target
      else mkEqRefl selected
    let entered ← semApp c ``Sem.callEntry #[c.doc,c.state,callee,vs]
    let expected ← mkAppM ``Option.some #[entry]
    unless ← isDefEq entered expected do throwError "callee arguments differ from the model call"
    let hc := applied
    let ke ← kontExpr c k
    let next ← refine goal do
      semApp c (rule c "call") #[c.doc,c.method,callee,c.state,entry,stmt,destination,target,args,vs,
        encode,op,ke,← packed c model,← mkEqRefl (← semApp c ``Sem.callNode #[stmt]),ha,
        selectedProof,← mkEqRefl entered,hc]
    let semNext ← semApp c ``Sem.Tv.callNext #[encode,c.state,destination,ke]
    let bind ← mkAppM ``Bind.bind #[op,semNext]
    let eq ← semApp c ``Sem.Tv.pack_bind #[c.encode,c.heap,c.statics,op,cont]
    let next ← refine next do modelChange c bind eq
    let modelNext ← withLocalDeclD `result ma[2]! fun x => do
      mkLambdaFVars #[x] (← packed c (mkApp cont x).headBeta)
    let next ← refine next do semApp c (rule c "bind") #[op,semNext,modelNext]
    let (x,next) ← next.intro `callResult
    next.withContext do
      let x := mkFVar x
      let tail := (mkApp cont x).headBeta
      if destination.isAppOf ``Option.none then
        return ← complete next c (mkConst ``Sem.Compl.normal) tail k
      let nameExpr := destination.appArg!
      let .lit (.strVal name) := nameExpr | throwError "nonliteral call destination"
      let encoded ← irWhnf (mkApp encode x)
      unless encoded.isAppOfArity ``Option.some 2 do throwError "assigned call has no return value"
      let value ← irWhnf (← semApp c ``Sem.widen #[encoded.appArg!])
      -- Narrow returns have a separate widening let in the generated model.
      let (value,tail,modelName,next) ← if (headName encoded.appArg!) != headName value then do
        let (next,tail) ← modelNode next c tail
        let .letE n ty v rest _ := tail | throwError "model has no narrow-return widening"
        unless ← isDefEq v (← valuePayload value) do throwError "call return widening differs"
        let (bound,next) ← introduceLet next n ty v
        next.withContext do
          pure (← mkAppM (headName value) #[bound],rest.instantiate1 bound,n,next)
      else
        let n ← lambdaTelescope cont fun ys _ => do pure (← ys[0]!.fvarId!.getDecl).userName
        pure (value,tail,n,next)
      next.withContext do
        let pair ← mkAppM ``Prod.mk #[nameExpr,value]
        let names ← mkAppM ``List.cons #[pair,c.names]
        let (ns,next) ← introduceLet next `tvCallNames (← inferType names) names
        next.withContext do
          let post ← semApp c ``Sem.St.bind #[c.state,nameExpr,value]
          let sim := mkAppN (mkConst ``Sem.sim_assign) #[c.doc,c.state,c.names,c.sim,nameExpr,value]
          let (st,hs,next) ← abstractLocals next c post ns sim tail ke
          next.withContext do
            let shadowed := c.bindings.any (·.name == name)
            let bindings := if shadowed then c.bindings.map (fun b => if b.name == name then ⟨name,value,modelName⟩ else b)
              else c.bindings.push ⟨name,value,modelName⟩
            let full := {c with
              localSteps := if c.localSteps < 8 then c.localSteps + 1 else 0
              state := st,names := ns,sim := hs,bindings}
            if !shadowed then
              return ← complete next full (mkConst ``Sem.Compl.normal) tail k
            let compact ← replacedNames c.names nameExpr value
            let (names,next) ← introduceLet next `tvLiveNames (← inferType compact) compact
            next.withContext do
              let sim := mkAppN (mkConst ``Sem.sim_replace) #[c.doc,st,c.names,nameExpr,value,hs]
              let (hs,next) ← introduceLet next `tvLiveSim (← semApp c ``Sem.Sim #[c.doc,st,names]) sim
              complete next {full with names,sim := hs} (mkConst ``Sem.Compl.normal) tail k

  private partial def switchCases (goal : MVarId) (c : Context) (selector cs default model : Expr)
      (k : Kont) (path : String) (index : Nat) : MetaM Unit := goal.withContext do
    if let some (next,model') ← pushModelBind goal c model then
      return ← switchCases next c selector cs default model' k path index
    let cs ← irWhnf cs
    let ke ← kontExpr c k
    if cs.isAppOf ``List.nil then
      let eq ← semApp c ``Sem.Tv.cases_nil #[c.doc,c.method,c.state,selector,default,ke]
      let next ← refine goal do
        semChange c eq (← packed c model)
      return ← walk next c default model k (path ++ "/default") 0
    unless cs.isAppOfArity ``List.cons 3 do throwError "invalid switch cases"
    let pair ← irWhnf cs.getAppArgs[1]!
    let keys := pair.getAppArgs[2]!
    let body := pair.getAppArgs[3]!
    let rest := cs.getAppArgs[2]!
    let parse ← semApp c ``Sem.Tv.caseKeys #[keys]
    let parsed ← irWhnf parse
    unless parsed.isAppOfArity ``Option.some 2 do throwError "invalid switch key"
    let ks := parsed.appArg!
    let pred ← semApp c ``Sem.Tv.keyTest #[selector,ks]
    let model ← modelHead model
    unless model.isAppOfArity ``ite 5 do throwError "model has no ordered switch test"
    let ma := model.getAppArgs
    unless ← isDefEq ma[1]! (← mkEq pred (mkConst ``Bool.true)) do throwError "model switch keys differ"
    let fn ← semApp c (rule c "cases") #[c.doc,c.method,c.state,selector,keys,body,rest,default,ke,ks,
      ← packed c ma[3]!,← packed c ma[4]!,← mkEqRefl parse]
    let (p, branches) ← obligations fn 2
    let eq ← semApp c ``Sem.Tv.pack_if #[c.encode,c.heap,c.statics,pred,ma[3]!,ma[4]!]
    goal.assign (← modelChanged c
      (← semApp c ``Sem.Tv.casesExec #[c.doc,c.method,c.state,selector,cs,default,ke]) eq p)
    let (_, yes) ← branches[0]!.intro `key
    walk yes c body ma[3]! k s!"{path}/cases/{index}/body" 0
    let (_, no) ← branches[1]!.intro `key
    switchCases no c selector rest default ma[4]! k path (index+1)

  private partial def complete (goal : MVarId) (c : Context) (compl model : Expr) (k : Kont) : MetaM Unit :=
    goal.withContext do
      match k with
      | .seq rest path index outer _ =>
        if compl.isConstOf ``Sem.Compl.normal then walk goal c rest model outer path index
        else complete goal c compl model outer
      | .block id outer _ =>
        if compl.isAppOf ``Sem.Compl.brk then
          if ← isDefEq compl.appArg! id then
            return ← complete goal c (mkConst ``Sem.Compl.normal) model outer
        complete goal c compl model outer
      | .loop id _ outer _ =>
        if compl.isConstOf ``Sem.Compl.normal then
          throwError "recursive loop induction hypothesis required"
        if compl.isAppOf ``Sem.Compl.cont then
          if ← isDefEq compl.appArg! id then
            throwError "recursive loop induction hypothesis required"
        if compl.isAppOf ``Sem.Compl.brk then
          if ← isDefEq compl.appArg! id then
            return ← complete goal c (mkConst ``Sem.Compl.normal) model outer
        complete goal c compl model outer
      | .repeat id _ edge outer _ =>
        let repeating ← if compl.isConstOf ``Sem.Compl.normal then pure true
          else if compl.isAppOf ``Sem.Compl.cont then isDefEq compl.appArg! id
          else pure false
        if repeating then
          if let some (next,model') ← pushModelBind goal c model then
            return ← complete next c compl model' k
          let model ← modelHead model
          if let some (next,model') ← pushModelBind goal c model then
            return ← complete next c compl model' k
          unless model.isAppOfArity ``Bind.bind 6 do throwError "model has no loop repeat"
          let op := model.getAppArgs[4]!
          if let some join := c.regions[op.getAppFn]? then
            if ← join.isLoop then
              return ← goal.assign (← applyRegion c join model (← goal.getType))
          if op.getAppFn != edge.model then
            if let some join := c.regions[op.getAppFn]? then
              let empty ← mkListLit (mkConst ``Sem.Ir.Stmt) []
              let eq ← semApp c ``Sem.Tv.exec_nil #[c.doc,c.method,c.state,← kontExpr c k]
              let next ← refine goal do semChange c (← mkEqSymm eq) (← packed c model)
              let p ← useRegion c join model empty k "/repeat" 0
              unless ← isDefEq (← inferType p) (← next.getType) do
                throwError "mutual-helper continuation differs from the repeat edge"
              return ← next.assign p
          unless op.getAppFn == edge.model do throwError "model repeats a different loop"
          let some ih := edge.proof | throwError "loop repeat has no induction hypothesis"
          let proof := mkAppN ih (edge.perm.pickVarying op.getAppArgs)
          let proof := mkApp proof (← semApp c ``Sem.St.locals #[c.state])
          let ty ← whnf (← inferType proof)
          unless ty.isForall && ty.bindingDomain!.isAppOfArity ``Sem.Sim 3 do
            throwError "invalid loop induction boundary"
          let proof := mkApp proof (← projectSim c ty.bindingDomain!.getAppArgs[2]!)
          unless ← isDefEq (← inferType proof) (← goal.getType) do
            throwError "loop repeat state or continuation differs"
          return ← goal.assign proof
        if compl.isAppOf ``Sem.Compl.brk then
          if ← isDefEq compl.appArg! id then
            return ← complete goal c (mkConst ``Sem.Compl.normal) model outer
        complete goal c compl model outer
      | .finish =>
        if !c.converging then return ← goal.refl
        let target ← goal.getType
        let a := target.getAppArgs
        unless ← isDefEq a[2]! a[3]! do throwError "completion differs from the model result"
        goal.assign (← semApp c ``Sem.Tv.Convergence.refl #[direction c,a[2]!])

  /-- One goal-directed proof of a join's continuation. Its lexical context
  excludes branch assumptions and temporary bindings at the first jump. -/
  private partial def withJoin (goal : MVarId) (c : Context) (model value : Expr)
      (continuation : Option Expr)
      (required : Std.HashSet String)
      (action : MVarId → Context → MetaM Unit) : MetaM Unit := do
    let value := value.consumeMData
    let lctx ← getLCtx
    let instances ← getLocalInstances
    let proofType ← mkFreshExprMVar (mkSort .zero)
    let proofValue ← mkFreshExprMVar proofType
    let parameterNames ← lambdaTelescope value fun xs _ =>
      xs.mapM fun x => return (← x.fvarId!.getDecl).userName
    let mut captures := (collectFVars {} value).fvarIds
    if let some cont := continuation then
      captures := captures ++ (collectFVars {} cont).fvarIds
    for id in c.suffixes.reverse do
      if captures.contains id then
        if let some body := (← id.getDecl).value? then
          for dependency in (collectFVars {} body).fvarIds do
            if !captures.contains dependency then captures := captures.push dependency
    for join in c.joins do
      if captures.contains join.model.fvarId! then
        for id in join.captures do
          if !captures.contains id then captures := captures.push id
    let (proof, next) ← introduceLet goal `tvJoin proofType proofValue
    let joinContext := fun (required : Std.HashSet String) (captures : Array FVarId)
        (incoming : Std.HashSet String)
        (xs : Array Expr) (info : Array (Option (String × Name))) => do
      let mut bindings := #[]
      for b in c.bindings.reverse do
        if !incoming.contains b.name then continue
        let v ← valuePayload b.value
        if ((v.isFVar && captures.contains v.fvarId!) || required.contains b.name) &&
            !(bindings.any (·.name == b.name)) then
          bindings := bindings.push b
      for i in [:xs.size] do
        if let some (name,ctor) := info[i]! then
          bindings := bindings.filter (·.name != name) |>.push ⟨name,← mkAppM ctor #[xs[i]!],parameterNames[i]!⟩
        else unless ← isDefEq (← inferType xs[i]!) (mkConst ``Unit) do
          throwError "no IR name for join parameter {parameterNames[i]!}"
      let pairTy ← mkAppM ``Prod #[mkConst ``String,mkConst ``Sem.Val]
      let pairs ← bindings.reverse.toList.mapM fun b => mkAppM ``Prod.mk #[mkStrLit b.name,b.value]
      return (bindings, ← mkListLit pairTy pairs)
    let initProof := fun info rest k path index wrap => do
      let incoming ← joinInputs c rest k
      -- A factored model suffix can be introduced after the join's lexical
      -- context. Close those data lets once, without abstracting any proof.
      let (wrap,closedNames) ← lambdaTelescope value fun xs _ => do
        withLocalDeclD `result (← inferType (mkAppN model xs)) fun result => do
          let wrapped ← wrap result
          let mut pending := (collectFVars {} wrapped).fvarIds
          let mut seen : Std.HashSet FVarId := {}
          let mut lets := #[]
          while let some id := pending.back? do
            pending := pending.pop
            if id == result.fvarId! || (lctx.find? id).isSome || seen.contains id then continue
            seen := seen.insert id
            let decl ← id.getDecl
            let some body := decl.value? | throwError "join continuation captures a branch-local value"
            if ← isProp decl.type then throwError "join continuation captures a proof"
            lets := lets.push (decl.index,mkFVar id)
            pending := pending ++ (collectFVars {} body).fvarIds ++ (collectFVars {} decl.type).fvarIds
          let ordered := (lets.qsort (fun a b => a.1 < b.1)).map (·.2)
          let wrapped ← mkLetFVars ordered wrapped (generalizeNondepLet := false)
          let names ← ordered.mapM fun x => return (← x.fvarId!.getDecl).userName
          return (← mkLambdaFVars #[result] wrapped,names)
      let mut closedSuffixes := c.closedSuffixes
      for n in closedNames do closedSuffixes := closedSuffixes.insert n
      let mut fullCaptures := captures ++ (collectFVars {} wrap).fvarIds
      for id in c.suffixes.reverse do
        if fullCaptures.contains id then
          if let some body := (← id.getDecl).value? then
            for dependency in (collectFVars {} body).fvarIds do
              if !fullCaptures.contains dependency then fullCaptures := fullCaptures.push dependency
      for join in c.joins do
        if fullCaptures.contains join.model.fvarId! then
          for id in join.captures do
            if !fullCaptures.contains id then fullCaptures := fullCaptures.push id
      withLCtx lctx instances do
        -- Only the obligation's type is abstracted here, before its proof exists.
        -- The recursive walk introduces these binders via delayed assignments.
        let ty ← lambdaTelescope value fun xs _ => do
          let (_, names) ← joinContext required fullCaptures incoming xs info
          withLocalDeclD `locals (mkConst ``Sem.Locals) fun locals => do
            let state ← semApp c ``Sem.St.mk #[locals,c.heap,c.statics]
            withLocalDeclD `sim (← semApp c ``Sem.Sim #[c.doc,state,names]) fun sim => do
              let target ← relation c (← execExpr {c with state} rest k) (← packed c (mkApp wrap (mkAppN model xs)).headBeta)
              mkForallFVars (xs ++ #[locals,sim]) target
        proofType.mvarId!.assign ty
        let (ids, root) ← proofValue.mvarId!.introN parameterNames.size parameterNames.toList
        let (locals, root) ← root.intro `locals
        let (sim, root) ← root.intro `sim
        root.withContext do
          let xs := ids.map mkFVar
          let (bindings, names) ← joinContext required fullCaptures incoming xs info
          let state ← semApp c ``Sem.St.mk #[mkFVar locals,c.heap,c.statics]
          walk root {c with state,names,sim := mkFVar sim,bindings,closedSuffixes} rest (mkApp wrap (mkAppN model xs)).headBeta k path index
    let join : Join := {model,proof,proofType,parameterNames,captures,initProof}
    next.withContext <| action next {c with joins := c.joins.push join}
    unless ← proofValue.mvarId!.isAssigned do throwError "unused model join"
end

mutual
  private partial def preserve (goal : MVarId) (doc m body : Expr) : MetaM Unit := goal.withContext do
    let list ← irWhnf body
    if list.isAppOf ``List.nil then
      return ← goal.assign (← mkAppM ``Sem.Tv.preserves_nil #[doc,m])
    unless list.isAppOfArity ``List.cons 3 do throwError "invalid statement array"
    let stmt ← irWhnf list.getAppArgs[1]!
    let rest := list.getAppArgs[2]!
    let (p, children) ← obligations (← mkAppM ``Sem.Tv.preserves_cons #[doc,m,stmt,rest]) 2
    goal.assign p
    preserveStatement children[0]! doc m stmt
    preserve children[1]! doc m rest

  private partial def preserveStatement (goal : MVarId) (doc m stmt : Expr) : MetaM Unit := goal.withContext do
    let as := stmt.getAppArgs
    match headName stmt with
    | ``Sem.Ir.Stmt.assign =>
      let shape ← mkAppM ``Sem.Tv.scalarAssignment #[as[1]!]
      goal.assign (← mkAppM ``Sem.Tv.preserves_assign #[doc,m,as[0]!,as[1]!,as[2]!,← mkEqRefl shape])
    | ``Sem.Ir.Stmt.checkDivisor => goal.assign (← mkAppM ``Sem.Tv.preserves_check #[doc,m,as[0]!])
    | ``Sem.Ir.Stmt.ret => goal.assign (← mkAppM ``Sem.Tv.preserves_return #[doc,m,as[0]!])
    | ``Sem.Ir.Stmt.throw => goal.assign (← mkAppM ``Sem.Tv.preserves_throw #[doc,m,as[0]!])
    | ``Sem.Ir.Stmt.ite =>
      let (p, children) ← obligations (← mkAppM ``Sem.Tv.preserves_if #[doc,m,as[0]!,as[1]!,as[2]!]) 2
      goal.assign p
      preserve children[0]! doc m as[1]!
      preserve children[1]! doc m as[2]!
    | ``Sem.Ir.Stmt.switch =>
      let (p, children) ← obligations (← mkAppM ``Sem.Tv.preserves_switch #[doc,m,as[0]!,as[1]!,as[2]!]) 2
      goal.assign p
      preserve children[0]! doc m as[2]!
      preserveCases children[1]! doc m as[1]!
    | ``Sem.Ir.Stmt.block =>
      let next ← refine goal <| mkAppM ``Sem.Tv.preserves_block #[doc,m,as[0]!,as[1]!]
      preserve next doc m as[1]!
    | ``Sem.Ir.Stmt.brk => goal.assign (← mkAppM ``Sem.Tv.preserves_break #[doc,m,as[0]!])
    | _ => throwError "no scalar preservation lemma for {kind stmt}"

  private partial def preserveCases (goal : MVarId) (doc m cases : Expr) : MetaM Unit := goal.withContext do
    let list ← irWhnf cases
    if list.isAppOf ``List.nil then
      return ← goal.assign (← mkAppM ``Sem.Tv.preserves_cases_nil #[doc,m])
    unless list.isAppOfArity ``List.cons 3 do throwError "invalid switch case array"
    let pair ← irWhnf list.getAppArgs[1]!
    let rest := list.getAppArgs[2]!
    let keys := pair.getAppArgs[2]!
    let body := pair.getAppArgs[3]!
    let (p, children) ← obligations (← mkAppM ``Sem.Tv.preserves_cases_cons #[doc,m,keys,body,rest]) 2
    goal.assign p
    preserve children[0]! doc m body
    preserveCases children[1]! doc m rest
end

/-- Heap preservation has its own goal-directed walk, independent of inputs. -/
def buildPreserve (doc m body : Expr) : MetaM Expr := do
  let type ← withLocalDeclD `s (mkConst ``Sem.St) fun s => do
    mkForallFVars #[s] (← mkAppM ``Sem.Tv.Preserves #[s,← mkAppM ``Sem.runStmts #[doc,m,s,body]])
  let root ← mkFreshExprMVar type
  preserve root.mvarId! doc m body
  instantiateMVars root

private def scalarCtor (ty : Expr) : MetaM Name := do
  match (← irWhnf ty).getAppFn.constName?.getD .anonymous with
  | ``Sem.Ty.I => return ``Sem.Val.int
  | ``Sem.Ty.J => return ``Sem.Val.long
  | ``Sem.Ty.Z => return ``Sem.Val.bool
  | ``Sem.Ty.B => return ``Sem.Val.byte
  | ``Sem.Ty.S => return ``Sem.Val.short
  | ``Sem.Ty.C => return ``Sem.Val.char
  | _ => throwError "non-scalar method boundary"

private def entryContext (doc method : Expr) (xs : Array Expr) (retType heap statics : Expr) :
    MetaM Context := do
  let encode ← withLocalDeclD `value retType fun v => do
    let ty ← irWhnf (← mkAppM ``Sem.Ir.Ret.ty #[← mkAppM ``Sem.Ir.Method.ret #[method]])
    let val ← if ty.isConstOf ``Sem.Ty.V then
        mkAppOptM ``Option.none #[some (mkConst ``Sem.Val)]
      else mkAppM ``Option.some #[← mkAppM (← scalarCtor ty) #[v]]
    mkLambdaFVars #[v] val
  let mut ps ← mkAppM ``Sem.ordinaryParams #[method]
  let mut bindings : Array Binding := #[]
  let mut pairs := #[]
  for x in xs do
    ps ← irWhnf ps
    unless ps.isAppOfArity ``List.cons 3 do throwError "model has too many parameters"
    let p := ps.getAppArgs[1]!
    let name ← irWhnf (← mkAppM ``Sem.Ir.Param.name #[p])
    let .lit (.strVal nameString) := name | throwError "nonliteral parameter name"
    let ty ← mkAppM ``Sem.Ir.Param.ty #[p]
    let v ← mkAppM (← scalarCtor ty) #[x]
    bindings := bindings.push ⟨nameString,v,(← x.fvarId!.getDecl).userName⟩
    pairs := pairs.push (← mkAppM ``Prod.mk #[name,v])
    ps := ps.getAppArgs[2]!
  unless (← irWhnf ps).isAppOf ``List.nil do throwError "model has too few parameters"
  let pairTy ← mkAppM ``Prod #[mkConst ``String,mkConst ``Sem.Val]
  let names ← mkListLit pairTy pairs.toList
  let state ← mkAppM ``Sem.St.mk #[names,heap,statics]
  let sim ← mkAppM ``Sem.sim_entry #[doc,state]
  let mut os ← mkAppM ``Sem.Ir.Method.outlines #[method]
  let mut outlines := {}
  let mut index := 0
  repeat
    os ← irWhnf os
    if os.isAppOf ``List.nil then break
    unless os.isAppOfArity ``List.cons 3 do throwError "invalid outline list"
    let o := os.getAppArgs[1]!
    let some id := (← irWhnf (← mkAppM ``Sem.Ir.Outline.id #[o])).rawNatLit?
      | throwError "nonliteral outline id"
    if !outlines.contains id then outlines := outlines.insert id (o,index)
    os := os.getAppArgs[2]!
    index := index + 1
  return {doc,method,state,names,sim,encode,heap,statics,backward := false,bindings,outlines}

/-- A direction-specific certificate. Parameters, heap and statics are
universally quantified before any node is walked, including at recursive calls. -/
private def typedTarget (doc method model : Expr) (backward : Bool)
    (run : Option Expr := none) : MetaM (Expr × Nat) := do
  forallTelescopeReducing (← inferType model) fun xs result => do
    unless result.isAppOfArity ``JResult 1 do throwError "model result is not JResult"
    withLocalDeclD `heap (mkConst ``Sem.Heap) fun heap =>
      withLocalDeclD `statics (mkConst ``Sem.Statics) fun statics => do
        let c ← entryContext doc method xs result.appArg! heap statics
        let c := {c with backward, converging := true}
        let sem ← match run with
          | some run => pure (mkApp2 run c.state method)
          | none => mkAppM ``Sem.runMethod #[doc,c.state,method]
        let target ← relation c sem (← packed c (mkAppN model xs))
        return (← mkForallFVars (xs ++ #[heap,statics]) target, xs.size)

def prepareForwardTarget (doc id method model : Expr) : MetaM Unit := do
  PreparedForward.prepare .scalar doc id model fun calls =>
    typedTarget doc method model false (some calls)

private def buildTypedCore (doc method model : Expr) (backward : Bool)
    (findCallee : String → MetaM Expr)
    (proveCallee : Bool → Expr → Expr → MetaM Expr) : MetaM Expr := do
  let (target,count) ← typedTarget doc method model backward
  let root ← mkFreshExprMVar target
  let (params,goal) ← root.mvarId!.introNP count
  let (heap,goal) ← goal.intro `heap
  let (statics,goal) ← goal.intro `statics
  goal.withContext do
    let xs := params.map mkFVar
    let applied := mkAppN model xs
    let result ← whnf (← inferType applied)
    let c ← entryContext doc method xs result.appArg! (mkFVar heap) (mkFVar statics)
    let c := {c with backward,converging := true,findCallee,proveCallee}
    let body ← mkAppM ``Sem.Ir.Method.body #[method]
    let eq ← mkAppM ``Sem.Tv.method_exec #[doc,method,c.state]
    let next ← refine goal do semChange c eq (← packed c applied)
    walk next c body applied .finish "/body" 0
  instantiateMVars root

private def methodKey (method model : Expr) : MetaM (String × Expr) := do
  let id ← irWhnf (← mkAppM ``Sem.Ir.Method.id #[method])
  let .lit (.strVal id) := id | throwError "nonliteral method identity"
  pure (id,model)

private structure MethodAssociations where
  index : AchatesProof.Tv.MethodAssociations.Index := {}
  regions : Std.HashSet Name := {}
  arrayScopes : Std.HashMap Name (Option Name) := {}

/-- A method or shared array program point in a model's recursive block.
Region points additionally quantify the current locals and their `Sim` fact. -/
private structure MethodPoint where
  method : Expr
  context : Array Expr → Expr → Expr → Array Expr → Expr → MetaM (Context × Array Expr)
  model : Expr → Array Expr → MetaM Expr
  body : Expr
  kont : Kont := .finish
  path : String := "/body"
  index : Nat := 0
  region : Bool := false
  loop : Option (Expr × Expr) := none
  extras : Array MethodEdge := #[]
  sourceHeap : Option Expr := none
  sourceStatics : Option Expr := none
  sourceScalars : Array Expr := #[]
  scalarTypes : Array Expr := #[]

private def capturedEdges (source : RegionSource) (model : Expr) : Array MethodEdge :=
  let vars := if model.isAppOfArity ``Bind.bind 6 then
      collectFVars {} model.getAppArgs[5]!
    else {}
  source.edges.filter fun edge => vars.fvarSet.contains edge.model.fvarId!

/-- A stored continuation contains no IH from its first caller's step.
Captured models are generalized; other repeat models retain only their global
identity and are routed to the current step's checked loop IH at use. -/
private partial def canonicalKont (source : RegionSource) (extras : Array MethodEdge)
    (fns : Nat → Expr) : Kont → Kont
  | .finish => .finish
  | .seq body path index outer semantic => .seq body path index (canonicalKont source extras fns outer) semantic
  | .block id outer semantic => .block id (canonicalKont source extras fns outer) semantic
  | .loop id body outer semantic => .loop id body (canonicalKont source extras fns outer) semantic
  | .repeat id recur edge outer semantic =>
    let model := if extras.any (·.model == edge.model) then edge.model
      else if let some e := source.edges.find? (·.model == edge.model) then fns e.index
      else edge.model
    .repeat id recur {edge with model,proof := none} (canonicalKont source extras fns outer) semantic

private partial def enclosingLoop (k : Kont) (edges : Array MethodEdge) (names : Array Name) : Option Name :=
  match k with
  | .finish => none
  | .seq _ _ _ outer _ | .block _ outer _ | .loop _ _ outer _ => enclosingLoop outer edges names
  | .repeat _ _ edge outer _ =>
    if let some source := edges.find? (·.model == edge.model) then names[source.index]?
    else edge.model.constName? |>.or (enclosingLoop outer edges names)

private partial def forallMethodExtras (types : Nat → Expr) (motives : Nat → MetaM Expr) (extras : List MethodEdge)
    (action : Array MethodEdge → MetaM Expr) (bound : Array MethodEdge := #[]) : MetaM Expr := do
  match extras with
  | [] => action bound
  | extra :: extras =>
    withLocalDeclD `capturedModel (types extra.index) fun model => do
      withLocalDeclD `capturedIH (mkApp (← motives extra.index) model) fun proof => do
        let rest ← forallMethodExtras types motives extras action (bound.push {extra with model,proof})
        mkForallFVars #[model,proof] rest

private def pointExpr (point : MethodPoint) (edges : Array MethodEdge) (heap statics : Expr) (scalars : Array Expr) (e : Expr) : Expr := Id.run do
  let mut before := point.sourceScalars ++ point.extras.flatMap (fun edge => #[edge.model,edge.proof])
  let mut after := scalars ++ edges.flatMap (fun edge => #[edge.model,edge.proof])
  if let some h := point.sourceHeap then before := before.push h; after := after.push heap
  if let some st := point.sourceStatics then before := before.push st; after := after.push statics
  return e.replaceFVars before after

private partial def pointKont (point : MethodPoint) (edges : Array MethodEdge) (heap statics : Expr) (scalars : Array Expr) : Kont → Kont
  | .finish => .finish
  | .seq body path index outer semantic => .seq body path index (pointKont point edges heap statics scalars outer) (pointExpr point edges heap statics scalars semantic)
  | .block id outer semantic => .block id (pointKont point edges heap statics scalars outer) (pointExpr point edges heap statics scalars semantic)
  | .loop id body outer semantic => .loop id body (pointKont point edges heap statics scalars outer) (pointExpr point edges heap statics scalars semantic)
  | .repeat id recur edge outer semantic =>
    let rebind := pointExpr point edges heap statics scalars
    .repeat id (rebind recur) {edge with model := rebind edge.model,proof := edge.proof.map rebind}
      (pointKont point edges heap statics scalars outer) (rebind semantic)

/-- Backward induction over a model block. Method and shared-array identities
are learned at checked boundaries. Recursive edges receive only that member's
one-way IH; no unfinished equality enters the callee cache. -/
private def backwardMethods (doc method model : Expr) (findCallee : String → MetaM Expr)
    (proveCallee : Bool → Expr → Expr → MetaM Expr)
    (info : Lean.Elab.PartialFixpoint.EqnInfo)
    (recordMethod : Expr → Expr → MetaM Unit)
    (recordRegion : Name → Option Name → MetaM Unit) : MetaM Expr := do
  let (target,count) ← typedTarget doc method model true
  let root ← mkFreshExprMVar target
  let (params,goal) ← root.mvarId!.introNP count
  let (heap,goal) ← goal.intro `heap
  let (statics,goal) ← goal.intro `statics
  goal.withContext do
    let actual := mkAppN model (params.map mkFVar)
    let fn := actual.getAppFn
    let rootIndex ← PreparedComponent.memberIndex doc fn info
    let perms := info.fixedParamPerms.perms
    let fixed := perms[rootIndex]!.pickFixed actual.getAppArgs
    let layout ← PreparedComponentLayout.get doc fn info
    let fns := layout.model
    let types := layout.typeAt fixed
    let parameters := layout.parameters
    let obligations ← ContextualComponent.create doc layout fixed
    let points ← IO.mkRef ({} : PersistentHashMap Nat MethodPoint)
    let pending ← IO.mkRef (#[] : Array Nat)
    let methodNames ← IO.mkRef (#[] : Array Name)
    let lctx ← getLCtx
    let instances ← getLocalInstances
    let initPoint := fun i (point : MethodPoint) => withLCtx lctx instances do
      let motive ← withLocalDeclD `approx (types i) fun approx => do
        forallTelescope (types i) fun xs _ => do
          withLocalDeclD `heap (mkConst ``Sem.Heap) fun heap =>
            withLocalDeclD `statics (mkConst ``Sem.Statics) fun statics => do
              let ty ← withLocalDeclsD (point.scalarTypes.map fun ty => (`capturedScalar,fun _ => pure ty)) fun scalars => do
                let ty ← forallMethodExtras types obligations.motive point.extras.toList fun edges => do
                  let target := fun locals => do
                    let (c,_) ← point.context xs heap statics scalars locals
                    let k := pointKont point edges heap statics scalars point.kont
                    let sem ← if let some (id,body) := point.loop then
                        mkAppM ``Sem.Tv.after #[← mkAppM ``Sem.runLoop #[doc,point.method,c.state,id,body],← kontExpr c k]
                      else if point.region then execExpr c point.body k
                      else mkAppM ``Sem.runMethod #[doc,c.state,point.method]
                    let model := pointExpr point edges heap statics scalars (← point.model approx xs)
                    relation c sem (← packed c model)
                  if point.region then
                    withLocalDeclD `locals (mkConst ``Sem.Locals) fun locals => do
                      let (c,_) ← point.context xs heap statics scalars locals
                      withLocalDeclD `sim (← mkAppM ``Sem.Sim #[doc,c.state,c.names]) fun sim => do
                        mkForallFVars #[locals,sim] (← target locals)
                  else target (← mkListLit (← mkAppM ``Prod #[mkConst ``String,mkConst ``Sem.Val]) [])
                mkForallFVars scalars ty
              mkLambdaFVars #[approx] (← mkForallFVars (xs ++ #[heap,statics]) ty)
      obligations.assignMotive i motive
      points.modify (·.insert i point)
      pending.modify (·.push i)
    let initMethod := fun i m => withLCtx lctx instances do
      let modelType ← whnf (← inferType (fns i))
      let dummy := modelType.isForall && modelType.bindingDomain!.isConstOf ``Unit
      recordMethod m (if dummy then mkApp (fns i) (mkConst ``Unit.unit) else (fns i))
      if let some previous := (← points.get).find? i then
        unless !previous.region && (← isDefEq previous.method m) do
          throwError "recursive model member denotes a different method or program point"
        return
      methodNames.modify (·.push info.declNames[i]!)
      let context := fun xs heap statics _scalars _locals => do
        let args := perms[i]!.buildArgs fixed xs
        let modelType ← whnf (← inferType (fns i))
        let dummy := modelType.isForall && modelType.bindingDomain!.isConstOf ``Unit
        let result ← whnf (← inferType (mkAppN (fns i) args))
        let c ← entryContext doc m (if dummy then #[] else args) result.appArg! heap statics
        pure ({c with backward := true,converging := true,findCallee,proveCallee,recordRegion},args)
      let point : MethodPoint := {
        method := m
        context := context
        model := fun approx xs => pure (mkAppN approx xs)
        body := ← mkAppM ``Sem.Ir.Method.body #[m] }
      initPoint i point
    let initRegion := fun i (source : RegionSource) sourcePerm model rest k path index loop => do
      if loop.isNone then
        recordRegion info.declNames[i]! (enclosingLoop k source.edges info.declNames)
      if let some point := (← points.get).find? i then
        unless point.region && point.loop.isSome == loop.isSome do
          throwError "model member used at a different kind of program point"
        return
      let model ← closeHelperAliases lctx model
      let extras := capturedEdges source model
      -- Values used only after the helper are absent from its explicit model
      -- parameters. Generalize their scalar payloads with the helper's frame.
      let contVars := if model.isAppOfArity ``Bind.bind 6 then
          (collectFVars {} model.getAppArgs[5]!).fvarSet else {}
      let opVars := (collectFVars {} (regionOp model)).fvarSet
      let mut scalars := #[]
      for binding in source.bindings do
        let value := binding.value.appArg!
        if value.isFVar && contVars.contains value.fvarId! &&
            !opVars.contains value.fvarId! && !lctx.contains value.fvarId! &&
            !scalars.contains value then scalars := scalars.push value
      let scalarTypes ← scalars.mapM inferType
      let k := canonicalKont source extras fns k
      withLCtx lctx instances do
        let context := fun xs heap statics scalarArgs locals => do
          let names ← mkListLit (← mkAppM ``Prod #[mkConst ``String,mkConst ``Sem.Val]) []
          let state ← mkAppM ``Sem.St.mk #[locals,heap,statics]
          let c : Context := {
            doc := doc
            method := source.method
            state := state
            names := names
            sim := ← mkAppM ``Sem.sim_nil #[doc,state]
            encode := source.encode
            heap := heap
            statics := statics
            backward := true
            converging := true
            outlines := source.outlines
            findCallee := findCallee
            proveCallee := proveCallee
            recordRegion := recordRegion }

          let captured ← source.bindings.filterMapM fun binding => do
            let some j := scalars.findIdx? (· == binding.value.appArg!) | return none
            return some {binding with value := ← mkAppM (headName binding.value) #[scalarArgs[j]!]}
          helperContext {c with bindings := captured} {} (parameters i) perms[i]! fixed source.bindings xs locals
        let point : MethodPoint := {
          method := source.method
          context := context
          model := fun approx xs => helperModel model sourcePerm xs (mkAppN approx xs)
          body := rest
          kont := k
          path := path
          index := index
          region := true
          loop := loop
          extras := extras
          sourceHeap := some source.heap
          sourceStatics := some source.statics
          sourceScalars := scalars
          scalarTypes := scalarTypes }
        initPoint i point
    initMethod rootIndex method
    let mut cursor := 0
    while cursor < (← pending.get).size do
      let i := (← pending.get)[cursor]!
      cursor := cursor + 1
      let some point := (← points.get).find? i | throwError "missing recursive program point"
      let step ← obligations.step i
      let some member := Lean.Elab.PartialFixpoint.eqnInfoExt.find? (← getEnv) info.declNames[i]!
        | throwError "missing recursive method metadata"
      let used ← PreparedComponent.usedMembers doc (fns i) member
      let usedCount := used.size
      let (approxIds,step) ← step.mvarId!.introNP usedCount
      let (ihIds,step) ← step.introNP usedCount
      let mut approxs : PersistentHashMap Nat Expr := {}
      let mut ihs := approxs
      for pos in [:used.size] do
        let j := used[pos]!
        approxs := approxs.insert j (mkFVar approxIds[pos]!)
        ihs := ihs.insert j (mkFVar ihIds[pos]!)
      let varyingCount ← forallTelescope (types i) fun xs _ => pure xs.size
      let (xs,step) ← step.introNP varyingCount
      let (heap,step) ← step.intro `heap
      let (statics,step) ← step.intro `statics
      let (scalarIds,step) ← step.introNP point.sourceScalars.size
      let scalarArgs := scalarIds.map mkFVar
      let (extraIds,step) ← step.introNP (2 * point.extras.size)
      let extraArgs := extraIds.map mkFVar
      let extraEdges := point.extras.mapIdx fun j edge =>
        {edge with model := extraArgs[2*j]!,proof := extraArgs[2*j+1]!}
      let (locals,sim,step) ← if point.region then do
          let (locals,step) ← step.intro `locals
          let (sim,step) ← step.intro `sim
          pure (some (mkFVar locals),some (mkFVar sim),step)
        else pure (none,none,step)
      tryCatchRuntimeEx (step.withContext do
        let xs := xs.map mkFVar
        let locals ← match locals with
          | some locals => pure locals
          | none => mkListLit (← mkAppM ``Prod #[mkConst ``String,mkConst ``Sem.Val]) []
        let (c,args) ← point.context xs (mkFVar heap) (mkFVar statics) scalarArgs locals
        let edges := used.filterMap (fun j => do
          let approx ← approxs.find? j
          let proof ← (ihs.find? j)
          pure ({index := j,model := approx,proof} : MethodEdge)) ++ extraEdges
        let edgeIndices : Std.HashMap Expr Nat := .ofArray (edges.map fun edge => (edge.model,edge.index))
        let edgeProofs : Std.HashMap Expr Expr := .ofArray (edges.map fun edge => (edge.model,edge.proof))
        let proveCallee := fun backward callee model => do
          unless backward do throwError "backward IH requested by a forward walk"
          if let some j := edgeIndices[model.getAppFn]? then
            initMethod j callee
            let some ih := edgeProofs[model.getAppFn]? | throwError "recursive callee has no induction hypothesis"
            return mkAppN ih model.getAppArgs
          proveCallee backward callee model
        let mut regions := c.regions
        for edge in edges do
          let j := edge.index
          let perm := Array.replicate (← forallTelescope (types j) fun xs _ => pure xs.size) none
          regions := regions.insert edge.model {
            model := edge.model
            perm := perm
            proof := edge.proof
            frame := true
            isLoop := do pure (((← points.get).find? j).map (·.loop.isSome) |>.getD false)
            isArray := do
              if let some point := (← points.get).find? j then return point.region && point.loop.isNone
              let name := info.declNames[j]!
              return (← methodNames.get).any fun root => root != name && root.isPrefixOf name
            scalarCount := do
              let some point := (← points.get).find? j | throwError "unassociated scalar helper"
              pure point.sourceScalars.size
            extraCount := do
              let some point := (← points.get).find? j | throwError "unassociated captured helper"
              pure point.extras.size
            initProof := fun source model rest k path index =>
              initRegion j source perm model rest k path index none
            initLoop := some (fun source id body model k path =>
              initRegion j source perm model body k (path ++ "/body") 0 (some (id,body))) }
        let joinNeeds := if point.region then .ofArray (c.bindings.map (·.name)) else c.joinNeeds
        let c := {c with proveCallee,regions,edges,sim := sim.getD c.sim,joinNeeds}
        let k := pointKont point extraEdges (mkFVar heap) (mkFVar statics) scalarArgs point.kont
        let expanded := (member.value.beta args).replace fun e =>
          if let some j := layout.indices.find? (e.getAppFn.constName?.getD .anonymous) then
            (approxs.find? j).map fun approx => mkAppN approx (perms[j]!.pickVarying e.getAppArgs)
          else none
        let expanded := pointExpr point extraEdges (mkFVar heap) (mkFVar statics) scalarArgs
          (← point.model (← mkLambdaFVars xs expanded) xs)
        if let some (id,body) := point.loop then
          let edgeProof ← match (ihs.find? i) with
            | none => pure none
            | some ih => do
              let proof ← forallTelescope (types i) fun ys _ => do
                mkLambdaFVars ys (mkAppN ih (ys ++ #[mkFVar heap,mkFVar statics] ++ scalarArgs ++ extraArgs))
              pure (some proof)
          let edge : Repeat := {
            model := (approxs.find? i).getD (fns i)
            perm := Array.replicate varyingCount none
            proof := edgeProof
            names := .ofArray (c.bindings.map (·.name)) }
          let recur ← withLocalDeclD `state (mkConst ``Sem.St) fun state => do
            mkLambdaFVars #[state] (← mkAppM ``Sem.runLoop #[doc,point.method,state,id,body])
          let eq ← mkAppM ``Sem.Tv.loop_unfold #[doc,point.method,c.state,id,body,← kontExpr c k]
          let next ← refine step do semChange c eq (← packed c expanded)
          walk next c body expanded (← repeatKont c id recur edge k) point.path point.index
        else
          let next ← if point.region then pure step else do
            let eq ← mkAppM ``Sem.Tv.method_exec #[doc,point.method,c.state]
            refine step do semChange c eq (← packed c expanded)
          walk next c point.body expanded k point.path point.index) fun err => do
          if i == rootIndex then throw err
          let id ← irWhnf (← mkAppM ``Sem.Ir.Method.id #[point.method])
          let .lit (.strVal id) := id | throw err
          throwError "{err.toMessageData}\nin callee {id}"
    unless cursor == layout.size do throwError "model block has unassociated helper program points"
    let induction ← if ← PreparedFixedPoint.isPrepared doc fn then
        obligations.assemblePacked rootIndex
      else do
        let name ← realizeGlobalConstNoOverloadCore (fn.constName! ++ `fixpoint_induct)
        obligations.assemble (mkConst name fn.constLevels!)
    let proof := mkAppN induction
      (perms[rootIndex]!.pickVarying actual.getAppArgs ++ #[mkFVar heap,mkFVar statics])
    unless ← isDefEq (← inferType proof) (← goal.getType) do
      throwError "initial recursive method state differs"
    goal.assign proof
  instantiateMVars root

/-- Method identities are routing hints learned by the backward walk. No
backward proof is used in the independent forward induction. -/
private structure ForwardPoint where
  method : Expr
  model : Expr
  target : Expr
  parameterCount : Nat
  admissible : Option Expr := none
  deriving Inhabited

private def forwardMethodStep (doc calls stepRun : Expr) (point : ForwardPoint)
    (findCallee : String → MetaM Expr)
    (proveCallee : Bool → Expr → Expr → MetaM Expr) (isCallee : Bool)
    (scopes : Std.HashMap Name (Option Name)) : MetaM Expr := do
    let root ← mkFreshExprMVar (point.target.replaceFVar calls stepRun)
    let (params,goal) ← root.mvarId!.introNP point.parameterCount
    let (heap,goal) ← goal.intro `heap
    let (statics,goal) ← goal.intro `statics
    tryCatchRuntimeEx (goal.withContext do
      let xs := params.map mkFVar
      let actual := mkAppN point.model xs
      let result ← whnf (← inferType actual)
      let c ← entryContext doc point.method xs result.appArg! (mkFVar heap) (mkFVar statics)
      let c := {c with converging := true,calls := some calls,findCallee,proveCallee,arrayScopes := scopes}
      let body ← mkAppM ``Sem.Ir.Method.body #[point.method]
      let eq ← semApp c ``Sem.Tv.method_exec #[doc,point.method,c.state]
      let goal ← refine goal do semChange c eq (← packed c actual)
      let (expanded,goal) ← if let some fn := actual.getAppFn.constName? then do
          if (Lean.Elab.PartialFixpoint.eqnInfoExt.find? (← getEnv) fn).isSome then
            let eq ← PreparedFixedPoint.unfold doc actual.getAppFn actual.getAppArgs
            let expanded := (← inferType eq).getAppArgs[2]!
            let wrap ← withLocalDeclD `result (← inferType actual) fun r => do
              mkLambdaFVars #[r] (← packed c r)
            let eq ← mkAppM ``congrArg #[wrap,eq]
            let goal ← refine goal do modelChange c (← execExpr c body .finish) eq
            pure (expanded,goal)
          else pure (actual,goal)
        else pure (actual,goal)
      let action := fun goal c => walk goal c body expanded .finish "/body" 0
      if let some info := actual.getAppFn.constName?.bind
          (Lean.Elab.PartialFixpoint.eqnInfoExt.find? (← getEnv)) then
        let rootIndex ← PreparedComponent.memberIndex doc actual.getAppFn info
        let fixed := info.fixedParamPerms.perms[rootIndex]!.pickFixed actual.getAppArgs
        let order ← regionOrder doc actual.getAppFn info rootIndex .method scopes
        forwardRegion goal c info actual.getAppFn fixed (← assignedIn c body) order (some none) action
      else action goal c) fun err => do
        unless isCallee do throw err
        let id ← irWhnf (← mkAppM ``Sem.Ir.Method.id #[point.method])
        let .lit (.strVal id) := id | throw err
        throwError "{err.toMessageData}\nin callee {id}"
    instantiateMVars root

/-- Forward induction over the semantic method entry. The body and loops use
the current method approximant. Every callee receives only its forward IH;
all parameters, heaps and statics are quantified before the node walk. -/
private def forwardMethods (doc method model : Expr)
    (findCallee : String → MetaM Expr) (associations : MethodAssociations) : MetaM Expr := do
  -- A caller's cached association does not belong to its callee's induction.
  -- Keep the checked model block and its transitive callees, in discovery order.
  let pairs ← match associations.index.reached (← methodKey method model) with
    | .ok rows => pure rows
    | .error reason => throwError (MessageData.tagged missingBackwardRecordTag reason)
  withLocalDeclD `calls (mkConst ``Sem.Tv.WithCalls.Calls) fun calls => do
    let points ← pairs.mapM fun row => do
      let (method,model) := (row.method,row.model)
      let (id, _) ← methodKey method model
      if let some fact ← PreparedForward.find? .scalar doc (mkStrLit id) model then
        return ({
          method, model, target := mkApp fact.motive calls
          parameterCount := fact.parameterCount, admissible := some fact.admissible
        } : ForwardPoint)
      let (target,parameterCount) ← typedTarget doc method model false (some calls)
      pure ({method,model,target,parameterCount} : ForwardPoint)
    let some rootIndex := points.findIdx? (fun p => p.method == method && p.model == model)
      | throwError "root method has no checked model association"
    let tree ← ProofConjunction.build (points.map (·.target))
    let motive ← mkLambdaFVars #[calls] tree.type
    let adm ← tree.admissible calls (fun i => points[i]!.admissible)
    let step ← withLocalDeclD `methodIH tree.type fun ih => do
      let ihs := tree.projections ih
      let certificates ← points.mapIdxM fun i p => do
        pure (← methodKey p.method p.model,ihs[i]!)
      let certificates : Std.HashMap (String × Expr) Expr := .ofArray certificates
      let proveCallee := fun backward m f => do
        if backward then throwError "forward method IH requested by a backward walk"
        let some proof := certificates[(← methodKey m f)]?
          | throwError (MessageData.tagged missingBackwardRecordTag "callee has no checked model association")
        pure proof
      let stepRun ← mkAppM ``Sem.Tv.WithCalls.method #[doc,calls]
      let proofs ← points.mapIdxM fun i point =>
        forwardMethodStep doc calls stepRun point findCallee proveCallee (i != rootIndex) associations.arrayScopes
      let proof ← instantiateMVars (← tree.proof proofs)
      if proof.hasExprMVar then throwError "unfinished semantic method induction obligation"
      mkLambdaFVars #[calls,ih] proof
    let proof ← mkAppM ``Sem.Tv.WithCalls.method_induct #[doc,motive,adm,step]
    let proof ← tree.project proof rootIndex
    if proof.containsFVar calls.fvarId! then throwError "semantic approximant escaped its induction"
    return proof

private partial def buildTypedCached (doc method model : Expr) (backward : Bool)
    (findCallee : String → MetaM Expr)
    (cache : IO.Ref (Std.HashMap (Expr × Expr × Bool) Expr))
    (associations : IO.Ref MethodAssociations)
    (active : Array (Expr × Expr × Bool)) : MetaM Expr := do
  let rootKey ← methodKey method model
  let recordMethod := fun m f => do
    let key ← methodKey m f
    associations.modify fun state =>
      {state with index := (state.index.record key m f).addDependency rootKey key}
  let recordRegion := fun name scope => do
    PreparedHelperOrder.checkScope doc (mkConst name model.getAppFn.constLevels!) scope
    associations.modify fun state =>
      {state with regions := state.regions.insert name,arrayScopes := state.arrayScopes.insert name scope}
  if backward then recordMethod method model
  let key := (method,model,backward)
  if let some proof := (← cache.get)[key]? then return proof
  if active.contains key then throwError "recursive callee induction hypothesis required"
  let lctx ← getLCtx
  let instances ← getLocalInstances
  let proveCallee := fun d m f => do
    if d then
      let target ← methodKey m f
      associations.modify fun state =>
        {state with index := state.index.addDependency rootKey target}
    withLCtx lctx instances <| buildTypedCached doc m f d findCallee cache associations (active.push key)
  let proof ← if backward then do
      if let some info := model.getAppFn.constName?.bind
          (Lean.Elab.PartialFixpoint.eqnInfoExt.find? (← getEnv)) then
        backwardMethods doc method model findCallee proveCallee info recordMethod recordRegion
      else buildTypedCore doc method model backward findCallee proveCallee
    else if (model.getAppFn.constName?.bind
        (Lean.Elab.PartialFixpoint.eqnInfoExt.find? (← getEnv))).isSome then
      forwardMethods doc method model findCallee (← associations.get)
    else buildTypedCore doc method model backward findCallee proveCallee
  cache.modify (·.insert key proof)
  return proof

private def calleeTable (doc : Expr) : MetaM (Std.HashMap String Expr) := do
  let mut methods ← mkAppM ``Sem.Ir.Doc.methods #[doc]
  let mut callees := {}
  repeat
    methods ← irWhnf methods
    if methods.isAppOf ``List.nil then break
    unless methods.isAppOfArity ``List.cons 3 do throwError "invalid method table"
    let record ← irWhnf methods.getAppArgs[1]!
    if record.isAppOfArity ``Sem.Ir.MethodRecord.lifted 1 then
      let m := record.appArg!
      let .lit (.strVal id) ← irWhnf (← mkAppM ``Sem.Ir.Method.id #[m])
        | throwError "nonliteral method id"
      if !callees.contains id then callees := callees.insert id m
    methods := methods.getAppArgs[2]!
  return callees

/-- Registered calls read only their exact named first-match selection.
A refusal at that first match cannot be skipped for a later lifted record. -/
def preparedCallee (doc : Expr) (id : String) : MetaM Expr := do
  discard <| Source.get (← mkAppM ``Sem.Ir.Doc.methods #[doc])
  let selected ← MethodLookup.value doc (mkStrLit id)
  unless selected.isAppOfArity ``Option.some 2 do throwError "call target is not a lifted method"
  let record ← irWhnf selected.appArg!
  unless record.isAppOfArity ``Sem.Ir.MethodRecord.lifted 1 do
    throwError "call target is not a lifted method"
  return record.appArg!

private def calleeReader (doc : Expr) : MetaM (String → MetaM Expr) := do
  if (← Source.find? (← mkAppM ``Sem.Ir.Doc.methods #[doc])).isSome then
    return preparedCallee doc
  -- Handwritten inputs retain their legacy, lazily discovered table.
  let table ← IO.mkRef (none : Option (Std.HashMap String Expr))
  return fun id => do
    let methods ← match ← table.get with
      | some methods => pure methods
      | none => do
        let methods ← calleeTable doc
        table.set (some methods)
        pure methods
    let some callee := methods[id]? | throwError "call target is not a lifted method"
    pure callee

/-- Each one-way callee proof is checked once per model/record/direction
in the root lexical context. Registered lookup never discovers a table.
Only completed body certificates enter the method-local proof cache. -/
def buildTyped (doc method model : Expr) : MetaM Expr := do
  let findCallee ← calleeReader doc
  let cache ← IO.mkRef ({} : Std.HashMap (Expr × Expr × Bool) Expr)
  let associations ← IO.mkRef ({} : MethodAssociations)
  -- Preserve forward-first diagnostics except when a failed backward walk
  -- left the forward walk without a required association or helper scope.
  let backward : Except Exception Expr ← tryCatchRuntimeEx
    (return .ok (← buildTypedCached doc method model true findCallee cache associations #[]))
    (fun err => pure (.error err))
  let forward ← tryCatchRuntimeEx
    (buildTypedCached doc method model false findCallee cache associations #[])
    (fun err => do
      if let .error cause := backward then
        if err.toMessageData.hasTag (· == missingBackwardRecordTag) then throw cause
      throw err)
  let backward ← match backward with
    | .ok proof => pure proof
    | .error err => throw err
  let (target,count) ← typedTarget doc method model false
  forallBoundedTelescope target (some (count+2)) fun xs _ => do
    let hf := mkAppN forward xs
    let hb := mkAppN backward xs
    let ty ← inferType hf
    let proof ← mkAppM ``Sem.Tv.Convergence.corresponds #[ty.getAppArgs[2]!,ty.getAppArgs[3]!,hf,hb]
    mkLambdaFVars xs proof

/-- Directional test/induction entry. This proves only model convergence
implies semantic convergence; it is never sufficient for `Sem.tv`. -/
def buildTypedBackward (doc method model : Expr) : MetaM Expr := do
  let findCallee ← calleeReader doc
  let cache ← IO.mkRef ({} : Std.HashMap (Expr × Expr × Bool) Expr)
  let associations ← IO.mkRef ({} : MethodAssociations)
  buildTypedCached doc method model true findCallee cache associations #[]

/-- Unit-test entry for one typed scalar body and a chosen direction.
Production `achates_tv` uses `buildTyped` to prove both directions. -/
elab "achates_tv_steps" : tactic => Lean.Elab.Term.withoutErrToSorry do
  let goal ← getMainGoal
  goal.withContext do
    let target := (← goal.getType).consumeMData
    unless target.isAppOfArity ``Sem.Tv.Corresponds 4 do throwError "expected Corresponds, got {target} (arity {target.getAppArgs.size})"
    let ta := target.getAppArgs
    let sem := ta[2]!
    let model := ta[3]!
    unless sem.isAppOfArity ``Sem.Tv.exec 6 && model.isAppOfArity ``Sem.Tv.pack 5 do
      throwError "expected exec and pack"
    let a := sem.getAppArgs
    let b := model.getAppArgs
    let mut sim? := none
    for decl in ← getLCtx do
      let dt := (← instantiateMVars decl.type).consumeMData
      if dt.isAppOfArity ``Sem.Sim 3 then
        if ← isDefEq dt.getAppArgs[1]! a[3]! then
          sim? := some (dt.getAppArgs[2]!, mkFVar decl.fvarId)
    let some (names,sim) := sim? | throwError "expected Sim for entry state"
    let mut bindings := #[]
    let mut ns := names
    repeat
      ns ← irWhnf ns
      if ns.isAppOf ``List.nil then break
      unless ns.isAppOfArity ``List.cons 3 do throwError "names not a list: {ns} ({ns.getAppArgs.size})"
      let pair ← irWhnf ns.getAppArgs[1]!
      unless pair.isAppOfArity ``Prod.mk 4 do throwError "name not a pair: {pair} ({pair.getAppArgs.size})"
      let .lit (.strVal name) := pair.getAppArgs[2]! | throwError "expected literal name"
      bindings := bindings.push ⟨name,pair.getAppArgs[3]!,Name.mkSimple name⟩
      ns := ns.getAppArgs[2]!
    let c : Context := {
      doc := a[1]!
      method := a[2]!
      state := a[3]!
      names := names
      sim := sim
      encode := b[1]!
      heap := b[2]!
      statics := b[3]!
      backward := ta[1]!.isConstOf ``Sem.Tv.Direction.backward
      bindings := bindings.reverse }
    walk goal c a[4]! b[4]! .finish "/body" 0
    replaceMainGoal []

end AchatesProof.Tv.Walk
