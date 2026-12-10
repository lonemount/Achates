import AchatesProof.Tv.MethodLookup
import AchatesProof.Tv.ReadIndex
import AchatesProof.Tv.JdkPure
import AchatesProof.Tv.JdkArrayAccess
import AchatesProof.Tv.JdkArrayRegistry
import Lean

/-! Build the protected-access certificate from the actual IR. Methods and
outlines are visited once; recursive edges stay in the same closed graph.
Each effect obligation uses a generic concrete-evaluator lemma. -/
namespace AchatesProof.Tv.AccessGraph
open Lean Meta Elab Tactic

private def reduce (e : Expr) : MetaM Expr := withTransparency .all <| whnf e

private def methodId (m : Expr) : MetaM String := do
  let .lit (.strVal id) ← reduce (← mkAppM ``Sem.Ir.Method.id #[m])
    | throwError "nonliteral method id"
  return id

private structure Graph where
  methods : Array Expr := #[]
  indices : Std.HashMap String Nat := {}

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
    let point := s!"{path}/{index}"
    let call ← reduce (← mkAppM ``Sem.callNode #[stmt])
    if call.isAppOfArity ``Option.some 2 then
      let node ← reduce call.appArg!
      let pair ← reduce node.getAppArgs[3]!
      let target ← reduce pair.getAppArgs[2]!
      let .lit (.strVal targetId) := target | throwError "nonliteral call target"
      if !(← get).indices.contains targetId then
        let lookup ← MethodLookup.value doc target
        let scalar ← if lookup.isAppOf ``Option.none then
          reduce (← mkAppM ``Sem.Tv.scalarJdk #[target]) else pure (mkConst ``Bool.false)
        if lookup.isAppOf ``Option.none && ((JdkArrayRegistry.lookup targetId).isSome || scalar.isConstOf ``Bool.true) then
          pure ()
        else
          unless lookup.isAppOfArity ``Option.some 2 do
            throwError "{id}: stuck at statement {point} (call), preservation: missing lifted callee {target}"
          let record ← reduce lookup.appArg!
          unless record.isAppOfArity ``Sem.Ir.MethodRecord.lifted 1 do
            throwError "{id}: stuck at statement {point} (call), preservation: refused callee {target}"
          visit doc record.appArg!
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
  id : Expr
  entry : Expr
  inv : Expr
  returned : Expr
  method : Expr
  methods : Std.HashMap String (Expr × Expr)
  slots : Std.HashMap Expr Expr

private partial def canonicalTy (ty : Expr) : MetaM Expr := do
  let ty ← reduce ty
  if ty.isAppOfArity ``Sem.Ty.arr 1 then
    return mkApp (mkConst ``Sem.Ty.arr) (← canonicalTy ty.appArg!)
  if ty.isAppOfArity ``Sem.Ty.cls 1 || ty.isAppOfArity ``Sem.Ty.other 1 then
    return mkApp ty.getAppFn (← reduce ty.appArg!)
  return ty

private def canonicalKey (key : Expr) : MetaM Expr := do
  let key ← reduce key
  unless key.isAppOfArity ``Sem.FieldKey.mk 3 do throwError "nonliteral static key"
  let a := key.getAppArgs
  return mkAppN (mkConst ``Sem.FieldKey.mk) #[← reduce a[0]!,← reduce a[1]!,← canonicalTy a[2]!]

mutual
  private partial def bodyProof (goal : MVarId) (c : Context) (body : Expr)
      (path : String) (index : Nat) : MetaM Unit := goal.withContext do
    let body ← reduce body
    if body.isAppOf ``List.nil then
      return ← goal.assign (← pure (mkAppN (mkConst ``Sem.Tv.InvariantStmts.nil) #[c.doc,c.covered,c.inv,c.returned,c.method]))
    unless body.isAppOfArity ``List.cons 3 do throwError "invalid access body"
    let stmt ← reduce body.getAppArgs[1]!
    let rest := body.getAppArgs[2]!
    let gs ← children goal (← pure (mkAppN (mkConst ``Sem.Tv.InvariantStmts.cons) #[c.doc,c.covered,c.inv,c.returned,c.method,stmt,rest])) 2
    tryCatchRuntimeEx (stmtProof gs[0]! c stmt s!"{path}/{index}") fun ex => do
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
      let some (callee,member) := c.methods[id]? | do
        let some row := JdkArrayRegistry.lookup id | do
          let scalar ← mkAppM ``Sem.Tv.scalarJdk #[target]
          unless (← reduce scalar).isConstOf ``Bool.true do throwError "callee is not in access graph: {id}"
          unless (← MethodLookup.value c.doc target).isAppOf ``Option.none do throwError "JDK target has a method record"
          let proof ← mkAppM ``Sem.Tv.scalarJdk_pure #[target,← mkEqRefl scalar]
          return ← goal.assign (mkAppN (mkConst ``Sem.Tv.access_jdk_pure_stmt)
            #[c.doc,c.id,c.entry,c.covered,c.method,stmt,destination,target,args,
              ← mkEqRefl call,← MethodLookup.proof c.doc target,proof])
        unless (← MethodLookup.value c.doc target).isAppOf ``Option.none do throwError "JDK target has a method record"
        let positions ← mkListLit (mkConst ``Nat) (row.positions.toList.map mkNatLit)
        return ← goal.assign (mkAppN (mkConst ``Sem.Tv.access_jdk_array_stmt)
          #[c.doc,c.id,c.entry,c.covered,c.method,stmt,destination,target,args,positions,
            ← mkEqRefl call,← MethodLookup.proof c.doc target,row.proof])
      return ← goal.assign (← pure (mkAppN (mkConst ``Sem.Tv.access_call_stmt)
        #[c.doc,c.id,c.entry,c.covered,c.method,stmt,destination,target,args,callee,← mkEqRefl call,← MethodLookup.proof c.doc target,member]))
    match stmt.getAppFn.constName! with
    | ``Sem.Ir.Stmt.assign =>
      let e ← reduce a[1]!
      let allowed ← if e.isAppOfArity ``Sem.Ir.Expr.load 1 &&
          (← reduce e.appArg!).isAppOfArity ``Sem.Ir.Place.static 3 then do
        let place ← reduce e.appArg!
        let pa := place.getAppArgs
        let key := mkAppN (mkConst ``Sem.FieldKey.mk) #[pa[0]!,pa[1]!,pa[2]!]
        let some member := c.slots[← canonicalKey key]? | throwError "static load is outside the document's read set"
        pure (mkAppN (mkConst ``Sem.Tv.access_static_load) #[c.doc,c.id,pa[0]!,pa[1]!,pa[2]!,member])
      else
        pure (mkAppN (mkConst ``Sem.Tv.access_other_expr) #[c.doc,c.id,a[1]!,mkConst ``True.intro])
      goal.assign (mkAppN (mkConst ``Sem.Tv.access_assign_stmt)
        #[c.doc,c.id,c.entry,c.covered,c.method,a[0]!,a[1]!,a[2]!,← mkEqRefl call,allowed])
    | ``Sem.Ir.Stmt.store =>
      goal.assign (mkAppN (mkConst ``Sem.Tv.access_store_stmt)
        #[c.doc,c.id,c.entry,c.covered,c.method,a[0]!,a[1]!])
    | ``Sem.Ir.Stmt.ret =>
      goal.assign (mkAppN (mkConst ``Sem.Tv.access_ret_stmt)
        #[c.doc,c.id,c.entry,c.covered,c.method,a[0]!])
    | ``Sem.Ir.Stmt.checkDivisor | ``Sem.Ir.Stmt.checkNonnull | ``Sem.Ir.Stmt.checkIndex |
        ``Sem.Ir.Stmt.checkNewsize | ``Sem.Ir.Stmt.throw | ``Sem.Ir.Stmt.brk |
        ``Sem.Ir.Stmt.cont | ``Sem.Ir.Stmt.outlined =>
      let tag := match stmt.getAppFn.constName! with
        | ``Sem.Ir.Stmt.checkDivisor => "divisor"
        | ``Sem.Ir.Stmt.checkNonnull => "nonnull"
        | ``Sem.Ir.Stmt.checkIndex => "index"
        | ``Sem.Ir.Stmt.checkNewsize => "newsize"
        | name => name.getString!
      goal.assign (mkAppN (mkConst (Name.str ``Sem.Tv.InvariantStmt tag))
        (#[c.doc,c.covered,c.inv,c.returned,c.method] ++ a))
    | ``Sem.Ir.Stmt.ite =>
      let gs ← children goal (← pure (mkAppN (mkConst ``Sem.Tv.InvariantStmt.ite) #[c.doc,c.covered,c.inv,c.returned,c.method,a[0]!,a[1]!,a[2]!])) 2
      bodyProof gs[0]! c a[1]! (path ++ "/then") 0
      bodyProof gs[1]! c a[2]! (path ++ "/else") 0
    | ``Sem.Ir.Stmt.block | ``Sem.Ir.Stmt.loop =>
      let tag := stmt.getAppFn.constName!.getString!
      let gs ← children goal (← pure (mkAppN (mkConst (Name.str ``Sem.Tv.InvariantStmt tag)) #[c.doc,c.covered,c.inv,c.returned,c.method,a[0]!,a[1]!])) 1
      bodyProof gs[0]! c a[1]! (path ++ "/body") 0
    | ``Sem.Ir.Stmt.switch =>
      let gs ← children goal (← pure (mkAppN (mkConst ``Sem.Tv.InvariantStmt.switch) #[c.doc,c.covered,c.inv,c.returned,c.method,a[0]!,a[1]!,a[2]!])) 2
      bodyProof gs[0]! c a[2]! (path ++ "/default") 0
      casesProof gs[1]! c a[1]! path 0
    | _ => throwError "no access certificate for {stmt.getAppFn}"

  private partial def casesProof (goal : MVarId) (c : Context) (cases : Expr)
      (path : String) (index : Nat) : MetaM Unit := do
    let cases ← reduce cases
    if cases.isAppOf ``List.nil then
      return ← goal.assign (← mkAppM ``Sem.Tv.invariant_cases_nil #[c.doc,c.covered,c.inv,c.returned,c.method])
    unless cases.isAppOfArity ``List.cons 3 do throwError "invalid switch cases"
    let pair ← reduce cases.getAppArgs[1]!
    let keys := pair.getAppArgs[2]!
    let body := pair.getAppArgs[3]!
    let rest := cases.getAppArgs[2]!
    let gs ← children goal (← mkAppM ``Sem.Tv.invariant_cases_cons #[c.doc,c.covered,c.inv,c.returned,c.method,keys,body,rest]) 2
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

/-- Construct the finite closed certificate before filling any of its node
proofs. The result is independent of the emitted model and of its hints. -/
def buildFrame (doc method entry : Expr) (runBoundary : Bool := false)
    (transport : Bool := false) (readSet : Option Expr := none) : MetaM Expr := do
  let (_,graph) ← (visit doc method).run {}
  let id ← mkAppM ``Sem.Ir.Method.id #[method]
  let original ← mkAppM ``Sem.Entry.heap #[entry]
  let statics ← mkAppM ``Sem.Entry.statics #[entry]
  let scope ← mkAppM ``Sem.Tv.ProtectedScope #[doc,id,entry]
  let inv ← withLocalDeclD `m (mkConst ``Sem.Ir.Method) fun m =>
    mkLambdaFVars #[m] (mkAppN (mkConst ``Sem.Tv.AccessState) #[original,statics,scope])
  let returned := mkApp (mkConst ``Sem.Tv.AccessReturn) scope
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
  let mut slots : Std.HashMap Expr Expr := {}
  -- A read set the caller already evaluated is reused as it was reduced.
  let mut remaining ← match readSet with
    | some set => pure set
    | none => pure (← ReadIndex.equation doc id).1
  let mut prior : Array Expr := #[]
  repeat
    remaining ← reduce remaining
    if remaining.isAppOf ``List.nil then break
    unless remaining.isAppOfArity ``List.cons 3 do throwError "invalid read set"
    let key := remaining.getAppArgs[1]!
    let tail := remaining.getAppArgs[2]!
    -- No membership proof consumes the index for an empty supplied set.
    let (readKeys,readKeysEq) ← ReadIndex.equation doc id
    let mut proof := mkAppN (mkConst ``List.mem_cons_self [Level.zero]) #[mkConst ``Sem.FieldKey,key,tail]
    for earlier in prior.reverse do
      proof ← mkAppM ``List.mem_cons_of_mem #[earlier,proof]
    proof ← DocumentFacts.proof (← mkAppM ``Sem.Tv.read_mem_index
      #[doc,id,readKeys,key,readKeysEq,proof])
    slots := slots.insert (← canonicalKey key) proof
    prior := prior.push key
    remaining := tail
  let c : Context := {doc,covered,id,entry,inv,returned,method,methods := members,slots}
  let p ← withLocalDeclD `m (mkConst ``Sem.Ir.Method) fun m => do
    mkLambdaFVars #[m] (← mkAppM ``Sem.Tv.InvariantMethod #[doc,covered,inv,returned,m])
  let closedType ← withLocalDeclD `m (mkConst ``Sem.Ir.Method) fun m => do
    mkForallFVars #[m] (← mkArrow (mkApp covered m) (mkApp p m))
  let closed ← mkFreshExprMVar closedType
  let some (_,member) := members[← methodId method]? | throwError "entry missing from access graph"
  let result ← if runBoundary then do
    pure (mkAppN (mkConst (if transport then ``Sem.Tv.access_run_transport else ``Sem.Tv.access_run_frame))
      #[doc,id,entry,covered,closed,method,← MethodLookup.proof doc id,member])
  else
    withLocalDeclD `s (mkConst ``Sem.St) fun s => do
      mkLambdaFVars #[s] (mkAppN (mkConst ``Sem.Tv.access_method_frame)
        #[doc,id,entry,covered,closed,method,s,member])
  allProof closed.mvarId! p ms fun goal m _ => do
    let c := {c with method := m}
    let gs ← children goal (← mkAppM ``Sem.Tv.access_method #[doc,covered,inv,returned,m]) 2
    bodyProof gs[0]! c (← mkAppM ``Sem.Ir.Method.body #[m]) "/body" 0
    let outlines ← mkAppM ``Sem.Ir.Method.outlines #[m]
    let op ← withLocalDeclD `o (mkConst ``Sem.Ir.Outline) fun o => do
      mkLambdaFVars #[o] (← mkAppM ``Sem.Tv.InvariantStmts
        #[doc,covered,inv,returned,m,← mkAppM ``Sem.Ir.Outline.body #[o]])
    allProof gs[1]! op outlines fun goal o index => do
      bodyProof goal c (← mkAppM ``Sem.Ir.Outline.body #[o]) s!"/outlines/{index}/body" 0
  instantiateMVars result

/-- Exercise the concrete certificate builder without a model proof. -/
private def solveFrame (runBoundary : Bool) : TacticM Unit := Lean.Elab.Term.withoutErrToSorry do
  let goal ← getMainGoal
  goal.withContext do
    forallTelescope (← goal.getType) fun _ target => do
      unless target.isAppOfArity ``And 2 do throwError "expected access frame, statics and result"
      let frame := target.getAppArgs[0]!
      unless frame.isAppOfArity ``Sem.Tv.HeapFrame 3 do throwError "expected HeapFrame"
      let scope := frame.getAppArgs[2]!
      unless scope.isAppOfArity ``Sem.Tv.ProtectedScope 3 do throwError "expected ProtectedScope"
      let a := scope.getAppArgs
      let doc := a[0]!
      let id ← reduce a[1]!
      let entry := a[2]!
      let record ← reduce (← mkAppM ``Sem.findMethod #[doc,id])
      unless record.isAppOfArity ``Option.some 2 do throwError "missing method"
      let record ← reduce record.appArg!
      unless record.isAppOfArity ``Sem.Ir.MethodRecord.lifted 1 do throwError "refused method"
      goal.assign (← buildFrame doc record.appArg! entry runBoundary)
  replaceMainGoal []

elab "achates_tv_access_frame" : tactic => solveFrame false
elab "achates_tv_heap_frame" : tactic => solveFrame true

end AchatesProof.Tv.AccessGraph
