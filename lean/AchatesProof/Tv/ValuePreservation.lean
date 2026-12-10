import AchatesProof.Tv.MethodLookup
import AchatesProof.Tv.JdkPure
import AchatesProof.Tv.ReadPreservation
import AchatesProof.Tv.ReadsNil
import AchatesProof.Tv.MutableOwner
import Lean

/-! A finite value-object frame certificate. Every effect uses a library
lemma, and the executor checks each node before any model is decoded. Root
names are conservative data: every assignment and entry is checked again.
Read-only graphs retain ScalarGraph's smaller whole-heap certificate. -/
namespace AchatesProof.Tv.ValuePreservation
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

private structure Policy where
  seeds : Array String := #[]
  copies : Array (String × String) := #[]
  used : Array String := #[]
  demanded : Array String := #[]
  owners : Std.HashMap String Bool := {}

private def literal (e : Expr) : MetaM String := do
  let .lit (.strVal value) ← reduce e | throwError "nonliteral local name"
  return value

private partial def collect (doc : Expr) (ctors : Std.HashSet String) (body : Expr) : StateT Policy MetaM Unit := do
  let body ← reduce body
  if body.isAppOf ``List.nil then return
  let stmt ← reduce body.getAppArgs[1]!
  let a := stmt.getAppArgs
  let call ← reduce (← mkAppM ``Sem.callNode #[stmt])
  if call.isAppOfArity ``Option.some 2 then
    let node ← reduce call.appArg!
    let pair ← reduce node.getAppArgs[3]!
    if ctors.contains (← literal pair.getAppArgs[2]!) then
      let args ← reduce pair.getAppArgs[3]!
      unless args.isAppOfArity ``List.cons 3 do throwError "constructor lacks its receiver argument"
      let e ← reduce args.getAppArgs[1]!
      if e.isAppOfArity ``Sem.Ir.Expr.load 1 then
        let p ← reduce e.appArg!
        if p.isAppOfArity ``Sem.Ir.Place.local 1 then
          let name ← literal p.appArg!
          modify fun p => {p with demanded := p.demanded.push name,used := p.used.push name}
  match stmt.getAppFn.constName! with
  | ``Sem.Ir.Stmt.assign =>
    let destination ← literal a[0]!
    modify fun p => {p with used := p.used.push destination}
    let e ← reduce a[1]!
    if e.isAppOf ``Sem.Ir.Expr.new || e.isAppOf ``Sem.Ir.Expr.newarray ||
        e.isAppOf ``Sem.Ir.Expr.multianewarray then
      let name ← literal a[0]!
      modify fun p => {p with seeds := p.seeds.push name}
    else if e.isAppOf ``Sem.Ir.Expr.load then
      let place ← reduce e.appArg!
      if place.isAppOf ``Sem.Ir.Place.local then
        let source ← literal place.appArg!
        let target ← literal a[0]!
        modify fun p => {p with copies := p.copies.push (source,target),used := p.used.push source}
  | ``Sem.Ir.Stmt.store =>
    let p ← reduce a[0]!
    if p.isAppOf ``Sem.Ir.Place.field then
      let base ← reduce p.getAppArgs[0]!
      if base.isAppOf ``Sem.Ir.Place.local then
        let name ← literal base.appArg!
        modify fun p => {p with used := p.used.push name}
        let owner := p.getAppArgs[1]!
        let key ← literal owner
        let mutable ← match (← get).owners[key]? with
          | some result => pure result
          | none => do
            let (value,_) ← MutableOwner.equation doc owner
            let result := value.isConstOf ``Bool.true
            modify fun p => {p with owners := p.owners.insert key result}
            pure result
        unless mutable do modify fun p => {p with demanded := p.demanded.push name}
  | ``Sem.Ir.Stmt.ite => collect doc ctors a[1]!; collect doc ctors a[2]!
  | ``Sem.Ir.Stmt.block | ``Sem.Ir.Stmt.loop => collect doc ctors a[1]!
  | ``Sem.Ir.Stmt.switch =>
    collect doc ctors a[2]!
    let mut cs := a[1]!
    repeat
      cs ← reduce cs
      if cs.isAppOf ``List.nil then break
      let pair ← reduce cs.getAppArgs[1]!
      collect doc ctors pair.getAppArgs[3]!
      cs := cs.getAppArgs[2]!
  | _ => pure ()
  collect doc ctors body.getAppArgs[2]!

private structure NamePolicy where
  roots : Expr
  checks : Std.HashMap String (Bool × Expr)
  localCheck : Option Expr
  deriving Inhabited

private def rootNames (doc : Expr) (ctors : Std.HashSet String) (m : Expr) : MetaM NamePolicy := do
  let action : StateT Policy MetaM Unit := do
    let mut params ← mkAppM ``Sem.Ir.Method.params #[m]
    repeat
      params ← reduce params
      if params.isAppOf ``List.nil then break
      unless params.isAppOfArity ``List.cons 3 do throwError "invalid parameter list"
      let name ← literal (← mkAppM ``Sem.Ir.Param.name #[params.getAppArgs[1]!])
      modify fun p : Policy => {p with used := p.used.push name}
      params := params.getAppArgs[2]!
    if (← reduce (← mkAppM ``Sem.isCtor #[m])).isConstOf ``Bool.true then
      let ps ← reduce (← mkAppM ``Sem.Ir.Method.params #[m])
      unless ps.isAppOf ``List.cons do throwError "constructor lacks receiver"
      let name ← literal (← mkAppM ``Sem.Ir.Param.name #[ps.getAppArgs[1]!])
      modify fun p : Policy => {p with seeds := p.seeds.push name,demanded := p.demanded.push name}
    collect doc ctors (← mkAppM ``Sem.Ir.Method.body #[m])
    let mut os ← mkAppM ``Sem.Ir.Method.outlines #[m]
    repeat
      os ← reduce os
      if os.isAppOf ``List.nil then break
      collect doc ctors (← mkAppM ``Sem.Ir.Outline.body #[os.getAppArgs[1]!])
      os := os.getAppArgs[2]!
  let (_,p) ← action.run {}
  let mut successors : Std.HashMap String (Array String) := {}
  for (source,target) in p.copies do
    successors := successors.insert source ((successors[source]?.getD #[]).push target)
  let mut names := #[]
  let mut seen : Std.HashSet String := {}
  for name in p.seeds do
    unless seen.contains name do
      seen := seen.insert name
      names := names.push name
  let mut cursor := 0
  while cursor < names.size do
    for name in (successors[names[cursor]!]?).getD #[] do
      unless seen.contains name do
        seen := seen.insert name
        names := names.push name
    cursor := cursor + 1
  -- Keep only candidate identities required by a write or constructor receiver.
  -- Every assignment and effect is still checked by the unchanged node lemmas.
  let mut incoming : Std.HashMap String (Array String) := {}
  for (source,target) in p.copies do
    incoming := incoming.insert target ((incoming[target]?.getD #[]).push source)
  let mut demanded : Std.HashSet String := {}
  let mut pending := #[]
  for name in p.demanded do
    if seen.contains name && !demanded.contains name then
      demanded := demanded.insert name
      pending := pending.push name
  let mut backCursor := 0
  while backCursor < pending.size do
    for source in (incoming[pending[backCursor]!]?).getD #[] do
      if seen.contains source && !demanded.contains source then
        demanded := demanded.insert source
        pending := pending.push source
    backCursor := backCursor + 1
  names := names.filter demanded.contains
  seen := demanded
  let roots ← mkListLit (mkConst ``String) (names.toList.map mkStrLit)
  let mut checks := {}
  for name in p.used ++ names do
    unless checks.contains name do
      let member ← mkAppM ``Membership.mem #[roots,mkStrLit name]
      let tracked := seen.contains name
      let proposition ← if tracked then pure member else mkAppM ``Not #[member]
      checks := checks.insert name (tracked,mkExpectedPropHint (← mkDecideProof proposition) proposition)
  let localCheck ← mkAppM ``Sem.Tv.localRootNames #[m,roots]
  let localCheck ← if (← reduce localCheck).isConstOf ``Bool.true then
    pure (some (mkExpectedPropHint (← mkEqRefl localCheck) (← mkEq localCheck (mkConst ``Bool.true))))
  else pure none
  return {roots,checks,localCheck}

private structure Callee where
  method : Expr
  member : Expr
  policy : NamePolicy

private structure Context where
  doc : Expr
  id : Expr
  entry : Expr
  covered : Expr
  names : Expr
  inv : Expr
  returned : Expr
  method : Expr
  roots : Expr
  checks : Std.HashMap String (Bool × Expr)
  methods : Std.HashMap String Callee

private def rhs (c : Context) (e : Expr) : MetaM Expr := do
  let names := c.roots
  let e ← reduce e
  let a := e.getAppArgs
  if e.isAppOf ``Sem.Ir.Expr.load then
    let place ← reduce e.appArg!
    unless place.isAppOf ``Sem.Ir.Place.local do throwError "writable root receives a heap read"
    let some (true,member) := c.checks[← literal place.appArg!]? |
      throwError "writable root receives an unproved local identity"
    return mkAppN (mkConst ``Sem.Tv.writableRhs_copy) #[names,place.appArg!,member]
  for (ctor,rule) in [(``Sem.Ir.Expr.new,``Sem.Tv.WritableRhs.new),
      (``Sem.Ir.Expr.newarray,``Sem.Tv.WritableRhs.newarray),
      (``Sem.Ir.Expr.multianewarray,``Sem.Tv.WritableRhs.multianewarray)] do
    if e.isAppOf ctor then return mkAppN (mkConst rule) (#[names] ++ a)
  let shape ← mkAppM ``Sem.Tv.scalarAssignment #[e]
  unless (← reduce shape).isConstOf ``Bool.true do throwError "writable root receives an unsupported expression"
  return mkAppN (mkConst ``Sem.Tv.writableRhs_scalar) #[names,e,← mkEqRefl shape,mkConst ``True.intro]

private partial def writableArgs (c : Context) (callee : Callee) (params args : Expr) : MetaM Expr := do
  let params ← reduce params
  let args ← reduce args
  let names := callee.policy.roots
  if params.isAppOf ``List.nil then
    unless args.isAppOf ``List.nil do throwError "too many writable call arguments"
    return mkAppN (mkConst ``Sem.Tv.WritableCallArgs.nil) #[c.roots,names]
  unless params.isAppOfArity ``List.cons 3 do throwError "invalid callee parameters"
  let p := params.getAppArgs[1]!
  let rest := params.getAppArgs[2]!
  let kind ← mkAppM ``Sem.Ir.Param.kind #[p]
  if (← reduce kind).isConstOf ``Sem.Ir.ParamKind.marker then
    return mkAppN (mkConst ``Sem.Tv.WritableCallArgs.marker)
      #[c.roots,names,p,rest,args,← mkEqRefl kind,← writableArgs c callee rest args]
  unless args.isAppOfArity ``List.cons 3 do throwError "too few writable call arguments"
  let e := args.getAppArgs[1]!
  let es := args.getAppArgs[2]!
  let name ← literal (← mkAppM ``Sem.Ir.Param.name #[p])
  let some (tracked,checked) := callee.policy.checks[name]? | throwError "callee parameter absent from root policy"
  let allowed ← if tracked then do
      mkAppM ``Sem.Tv.writableCallArg_tracked #[c.roots,names,mkStrLit name,e,← rhs c e]
    else mkAppM ``Sem.Tv.writableCallArg_untracked #[c.roots,names,mkStrLit name,e,checked]
  let ordinary := mkAppN (mkConst ``Sem.Tv.call_ordinary_kind) #[kind,← mkEqRefl kind]
  return mkAppN (mkConst ``Sem.Tv.WritableCallArgs.cons)
    #[c.roots,names,p,rest,e,es,ordinary,allowed,← writableArgs c callee rest es]

mutual
  private partial def bodyProof (goal : MVarId) (c : Context) (body : Expr)
      (path : String) (index : Nat) : MetaM Unit := goal.withContext do
    let body ← reduce body
    if body.isAppOf ``List.nil then
      return ← goal.assign (mkAppN (mkConst ``Sem.Tv.InvariantStmts.nil)
        #[c.doc,c.covered,c.inv,c.returned,c.method])
    let stmt ← reduce body.getAppArgs[1]!
    let rest := body.getAppArgs[2]!
    let gs ← children goal (mkAppN (mkConst ``Sem.Tv.InvariantStmts.cons)
      #[c.doc,c.covered,c.inv,c.returned,c.method,stmt,rest]) 2
    tryCatchRuntimeEx (stmtProof gs[0]! c stmt s!"{path}/{index}") fun ex => do
      let msg ← ex.toMessageData.toString
      if msg.startsWith "stuck at statement " then throw ex
      throwError "stuck at statement {path}/{index} ({stmt.getAppFn.constName!.getString!}), preservation\n{ex.toMessageData}"
    bodyProof gs[1]! c rest path (index+1)

  private partial def stmtProof (goal : MVarId) (c : Context) (stmt : Expr) (path : String) : MetaM Unit := do
    let a := stmt.getAppArgs
    let call ← reduce (← mkAppM ``Sem.callNode #[stmt])
    if call.isAppOfArity ``Option.some 2 then
      let node ← reduce call.appArg!
      let pair ← reduce node.getAppArgs[3]!
      let destination ← reduce node.getAppArgs[2]!
      let target ← reduce pair.getAppArgs[2]!
      let args := pair.getAppArgs[3]!
      let some callee := c.methods[← literal target]? | do
        let some row := JdkArrayRegistry.lookup (← literal target) | do
          let scalar ← mkAppM ``Sem.Tv.scalarJdk #[target]
          unless (← reduce scalar).isConstOf ``Bool.true do throwError "callee is outside the value-object graph"
          unless (← MethodLookup.value c.doc target).isAppOf ``Option.none do throwError "JDK target has a method record"
          let proof ← mkAppM ``Sem.Tv.scalarJdk_pure #[target,← mkEqRefl scalar]
          return ← goal.assign (mkAppN (mkConst ``Sem.Tv.value_jdk_pure_stmt)
            #[c.doc,c.id,c.entry,c.covered,c.names,c.method,stmt,destination,target,args,
              ← mkEqRefl call,← MethodLookup.proof c.doc target,proof])
        unless (← MethodLookup.value c.doc target).isAppOf ``Option.none do throwError "JDK target has a method record"
        let positions ← mkListLit (mkConst ``Nat) (row.positions.toList.map mkNatLit)
        return ← goal.assign (mkAppN (mkConst ``Sem.Tv.value_jdk_array_stmt)
          #[c.doc,c.id,c.entry,c.covered,c.names,c.method,stmt,destination,target,args,positions,
            ← mkEqRefl call,← MethodLookup.proof c.doc target,row.proof])
      let (rule,check) ← if let some check := callee.policy.localCheck then
          pure (``Sem.Tv.value_call_stmt,check)
        else do
          let params ← mkAppM ``Sem.Ir.Method.params #[callee.method]
          pure (``Sem.Tv.value_call_writable_stmt,← writableArgs c callee params args)
      let allowed ← if destination.isAppOf ``Option.none then
        pure (mkApp (mkConst ``Sem.Tv.value_no_destination) c.roots)
      else if destination.isAppOfArity ``Option.some 2 then do
        let name ← literal destination.appArg!
        let some (false,absent) := c.checks[name]? | throwError "call result needs writable-root provenance"
        pure (mkAppN (mkConst ``Sem.Tv.value_untracked_destination) #[c.roots,destination.appArg!,absent])
      else throwError "nonliteral call destination"
      return ← goal.assign (mkAppN (mkConst rule)
        #[c.doc,c.id,c.entry,c.covered,c.names,c.method,stmt,destination,target,args,callee.method,
          ← mkEqRefl call,← MethodLookup.proof c.doc target,callee.member,check,allowed])
    match stmt.getAppFn.constName! with
    | ``Sem.Ir.Stmt.assign =>
      let some (tracked,check) := c.checks[← literal a[0]!]? | throwError "assignment absent from root policy"
      let allowed ← if tracked then do
        pure (mkAppN (mkConst ``Sem.Tv.value_tracked_rhs) #[c.roots,a[0]!,a[1]!,← rhs c a[1]!])
      else
        pure (mkAppN (mkConst ``Sem.Tv.value_untracked_rhs) #[c.roots,a[0]!,a[1]!,check])
      goal.assign (mkAppN (mkConst ``Sem.Tv.value_assign_stmt)
        #[c.doc,c.id,c.entry,c.covered,c.names,c.method,a[0]!,a[1]!,a[2]!,← mkEqRefl call,allowed])
    | ``Sem.Ir.Stmt.store =>
      let p ← reduce a[0]!
      let pa := p.getAppArgs
      let allowed ← if p.isAppOf ``Sem.Ir.Place.elem then
        pure (mkAppN (mkConst ``Sem.Tv.value_array_allowed) #[c.doc,c.roots,pa[0]!,pa[1]!])
      else if p.isAppOf ``Sem.Ir.Place.field then do
        let (mutable,checked) ← MutableOwner.equation c.doc pa[1]!
        if mutable.isConstOf ``Bool.true then
          pure (mkAppN (mkConst ``Sem.Tv.value_mutable_allowed)
            #[c.doc,c.roots,pa[0]!,pa[1]!,pa[2]!,checked])
        else
          let base ← reduce pa[0]!
          unless base.isAppOf ``Sem.Ir.Place.local do throwError "field base is not a local"
          let some (true,member) := c.checks[← literal base.appArg!]? |
            throwError "field store has no writable root identity"
          pure (mkAppN (mkConst ``Sem.Tv.value_root_allowed)
            #[c.doc,c.roots,base.appArg!,pa[1]!,pa[2]!,member])
      else throwError "unsupported value-object store target"
      goal.assign (mkAppN (mkConst ``Sem.Tv.value_store_stmt)
        #[c.doc,c.id,c.entry,c.covered,c.names,c.method,a[0]!,a[1]!,allowed])
    | ``Sem.Ir.Stmt.ret =>
      goal.assign (mkAppN (mkConst ``Sem.Tv.value_ret_stmt) #[c.doc,c.covered,c.inv,c.method,a[0]!])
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
      let gs ← children goal (mkAppN (mkConst ``Sem.Tv.InvariantStmt.ite)
        #[c.doc,c.covered,c.inv,c.returned,c.method,a[0]!,a[1]!,a[2]!]) 2
      bodyProof gs[0]! c a[1]! (path ++ "/then") 0
      bodyProof gs[1]! c a[2]! (path ++ "/else") 0
    | ``Sem.Ir.Stmt.block | ``Sem.Ir.Stmt.loop =>
      let gs ← children goal (mkAppN (mkConst (Name.str ``Sem.Tv.InvariantStmt stmt.getAppFn.constName!.getString!))
        #[c.doc,c.covered,c.inv,c.returned,c.method,a[0]!,a[1]!]) 1
      bodyProof gs[0]! c a[1]! (path ++ "/body") 0
    | ``Sem.Ir.Stmt.switch =>
      let gs ← children goal (mkAppN (mkConst ``Sem.Tv.InvariantStmt.switch)
        #[c.doc,c.covered,c.inv,c.returned,c.method,a[0]!,a[1]!,a[2]!]) 2
      bodyProof gs[0]! c a[2]! (path ++ "/default") 0
      casesProof gs[1]! c a[1]! path 0
    | _ => throwError "no value-object certificate for {stmt.getAppFn}"

  private partial def casesProof (goal : MVarId) (c : Context) (cases : Expr)
      (path : String) (index : Nat) : MetaM Unit := goal.withContext do
    let cases ← reduce cases
    if cases.isAppOf ``List.nil then
      return ← goal.assign (← mkAppM ``Sem.Tv.invariant_cases_nil #[c.doc,c.covered,c.inv,c.returned,c.method])
    let pair ← reduce cases.getAppArgs[1]!
    let keys := pair.getAppArgs[2]!
    let body := pair.getAppArgs[3]!
    let rest := cases.getAppArgs[2]!
    let gs ← children goal (← mkAppM ``Sem.Tv.invariant_cases_cons
      #[c.doc,c.covered,c.inv,c.returned,c.method,keys,body,rest]) 2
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

/-- A checked policy function over the finite reachable method graph. No
completed proof or local-context history is searched while visiting nodes. -/
def buildValueFrame (doc method entry : Expr) : MetaM Expr := do
  let (_,graph) ← (visit doc method).run {}
  let ms ← mkListLit (mkConst ``Sem.Ir.Method) graph.methods.toList
  let covered ← withLocalDeclD `m (mkConst ``Sem.Ir.Method) fun m => do
    mkLambdaFVars #[m] (← mkAppM ``List.Mem #[m,ms])
  let mut ctors : Std.HashSet String := {}
  for m in graph.methods do
    if (← reduce (← mkAppM ``Sem.isCtor #[m])).isConstOf ``Bool.true then
      ctors := ctors.insert (← methodId m)
  let mut policies := #[]
  for m in graph.methods do policies := policies.push (← rootNames doc ctors m)
  let mut methods : Std.HashMap String Callee := {}
  for i in [:graph.methods.size] do
    let m := graph.methods[i]!
    let tail ← mkListLit (mkConst ``Sem.Ir.Method) (graph.methods.toList.drop (i+1))
    let mut member := mkAppN (mkConst ``List.mem_cons_self [Level.zero]) #[mkConst ``Sem.Ir.Method,m,tail]
    for j in (List.range i).reverse do
      member ← mkAppM ``List.mem_cons_of_mem #[graph.methods[j]!,member]
    methods := methods.insert (← methodId m) {method := m,member,policy := policies[i]!}
  let names ← withLocalDeclD `m (mkConst ``Sem.Ir.Method) fun m => do
    let mut body ← mkListLit (mkConst ``String) []
    for i in (List.range graph.methods.size).reverse do
      let eq ← mkEq (← mkAppM ``Sem.Ir.Method.id #[m]) (← mkAppM ``Sem.Ir.Method.id #[graph.methods[i]!])
      body ← mkAppM ``ite #[eq,policies[i]!.roots,body]
    mkLambdaFVars #[m] body
  let id ← mkAppM ``Sem.Ir.Method.id #[method]
  let inv ← withLocalDeclD `m (mkConst ``Sem.Ir.Method) fun m => do
    mkLambdaFVars #[m] (← mkAppM ``Sem.Tv.ValueState #[← mkAppM ``Sem.Entry.heap #[entry],
      ← mkAppM ``Sem.Tv.ValueScope #[doc,id,entry],mkApp names m])
  let returned ← withLocalDeclD `m (mkConst ``Sem.Ir.Method) fun m =>
    withLocalDeclD `heap (mkConst ``Sem.Heap) fun heap =>
      withLocalDeclD `statics (mkConst ``Sem.Statics) fun statics => do
        withLocalDeclD `value (← mkAppM ``Option #[mkConst ``Sem.Val]) fun value => do
          mkLambdaFVars #[m,heap,statics,value] (mkConst ``True)
  let p ← withLocalDeclD `m (mkConst ``Sem.Ir.Method) fun m => do
    mkLambdaFVars #[m] (← mkAppM ``Sem.Tv.InvariantMethod #[doc,covered,inv,returned,m])
  let closedType ← withLocalDeclD `m (mkConst ``Sem.Ir.Method) fun m => do
    mkForallFVars #[m] (← mkArrow (mkApp covered m) (mkApp p m))
  let closed ← mkFreshExprMVar closedType
  let tail ← mkListLit (mkConst ``Sem.Ir.Method) graph.methods.toList.tail
  let member := mkAppN (mkConst ``List.mem_cons_self [Level.zero]) #[mkConst ``Sem.Ir.Method,method,tail]
  let check ← mkAppM ``Sem.Tv.entryRootNames #[method,mkApp names method]
  unless (← reduce check).isConstOf ``Bool.true do
    throwError "preservation: a writable root is an ordinary entry argument"
  let frame := mkAppN (mkConst ``Sem.Tv.value_run_frame)
    #[doc,id,entry,covered,names,closed,method,← MethodLookup.proof doc id,member,← mkEqRefl check]
  allProof closed.mvarId! p ms fun goal m index => do
    let policy := policies[index]!
    let c : Context := {doc,id,entry,covered,names,inv,returned,methods,method := m,roots := policy.roots,checks := policy.checks}
    let gs ← children goal (← mkAppM ``Sem.Tv.access_method #[doc,covered,inv,returned,m]) 2
    bodyProof gs[0]! c (← mkAppM ``Sem.Ir.Method.body #[m]) "/body" 0
    let os ← mkAppM ``Sem.Ir.Method.outlines #[m]
    let op ← withLocalDeclD `o (mkConst ``Sem.Ir.Outline) fun o => do
      mkLambdaFVars #[o] (← mkAppM ``Sem.Tv.InvariantStmts
        #[doc,covered,inv,returned,m,← mkAppM ``Sem.Ir.Outline.body #[o]])
    allProof gs[1]! op os fun goal o index => do
      bodyProof goal c (← mkAppM ``Sem.Ir.Outline.body #[o]) s!"/outlines/{index}/body" 0
  instantiateMVars frame

/-- Combine the independent value-object and read-slot certificates. -/
def buildKeeps (doc method entry : Expr) (located : Option Expr := none) : MetaM Expr := do
  let id ← mkAppM ``Sem.Ir.Method.id #[method]
  let frame ← buildValueFrame doc method entry
  if let some readsNil ← ReadsNil.proof? doc id then
    return mkAppN (mkConst ``Sem.Tv.keepsReads_of_values) #[doc,id,entry,readsNil,frame]
  let (readKeys,readKeysEq) ← ReadIndex.equation doc id
  if readKeys.isAppOf ``List.nil then
    return mkAppN (mkConst ``Sem.Tv.keepsReads_of_values) #[doc,id,entry,readKeysEq,frame]
  let some located := located | throwError "preservation: static slots need entry locations"
  let reads ← ReadPreservation.buildFrame doc method entry
  return mkAppN (mkConst ``Sem.Tv.keepsReads_of_frames) #[doc,id,entry,located,reads,frame]

/-- Exercise the independent preservation conjunct, including entries whose
model decoding is undefined. -/
elab "achates_tv_values" : tactic => Lean.Elab.Term.withoutErrToSorry do
  let goal ← getMainGoal
  goal.withContext do
    let proof ← forallTelescope (← goal.getType) fun xs target => do
      unless target.isAppOfArity ``Sem.keepsReads 4 do throwError "expected keepsReads"
      let a := target.getAppArgs
      let record ← reduce (← mkAppM ``Sem.findMethod #[a[0]!,a[1]!])
      unless record.isAppOfArity ``Option.some 2 do throwError "missing method"
      let record ← reduce record.appArg!
      unless record.isAppOf ``Sem.Ir.MethodRecord.lifted do throwError "refused method"
      mkLambdaFVars xs (← buildKeeps a[0]! record.appArg! a[2]!)
    goal.assign proof
  replaceMainGoal []

end AchatesProof.Tv.ValuePreservation
