import AchatesProof.Tv.DocumentFacts
import AchatesProof.Tv.StaticArray
import Lean

/-! Decode each extracted graph at the entry boundary. Each node is selected
from an index of the record table; reads use the resulting ordinary views. -/
namespace AchatesProof.Tv.StaticViews
open Lean Meta Elab Tactic

private def reduce (e : Expr) : MetaM Expr := withTransparency .all <| whnf e

private def checkedRefl (term value : Expr) : MetaM Expr := do
  unless ← isDefEq term value do throwError "invalid extracted array record"
  return mkExpectedPropHint (← mkEqRefl value) (← mkEq term value)

private partial def carrier (ty : Expr) : MetaM Expr := do
  let ty ← reduce ty
  if ty.isAppOfArity ``Sem.Ty.arr 1 then return ← mkAppM ``JArrayRef #[← carrier ty.appArg!]
  for (tag,type) in [( ``Sem.Ty.I, ``JInt),( ``Sem.Ty.J, ``JLong),
      ( ``Sem.Ty.Z, ``Bool),( ``Sem.Ty.B, ``JByte),( ``Sem.Ty.S, ``JShort),( ``Sem.Ty.C, ``JChar)] do
    if ty.isConstOf tag then return mkConst type
  throwError "unsupported extracted array element type"

/-- The kernel checks this proposed literal against evalConst below. Keep
decimal parsing out of every later model/heap-view comparison. -/
private def scalar (ty text : Expr) : MetaM Expr := do
  let .lit (.strVal spelling) ← reduce text | throwError "nonliteral extracted scalar"
  let some value := spelling.toInt? | throwError "invalid extracted scalar"
  if ty.isConstOf ``Sem.Ty.Z then
    return ← mkAppM ``Sem.Val.bool #[mkConst (if value == 0 then ``Bool.false else ``Bool.true)]
  for (tag,constructor,width) in [( ``Sem.Ty.I, ``Sem.Val.int,32),( ``Sem.Ty.J, ``Sem.Val.long,64),
      ( ``Sem.Ty.B, ``Sem.Val.byte,8),( ``Sem.Ty.S, ``Sem.Val.short,16),( ``Sem.Ty.C, ``Sem.Val.char,16)] do
    if ty.isConstOf tag then
      let literal := mkApp2 (mkConst ``BitVec.ofNat) (mkNatLit width)
        (mkNatLit (value % Int.ofNat (2^width)).toNat)
      return ← mkAppM constructor #[literal]
  throwError "unsupported extracted scalar type"

private def table (nodes : Expr) : MetaM (Std.HashMap Nat Expr) := do
  let mut rest := nodes
  let mut result := {}
  repeat
    rest ← reduce rest
    if rest.isAppOf ``List.nil then return result
    unless rest.isAppOfArity ``List.cons 3 do throwError "invalid constant array table"
    let record := rest.getAppArgs[1]!
    let some id ← getNatValue? (← reduce (← mkAppM ``Sem.Ir.ConstantArray.id #[record]))
      | throwError "nonliteral extracted node id"
    if result.contains id then throwError "duplicate extracted node id"
    result := result.insert id record
    rest := rest.getAppArgs[2]!

private partial def node (doc heap nodes : Expr) (records : Std.HashMap Nat Expr)
    (fuel : Nat) (ty root : Expr) : MetaM (Expr × Expr) := do
  if fuel == 0 then throwError "cyclic extracted array graph"
  let ty ← reduce ty
  unless ty.isAppOfArity ``Sem.Ty.arr 1 do throwError "extracted array node has scalar type"
  let elem := ty.appArg!
  let type ← carrier elem
  let some id ← getNatValue? (← reduce root) | throwError "nonliteral extracted node id"
  let some record := records[id]? | throwError "missing extracted node"
  let predicate ← withLocalDeclD `record (mkConst ``Sem.Ir.ConstantArray) fun c => do
    mkLambdaFVars #[c] (← mkAppM ``BEq.beq #[← mkAppM ``Sem.Ir.ConstantArray.id #[c],root])
  let selected ← mkAppM ``List.filter #[predicate,nodes]
  let selectedProof ← checkedRefl selected (← mkListLit (mkConst ``Sem.Ir.ConstantArray) [record])
  let mut elements ← mkAppM ``Sem.Ir.ConstantArray.elements #[record]
  let mut models := #[]
  let mut proofs := #[]
  repeat
    elements ← reduce elements
    if elements.isAppOf ``List.nil then break
    unless elements.isAppOfArity ``List.cons 3 do throwError "invalid extracted elements"
    let entry ← reduce elements.getAppArgs[1]!
    let (model,proof) ← if entry.isAppOfArity ``Sem.Ir.ConstantElem.scalar 1 then do
        let empty ← mkAppM ``Sem.Ir.Doc.mk #[← mkListLit (mkConst ``Sem.Ir.MethodRecord) [],
          ← mkListLit (mkConst ``Sem.Ir.Class) [],← mkListLit (mkConst ``Sem.Ir.Constant) []]
        let evaluated ← mkAppM ``Sem.evalConst #[empty,elem,entry.appArg!]
        let raw ← scalar (← reduce elem) entry.appArg!
        let evaluatedProof ← checkedRefl evaluated (← mkAppM ``Option.some #[raw])
        let abstraction ← mkAppOptM ``Sem.Abs.abs #[some type,none,some doc,some heap,some raw]
        let decoded ← reduce abstraction
        unless decoded.isAppOfArity ``Option.some 2 do throwError "extracted scalar has no abstraction"
        let model := decoded.appArg!
        let proof ← mkAppM ``Sem.Tv.constant_element_scalar
          #[doc,heap,nodes,mkNatLit (fuel-1),elem,entry.appArg!,raw,model,
            evaluatedProof,← checkedRefl abstraction decoded]
        pure (model,proof)
      else if entry.isAppOfArity ``Sem.Ir.ConstantElem.ref 1 then do
        let (model,row) ← node doc heap nodes records (fuel-1) elem entry.appArg!
        let proof ← mkAppM ``Sem.Tv.constant_element_ref
          #[doc,heap,nodes,mkNatLit (fuel-1),elem,entry.appArg!,model,row]
        pure (model,proof)
      else throwError "unsupported extracted element"
    models := models.push model
    proofs := proofs.push proof
    elements := elements.getAppArgs[2]!
  let values ← mkListLit type models.toList
  let model ← withLocalDeclD `array (← mkAppM ``List #[type]) fun xs => do
    let bound ← mkAppM ``LE.le #[← mkAppM ``List.length #[xs],mkNatLit 2147483647]
    let predicate ← mkLambdaFVars #[xs] bound
    let actualBound := (mkApp predicate values).headBeta
    mkAppOptM ``Subtype.mk #[some (← mkAppM ``List #[type]),some predicate,some values,some (← mkDecideProof actualBound)]
  let relation ← mkAppOptM ``Sem.Tv.ConstantElemAbs #[some type,none,some doc,some heap,
    some nodes,some (mkNatLit (fuel-1)),some elem]
  let mut rows ← mkAppOptM ``Sem.Tv.ConstantRows.nil #[some type,some relation]
  for proof in proofs.reverse do rows ← mkAppM ``Sem.Tv.ConstantRows.cons #[proof,rows]
  let compatible ← mkAppM ``Sem.carrierMatches #[elem,← mkAppM ``Sem.Descr.ty #[← mkAppOptM ``Sem.Abs.descr #[some type,none]]]
  let proof ← mkAppM ``Sem.Tv.constant_array_abs
    #[doc,heap,nodes,mkNatLit (fuel-1),root,elem,record,model,selectedProof,
      ← checkedRefl compatible (mkConst ``Bool.true),rows]
  return (← mkAppM ``Option.some #[model],proof)

private initialize views : EnvExtension (ClosedMetadata.Cache (Expr × Expr)) ←
  ClosedMetadata.register (Expr × Expr)

/-- The immutable slot view is universal over its entry heap. Only the
closed document, array records, type and root identify the shared declaration. -/
def build (doc heap nodes ty root : Expr) : MetaM (Expr × Expr) := do
  let key := mkAppN doc #[nodes,ty,root]
  if #[doc,nodes,ty,root].any (fun e => e.hasFVar || e.hasMVar || e.hasLooseBVars) then
    let records ← table nodes
    return ← node doc heap nodes records (records.size+1) ty root
  if let some (model,certificate) ← ClosedMetadata.find? views key then
    return ((mkApp model heap).headBeta,mkApp certificate heap)
  let records ← table nodes
  let (model,certificate) ← withLocalDeclD `heap (mkConst ``Sem.Heap) fun heap => do
    let (model,certificate) ← node doc heap nodes records (records.size+1) ty root
    return (← mkLambdaFVars #[heap] model,← mkLambdaFVars #[heap] certificate)
  let certificate ← DocumentFacts.proof certificate
  unless #[model,certificate].any (fun e => e.hasFVar || e.hasMVar || e.hasLooseBVars) do
    ClosedMetadata.remember views key (model,certificate)
  return ((mkApp model heap).headBeta,mkApp certificate heap)

end AchatesProof.Tv.StaticViews
