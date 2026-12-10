import AchatesProof.Tv.AccessGraph
import AchatesProof.Tv.CellsKept
import Lean

/-! Build the kept-reference-cells certificate of a callee from its actual IR:
its closed method graph, one obligation per node. A store whose value is not
surely scalar has no certificate, and the builder refuses it. -/
namespace AchatesProof.Tv.CellsGraph
open Lean Meta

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
  original : Expr
  inv : Expr
  returned : Expr
  method : Expr
  methods : Std.HashMap String (Expr × Expr)
  /-- Every array cell kept (no array store at all), else every reference cell. -/
  arrays : Bool := false

mutual
  private partial def bodyProof (goal : MVarId) (c : Context) (body : Expr) : MetaM Unit := goal.withContext do
    let body ← reduce body
    if body.isAppOf ``List.nil then
      return ← goal.assign (mkAppN (mkConst ``Sem.Tv.InvariantStmts.nil) #[c.doc,c.covered,c.inv,c.returned,c.method])
    unless body.isAppOfArity ``List.cons 3 do throwError "invalid cells body"
    let stmt ← reduce body.getAppArgs[1]!
    let rest := body.getAppArgs[2]!
    let gs ← children goal (mkAppN (mkConst ``Sem.Tv.InvariantStmts.cons) #[c.doc,c.covered,c.inv,c.returned,c.method,stmt,rest]) 2
    stmtProof gs[0]! c stmt
    bodyProof gs[1]! c rest

  private partial def stmtProof (goal : MVarId) (c : Context) (stmt : Expr) : MetaM Unit := do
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
      let some (callee,member) := c.methods[id]? | throwError "callee is not in the cells graph: {id}"
      return ← goal.assign (mkAppN (mkConst (if c.arrays then ``Sem.Tv.arrays_call_stmt else ``Sem.Tv.cells_call_stmt))
        #[c.doc,c.original,c.covered,c.method,stmt,destination,target,args,callee,← mkEqRefl call,← MethodLookup.proof c.doc target,member])
    match stmt.getAppFn.constName! with
    | ``Sem.Ir.Stmt.assign =>
      goal.assign (mkAppN (mkConst (if c.arrays then ``Sem.Tv.arrays_assign_stmt else ``Sem.Tv.cells_assign_stmt))
        #[c.doc,c.original,c.covered,c.method,a[0]!,a[1]!,a[2]!,← mkEqRefl call])
    | ``Sem.Ir.Stmt.store =>
      if c.arrays then
        let place ← reduce a[0]!
        unless place.isAppOfArity ``Sem.Ir.Place.field 3 do throwError "an array store"
        let p := place.getAppArgs
        return ← goal.assign (mkAppN (mkConst ``Sem.Tv.arrays_store_stmt)
          #[c.doc,c.original,c.covered,c.method,p[0]!,p[1]!,p[2]!,a[1]!])
      let sure ← mkAppM ``Sem.Tv.surelyScalar #[a[1]!]
      unless (← reduce sure).isConstOf ``Bool.true do throwError "a store whose value may be a reference"
      goal.assign (mkAppN (mkConst ``Sem.Tv.cells_store_stmt)
        #[c.doc,c.original,c.covered,c.method,a[0]!,a[1]!,← mkEqRefl sure])
    | ``Sem.Ir.Stmt.ret =>
      goal.assign (mkAppN (mkConst (if c.arrays then ``Sem.Tv.arrays_ret_stmt else ``Sem.Tv.cells_ret_stmt)) #[c.doc,c.original,c.covered,c.method,a[0]!])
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
      let gs ← children goal (mkAppN (mkConst ``Sem.Tv.InvariantStmt.ite) #[c.doc,c.covered,c.inv,c.returned,c.method,a[0]!,a[1]!,a[2]!]) 2
      bodyProof gs[0]! c a[1]!
      bodyProof gs[1]! c a[2]!
    | ``Sem.Ir.Stmt.block | ``Sem.Ir.Stmt.loop =>
      let tag := stmt.getAppFn.constName!.getString!
      let gs ← children goal (mkAppN (mkConst (Name.str ``Sem.Tv.InvariantStmt tag)) #[c.doc,c.covered,c.inv,c.returned,c.method,a[0]!,a[1]!]) 1
      bodyProof gs[0]! c a[1]!
    | ``Sem.Ir.Stmt.switch =>
      let gs ← children goal (mkAppN (mkConst ``Sem.Tv.InvariantStmt.switch) #[c.doc,c.covered,c.inv,c.returned,c.method,a[0]!,a[1]!,a[2]!]) 2
      bodyProof gs[0]! c a[2]!
      casesProof gs[1]! c a[1]!
    | _ => throwError "no cells certificate for {stmt.getAppFn}"

  private partial def casesProof (goal : MVarId) (c : Context) (cases : Expr) : MetaM Unit := do
    let cases ← reduce cases
    if cases.isAppOf ``List.nil then
      return ← goal.assign (← mkAppM ``Sem.Tv.invariant_cases_nil #[c.doc,c.covered,c.inv,c.returned,c.method])
    unless cases.isAppOfArity ``List.cons 3 do throwError "invalid switch cases"
    let pair ← reduce cases.getAppArgs[1]!
    let keys := pair.getAppArgs[2]!
    let body := pair.getAppArgs[3]!
    let rest := cases.getAppArgs[2]!
    let gs ← children goal (← mkAppM ``Sem.Tv.invariant_cases_cons #[c.doc,c.covered,c.inv,c.returned,c.method,keys,body,rest]) 2
    bodyProof gs[0]! c body
    casesProof gs[1]! c rest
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

/-- The callee's run keeps every reference cell of its entry heap, as
`∀ heap statics value, run … = ok (fine (heap,statics,value)) → CellsKept
entry.heap heap`; none when a store's value may be a reference. With
`arrays`, it keeps every array cell (`ArraysKept`); none when the graph has an
array store. -/
def buildKept? (doc method entry : Expr) (arrays : Bool := false) : MetaM (Option Expr) := do
  try
    let (_,graph) ← (visit doc method).run {}
    let id ← mkAppM ``Sem.Ir.Method.id #[method]
    let original ← mkAppM ``Sem.Entry.heap #[entry]
    let inv := mkApp (mkConst (if arrays then ``Sem.Tv.ArraysInv else ``Sem.Tv.CellsInv)) original
    let returned := mkConst ``Sem.Tv.CellsReturn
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
    let c : Context := {doc,covered,original,inv,returned,method,methods := members,arrays}
    let p ← withLocalDeclD `m (mkConst ``Sem.Ir.Method) fun m => do
      mkLambdaFVars #[m] (← mkAppM ``Sem.Tv.InvariantMethod #[doc,covered,inv,returned,m])
    let closedType ← withLocalDeclD `m (mkConst ``Sem.Ir.Method) fun m => do
      mkForallFVars #[m] (← mkArrow (mkApp covered m) (mkApp p m))
    let closed ← mkFreshExprMVar closedType
    let some (_,member) := members[← methodId method]? | return none
    let lifted ← mkAppM ``Option.some #[← mkAppM ``Sem.Ir.MethodRecord.lifted #[method]]
    unless (← MethodLookup.checked? doc id lifted).isSome do return none
    let result := mkAppN (mkConst (if arrays then ``Sem.Tv.arrays_run_kept else ``Sem.Tv.cells_run_kept))
      #[doc,id,entry,covered,closed,method,← MethodLookup.proof doc id,member]
    allProof closed.mvarId! p ms fun goal m _ => do
      let c := {c with method := m}
      let gs ← children goal (← mkAppM ``Sem.Tv.access_method #[doc,covered,inv,returned,m]) 2
      bodyProof gs[0]! c (← mkAppM ``Sem.Ir.Method.body #[m])
      let outlines ← mkAppM ``Sem.Ir.Method.outlines #[m]
      let op ← withLocalDeclD `o (mkConst ``Sem.Ir.Outline) fun o => do
        mkLambdaFVars #[o] (← mkAppM ``Sem.Tv.InvariantStmts
          #[doc,covered,inv,returned,m,← mkAppM ``Sem.Ir.Outline.body #[o]])
      allProof gs[1]! op outlines fun goal o _ => do
        bodyProof goal c (← mkAppM ``Sem.Ir.Outline.body #[o])
    let proof ← instantiateMVars result
    if proof.hasMVar then return none
    return some proof
  catch _ => return none

/-- A loop body whose own statements keep every reference cell and whose
callees have the certificate: no store of a value that may be a reference, no
nested loop, switch or outlined statement. A check only; the walk proves each
step where it takes it. -/
partial def bodyKept (doc body : Expr) : MetaM Bool := do
  let body ← reduce body
  if body.isAppOf ``List.nil then return true
  unless body.isAppOfArity ``List.cons 3 do return false
  let stmt ← reduce body.getAppArgs[1]!
  let a := stmt.getAppArgs
  let call ← reduce (← mkAppM ``Sem.callNode #[stmt])
  let ok ← if call.isAppOfArity ``Option.some 2 then do
      let node ← reduce call.appArg!
      let pair ← reduce node.getAppArgs[3]!
      let target ← reduce pair.getAppArgs[2]!
      let lookup ← MethodLookup.value doc target
      if !lookup.isAppOfArity ``Option.some 2 then pure false else
      let record ← reduce lookup.appArg!
      if !record.isAppOfArity ``Sem.Ir.MethodRecord.lifted 1 then pure false else
      withLocalDeclD `entry (mkConst ``Sem.Entry) fun entry => do
        return (← buildKept? doc record.appArg! entry).isSome
    else match stmt.getAppFn.constName! with
      | ``Sem.Ir.Stmt.store => do
        return (← reduce (← mkAppM ``Sem.Tv.surelyScalar #[a[1]!])).isConstOf ``Bool.true
      | ``Sem.Ir.Stmt.ite => return (← bodyKept doc a[1]!) && (← bodyKept doc a[2]!)
      | ``Sem.Ir.Stmt.block => bodyKept doc a[1]!
      | ``Sem.Ir.Stmt.loop | ``Sem.Ir.Stmt.switch | ``Sem.Ir.Stmt.outlined => pure false
      | _ => pure true
  if !ok then return false
  bodyKept doc body.getAppArgs[2]!

end AchatesProof.Tv.CellsGraph
