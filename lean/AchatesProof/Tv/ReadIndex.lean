import AchatesProof.Tv.Step
import AchatesProof.Tv.ReadFacts
import AchatesProof.Tv.DocumentFacts
import AchatesProof.Tv.PreparedReads

namespace AchatesProof.Tv.ReadIndex
open Lean Meta

private initialize results : EnvExtension (ClosedMetadata.Cache (Expr × Expr)) ←
  ClosedMetadata.register (Expr × Expr)

private def remember (query value proof : Expr) : MetaM Unit := do
  unless #[value,proof].any (fun e => e.hasFVar || e.hasMVar || e.hasLooseBVars) do
    ClosedMetadata.remember results query (value,proof)

private def normalized (e : Expr) : MetaM Expr := withTransparency .all <| Meta.reduce e

private partial def elements (xs : Expr) : MetaM (List Expr) := do
  let xs ← withTransparency .all <| whnf xs
  if xs.isAppOf ``List.nil then return []
  unless xs.isAppOfArity ``List.cons 3 do throwError "expected an indexed list"
  return xs.getAppArgs[1]! :: (← elements xs.getAppArgs[2]!)

private def indexed (query : Expr) : MetaM (Expr × Expr) := do
  if let some result ← ClosedMetadata.find? results query then return result
  let value ← DocumentFacts.namedValue (← normalized query)
  let proof ← DocumentFacts.equation query value
  remember query value proof
  return (value,proof)

private structure Keyed where
  relevant : Expr
  nonempty : Expr
  rows : Array (String × Expr)
  keys : Expr
  indexed : Expr

private initialize keyed : EnvExtension (ClosedMetadata.Cache Keyed) ←
  ClosedMetadata.register Keyed

private def charsType : Expr := mkApp (mkConst ``List [Level.zero]) (mkConst ``Char)

private def literal (e : Expr) : MetaM String := do
  let .lit (.strVal text) ← withTransparency .all <| whnf e | throwError "expected a literal method id"
  return text

/-- The non-empty rows of a named index and their ids as character lists,
named and checked once for the document. -/
private def keys (rows : Expr) : MetaM Keyed := do
  if let some result ← ClosedMetadata.find? keyed rows then return result
  let rowType := (← inferType rows).appArg!
  let keep ← withLocalDeclD `row rowType fun row => do
    let values ← mkAppM ``Prod.snd #[row]
    mkLambdaFVars #[row] (← mkAppM ``Bool.not #[← mkAppM ``List.isEmpty #[values]])
  let (relevant,nonempty) ← indexed (← mkAppM ``List.filter #[keep,rows])
  let mut items := #[]
  for row in ← elements relevant do
    let row ← withTransparency .all <| whnf row
    unless row.isAppOfArity ``Prod.mk 4 do throwError "expected an indexed row"
    items := items.push (← literal row.getAppArgs[2]!,row)
  let keys ← DocumentFacts.namedValue (← mkListLit charsType (items.toList.map fun item => toExpr item.1.toList))
  let first ← withLocalDeclD `row rowType fun row => do
    mkLambdaFVars #[row] (← mkAppM ``Prod.fst #[row])
  let indexed ← DocumentFacts.equation (← mkAppM ``List.map #[first,relevant])
    (← mkAppM ``List.map #[mkConst ``String.ofList,keys])
  let result := {relevant,nonempty,rows := items,keys,indexed}
  ClosedMetadata.remember keyed rows result
  return result

/-- One reduction over the named rows and their named character-list ids.
The elaborator chooses the selected rows from the literals; the kernel checks
the choice by comparing character lists, never Strings. -/
private def selected (rows active : Expr) : MetaM (Expr × Expr) := do
  let query ← mkAppM ``Sem.Tv.selectRows #[rows,active]
  if let some result ← ClosedMetadata.find? results query then return result
  let rowType := (← inferType rows).appArg!
  let table ← keys rows
  let names ← (← elements active).mapM literal
  let chars ← mkListLit charsType (names.map fun name => toExpr name.toList)
  let encoding ← DocumentFacts.equation active (← mkAppM ``List.map #[mkConst ``String.ofList,chars])
  let kept := table.rows.toList.filter fun row => names.contains row.1
  let filtered ← mkListLit rowType (kept.map (·.2))
  let picked ← DocumentFacts.equation (← mkAppM ``Sem.Tv.pickRows #[table.relevant,table.keys,chars]) filtered
  let reduced ← mkAppM ``Sem.Tv.selectRows_keys
    #[rows,table.relevant,table.keys,chars,active,filtered,table.nonempty,table.indexed,encoding,picked]
  let rhs := (← inferType reduced).getAppArgs[2]!
  let result ← normalized rhs
  let proof ← DocumentFacts.proof (← mkEqTrans reduced (← DocumentFacts.equation rhs result))
  remember query result proof
  return (result,proof)

private def step (edges active : Expr) : MetaM (Expr × Expr) := do
  let query ← mkAppM ``Sem.Tv.activationStep #[edges,active]
  if let some result ← ClosedMetadata.find? results query then return result
  let (calls,checked) ← selected edges active
  let combined := (← elements active) ++ (← elements calls)
  let value ← mkListLit (mkConst ``String) combined.eraseDups
  let reduced ← mkAppM ``Sem.Tv.activationStep_selected #[edges,active,calls,checked]
  let rhs := (← inferType reduced).getAppArgs[2]!
  let proof ← DocumentFacts.proof (← mkEqTrans reduced (← DocumentFacts.equation rhs value))
  remember query value proof
  return (value,proof)

/-- Exact read sets and named equations, keyed by the complete Ir.doc query.
Only metadata is computed natively. The reached iteration, fixed point, bound
and filtered rows all have independent standard kernel proofs. -/
def equation (doc id : Expr) : MetaM (Expr × Expr) := do
  let id ← withTransparency .all <| whnf id
  if let some fact ← PreparedReads.findEquation? doc id then
    return fact
  let source ← mkAppM ``Sem.Ir.Doc.methods #[doc]
  if (← Source.findWriter? source).isSome || (← Source.find? source).isSome then
    throwError "tv.reads.unprepared"
  let query ← mkAppM ``Sem.reads #[doc,id]
  if let some result ← ClosedMetadata.find? results query then return result
  let (edges,indexedCalls) ← indexed (← mkAppM ``Sem.Tv.callIndex #[doc])
  let (index,indexedReads) ← indexed (← mkAppM ``Sem.Tv.readIndex #[doc])
  let (length,lengthEq) ← indexed (← mkAppM ``List.length #[← mkAppM ``Sem.Ir.Doc.methods #[doc]])
  let mut k := 0
  let mut active ← mkListLit (mkConst ``String) [id]
  let mut reached ← mkEqRefl active
  let mut fixed := default
  repeat
    let (next,checked) ← step edges active
    if next == active then
      fixed := checked
      break
    reached ← mkAppM ``Sem.Tv.activationAt_next #[edges,id,mkNatLit k,active,next,reached,checked]
    active := next
    k := k + 1
    unless k ≤ (← normalized length).rawNatLit?.getD 0 do throwError "read activation did not stabilize within the document bound"
  reached ← DocumentFacts.proof reached
  let bound ← mkDecideProof (← mkAppM ``LE.le #[mkNatLit k,length])
  let activated ← DocumentFacts.proof (← mkAppM ``Sem.Tv.activation_index
    #[doc,id,edges,length,mkNatLit k,active,indexedCalls,lengthEq,reached,fixed,bound])
  let read ← mkAppM ``Sem.Tv.reads_index #[doc,id,index,active,indexedReads,activated]
  let (keys,filtered) ← selected index active
  -- Supply the original FieldKey equality instance through elaboration.
  let erase ← withLocalDeclD `keys (← inferType keys) fun keys => do
    mkLambdaFVars #[keys] (← mkAppM ``List.eraseDups #[keys])
  let filtered ← mkCongrArg erase filtered
  let value ← mkListLit (mkConst ``Sem.FieldKey) (← elements keys).eraseDups
  let computed := (← inferType filtered).getAppArgs[2]!
  let proof ← DocumentFacts.proof (← mkEqTrans read (← mkEqTrans filtered (← DocumentFacts.equation computed value)))
  remember query value proof
  return (value,proof)

end AchatesProof.Tv.ReadIndex
