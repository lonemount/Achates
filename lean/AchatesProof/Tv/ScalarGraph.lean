import AchatesProof.Tv.MethodLookup
import AchatesProof.Tv.NodeDiagnostic
import AchatesProof.Tv.ScalarFrame
import AchatesProof.Tv.JdkArrayRegistry
import AchatesProof.Tv.SourceContains
import AchatesProof.Tv.PreparedRoutes
import Lean

/-! Build a closed scalar graph certificate from the actual IR. Methods are
visited once, including every outline, and recursive edges use membership in
the same finite graph. No callee's heap preservation is assumed. -/
namespace AchatesProof.Tv.ScalarGraph
open Lean Meta Elab Tactic

private def reduce (e : Expr) : MetaM Expr := withTransparency .all <| whnf e

private def methodId (m : Expr) : MetaM String := do
  let .lit (.strVal id) ← reduce (← mkAppM ``Sem.Ir.Method.id #[m])
    | throwError "nonliteral method id"
  return id

private structure Graph where
  methods : Array Expr := #[]
  indices : Std.HashMap String Nat := {}
  heapEffects : Bool := false
  followCallees : Bool := true

mutual
  private partial def visit (doc m : Expr) : StateT Graph MetaM Unit := do
    let id ← methodId m
    if (← get).indices.contains id then return
    modify fun g => {g with methods := g.methods.push m, indices := g.indices.insert id g.methods.size}
    scan doc id (← mkAppM ``Sem.Ir.Method.body #[m]) "/body" 0
    let mut outlines ← mkAppM ``Sem.Ir.Method.outlines #[m]
    let mut index := 0
    repeat
      outlines ← reduce outlines
      if outlines.isAppOf ``List.nil then break
      unless outlines.isAppOfArity ``List.cons 3 do throwError "invalid outlines"
      let o := outlines.getAppArgs[1]!
      scan doc id (← mkAppM ``Sem.Ir.Outline.body #[o]) s!"/outlines/{index}/body" 0
      outlines := outlines.getAppArgs[2]!
      index := index + 1

  private partial def scan (doc : Expr) (id : String) (body : Expr) (path : String)
      (index : Nat) : StateT Graph MetaM Unit := do
    let body ← reduce body
    if body.isAppOf ``List.nil then return
    unless body.isAppOfArity ``List.cons 3 do throwError "invalid statement array"
    let stmt ← reduce body.getAppArgs[1]!
    let a := stmt.getAppArgs
    if stmt.isAppOf ``Sem.Ir.Stmt.store then
      modify fun g => {g with heapEffects := true}
    else if stmt.isAppOf ``Sem.Ir.Stmt.assign then
      let scalar ← reduce (← mkAppM ``Sem.Tv.scalarAssignment #[a[1]!])
      let readonly ← reduce (← mkAppM ``Sem.Tv.readonlyAssignment #[a[1]!])
      unless scalar.isConstOf ``Bool.true || readonly.isConstOf ``Bool.true do
        let call ← reduce (← mkAppM ``Sem.callNode #[stmt])
        if call.isAppOf ``Option.none then
          modify fun g => {g with heapEffects := true}
    let point := s!"{path}/{index}"
    let call ← reduce (← mkAppM ``Sem.callNode #[stmt])
    if call.isAppOfArity ``Option.some 2 then
      let node ← reduce call.appArg!
      let pair ← reduce node.getAppArgs[3]!
      let target ← reduce pair.getAppArgs[2]!
      let .lit (.strVal targetId) := target | throwError "nonliteral call target"
      if !(← get).indices.contains targetId then
        let lookup ← MethodLookup.value doc target
        if lookup.isAppOfArity ``Option.some 2 then
          if (← get).followCallees then
            let record ← reduce lookup.appArg!
            unless record.isAppOfArity ``Sem.Ir.MethodRecord.lifted 1 do
              throwError "{id}: stuck at statement {point} (call), preservation: refused callee {target}"
            visit doc record.appArg!
        else if (JdkArrayRegistry.lookup targetId).isSome then
          modify fun g => {g with heapEffects := true}
        else
          let scalar ← reduce (← mkAppM ``Sem.Tv.scalarJdk #[target])
          unless scalar.isConstOf ``Bool.true do
            throwError "{id}: stuck at statement {point} (call), preservation: missing lifted callee {target}"
    else
      match stmt.getAppFn.constName! with
      | ``Sem.Ir.Stmt.ite =>
        scan doc id a[1]! (point ++ "/then") 0
        scan doc id a[2]! (point ++ "/else") 0
      | ``Sem.Ir.Stmt.block | ``Sem.Ir.Stmt.loop => scan doc id a[1]! (point ++ "/body") 0
      | ``Sem.Ir.Stmt.switch =>
        scan doc id a[2]! (point ++ "/default") 0
        let mut cases := a[1]!
        let mut ci := 0
        repeat
          cases ← reduce cases
          if cases.isAppOf ``List.nil then break
          unless cases.isAppOfArity ``List.cons 3 do throwError "invalid switch cases"
          let pair ← reduce cases.getAppArgs[1]!
          scan doc id pair.getAppArgs[3]! s!"{point}/cases/{ci}/body" 0
          cases := cases.getAppArgs[2]!
          ci := ci + 1
      | _ => pure ()
    scan doc id body.getAppArgs[2]! path (index + 1)
end

/-- Inspect reachable effects before choosing the preservation invariant.
No proof failure, including a runtime limit, is used to choose a fallback. -/
def requiresValueFrame (doc method : Expr) : MetaM Bool := do
  if ← PreparedRoutes.enabled doc then return (← PreparedRoutes.forMethod doc method).writes
  let (_,graph) ← (visit doc method).run {}
  return graph.heapEffects

def requiresValueFrameHere (doc method : Expr) : MetaM Bool := do
  let (_,graph) ← (visit doc method).run {followCallees := false}
  return graph.heapEffects

/-- Install all child obligations before descending into any proof. -/
private def children (goal : MVarId) (fn : Expr) (count : Nat) : MetaM (Array MVarId) := do
  let mut fn := fn
  let mut goals := #[]
  for _ in [:count] do
    let ty ← whnf (← inferType fn)
    unless ty.isForall do throwError "missing scalar certificate obligation"
    let child ← mkFreshExprMVar ty.bindingDomain!
    fn := mkApp fn child
    goals := goals.push child.mvarId!
  goal.assign fn
  return goals

private structure Context where
  doc : Expr
  covered : Expr
  selected : String → MetaM (Option (Expr × Expr))

private def selected (doc id : Expr) : MetaM (Option Expr) := do
  let found ← MethodLookup.value doc id
  if found.isAppOfArity ``Option.none 1 then return none
  let record ← reduce found.appArg!
  unless record.isAppOfArity ``Sem.Ir.MethodRecord.lifted 1 do
    throwError "tv.scalar.frame.refused"
  return some record.appArg!

private def scopeMember (doc active id method : Expr) : MetaM Expr := do
  let member ← SourceContains.get active id
  unless member.value do throwError "tv.scalar.frame.outside"
  let name ← mkAppM ``Sem.Ir.Method.id #[method]
  mkAppM ``Sem.Tv.scalarScope_member #[doc, active, id, method,
    ← DocumentFacts.equation name id, ← MethodLookup.proof doc id, member.equation]

private def selectedIn (doc active : Expr) (name : String) : MetaM (Option (Expr × Expr)) := do
  let id := mkStrLit name
  let some method ← selected doc id | return none
  return some (method, ← scopeMember doc active id method)

mutual
  private partial def bodyProof (goal : MVarId) (c : Context) (body : Expr)
      (path : String) (index : Nat) : MetaM Unit := goal.withContext do
    let body ← reduce body
    if body.isAppOf ``List.nil then
      return ← goal.assign (← pure (mkAppN (mkConst ``Sem.Tv.ScalarStmts.nil) #[c.doc,c.covered]))
    unless body.isAppOfArity ``List.cons 3 do throwError "invalid scalar body"
    let stmt ← reduce body.getAppArgs[1]!
    let rest := body.getAppArgs[2]!
    let gs ← children goal (← pure (mkAppN (mkConst ``Sem.Tv.ScalarStmts.cons) #[c.doc,c.covered,stmt,rest])) 2
    tryCatchRuntimeEx (stmtProof gs[0]! c stmt s!"{path}/{index}") fun ex => do
      if ex.isRuntime || NodeDiagnostic.marked ex then
        return ← NodeDiagnostic.rethrow (← getRef)
          s!"stuck at statement {path}/{index} ({stmt.getAppFn.constName!.getString!}), preservation" ex
      let msg ← ex.toMessageData.toString
      if msg.startsWith "stuck at statement " then throw ex
      throwError "stuck at statement {path}/{index} ({stmt.getAppFn.constName!.getString!}), preservation\n{ex.toMessageData}"
    bodyProof gs[1]! c rest path (index+1)

  private partial def stmtProof (goal : MVarId) (c : Context) (stmt : Expr) (path : String) : MetaM Unit := do
    let a := stmt.getAppArgs
    let call ← mkAppM ``Sem.callNode #[stmt]
    let node ← reduce call
    if node.isAppOfArity ``Option.some 2 then
      let node ← reduce node.appArg!
      let pair ← reduce node.getAppArgs[3]!
      let destination := node.getAppArgs[2]!
      let target ← reduce pair.getAppArgs[2]!
      let args := pair.getAppArgs[3]!
      let .lit (.strVal id) := target | throwError "nonliteral call target"
      let some (callee,member) ← c.selected id | do
        let scalar ← mkAppM ``Sem.Tv.scalarJdk #[target]
        unless (← reduce scalar).isConstOf ``Bool.true do throwError "callee is not in scalar graph: {id}"
        let frame ← mkAppM ``Sem.Tv.scalarJdk_frame #[target,← mkEqRefl scalar]
        return ← goal.assign (mkAppN (mkConst ``Sem.Tv.ScalarStmt.jdk)
          #[c.doc,c.covered,stmt,destination,target,args,← mkEqRefl call,← MethodLookup.proof c.doc target,frame])
      return ← goal.assign (← pure (mkAppN (mkConst ``Sem.Tv.ScalarStmt.call)
        #[c.doc,c.covered,stmt,destination,target,args,callee,← mkEqRefl call,← MethodLookup.proof c.doc target,member]))
    match stmt.getAppFn.constName! with
    | ``Sem.Ir.Stmt.assign =>
      let shape ← mkAppM ``Sem.Tv.scalarAssignment #[a[1]!]
      if (← reduce shape).isConstOf ``Bool.true then
        goal.assign (mkAppN (mkConst ``Sem.Tv.ScalarStmt.assign) #[c.doc,c.covered,a[0]!,a[1]!,a[2]!,← mkEqRefl shape])
      else
        let shape ← mkAppM ``Sem.Tv.readonlyAssignment #[a[1]!]
        unless (← reduce shape).isConstOf ``Bool.true do throwError "assignment has a heap effect"
        goal.assign (mkAppN (mkConst ``Sem.Tv.ScalarStmt.read) #[c.doc,c.covered,a[0]!,a[1]!,a[2]!,← mkEqRefl shape])
    | ``Sem.Ir.Stmt.checkNonnull | ``Sem.Ir.Stmt.checkIndex | ``Sem.Ir.Stmt.checkNewsize =>
      let tag := if stmt.isAppOf ``Sem.Ir.Stmt.checkNonnull then "nonnull"
        else if stmt.isAppOf ``Sem.Ir.Stmt.checkIndex then "index" else "newsize"
      goal.assign (mkAppN (mkConst (Name.str `Sem.Tv.ScalarStmt tag)) (#[c.doc,c.covered] ++ a))
    | ``Sem.Ir.Stmt.checkDivisor | ``Sem.Ir.Stmt.ret | ``Sem.Ir.Stmt.throw |
        ``Sem.Ir.Stmt.brk | ``Sem.Ir.Stmt.cont | ``Sem.Ir.Stmt.outlined =>
      let tag := if stmt.isAppOf ``Sem.Ir.Stmt.checkDivisor then "check" else stmt.getAppFn.constName!.getString!
      goal.assign (← pure (mkAppN (mkConst (Name.str ``Sem.Tv.ScalarStmt tag)) #[c.doc,c.covered,a[0]!]))
    | ``Sem.Ir.Stmt.ite =>
      let gs ← children goal (← pure (mkAppN (mkConst ``Sem.Tv.ScalarStmt.ite) #[c.doc,c.covered,a[0]!,a[1]!,a[2]!])) 2
      bodyProof gs[0]! c a[1]! (path ++ "/then") 0
      bodyProof gs[1]! c a[2]! (path ++ "/else") 0
    | ``Sem.Ir.Stmt.block | ``Sem.Ir.Stmt.loop =>
      let tag := stmt.getAppFn.constName!.getString!
      let gs ← children goal (← pure (mkAppN (mkConst (Name.str ``Sem.Tv.ScalarStmt tag)) #[c.doc,c.covered,a[0]!,a[1]!])) 1
      bodyProof gs[0]! c a[1]! (path ++ "/body") 0
    | ``Sem.Ir.Stmt.switch =>
      let gs ← children goal (← pure (mkAppN (mkConst ``Sem.Tv.ScalarStmt.switch) #[c.doc,c.covered,a[0]!,a[1]!,a[2]!])) 2
      bodyProof gs[0]! c a[2]! (path ++ "/default") 0
      casesProof gs[1]! c a[1]! path 0
    | _ => throwError "no scalar certificate for {stmt.getAppFn}"

  private partial def casesProof (goal : MVarId) (c : Context) (cases : Expr)
      (path : String) (index : Nat) : MetaM Unit := do
    let cases ← reduce cases
    if cases.isAppOf ``List.nil then
      return ← goal.assign (← mkAppM ``Sem.Tv.scalar_cases_nil #[c.doc,c.covered])
    unless cases.isAppOfArity ``List.cons 3 do throwError "invalid switch cases"
    let pair ← reduce cases.getAppArgs[1]!
    let keys := pair.getAppArgs[2]!
    let body := pair.getAppArgs[3]!
    let rest := cases.getAppArgs[2]!
    let gs ← children goal (← mkAppM ``Sem.Tv.scalar_cases_cons #[c.doc,c.covered,keys,body,rest]) 2
    bodyProof gs[0]! c body s!"{path}/cases/{index}/body" 0
    casesProof gs[1]! c rest path (index+1)
end

private partial def allProof (goal : MVarId) (p list : Expr)
    (element : MVarId → Expr → Nat → MetaM Unit) (index : Nat := 0) : MetaM Unit := do
  let list ← reduce list
  if list.isAppOf ``List.nil then
    return ← goal.assign (← mkAppM ``Sem.Tv.certificate_nil #[p])
  unless list.isAppOfArity ``List.cons 3 do throwError "invalid certificate list"
  let head := list.getAppArgs[1]!
  let tail := list.getAppArgs[2]!
  let gs ← children goal (← mkAppM ``Sem.Tv.certificate_cons #[p,head,tail]) 2
  element gs[0]! head index
  allProof gs[1]! p tail element (index+1)

private def methodProof (goal : MVarId) (c : Context) (method : Expr) : MetaM Unit := do
  let gs ← children goal (← mkAppM ``Sem.Tv.scalar_method #[c.doc,c.covered,method]) 2
  bodyProof gs[0]! c (← mkAppM ``Sem.Ir.Method.body #[method]) "/body" 0
  let outlines ← mkAppM ``Sem.Ir.Method.outlines #[method]
  let op ← withLocalDeclD `o (mkConst ``Sem.Ir.Outline) fun o => do
    mkLambdaFVars #[o] (← mkAppM ``Sem.Tv.ScalarStmts #[c.doc,c.covered,← mkAppM ``Sem.Ir.Outline.body #[o]])
  allProof gs[1]! op outlines fun goal o index => do
    bodyProof goal c (← mkAppM ``Sem.Ir.Outline.body #[o]) s!"/outlines/{index}/body" 0

private initialize rows : EnvExtension (ClosedMetadata.Cache Expr) ← ClosedMetadata.register Expr
private initialize parts : EnvExtension (ClosedMetadata.Cache Expr) ← ClosedMetadata.register Expr
private initialize frames : EnvExtension (ClosedMetadata.Cache Expr) ← ClosedMetadata.register Expr

private def frameKey (doc id : Expr) : Expr := mkAppN (mkConst ``Sem.method) #[doc,id]

private def prepareRow (doc active id : Expr) : MetaM Unit := do
  let key ← mkAppM ``Sem.Tv.ScalarRow #[doc,active,id]
  if (← ClosedMetadata.find? rows key).isSome then return
  let lookup ← MethodLookup.proof doc id
  let proof ← if let some method ← selected doc id then do
    let covered ← mkAppM ``Sem.Tv.scalarScope #[doc,active]
    let goal ← mkFreshExprMVar (← mkAppM ``Sem.Tv.ScalarMethod #[doc,covered,method])
    methodProof goal.mvarId! {doc,covered,selected := selectedIn doc active} method
    mkAppM ``Sem.Tv.scalarRow_lifted #[doc,active,id,method,lookup,← instantiateMVars goal]
  else mkAppM ``Sem.Tv.scalarRow_absent #[doc,active,id,lookup]
  ClosedMetadata.remember rows key (← DocumentFacts.proof (mkExpectedPropHint proof key))

private def partProof (doc active part : Expr) : MetaM Expr := do
  let key ← mkAppM ``Sem.Tv.ScalarRows #[doc,active,part]
  let some proof ← ClosedMetadata.find? parts key | throwError "tv.scalar.frame.part.unprepared"
  return proof

private def foldPart (element predicate : Expr) (items : Array Expr)
    (getProof : Expr → MetaM Expr) : MetaM Expr := do
  let mut rest ← mkListLit element []
  let mut proof ← mkAppM ``Sem.Tv.certificate_nil #[predicate]
  for item in items.toList.reverse do
    proof ← mkAppM ``Sem.Tv.certificate_cons #[predicate,item,rest,← getProof item,proof]
    rest ← mkAppM ``List.cons #[item,rest]
  return proof

private def preparePart (doc active part : Expr) : MetaM Unit := do
  let key ← mkAppM ``Sem.Tv.ScalarRows #[doc,active,part]
  if (← ClosedMetadata.find? parts key).isSome then return
  let node ← Source.get part
  let strings ← mkAppM ``List #[mkConst ``String]
  unless node.element == mkConst ``String do throwError "tv.scalar.frame.part.type"
  let proof ← match node.shape with
    | .leaf items =>
      foldPart (mkConst ``String) (← mkAppM ``Sem.Tv.ScalarRow #[doc,active]) items fun id => do
        let key ← mkAppM ``Sem.Tv.ScalarRow #[doc,active,id]
        let some row ← ClosedMetadata.find? rows key | throwError "tv.scalar.frame.row.unprepared"
        return row
    | .link child => partProof doc active child
    | .join children =>
      let proof ← foldPart strings (← mkAppM ``Sem.Tv.ScalarRows #[doc,active]) children
        (partProof doc active)
      mkAppM ``Sem.Tv.scalarRows_flatten #[doc,active,← mkListLit strings children.toList,proof]
  let equality ← mkCongrArg (← mkAppM ``Sem.Tv.ScalarRows #[doc,active]) node.equation
  let checked ← DocumentFacts.proof (← mkEqMP (← mkEqSymm equality) proof)
  ClosedMetadata.remember parts key checked

private def prepareFrame (doc active id : Expr) : MetaM Unit := do
  let some method ← selected doc id | throwError "tv.scalar.frame.method"
  let proof ← mkAppM ``Sem.Tv.scalarRows_frame
    #[doc,active,← partProof doc active active,method,← scopeMember doc active id method]
  ClosedMetadata.remember frames (frameKey doc id) (← DocumentFacts.proof proof)

private def elabScope (doc active : Syntax) : Elab.Term.TermElabM (Expr × Expr) := do
  let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
  let active ← Elab.Term.elabTermEnsuringType active (← mkAppM ``List #[mkConst ``String])
  Elab.Term.synthesizeSyntheticMVarsNoPostponing
  return (← instantiateMVars doc, ← instantiateMVars active)

elab "achates_tv_scalar_row " doc:term:max active:term:max id:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let (doc, active) ← elabScope doc active
    if ← PreparedRoutes.enabled doc then
      if (← PreparedRoutes.part doc active).writes then return
    prepareRow doc active (mkStrLit id.getString)

elab "achates_tv_scalar_part " doc:term:max active:term:max part:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let (doc, active) ← elabScope doc active
    if ← PreparedRoutes.enabled doc then
      if (← PreparedRoutes.part doc active).writes then return
    let part ← Elab.Term.elabTermEnsuringType part (← inferType active)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    preparePart doc active (← instantiateMVars part)

elab "achates_tv_scalar_frame " doc:term:max active:term:max id:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let (doc, active) ← elabScope doc active
    if ← PreparedRoutes.enabled doc then
      if (← PreparedRoutes.part doc active).writes then return
    prepareFrame doc active (mkStrLit id.getString)

/-- The ordinary preservation entry used by `achates_tv`. Only methods
reachable from this entry (and their outlines) belong to the certificate. -/
def buildPreserve (doc method : Expr) : MetaM Expr := do
  let (_,graph) ← (visit doc method).run {}
  let ms ← mkListLit (mkConst ``Sem.Ir.Method) graph.methods.toList
  let covered ← withLocalDeclD `m (mkConst ``Sem.Ir.Method) fun m => do
    mkLambdaFVars #[m] (← mkAppM ``List.Mem #[m,ms])
  let mut members : Std.HashMap String (Expr × Expr) := {}
  for i in [:graph.methods.size] do
    let m := graph.methods[i]!
    let tail ← mkListLit (mkConst ``Sem.Ir.Method) (graph.methods.toList.drop (i+1))
    let mut h := mkAppN (mkConst ``List.mem_cons_self [Level.zero]) #[mkConst ``Sem.Ir.Method,m,tail]
    for j in (List.range i).reverse do
      h ← mkAppM ``List.mem_cons_of_mem #[graph.methods[j]!,h]
    members := members.insert (← methodId m) (m,h)
  let c : Context := {doc,covered,selected := fun id => pure members[id]?}
  let p ← withLocalDeclD `m (mkConst ``Sem.Ir.Method) fun m => do
    mkLambdaFVars #[m] (← mkAppM ``Sem.Tv.ScalarMethod #[doc,covered,m])
  let closedType ← withLocalDeclD `m (mkConst ``Sem.Ir.Method) fun m => do
    mkForallFVars #[m] (← mkArrow (mkApp covered m) (mkApp p m))
  let closed ← mkFreshExprMVar closedType
  let body ← mkAppM ``Sem.Ir.Method.body #[method]
  let some (_,member) := members[← methodId method]? | throwError "entry missing from scalar graph"
  -- Construct this application before resolving the (potentially long)
  -- certificates: no type inference scans an already-built method proof.
  let own ← mkAppM ``And.left #[mkApp2 closed method member]
  let result ← withLocalDeclD `s (mkConst ``Sem.St) fun s => do
    mkLambdaFVars #[s] (← mkAppM ``Sem.Tv.scalar_frame #[doc,covered,closed,method,s,body,member,own])
  allProof closed.mvarId! p ms fun goal m _ => methodProof goal c m
  instantiateMVars result

def publicPreserve (doc id method : Expr) : MetaM Expr := do
  if (← Source.find? (← mkAppM ``Sem.Ir.Doc.methods #[doc])).isSome then
    let some proof ← ClosedMetadata.find? frames (frameKey doc id)
      | throwError "tv.scalar.frame.unprepared"
    return proof
  buildPreserve doc method

/-- Exercise the production certificate builder without a model proof. -/
elab "achates_tv_frame" : tactic => Lean.Elab.Term.withoutErrToSorry do
  let goal ← getMainGoal
  goal.withContext do
    let (_, target) ← forallTelescope (← goal.getType) fun xs target => pure (xs,target)
    unless target.isAppOfArity ``Sem.Tv.Preserves 2 do throwError "expected scalar Preserves"
    let run := target.appArg!
    unless run.isAppOfArity ``Sem.runStmts 4 do throwError "expected runStmts"
    let a := run.getAppArgs
    goal.assign (← buildPreserve a[0]! a[1]!)
  replaceMainGoal []

end AchatesProof.Tv.ScalarGraph
