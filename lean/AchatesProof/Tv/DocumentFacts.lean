import AchatesProof.Tv.ClosedMetadata
import AchatesProof.Tv.LiteralString

/-! Closed document computations are checked once and referenced by name.
The complete query (including Ir.doc) is the replay key; open terms are never
retained. These declarations use ordinary kernel reduction, never native_decide. -/
namespace AchatesProof.Tv.DocumentFacts
open Lean Meta

private initialize equations : EnvExtension (ClosedMetadata.Cache Expr) ←
  ClosedMetadata.register Expr

private initialize proofs : EnvExtension (ClosedMetadata.Cache Expr) ←
  ClosedMetadata.register Expr

/-- Share a closed, kernel-checked equation by its exact proposition.
A different right side needs its own checked equation. -/
def equation (query value : Expr) : MetaM Expr := do
  let query := query.consumeMData
  let type ← mkEq query value
  if #[query,value].any (fun e => e.hasFVar || e.hasMVar || e.hasLooseBVars) then
    unless ← isDefEq query value do throwError "document equation disagrees"
    return mkExpectedPropHint (← mkEqRefl value) type
  if let some proof ← ClosedMetadata.find? equations type then return proof
  let name ← commitIfNoEx <| withOptions (Elab.async.set · false) <|
    mkAuxLemma [] type (← mkEqRefl value)
  let proof := mkConst name
  ClosedMetadata.remember equations type proof
  return proof

/-- Name closed data once, so later equations carry a constant instead of a
copy of the document's list. The ordinary kernel checks the definition. -/
def namedValue (value : Expr) : MetaM Expr := do
  if value.hasFVar || value.hasMVar || value.hasLooseBVars then
    throwError "document value is not closed"
  mkAuxDefinitionFor (← mkAuxDeclName (kind := `_tv_data)) value (compile := false)

/-- Close a derived metadata proof as well: caching an inline transitivity
term would leave its document reduction in every caller's kernel check. -/
def proof (term : Expr) : MetaM Expr := do
  let type ← inferType term
  if #[type,term].any (fun e => e.hasFVar || e.hasMVar || e.hasLooseBVars) then return term
  if let some proof ← ClosedMetadata.find? proofs type then return proof
  let name ← commitIfNoEx <| withOptions (Elab.async.set · false) <| mkAuxLemma [] type term
  let result := mkConst name
  ClosedMetadata.remember proofs type result
  return result

end AchatesProof.Tv.DocumentFacts
