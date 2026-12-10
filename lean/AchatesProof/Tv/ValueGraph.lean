import AchatesProof.Tv.ClassFacts
import AchatesProof.Tv.ValueLayout
import Lean
import AchatesProof.Tv.DocumentFacts

/-! The immutable-layout proof reads the actual document's class records.
Neither the model signature nor a checker hint supplies this certificate. -/
namespace AchatesProof.Tv.ValueGraph
open Lean Meta Elab Tactic

/-- Closed document metadata is independent of the theorem's locals. Keep
both Boolean outcomes across checked declaration branches; the complete
closed query is the key and imported environments start with an empty cache. -/
private initialize layoutCache : EnvExtension (ClosedMetadata.Cache (Option Expr)) ←
  ClosedMetadata.register (Option Expr)

/-- An already checked hint, without reading the document. Required proof
sites use `buildLayout`; optional hints must not force that global check. -/
def cached? (doc : Expr) : MetaM (Option Expr) := do
  let doc := doc.consumeMData
  if doc.hasFVar || doc.hasMVar || doc.hasLooseBVars then return none
  return (← ClosedMetadata.find? layoutCache doc).join

/-- A closed metadata equation checked by the ordinary kernel, as in
`decide +kernel`. The theorem's statement contains only this Boolean query;
no method proof, local context or continuation is abstracted. -/
def closedEquation? (check value : Expr) : MetaM (Option Expr) := do
  if #[check,value].any (fun term => term.hasFVar || term.hasMVar || term.hasLooseBVars) then return none
  try
    let proposition ← mkEq check value
    let (actual,checked) ← ClassFacts.equation check
    unless ← isDefEq actual value do return none
    let proof := mkExpectedPropHint checked proposition
    -- A rejected addDecl leaves a recovery axiom. Discard its environment
    -- before trying another Boolean outcome; successful certificates stay.
    let name ← commitIfNoEx <| withOptions (Elab.async.set · false) do
      mkAuxLemma [] proposition proof
    return some (mkConst name)
  catch err =>
    if err.isMaxHeartbeat || err.isMaxRecDepth then throw err
    return none

/-- Exact classifications of closed class metadata, scoped to this environment.
No entry, model or remaining proof contributes to the key or certificate. -/
private initialize classCache : EnvExtension (ClosedMetadata.Cache (Expr × Expr)) ←
  ClosedMetadata.register (Expr × Expr)

/-- The original valueClass query's Boolean and its checked equality.
The guarded query is equivalent for every document, including rejected rows. -/
def classEquation (query : Expr) : MetaM (Expr × Expr) := do
  let query := query.consumeMData
  unless query.isAppOfArity ``Sem.valueClass 2 do throwError "expected a valueClass query"
  let closed := !query.hasFVar && !query.hasMVar && !query.hasLooseBVars
  if closed then
    if let some result ← ClosedMetadata.find? classCache query then return result
    let a := query.getAppArgs
    let guarded := mkAppN (mkConst ``Sem.Tv.valueClassGuarded) a
    let same := mkAppN (mkConst ``Sem.Tv.valueClassGuarded_eq) a
    for name in [``Bool.true,``Bool.false] do
      let value := mkConst name
      if let some proof ← closedEquation? guarded value then
        let proof ← DocumentFacts.proof (← mkEqTrans (← mkEqSymm same) proof)
        ClosedMetadata.remember classCache query (value,proof)
        return (value,proof)
  let value ← withTransparency .all <| whnf query
  return (value,mkExpectedPropHint (← mkEqRefl value) (← mkEq query value))

private initialize noValuesCache : EnvExtension (ClosedMetadata.Cache (Expr × Expr)) ←
  ClosedMetadata.register (Expr × Expr)

private def preparedClasses (doc : Expr) : MetaM Bool := do
  return (← Source.find? (← mkAppM ``Sem.Ir.Doc.classes #[doc])).isSome

/-- Certify the original no-value-class check, with both closed outcomes
cached by the complete document. No entry or model enters this metadata. -/
def noValuesEquation (doc : Expr) : MetaM (Expr × Expr) := do
  let doc := doc.consumeMData
  if ← preparedClasses doc then
    let same := mkApp (mkConst ``Sem.Tv.noValueClassesGuarded_eq) doc
    let (value, checked) ← ClassFacts.equation (mkApp (mkConst ``Sem.Tv.noValueClassesGuarded) doc)
    return (value, ← DocumentFacts.proof (← mkEqTrans (← mkEqSymm same) checked))
  let closed := !doc.hasFVar && !doc.hasMVar && !doc.hasLooseBVars
  if closed then
    if let some result ← ClosedMetadata.find? noValuesCache doc then return result
  let same := mkApp (mkConst ``Sem.Tv.noValueClassesGuarded_eq) doc
  let original := (← inferType same).getAppArgs[2]!
  if closed then
    let guarded := mkApp (mkConst ``Sem.Tv.noValueClassesGuarded) doc
    for name in [``Bool.true,``Bool.false] do
      let value := mkConst name
      if let some proof ← closedEquation? guarded value then
        let proof ← DocumentFacts.proof (← mkEqTrans (← mkEqSymm same) proof)
        ClosedMetadata.remember noValuesCache doc (value,proof)
        return (value,proof)
  let value ← withTransparency .all <| whnf original
  return (value,mkExpectedPropHint (← mkEqRefl value) (← mkEq original value))

/-- The certificate when the document passes the check, else `none`.
Only closed documents and actual Boolean outcomes enter the cache. Every
positive entry is the same checked equation the uncached reader constructs. -/
def layout? (doc : Expr) : MetaM (Option Expr) := do
  let doc := doc.consumeMData
  if ← preparedClasses doc then
    let (value, checked) ← ClassFacts.equation (mkApp (mkConst ``Sem.Tv.valueLayoutGuarded) doc)
    unless value.isConstOf ``Bool.true || value.isConstOf ``Bool.false do
      throwError "tv.class.layout.result"
    if value.isConstOf ``Bool.false then return none
    let same := mkApp (mkConst ``Sem.Tv.valueLayoutGuarded_eq) doc
    let proof ← DocumentFacts.proof (← mkEqTrans (← mkEqSymm same) checked)
    ClosedMetadata.remember layoutCache doc (some proof)
    return some proof
  let closed := !doc.hasFVar && !doc.hasMVar && !doc.hasLooseBVars
  if closed then
    if let some result ← ClosedMetadata.find? layoutCache doc then return result
  let check := mkApp (mkConst ``Sem.Tv.valueLayout) doc
  if closed then
    let guarded := mkApp (mkConst ``Sem.Tv.valueLayoutGuarded) doc
    let same := mkApp (mkConst ``Sem.Tv.valueLayoutGuarded_eq) doc
    if let some proof ← closedEquation? guarded (mkConst ``Bool.true) then
      let proof ← DocumentFacts.proof (← mkEqTrans (← mkEqSymm same) proof)
      ClosedMetadata.remember layoutCache doc (some proof)
      return some proof
    -- A failed positive proof alone does not establish a negative result.
    if (← closedEquation? guarded (mkConst ``Bool.false)).isSome then
      ClosedMetadata.remember layoutCache doc none
      return none
  let result ← withTransparency .all <| whnf check
  let proof ← if result.isConstOf ``Bool.true then do
      let proposition ← mkEq check (mkConst ``Bool.true)
      pure (some (mkExpectedPropHint (← mkEqRefl (mkConst ``Bool.true)) proposition))
    else pure none
  if closed && (result.isConstOf ``Bool.true || result.isConstOf ``Bool.false) then
    ClosedMetadata.remember layoutCache doc proof
  return proof

def buildLayout (doc : Expr) : MetaM Expr := do
  let some layout ← layout? doc
    | throwError "immutable-layout certificate failed on the actual document"
  return layout

elab "achates_tv_value_layout" : tactic => Lean.Elab.Term.withoutErrToSorry do
  let goal ← getMainGoal
  goal.withContext do
    let target ← goal.getType
    unless target.isAppOfArity ``Eq 3 do throwError "expected valueLayout doc = true"
    let check := target.getAppArgs[1]!
    unless check.isAppOfArity ``Sem.Tv.valueLayout 1 do
      throwError "expected valueLayout doc = true"
    goal.assign (← buildLayout check.appArg!)
    replaceMainGoal []

end AchatesProof.Tv.ValueGraph
