import AchatesProof.Tv.MethodLookup
import AchatesProof.Tv.NestedFrame
import AchatesProof.Tv.ReadFlow
import AchatesProof.Tv.JdkPure
import AchatesProof.Tv.JdkArrayRegistry
import Lean

/-! A finite read-slot frame certificate. A work list computes the locals
whose safety is needed by writes and demanded returns. The certificate then
checks every actual assignment, call, store and return. No model decoding,
emitter hint or assumption about the rest of the execution is an input. -/
namespace AchatesProof.Tv.ReadPreservation
open Lean Meta Elab Tactic

private def reduce (e : Expr) : MetaM Expr := withTransparency .all <| whnf e

private def methodId (m : Expr) : MetaM String := do
  let .lit (.strVal id) ← reduce (← mkAppM ``Sem.Ir.Method.id #[m])
    | throwError "nonliteral method id"
  return id

private structure Graph where
  assignments : Array (String × Expr) := #[]
  tables : Std.HashMap String Expr := {}
  hasCalls : Bool := false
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
    if stmt.isAppOfArity ``Sem.Ir.Stmt.assign 3 then
      let .lit (.strVal name) ← reduce a[0]! | throwError "nonliteral table assignment"
      modify fun g => {g with assignments := g.assignments.push (name,a[1]!)}

    let call ← reduce (← mkAppM ``Sem.callNode #[stmt])
    if call.isAppOfArity ``Option.some 2 then
      modify fun g => {g with hasCalls := true}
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

private def literal (e : Expr) : MetaM String := do
  let .lit (.strVal value) ← reduce e | throwError "nonliteral local name"
  return value

/-- `none` is a method's demanded return, `some name` a demanded local.
Edges run from a demanded output to the inputs whose safety proves it. -/
private abbrev Key := Nat × Option String × Bool
private def key (method : Nat) (name : Option String) : Key := (method,name,false)
private def arrayKey (method : Nat) (name : String) : Key := (method,some name,true)
private def staticTables (g : Graph) : MetaM (Std.HashMap String Expr) := do
  let mut tables : Std.HashMap String Expr := {}
  let mut edges : Std.HashMap String (Array (String × Bool)) := {}
  for (dest,expr) in g.assignments do
    let expr ← reduce expr
    unless expr.isAppOf ``Sem.Ir.Expr.load do continue
    let p ← reduce expr.appArg!
    if p.isAppOf ``Sem.Ir.Place.static then
      let ty ← reduce p.getAppArgs[2]!
      if ty.isAppOf ``Sem.Ty.arr then
        let elem ← reduce ty.appArg!
        if elem.isAppOf ``Sem.Ty.arr then tables := tables.insert dest ty
    else
      let (base,element) ← if p.isAppOf ``Sem.Ir.Place.local then pure (p,false)
        else if p.isAppOf ``Sem.Ir.Place.elem then pure (← reduce p.getAppArgs[0]!,true)
        else continue
      unless base.isAppOf ``Sem.Ir.Place.local do continue
      let .lit (.strVal name) ← reduce base.appArg! | throwError "nonliteral table source"
      edges := edges.insert name ((edges[name]?).getD #[] |>.push (dest,element))
  let mut queue := tables.toArray
  let mut cursor := 0
  while cursor < queue.size do
    let (name,ty) := queue[cursor]!
    cursor := cursor + 1
    for (dest,element) in (edges[name]?).getD #[] do
      let ty ← if element then reduce ty.appArg! else pure ty
      unless ty.isAppOf ``Sem.Ty.arr do continue
      unless (← reduce ty.appArg!).isAppOf ``Sem.Ty.arr do continue
      if tables.contains dest then continue
      tables := tables.insert dest ty
      queue := queue.push (dest,ty)
  return tables

private structure Policy where
  tables : Std.HashSet String := {}
  candidates : Std.HashSet (Nat × String) := {}
  edges : Std.HashMap Key (Array Key) := {}
  seeds : Array Key := #[]
  used : Array Key := #[]

private def dependency (source target : Key) : StateT Policy MetaM Unit :=
  modify fun p => {p with edges := p.edges.insert source ((p.edges[source]?).getD #[] |>.push target)}

private def placeName (p : Expr) : MetaM (Option String) := do
  let p ← reduce p
  if p.isAppOf ``Sem.Ir.Place.local then return some (← literal p.appArg!)
  if p.isAppOf ``Sem.Ir.Place.elem || p.isAppOf ``Sem.Ir.Place.field then
    let base ← reduce p.getAppArgs[0]!
    if base.isAppOf ``Sem.Ir.Place.local then return some (← literal base.appArg!)
  return none

private def sourceName (e : Expr) (assignment : Bool) : MetaM (Option String) := do
  let e ← reduce e
  unless e.isAppOf ``Sem.Ir.Expr.load do return none
  let p ← reduce e.appArg!
  if assignment then return ← placeName p
  if p.isAppOf ``Sem.Ir.Place.local then return some (← literal p.appArg!)
  return none

private def use (key : Key) : StateT Policy MetaM Unit :=
  modify fun p => {p with used := p.used.push key}

private def source (origin : Key) (e : Expr) (assignment : Bool) : StateT Policy MetaM Unit := do
  if let some name ← sourceName e assignment then
    let e ← reduce e
    let p ← if e.isAppOf ``Sem.Ir.Expr.load then reduce e.appArg! else pure e
    if assignment && origin.2.2 && p.isAppOf ``Sem.Ir.Place.elem && (← get).tables.contains name then return
    let readonly := assignment && (← get).candidates.contains (origin.1,name) &&
      (p.isAppOf ``Sem.Ir.Place.elem || (origin.2.2 && p.isAppOf ``Sem.Ir.Place.local))
    let target := if readonly then arrayKey origin.1 name else key origin.1 (some name)
    use target
    dependency origin target

private partial def collect (graph : Graph) (index : Nat) (body : Expr) : StateT Policy MetaM Unit := do
  let body ← reduce body
  if body.isAppOf ``List.nil then return
  let stmt ← reduce body.getAppArgs[1]!
  let a := stmt.getAppArgs
  let call ← reduce (← mkAppM ``Sem.callNode #[stmt])
  if call.isAppOfArity ``Option.some 2 then
    let node ← reduce call.appArg!
    let pair ← reduce node.getAppArgs[3]!
    let target ← literal pair.getAppArgs[2]!
    let destination ← reduce node.getAppArgs[2]!
    if destination.isAppOf ``Option.some then
      let name ← literal destination.appArg!
      let dest := key index (some name)
      use dest
      use (arrayKey index name)
    if let some callee := graph.indices[target]? then
      if destination.isAppOf ``Option.some then
        let name ← literal destination.appArg!
        dependency (key index (some name)) (key callee none)
        dependency (arrayKey index name) (key callee none)
      let mut params ← mkAppM ``Sem.Ir.Method.params #[graph.methods[callee]!]
      let mut args := pair.getAppArgs[3]!
      repeat
        params ← reduce params
        if params.isAppOf ``List.nil then break
        let param := params.getAppArgs[1]!
        let kind ← reduce (← mkAppM ``Sem.Ir.Param.kind #[param])
        unless kind.isConstOf ``Sem.Ir.ParamKind.marker do
          args ← reduce args
          unless args.isAppOf ``List.cons do throwError "too few read-frame call arguments"
          let name ← literal (← mkAppM ``Sem.Ir.Param.name #[param])
          if let some input ← sourceName args.getAppArgs[1]! false then
            use (key index (some input))
            dependency (key callee (some name)) (key index (some input))
          args := args.getAppArgs[2]!
        params := params.getAppArgs[2]!
    else
      let positions ← match JdkArrayRegistry.lookup target with
        | some row => pure row.positions
        | none => do
          let scalar ← reduce (← mkAppM ``Sem.Tv.scalarJdk #[mkStrLit target])
          unless scalar.isConstOf ``Bool.true do throwError "missing read-frame callee"
          pure #[]
      for position in positions do
        let e ← JdkArrayRegistry.argument pair.getAppArgs[3]! position
        if let some name ← sourceName e false then
          let demanded := key index (some name)
          use demanded
          modify fun p => {p with seeds := p.seeds.push demanded}
  else
    match stmt.getAppFn.constName! with
    | ``Sem.Ir.Stmt.assign =>
      let name ← literal a[0]!
      let dest := key index (some name)
      use dest
      use (arrayKey index name)
      source dest a[1]! true
      source (arrayKey index name) a[1]! true
    | ``Sem.Ir.Stmt.store =>
      if let some name ← placeName a[0]! then
        modify fun p => {p with seeds := p.seeds.push (key index (some name))}
        use (key index (some name))
      if let some name ← sourceName a[1]! false then
        modify fun p => {p with seeds := p.seeds.push (key index (some name))}
        use (key index (some name))
    | ``Sem.Ir.Stmt.ret =>
      let value ← reduce a[0]!
      if value.isAppOf ``Option.some then source (key index none) value.appArg! false
    | ``Sem.Ir.Stmt.ite => collect graph index a[1]!; collect graph index a[2]!
    | ``Sem.Ir.Stmt.block | ``Sem.Ir.Stmt.loop => collect graph index a[1]!
    | ``Sem.Ir.Stmt.switch =>
      collect graph index a[2]!
      let mut cs := a[1]!
      repeat
        cs ← reduce cs
        if cs.isAppOf ``List.nil then break
        let pair ← reduce cs.getAppArgs[1]!
        collect graph index pair.getAppArgs[3]!
        cs := cs.getAppArgs[2]!
    | _ => pure ()
  collect graph index body.getAppArgs[2]!

private structure Names where
  names : Expr
  arrays : Expr
  arrayParams : Expr
  arrayChecks : Std.HashMap String (Bool × Expr)
  needed : Expr
  checks : Std.HashMap String (Bool × Expr)
  deriving Inhabited

private partial def arrayParamsProof (arrays : Expr) (selected : Array String) (ps : Expr) : MetaM Expr := do
  let ps ← reduce ps
  if ps.isAppOf ``List.nil then return mkAppN (mkConst ``Sem.Tv.read_array_params_nil) #[arrays]
  let p := ps.getAppArgs[1]!
  let rest := ps.getAppArgs[2]!
  let name ← literal (← mkAppM ``Sem.Ir.Param.name #[p])
  let head ← if selected.contains name then do
      let ty ← mkAppM ``Sem.Ir.Param.ty #[p]
      let shape ← reduce ty
      unless shape.isAppOf ``Sem.Ty.arr do throwError "read-frame readonly parameter is not a scalar array"
      let scalar ← mkAppM ``Sem.Ty.isRef #[shape.appArg!]
      unless (← reduce scalar).isConstOf ``Bool.false do throwError "read-frame readonly parameter has reference elements"
      pure (mkAppN (mkConst ``Sem.Tv.read_array_param_scalar) #[arrays,p,shape.appArg!,← mkEqRefl ty,← mkEqRefl scalar])
    else do
      let absent ← mkAppM ``Not #[← mkAppM ``Membership.mem #[arrays,mkStrLit name]]
      pure (mkAppN (mkConst ``Sem.Tv.read_array_param_untracked) #[arrays,p,mkExpectedPropHint (← mkDecideProof absent) absent])
  return mkAppN (mkConst ``Sem.Tv.read_array_params_cons) #[arrays,p,rest,head,← arrayParamsProof arrays selected rest]

private def policies (graph : Graph) (demandReturn : Bool) : MetaM (Array Names) := do
  let action : StateT Policy MetaM Unit := do
    modify fun p => {p with tables := graph.tables.toArray.foldl (fun names row => names.insert row.1) {}}
    if demandReturn then modify fun p => {p with seeds := p.seeds.push (key 0 none)}
    for i in [:graph.methods.size] do
      let m := graph.methods[i]!
      let mut params ← mkAppM ``Sem.Ir.Method.params #[m]
      repeat
        params ← reduce params
        if params.isAppOf ``List.nil then break
        let p := params.getAppArgs[1]!
        let name ← literal (← mkAppM ``Sem.Ir.Param.name #[p])
        use (key i (some name))
        use (arrayKey i name)
        let ty ← reduce (← mkAppM ``Sem.Ir.Param.ty #[p])
        if ty.isAppOf ``Sem.Ty.arr then
          let scalar ← reduce (← mkAppM ``Sem.Ty.isRef #[ty.appArg!])
          if scalar.isConstOf ``Bool.false then
            modify fun p => {p with candidates := p.candidates.insert (i,name)}
        params := params.getAppArgs[2]!
      let mut locals ← mkAppM ``Sem.Ir.Method.locals #[m]
      repeat
        locals ← reduce locals
        if locals.isAppOf ``List.nil then break
        let l := locals.getAppArgs[1]!
        let ty ← reduce (← mkAppM ``Sem.Ir.Local.ty #[l])
        if ty.isAppOf ``Sem.Ty.arr then
          let scalar ← reduce (← mkAppM ``Sem.Ty.isRef #[ty.appArg!])
          if scalar.isConstOf ``Bool.false then
            let name ← literal (← mkAppM ``Sem.Ir.Local.name #[l])
            modify fun p => {p with candidates := p.candidates.insert (i,name)}
        locals := locals.getAppArgs[2]!
    for i in [:graph.methods.size] do
      let m := graph.methods[i]!
      collect graph i (← mkAppM ``Sem.Ir.Method.body #[m])
      let mut os ← mkAppM ``Sem.Ir.Method.outlines #[m]
      repeat
        os ← reduce os
        if os.isAppOf ``List.nil then break
        collect graph i (← mkAppM ``Sem.Ir.Outline.body #[os.getAppArgs[1]!])
        os := os.getAppArgs[2]!
  let (_,p) ← action.run {}
  let mut seen : Std.HashSet Key := {}
  let mut queue := #[]
  for key in p.seeds do
    unless seen.contains key do seen := seen.insert key; queue := queue.push key
  let mut cursor := 0
  while cursor < queue.size do
    for key in (p.edges[queue[cursor]!]?).getD #[] do
      unless seen.contains key do seen := seen.insert key; queue := queue.push key
    cursor := cursor + 1
  let mut groups : Array (Array String) := Array.replicate graph.methods.size #[]
  let mut arrayGroups : Array (Array String) := Array.replicate graph.methods.size #[]
  for (index,name,readonly) in queue do
    if let some name := name then
      if readonly then arrayGroups := arrayGroups.modify index (·.push name)
      else groups := groups.modify index (·.push name)
  let mut out := #[]
  for i in [:graph.methods.size] do
    let names ← mkListLit (mkConst ``String) (groups[i]!.toList.map mkStrLit)
    let arrays ← mkListLit (mkConst ``String) (arrayGroups[i]!.toList.map mkStrLit)
    let params ← mkAppM ``Sem.Ir.Method.params #[graph.methods[i]!]
    let arrayParams ← arrayParamsProof arrays arrayGroups[i]! params
    out := out.push {names,arrays,arrayParams,arrayChecks := {},needed := mkConst (if seen.contains (key i none) then ``Bool.true else ``Bool.false), checks := {}}
  for (i,name,readonly) in p.used do
    if let some name := name then
      let checks := if readonly then out[i]!.arrayChecks else out[i]!.checks
      unless checks.contains name do
        let names := if readonly then out[i]!.arrays else out[i]!.names
        let member ← mkAppM ``Membership.mem #[names,mkStrLit name]
        let tracked := seen.contains (i,some name,readonly)
        let proposition ← if tracked then pure member else mkAppM ``Not #[member]
        let checked := mkExpectedPropHint (← mkDecideProof proposition) proposition
        out := out.modify i fun n =>
          if readonly then {n with arrayChecks := n.arrayChecks.insert name (tracked,checked)}
          else {n with checks := n.checks.insert name (tracked,checked)}

  return out

private structure Callee where
  method : Expr
  member : Expr
  policy : Names

private structure Context where
  doc : Expr
  entry : Expr
  covered : Expr
  names : Expr
  arrays : Expr
  needed : Expr
  inv : Expr
  returned : Expr
  method : Expr
  policy : Names
  methods : Std.HashMap String Callee
  types : Option Expr := none
  tableChecks : Std.HashMap String (Option Expr × Expr) := {}

private def readExpr (c : Context) (e : Expr) : MetaM Expr := do
  let e ← reduce e
  if let some name ← sourceName e false then
    let some (true,member) := c.policy.checks[name]? | throwError "read-frame source is not tracked: {name}"
    let rhs := mkAppN (mkConst ``Sem.Tv.writableRhs_copy) #[c.policy.names,mkStrLit name,member]
    return mkAppN (mkConst ``Sem.Tv.readExpr_of_writable) #[c.policy.names,e,rhs]
  let check ← mkAppM ``Sem.Tv.readPure #[e]
  return mkAppN (mkConst ``Sem.Tv.readExpr_other) #[c.policy.names,e,← mkEqRefl check]

private def readPlace (c : Context) (p : Expr) : MetaM Expr := do
  let p ← reduce p
  if let some name ← placeName p then
    let some (true,member) := c.policy.checks[name]? | throwError "read-frame target is not tracked: {name}"
    return member
  let proposition ← reduce (← mkAppM ``Sem.Tv.ReadPlace #[c.policy.names,p])
  unless proposition.isConstOf ``True do throwError "read-frame write dependency reaches a static reference"
  return mkConst ``True.intro

private def readRhs (c : Context) (e : Expr) : MetaM Expr := do
  let e ← reduce e
  if e.isAppOf ``Sem.Ir.Expr.load then return ← readPlace c e.appArg!
  return ← readExpr c e

private def readSource (c : Context) (e : Expr) : MetaM Expr := do
  let e ← reduce e
  if e.isAppOf ``Sem.Ir.Expr.load then
    let p ← reduce e.appArg!
    if p.isAppOf ``Sem.Ir.Place.elem then
      let base ← reduce p.getAppArgs[0]!
      if base.isAppOf ``Sem.Ir.Place.local then
        let name ← literal base.appArg!
        if let some (true,member) := c.policy.arrayChecks[name]? then
          return mkAppN (mkConst ``Sem.Tv.ReadSource.element)
            #[c.policy.names,c.policy.arrays,base.appArg!,p.getAppArgs[1]!,member]
  return mkAppN (mkConst ``Sem.Tv.ReadSource.safe) #[c.policy.names,c.policy.arrays,e,← readRhs c e]

private def priorArraySource (c : Context) (e : Expr) : MetaM Expr := do
  let e ← reduce e
  if e.isAppOf ``Sem.Ir.Expr.load then
    let p ← reduce e.appArg!
    if p.isAppOf ``Sem.Ir.Place.local then
      let name ← literal p.appArg!
      if let some (true,member) := c.policy.arrayChecks[name]? then
        return mkAppN (mkConst ``Sem.Tv.ReadArraySource.copy) #[c.policy.names,c.policy.arrays,p.appArg!,member]
    if p.isAppOf ``Sem.Ir.Place.static then
      let ty ← reduce p.getAppArgs[2]!
      if ty.isAppOf ``Sem.Ty.arr then
        let scalar ← mkAppM ``Sem.Ty.isRef #[ty.appArg!]
        unless (← reduce scalar).isConstOf ``Bool.false do throwError "read-frame static array has reference elements"
        return mkAppN (mkConst ``Sem.Tv.ReadArraySource.static)
          #[c.policy.names,c.policy.arrays,p.getAppArgs[0]!,p.getAppArgs[1]!,ty.appArg!,← mkEqRefl scalar]
  return mkAppN (mkConst ``Sem.Tv.ReadArraySource.safe) #[c.policy.names,c.policy.arrays,e,← readSource c e]

private def readArraySource (c : Context) (e : Expr) : MetaM Expr := do
  let some types := c.types | return ← priorArraySource c e
  let normalized ← reduce e
  if normalized.isAppOf ``Sem.Ir.Expr.load then
    let p ← reduce normalized.appArg!
    if p.isAppOf ``Sem.Ir.Place.elem then
      let base ← reduce p.getAppArgs[0]!
      if base.isAppOf ``Sem.Ir.Place.local then
        let name ← literal base.appArg!
        if let some (some ty,member) := c.tableChecks[name]? then
          let outer ← reduce ty
          unless outer.isAppOf ``Sem.Ty.arr do throwError "typed table source is not an array"
          let inner ← reduce outer.appArg!
          if inner.isAppOf ``Sem.Ty.arr then
            let scalar ← mkAppM ``Sem.Ty.isRef #[inner.appArg!]
            if (← reduce scalar).isConstOf ``Bool.false then
              return mkAppN (mkConst ``Sem.Tv.NestedRead.ArraySource.element)
                #[c.policy.names,c.policy.arrays,types,base.appArg!,inner.appArg!,p.getAppArgs[1]!,member,← mkEqRefl scalar]
  return mkAppN (mkConst ``Sem.Tv.NestedRead.ArraySource.prior)
    #[c.policy.names,c.policy.arrays,types,e,← priorArraySource c e]

private def tableSource (c : Context) (name e : Expr) : MetaM Expr := do
  let some types := c.types | throwError "table source outside typed mode"
  let some (ty,selected) := c.tableChecks[← literal name]? | throwError "table assignment absent from index"
  let some ty := ty | return ← mkAppM ``Sem.Tv.NestedRead.table_source_untracked #[types,name,e,selected]
  let shape ← reduce ty
  unless shape.isAppOf ``Sem.Ty.arr do throwError "table local is not an array"
  let expr ← reduce e
  unless expr.isAppOf ``Sem.Ir.Expr.load do throwError "typed table needs a checked read source"
  let p ← reduce expr.appArg!
  let source ← if p.isAppOf ``Sem.Ir.Place.static then do
      unless ← isDefEq p.getAppArgs[2]! ty do throwError "table static read has a different descriptor"
      pure <| mkAppN (mkConst ``Sem.Tv.NestedRead.TableSource.static) #[types,p.getAppArgs[0]!,p.getAppArgs[1]!,shape.appArg!]
    else if p.isAppOf ``Sem.Ir.Place.local then do
      let some (some prior,member) := c.tableChecks[← literal p.appArg!]? | throwError "untyped table copy"
      unless ← isDefEq prior ty do throwError "table copy has a different descriptor"
      pure <| mkAppN (mkConst ``Sem.Tv.NestedRead.TableSource.copy) #[types,p.appArg!,shape.appArg!,member]
    else if p.isAppOf ``Sem.Ir.Place.elem then do
      let base ← reduce p.getAppArgs[0]!
      unless base.isAppOf ``Sem.Ir.Place.local do throwError "table element base is not a local"
      let some (some prior,member) := c.tableChecks[← literal base.appArg!]? | throwError "untyped table parent"
      unless ← isDefEq prior (← mkAppM ``Sem.Ty.arr #[ty]) do throwError "table element has a different descriptor"
      pure <| mkAppN (mkConst ``Sem.Tv.NestedRead.TableSource.element) #[types,base.appArg!,shape.appArg!,p.getAppArgs[1]!,member]
    else throwError "table local has no typed array reader"
  mkAppM ``Sem.Tv.NestedRead.table_source_tracked #[types,name,ty,e,selected,source]

private partial def readArgs (c : Context) (callee : Callee) (params args : Expr) : MetaM Expr := do
  let params ← reduce params
  let args ← reduce args
  let names := callee.policy.names
  if params.isAppOf ``List.nil then
    unless args.isAppOf ``List.nil do throwError "too many read-frame arguments"
    return mkAppN (mkConst ``Sem.Tv.ReadCallArgs.nil) #[c.policy.names,names]
  let p := params.getAppArgs[1]!
  let rest := params.getAppArgs[2]!
  let kind ← mkAppM ``Sem.Ir.Param.kind #[p]
  if (← reduce kind).isConstOf ``Sem.Ir.ParamKind.marker then
    return mkAppN (mkConst ``Sem.Tv.ReadCallArgs.marker)
      #[c.policy.names,names,p,rest,args,← mkEqRefl kind,← readArgs c callee rest args]
  unless args.isAppOf ``List.cons do throwError "too few read-frame arguments"
  let e := args.getAppArgs[1]!
  let es := args.getAppArgs[2]!
  let name ← literal (← mkAppM ``Sem.Ir.Param.name #[p])
  let some (tracked,checked) := callee.policy.checks[name]? | throwError "missing callee parameter"
  let allowed ← if tracked then
      mkAppM ``Sem.Tv.readCallArg_tracked #[c.policy.names,names,mkStrLit name,e,← readExpr c e]
    else mkAppM ``Sem.Tv.readCallArg_untracked #[c.policy.names,names,mkStrLit name,e,checked]
  let ordinary := mkAppN (mkConst ``Sem.Tv.call_ordinary_kind) #[kind,← mkEqRefl kind]
  return mkAppN (mkConst ``Sem.Tv.ReadCallArgs.cons)
    #[c.policy.names,names,p,rest,e,es,ordinary,allowed,← readArgs c callee rest es]


private def externalCall (goal : MVarId) (c : Context) (stmt call destination target args : Expr)
    (row : JdkArrayRegistry.Row) : MetaM Unit := do
  let positions ← mkListLit (mkConst ``Nat) (row.positions.toList.map mkNatLit)
  let mut policy := mkAppN (mkConst ``Sem.Tv.readJdkWrites_nil) #[c.policy.names,args]
  for index in (List.range row.positions.size).reverse do
    let position := row.positions[index]!
    let e ← JdkArrayRegistry.argument args position
    let tail ← mkListLit (mkConst ``Nat) ((row.positions.toList.drop (index+1)).map mkNatLit)
    let selected ← mkAppM ``getElem? #[args,mkNatLit position]
    policy := mkAppN (mkConst ``Sem.Tv.readJdkWrites_cons)
      #[c.policy.names,args,mkNatLit position,tail,e,← mkEqRefl selected,← readExpr c e,policy]
  unless (← MethodLookup.value c.doc target).isAppOf ``Option.none do throwError "JDK target has a method record"
  goal.assign (mkAppN (mkConst ``Sem.Tv.read_jdk_array_stmt)
    #[c.doc,c.entry,c.covered,c.names,c.arrays,c.needed,c.method,stmt,destination,target,args,positions,
      ← mkEqRefl call,← MethodLookup.proof c.doc target,row.proof,policy])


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
      if c.types.isSome then throwError "typed-table call needs its own certificate"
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
          return ← goal.assign (mkAppN (mkConst ``Sem.Tv.read_jdk_pure_stmt)
            #[c.doc,c.entry,c.covered,c.names,c.arrays,c.needed,c.method,stmt,destination,target,args,
              ← mkEqRefl call,← MethodLookup.proof c.doc target,proof])
        return ← externalCall goal c stmt call destination target args row
      let policy ← readArgs c callee (← mkAppM ``Sem.Ir.Method.params #[callee.method]) args
      let result ← if callee.policy.needed.isConstOf ``Bool.true then
          pure (mkAppN (mkConst ``Sem.Tv.read_result_arrays_needed) #[c.policy.names,c.policy.arrays,destination])
        else if destination.isAppOf ``Option.none then
          pure (mkAppN (mkConst ``Sem.Tv.read_result_arrays_none) #[c.policy.names,c.policy.arrays,callee.policy.needed])
        else do
          let name ← literal destination.appArg!
          let some (false,absent) := c.policy.checks[name]? | throwError "callee return safety was not propagated"
          let some (false,arrayAbsent) := c.policy.arrayChecks[name]? | throwError "callee return read safety was not propagated"
          pure (mkAppN (mkConst ``Sem.Tv.read_result_arrays_untracked)
            #[c.policy.names,c.policy.arrays,destination.appArg!,callee.policy.needed,absent,arrayAbsent])
      return ← goal.assign (mkAppN (mkConst ``Sem.Tv.read_call_stmt)
        #[c.doc,c.entry,c.covered,c.names,c.arrays,c.needed,c.method,stmt,destination,target,args,callee.method,
          ← mkEqRefl call,← MethodLookup.proof c.doc target,callee.member,policy,callee.policy.arrayParams,result])
    match stmt.getAppFn.constName! with
    | ``Sem.Ir.Stmt.assign =>
      let some (tracked,check) := c.policy.checks[← literal a[0]!]? | throwError "assignment absent from read policy"
      let allowed ← if tracked then
          pure (mkAppN (mkConst ``Sem.Tv.readSource_tracked) #[c.policy.names,c.policy.arrays,a[0]!,a[1]!,← readSource c a[1]!])
        else pure (mkAppN (mkConst ``Sem.Tv.readSource_untracked) #[c.policy.names,c.policy.arrays,a[0]!,a[1]!,check])
      let some (arrayTracked,arrayCheck) := c.policy.arrayChecks[← literal a[0]!]? | throwError "assignment absent from read array policy"
      let readable ← if arrayTracked then
          pure (mkAppN (mkConst (if c.types.isSome then ``Sem.Tv.NestedRead.array_source_tracked else ``Sem.Tv.readArraySource_tracked)) (#[c.policy.names,c.policy.arrays] ++ c.types.toArray ++ #[a[0]!,a[1]!,← readArraySource c a[1]!]))
        else pure (mkAppN (mkConst (if c.types.isSome then ``Sem.Tv.NestedRead.array_source_untracked else ``Sem.Tv.readArraySource_untracked)) (#[c.policy.names,c.policy.arrays] ++ c.types.toArray ++ #[a[0]!,a[1]!,arrayCheck]))
      let args := #[c.doc,c.entry,c.covered,c.names,c.arrays,c.needed] ++ c.types.toArray ++
        #[c.method,a[0]!,a[1]!,a[2]!,← mkEqRefl call,allowed,readable]
      let args ← if c.types.isSome then pure (args.push (← tableSource c a[0]! a[1]!)) else pure args
      goal.assign (mkAppN (mkConst (if c.types.isSome then ``Sem.Tv.NestedRead.assign_stmt else ``Sem.Tv.read_assign_stmt)) args)
    | ``Sem.Ir.Stmt.store =>
      goal.assign (mkAppN (mkConst (if c.types.isSome then ``Sem.Tv.NestedRead.store_stmt else ``Sem.Tv.read_store_stmt))
        (#[c.doc,c.entry,c.covered,c.names,c.arrays,c.needed] ++ c.types.toArray ++
          #[c.method,a[0]!,a[1]!,← readPlace c a[0]!,← readExpr c a[1]!]))
    | ``Sem.Ir.Stmt.ret =>
      let value ← reduce a[0]!
      let allowed ← if c.policy.needed.isConstOf ``Bool.false then
          pure (mkAppN (mkConst ``Sem.Tv.read_ret_unneeded) #[c.policy.names,value])
        else if value.isAppOf ``Option.none then
          pure (mkAppN (mkConst ``Sem.Tv.read_ret_none) #[c.policy.names,c.policy.needed])
        else pure (mkAppN (mkConst ``Sem.Tv.read_ret_some)
          #[c.policy.names,c.policy.needed,value.appArg!,← readExpr c value.appArg!])
      goal.assign (mkAppN (mkConst (if c.types.isSome then ``Sem.Tv.NestedRead.ret_stmt else ``Sem.Tv.read_ret_stmt))
        (#[c.doc,c.entry,c.covered,c.names,c.arrays,c.needed] ++ c.types.toArray ++ #[c.method,value,allowed]))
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

private def buildUniformFrame (doc method entry : Expr) (transport : Bool := false)
    (demandReturn : Bool := false) : MetaM Expr := do
  let (_,graph) ← (visit doc method).run {}
  let tables ← if graph.hasCalls then pure {} else staticTables graph
  let graph := {graph with tables}
  let types? ← if tables.isEmpty then pure none else do
    let fn ← withLocalDeclD `name (mkConst ``String) fun name => do
      let mut value ← mkAppOptM ``Option.none #[some (mkConst ``Sem.Ty)]
      for (key,ty) in tables.toArray do
        value ← mkAppM ``ite #[← mkEq name (mkStrLit key),← mkAppM ``Option.some #[ty],value]
      mkLambdaFVars #[name] value
    pure (some fn)
  let build (types : Option Expr) : MetaM Expr := do
    let ms ← mkListLit (mkConst ``Sem.Ir.Method) graph.methods.toList
    let covered ← withLocalDeclD `m (mkConst ``Sem.Ir.Method) fun m => do
      mkLambdaFVars #[m] (← mkAppM ``List.Mem #[m,ms])
    let policies ← policies graph demandReturn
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
        body ← mkAppM ``ite #[eq,policies[i]!.names,body]
      mkLambdaFVars #[m] body
    let arrays ← withLocalDeclD `m (mkConst ``Sem.Ir.Method) fun m => do
      let mut body ← mkListLit (mkConst ``String) []
      for i in (List.range graph.methods.size).reverse do
        let eq ← mkEq (← mkAppM ``Sem.Ir.Method.id #[m]) (← mkAppM ``Sem.Ir.Method.id #[graph.methods[i]!])
        body ← mkAppM ``ite #[eq,policies[i]!.arrays,body]
      mkLambdaFVars #[m] body
    let needed ← withLocalDeclD `m (mkConst ``Sem.Ir.Method) fun m => do
      let mut body := mkConst ``Bool.false
      for i in (List.range graph.methods.size).reverse do
        let eq ← mkEq (← mkAppM ``Sem.Ir.Method.id #[m]) (← mkAppM ``Sem.Ir.Method.id #[graph.methods[i]!])
        body ← mkAppM ``ite #[eq,policies[i]!.needed,body]
      mkLambdaFVars #[m] body
    let id ← mkAppM ``Sem.Ir.Method.id #[method]
    let scope ← mkAppM ``Sem.Tv.ReadScope #[entry]
    let inv ← withLocalDeclD `m (mkConst ``Sem.Ir.Method) fun m => do
      let state ← match types with
        | none => mkAppM ``Sem.Tv.ReadState #[← mkAppM ``Sem.Entry.heap #[entry],scope,mkApp names m,mkApp arrays m]
        | some types => mkAppM ``Sem.Tv.NestedRead.State #[doc,← mkAppM ``Sem.Entry.heap #[entry],scope,mkApp names m,mkApp arrays m,types]
      mkLambdaFVars #[m] state
    let returned := mkAppN (mkConst ``Sem.Tv.ReadReturn) #[scope,needed]
    let p ← withLocalDeclD `m (mkConst ``Sem.Ir.Method) fun m => do
      mkLambdaFVars #[m] (← mkAppM ``Sem.Tv.InvariantMethod #[doc,covered,inv,returned,m])
    let closedType ← withLocalDeclD `m (mkConst ``Sem.Ir.Method) fun m => do
      mkForallFVars #[m] (← mkArrow (mkApp covered m) (mkApp p m))
    let closed ← mkFreshExprMVar closedType
    let tail ← mkListLit (mkConst ``Sem.Ir.Method) graph.methods.toList.tail
    let member := mkAppN (mkConst ``List.mem_cons_self [Level.zero]) #[mkConst ``Sem.Ir.Method,method,tail]
    let mut tableChecks : Std.HashMap String (Option Expr × Expr) := {}
    if let some types := types then
      for (name,_) in policies[0]!.checks.toArray do
        let ty := tables[name]?
        let selected := mkApp types (mkStrLit name)
        let rhs ← match ty with
          | some ty => mkAppM ``Option.some #[ty]
          | none => mkAppOptM ``Option.none #[some (mkConst ``Sem.Ty)]
        let proof := mkExpectedPropHint (← mkEqRefl selected) (← mkEq selected rhs)
        tableChecks := tableChecks.insert name (ty,proof)
    let tag := if types.isSome then
        if transport then ``Sem.Tv.NestedRead.run_access else ``Sem.Tv.NestedRead.run_frame
      else if transport then ``Sem.Tv.read_run_access else ``Sem.Tv.read_run_frame
    let mut args := #[doc,id,entry,covered,names,arrays,needed] ++ types.toArray ++
      #[closed,method,← MethodLookup.proof doc id,member]
    if let some types := types then
      let ps ← mkAppM ``Sem.Ir.Method.params #[method]
      let predicate ← withLocalDeclD `p (mkConst ``Sem.Ir.Param) fun p => do
        mkLambdaFVars #[p] (← mkAppM ``Option.isNone #[mkApp types (← mkAppM ``Sem.Ir.Param.name #[p])])
      let check ← mkAppM ``List.all #[ps,predicate]
      unless (← reduce check).isConstOf ``Bool.true do throwError "typed static table rebinds an entry parameter"
      args := args.push (mkExpectedPropHint (← mkEqRefl check) (← mkEq check (mkConst ``Bool.true)))
    let result := mkAppN (mkConst tag) args
    allProof closed.mvarId! p ms fun goal m index => do
      let policy := policies[index]!
      let c : Context := {doc,entry,covered,names,arrays,needed,inv,returned,methods,types,tableChecks,method := m,policy}
      let gs ← children goal (← mkAppM ``Sem.Tv.access_method #[doc,covered,inv,returned,m]) 2
      bodyProof gs[0]! c (← mkAppM ``Sem.Ir.Method.body #[m]) "/body" 0
      let os ← mkAppM ``Sem.Ir.Method.outlines #[m]
      let op ← withLocalDeclD `o (mkConst ``Sem.Ir.Outline) fun o => do
        mkLambdaFVars #[o] (← mkAppM ``Sem.Tv.InvariantStmts
          #[doc,covered,inv,returned,m,← mkAppM ``Sem.Ir.Outline.body #[o]])
      allProof gs[1]! op os fun goal o index => do
        bodyProof goal c (← mkAppM ``Sem.Ir.Outline.body #[o]) s!"/outlines/{index}/body" 0
    instantiateMVars result
  match types? with
  | none => build none
  | some value => withLetDecl `tv_table_types (← inferType value) value fun types => do
    mkLetFVars #[types] (← build (some types))



/-- Preserve the uniform graph certificate as the first route. A failed
attempt is rolled back, as is the additional finite flow certificate. Both
prove the same frame, and a refused fallback keeps the original diagnostic. -/
def buildFrame (doc method entry : Expr) (transport : Bool := false)
    (demandReturn : Bool := false) : MetaM Expr := do
  try
    commitIfNoEx <| buildUniformFrame doc method entry transport demandReturn
  catch original =>
    if original.isMaxHeartbeat || original.isMaxRecDepth || transport || demandReturn then throw original
    try
      commitIfNoEx <| ReadFlow.buildFrame doc method entry
    catch fallback =>
      if fallback.isMaxHeartbeat || fallback.isMaxRecDepth then throw fallback
      throw original

/-- Exercise the certificate independently of a model's input decoder. -/
elab "achates_tv_read_frame " doc:term " using " method:term " at " entry:term : tactic =>
    Lean.Elab.Term.withoutErrToSorry do
  let goal ← getMainGoal
  goal.withContext do
    let doc ← Lean.Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let method ← Lean.Elab.Term.elabTermEnsuringType method (mkConst ``Sem.Ir.Method)
    let entry ← Lean.Elab.Term.elabTermEnsuringType entry (mkConst ``Sem.Entry)
    let proof ← buildFrame doc method entry
    unless ← isDefEq (← inferType proof) (← goal.getType) do throwError "read-frame target mismatch"
    goal.assign proof
  replaceMainGoal []

end AchatesProof.Tv.ReadPreservation
