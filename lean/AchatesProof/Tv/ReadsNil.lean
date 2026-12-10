import AchatesProof.Tv.Step
import AchatesProof.Tv.ReadIndex

namespace AchatesProof.Tv.ReadsNil
open Lean Meta

/-- Only the closed document's empty-reference equation is shared. The
method id remains an argument of the original generic theorem. -/
private initialize docReadsCache : EnvExtension (ClosedMetadata.Cache (Option Expr)) ←
  ClosedMetadata.register (Option Expr)

private def emptyDoc? (doc : Expr) : MetaM (Option Expr) := do
  let doc := doc.consumeMData
  let closed := !doc.hasFVar && !doc.hasMVar && !doc.hasLooseBVars
  if closed then
    if let some result := (← ClosedMetadata.find? docReadsCache doc) then return result
  let all ← mkAppM ``Sem.Tv.docReads #[doc]
  let value ← withTransparency .all <| whnf all
  let proof ← if value.isAppOf ``List.nil then
      pure (some (← DocumentFacts.equation all value))
    else pure none
  if closed && (value.isAppOf ``List.nil || value.isAppOf ``List.cons) &&
      proof.all (fun e => !e.hasFVar && !e.hasMVar && !e.hasLooseBVars) then
    ClosedMetadata.remember docReadsCache doc proof
  return proof

/-- `reads doc id = []` from the document's empty static references. Reuse
only its closed metadata equation; no method activation is evaluated. -/
def proof? (doc id : Expr) : MetaM (Option Expr) := do
  let source ← mkAppM ``Sem.Ir.Doc.methods #[doc]
  let published := (← Source.find? source).isSome
  if published || (← Source.findWriter? source).isSome then
    let literal ← withTransparency .all <| whnf id
    if let some (value, equation) ← PreparedReads.findEquation? doc literal then
      return if value.isAppOf ``List.nil then some equation else none
    if published then throwError "tv.reads.unprepared"
  if let some empty ← emptyDoc? doc then
    return some (← DocumentFacts.proof (← mkAppM ``Sem.Tv.reads_nil_of_docReads #[doc,id,empty]))
  if #[doc,id].any (fun e => e.hasFVar || e.hasMVar || e.hasLooseBVars) then return none
  let (value,proof) ← ReadIndex.equation doc id
  return if value.isAppOf ``List.nil then some proof else none

end AchatesProof.Tv.ReadsNil
