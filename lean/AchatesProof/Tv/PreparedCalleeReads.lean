import AchatesProof.Tv.CalleeReadFacts
import AchatesProof.Tv.PreparedRoutes

namespace AchatesProof.Tv.PreparedCalleeReads
open Lean Meta
open Sem.Tv.ActivationFacts

private structure Scope where
  rows : Expr
  proof : Expr
  coverage : Expr
  flags : PreparedRoutes.Flags

private structure Member where
  id : String
  children : List String
  childrenTerm : Expr
  calls : Expr
  reads : Expr
  readProof : Expr
  coverage : Expr
  flags : PreparedRoutes.Flags

private initialize scopes : EnvExtension (ClosedMetadata.Cache Scope) ← ClosedMetadata.register Scope
private initialize readValues : EnvExtension (ClosedMetadata.Cache (Expr × Expr)) ←
  ClosedMetadata.register (Expr × Expr)

private def fieldKeys : Expr := mkApp (mkConst ``List [Level.zero]) (mkConst ``Sem.FieldKey)
private def entryType : Expr := mkApp2 (mkConst ``Prod [Level.zero, Level.zero]) (mkConst ``String) fieldKeys
private def rowType : Expr := mkApp (mkConst ``List [Level.zero]) entryType

private def scope (doc id : Expr) : MetaM Scope := do
  let query ← mkAppM ``orderedReadScope #[doc, id]
  let some result ← ClosedMetadata.find? scopes query | throwError "tv.callee.summary.unprepared: {id}"
  return result

private partial def names (items : Expr) : MetaM (List String) := do
  let items ← withTransparency .all <| whnf items
  if items.isAppOf ``List.nil then return []
  unless items.isAppOfArity ``List.cons 3 do throwError "tv.callee.direct.targets"
  let .lit (.strVal name) ← withTransparency .all <| whnf items.getAppArgs[1]!
    | throwError "tv.callee.direct.target"
  return name :: (← names items.getAppArgs[2]!)

private def member (doc order id : Expr) (name : String) : MetaM Member := do
  let source ← mkAppM ``Sem.Ir.Doc.methods #[doc]
  let found ← SourceSelect.get source (mkApp (mkConst ``SourceSelect.methodPredicate) id)
  let readRow := mkConst ``Sem.Tv.PreparedRows.readRow
  let flags ← PreparedRoutes.record doc id
  let emptyCoverage ← mkEqRefl (toExpr true)
  if found.value.isAppOfArity ``Option.none 1 then
    let calls ← mkAppM ``calls_missing_row #[doc, id, found.equation]
    let reads ← mkListLit entryType []
    let readProof ← mkAppM ``Sem.Tv.ReachedRows.row_miss #[doc, readRow, id, found.equation]
    return {
      id := name, children := [], childrenTerm := toExpr ([] : List String), calls, reads, readProof,
      coverage := emptyCoverage, flags }
  unless found.value.isAppOfArity ``Option.some 2 do throwError "tv.callee.direct.record"
  let record := found.value.appArg!
  let callRow ← SourceRows.record record (mkConst ``Sem.Tv.SelectedRows.callRow)
  let children ← names callRow.value
  let childrenTerm := toExpr children
  let eq ← mkEqTrans callRow.equation (← DocumentFacts.equation callRow.value childrenTerm)
  let calls ← DocumentFacts.proof (← mkAppM ``calls_eq_row #[doc, id, record, childrenTerm, order, found.equation, eq])
  let body ← withTransparency .all <| whnf record
  let (keyed, coverage) ← if body.isAppOfArity ``Sem.Ir.MethodRecord.lifted 1 then do
      let raw ← SourceRows.record record (mkConst ``Sem.Tv.PreparedRows.rawReadRow)
      ProductionReads.visitRecord raw.value (PreparedStatic.prepareReads doc)
      let test ← mkAppM ``Sem.Tv.staticReadRow #[doc]
      let checked ← SourcePredicate.get raw.value test
      unless checked.all do throwError "tv.callee.read.coverage: {name}"
      let methodId ← mkAppM ``Sem.Ir.Method.id #[body.appArg!]
      let covered ← mkAppM ``row_covered #[doc, methodId, raw.value, checked.allEquation]
      pure (← mkAppM ``read_row_of_raw #[body.appArg!, raw.value, raw.equation], covered)
    else
      pure (← DocumentFacts.equation (mkApp readRow record) (← mkListLit entryType []), emptyCoverage)
  let reads := (← inferType keyed).appArg!
  let readProof ← mkAppM ``Sem.Tv.ReachedRows.row_hit #[doc, readRow, id, record, reads, found.equation, keyed]
  return {id := name, children, childrenTerm, calls, reads, readProof, coverage, flags}

private def checkedRows (doc : Expr) (members : List Member) : MetaM (Expr × Expr) := do
  let mut rows ← mkListLit (← mkAppM ``List #[mkConst ``String]) []
  let mut proof := mkApp (mkConst ``DirectRows.nil) doc
  for item in members.reverse do
    proof ← mkAppM ``DirectRows.cons #[item.calls, proof]
    rows ← mkAppM ``List.cons #[item.childrenTerm, rows]
  return (rows, proof)

private def ownRows (doc order source rowTest : Expr) (members : List Member) : MetaM (Expr × Expr) := do
  let row ← mkAppM ``Sem.Tv.ReachedRows.rowOf #[doc, mkConst ``Sem.Tv.PreparedRows.readRow]
  let mut ids := toExpr ([] : List String)
  let mut rows ← mkListLit entryType []
  let mut proof ← mkEqRefl rows
  let mut coverage ← mkEqRefl (toExpr true)
  for item in members.reverse do
    let id := mkStrLit item.id
    proof ← mkAppM ``read_index_cons #[row, id, ids, item.reads, rows, item.readProof, proof]
    ids ← mkAppM ``List.cons #[id, ids]
    coverage ← mkAppM ``all_append_of #[rowTest, item.reads, rows, item.coverage, coverage]
    rows ← mkAppM ``List.append #[item.reads, rows]
  let certificate ← mkAppM ``Sem.Tv.ReachedRows.selected_rows
    #[doc, source, mkConst ``Sem.Tv.PreparedRows.readRow, rows, order, ← SourceOrder.orderProof source, proof]
  return (← DocumentFacts.proof (← mkAppM ``own_nonempty_rows #[doc, source, rows, certificate]),
    ← mkAppM ``coverage_filter #[doc, rows, coverage])

private def edges (members : List Member) : MetaM (Std.HashMap (String × String) Expr) := do
  let ids : Std.HashSet String := Std.HashSet.ofList (members.map (·.id))
  let mut result : Std.HashMap (String × String) Expr := {}
  for item in members do
    for child in item.children do
      let key := (item.id, child)
      if ids.contains child && !result.contains key then
        let target := mkStrLit child
        let contains ← mkAppM ``List.contains #[item.childrenTerm, target]
        let checked ← DocumentFacts.equation contains (toExpr true)
        let listed ← mkAppM ``list_member #[item.childrenTerm, target, checked]
        let edge ← mkAppM ``Iff.mpr #[mkApp item.calls target, listed]
        result := result.insert key (← DocumentFacts.proof edge)
  return result

private def reach (doc : Expr) (root : String) (edges : Std.HashMap (String × String) Expr)
    (reverse : Bool) : MetaM (Std.HashMap String Expr) := do
  let rootTerm := mkStrLit root
  let self ← mkAppM ``root_mem #[doc, rootTerm]
  let mut certificates : Std.HashMap String Expr := ({} : Std.HashMap String Expr).insert root self
  let mut neighbours : Std.HashMap String (List (String × Expr)) := {}
  for ((caller, child), edge) in edges.toList do
    let (current, to) := if reverse then (child, caller) else (caller, child)
    neighbours := neighbours.insert current ((to, edge) :: neighbours.getD current [])
  let mut todo := [root]
  while let current :: rest := todo do
    todo := rest
    for (to, edge) in neighbours.getD current [] do
      if certificates.contains to then continue
      let proof ← if reverse then
          mkAppM ``reaches_through_call #[doc, mkStrLit to, mkStrLit current, rootTerm, edge, certificates[current]!]
        else
          mkAppM ``reached_by_call #[doc, rootTerm, mkStrLit current, mkStrLit to, certificates[current]!, edge]
      certificates := certificates.insert to (← DocumentFacts.proof proof)
      todo := to :: todo
  return certificates

private def allMembers (members : List String) (predicate : Expr) (facts : Std.HashMap String Expr) : MetaM Expr := do
  let mut tail := toExpr ([] : List String)
  let mut proof ← mkAppM ``forall_member_nil #[predicate]
  for name in members.reverse do
    let some checked := facts[name]? | throwError "tv.callee.component.disconnected: {name}"
    let id := mkStrLit name
    proof ← mkAppM ``forall_member_cons #[predicate, id, tail, checked, proof]
    tail ← mkAppM ``List.cons #[id, tail]
  return proof

private def childRows (doc rowTest : Expr) (children : List String) :
    MetaM (Expr × Expr × Expr × PreparedRoutes.Flags × Bool) := do
  let f ← mkAppM ``orderedReadScope #[doc]
  let mut ids := toExpr ([] : List String)
  let mut rows ← mkListLit rowType []
  let mut proof ← mkEqRefl rows
  let childTest ← withLocalDeclD `rows rowType fun rows => do
    mkLambdaFVars #[rows] (← mkAppM ``List.all #[rows, rowTest])
  let mut coverage ← mkEqRefl (toExpr true)
  let mut flags : PreparedRoutes.Flags := {}
  let mut empty := true
  for name in children.reverse do
    let id := mkStrLit name
    let child ← scope doc id
    proof ← mkAppM ``scope_map_cons #[f, id, ids, child.rows, rows, child.proof, proof]
    ids ← mkAppM ``List.cons #[id, ids]
    coverage ← mkAppM ``all_cons_of #[childTest, child.rows, rows, child.coverage, coverage]
    rows ← mkAppM ``List.cons #[child.rows, rows]
    flags := flags.merge child.flags
    empty := empty && child.rows.isAppOf ``List.nil
  return (rows, proof, coverage, flags, empty)

private def prepare (doc source : Expr) : MetaM Unit := do
  let ids ← names source
  let representative :: _ := ids | throwError "tv.callee.component.empty"
  unless ids.length ≤ Source.limit do throwError "tv.callee.component.bound"
  let order ← SourceOrder.orderProof (← mkAppM ``Sem.Ir.Doc.methods #[doc])
  let members ← ids.mapM (fun name => member doc order (mkStrLit name) name)
  let (rows, direct) ← checkedRows doc members
  let outside ← mkAppM ``outsideCalls #[source, rows]
  let children ← names outside
  let rowTest ← mkAppM ``rowCovered #[doc]
  let (own, ownCoverage) ← ownRows doc order source rowTest members
  let localRows ← withTransparency .all <| whnf (← inferType own).appArg!
  let (childrenRows, ready, childCoverage, flags, empty) ← childRows doc rowTest children
  let flags := members.foldl (fun result item => result.merge item.flags) flags
  let key ← withLocalDeclD `row entryType fun row => do
    mkLambdaFVars #[row] (← mkListLit (mkConst ``String) [← mkAppM ``Prod.fst #[row]])
  let merge ← mkAppM ``mergeReadRows #[key]
  let combined ← mkAppM ``List.foldl #[merge, localRows, childrenRows]
  let empty := empty && localRows.isAppOf ``List.nil
  let value ← if empty then mkListLit entryType [] else DocumentFacts.namedValue combined
  let relation ← edges members
  let rep := mkStrLit representative
  let toRepPredicate ← withLocalDeclD `id (mkConst ``String) fun id => do
    mkLambdaFVars #[id] (← mkAppM ``List.Mem #[rep, ← mkAppM ``Sem.activation #[doc, id]])
  let fromRepPredicate ← withLocalDeclD `id (mkConst ``String) fun id => do
    mkLambdaFVars #[id] (← mkAppM ``List.Mem #[id, ← mkAppM ``Sem.activation #[doc, rep]])
  let toRep ← allMembers ids toRepPredicate (← reach doc representative relation true)
  let fromRep ← allMembers ids fromRepPredicate (← reach doc representative relation false)
  let edgeOut ← mkAppM ``DirectRows.outside #[direct]
  let edgeIn ← mkAppM ``DirectRows.origin #[direct]
  -- The exact external-call order is a bounded component computation.
  let readyType ← mkEq (← mkAppM ``List.map #[← mkAppM ``orderedReadScope #[doc], outside]) childrenRows
  let ready ← DocumentFacts.proof (mkExpectedPropHint ready readyType)
  let eq ← DocumentFacts.equation combined value
  let covered ← mkAppM ``all_mergeReadRows_fold #[key, rowTest, localRows, childrenRows, ownCoverage, childCoverage]
  let actualCoverage ← mkEq (← mkAppM ``List.all #[value, rowTest]) (toExpr true)
  let coverage ← DocumentFacts.proof (mkExpectedPropHint covered actualCoverage)
  for name in ids do
    let id := mkStrLit name
    let contains ← mkAppM ``List.contains #[source, id]
    let present ← DocumentFacts.equation contains (toExpr true)
    let member ← mkAppM ``list_member #[source, id, present]
    let active ← mkAppM ``activation_of_component
      #[doc, id, rep, source, outside, member, toRep, fromRep, edgeOut, edgeIn]
    let proof ← mkAppM ``scope_of_component
      #[doc, id, source, outside, localRows, childrenRows, order, active, own, ready]
    let proof ← DocumentFacts.proof (← mkEqTrans proof eq)
    let query ← mkAppM ``orderedReadScope #[doc, id]
    ClosedMetadata.remember scopes query {rows := value, proof, coverage, flags}

private def publish (doc id : Expr) : MetaM Unit := do
  let result ← scope doc id
  let proof ← mkAppM ``reads_of_ordered_scope #[doc, id, result.rows, result.proof]
  let raw := (← inferType proof).appArg!
  let (value, equation) ← match ← ClosedMetadata.find? readValues raw with
    | some fact => pure fact
    | none => do
      -- The entry readers need a concrete list. This expression contains only
      -- the component's ordered read-bearing rows, with no document lookup.
      let value ← withTransparency .all <| Meta.reduce raw
      let equation ← DocumentFacts.equation raw value
      ClosedMetadata.remember readValues raw (value, equation)
      pure (value, equation)
  PreparedReads.certifyCallee doc id value (← mkEqTrans proof equation)
  let covered ← mkAppM ``constants_cover_of_rows #[doc, id, result.rows, proof, result.coverage]
  PreparedStatic.certifyCallee doc id covered
  PreparedRoutes.rememberCallee doc id result.flags

elab "achates_tv_callee_read_scope " doc:term:max members:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let members ← Elab.Term.elabTermEnsuringType members (← mkAppM ``List #[mkConst ``String])
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    prepare (← instantiateMVars doc) (← instantiateMVars members)

elab "achates_tv_callee_read_entry " doc:term:max id:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    publish (← instantiateMVars doc) (mkStrLit id.getString)

end AchatesProof.Tv.PreparedCalleeReads
