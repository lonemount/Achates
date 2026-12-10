import AchatesProof.Tv.PreparedComponent
import AchatesProof.Tv.DocumentFacts
import AchatesProof.Tv.PackedInduction

/-! The compiler's original joint least fixed point, named once per block.
Preparation reads precisely that block. Readers apply closed named families
to local fixed arguments; they never realize a curried induction principle.
The model's permitted block size is the checker's, not a bound chosen here. -/
namespace AchatesProof.Tv.PreparedFixedPoint
open Lean Meta Lean.Order

structure Interface where
  root : Name
  size : Nat
  fixedCount : Nat
  domain : Expr
  order : Expr
  functional : Expr
  monotone : Expr
  point : Expr
  original : Expr
  link : Expr
  deriving Inhabited

private initialize interfaces : EnvExtension (ClosedMetadata.Cache Interface) ←
  ClosedMetadata.register Interface

structure Member where
  domain : Expr
  order : Expr
  projection : Expr
  link : Expr
  deriving Inhabited

private initialize members : EnvExtension (ClosedMetadata.Cache Member) ←
  ClosedMetadata.register Member

private initialize equations : EnvExtension (ClosedMetadata.Cache Expr) ←
  ClosedMetadata.register Expr

private def metadata (model : Expr) : MetaM Elab.PartialFixpoint.EqnInfo := do
  unless model.isConst && !model.hasLevelMVar do throwError "tv.fixed_point.closed"
  let some info := Elab.PartialFixpoint.eqnInfoExt.find? (← getEnv) model.constName!
    | throwError "tv.fixed_point.metadata"
  return info

private def key (doc model : Expr) (info : Elab.PartialFixpoint.EqnInfo) : MetaM Expr := do
  if doc.hasFVar || doc.hasMVar || doc.hasLevelMVar || doc.hasLooseBVars then
    throwError "tv.fixed_point.closed"
  -- The generated anchor identifies the actual SCC, including singleton
  -- fixed points. Both fixed-argument and universe permutations stay intact.
  mkAppM ``Prod.mk #[doc, mkConst info.declNameNonRec model.constLevels!]

def get (doc model : Expr) : MetaM Interface := do
  let info ← metadata model
  let some result ← ClosedMetadata.find? interfaces (← key doc model info)
    | throwError "tv.fixed_point.unprepared"
  return result

/-- Staged consumers opt in only after the complete source interface exists.
Once selected, all member/step readers remain strict about missing stages. -/
def isPrepared (doc model : Expr) : MetaM Bool := do
  unless (← PreparedComponent.registered doc) || (← PreparedComponent.hasMember doc model) do
    return false
  let info ← metadata model
  return (← ClosedMetadata.find? interfaces (← key doc model info)).isSome

private def namedFamily (fixed : Array Expr) (value : Expr) : MetaM Expr := do
  let value ← instantiateMVars (← mkLambdaFVars fixed value)
  if value.hasLevelMVar then throwError "tv.fixed_point.closed"
  DocumentFacts.namedValue value

/-- Each family has the compiler's canonical fixed binders. Explicit type
hints keep later declarations' types in terms of the already named domain
and original order, rather than fresh copies of the inline product tree. -/
def prepare (doc model : Expr) : MetaM Interface := do
  let info ← metadata model
  let query ← key doc model info
  if let some result ← ClosedMetadata.find? interfaces query then return result
  let some firstName := info.declNames[0]? | throwError "tv.fixed_point.metadata"
  let first ← getConstInfoDefn firstName
  let compiled ← getConstInfoDefn info.declNameNonRec
  let levels := model.constLevels!
  let firstType := first.type.instantiateLevelParams first.levelParams levels
  let compiledValue := compiled.value.instantiateLevelParams compiled.levelParams levels
  let result : Interface ← info.fixedParamPerms.perms[0]!.forallTelescope firstType fun fixed => do
    let body := (mkAppN compiledValue fixed).headBeta
    let some joint ← whnfUntil body ``fix | throwError "tv.fixed_point.least"
    let_expr fix packed inst F hmono := joint | throwError "tv.fixed_point.least"
    let domain ← namedFamily fixed packed
    let α := mkAppN domain fixed
    let orderType ← mkAppM ``CCPO #[α]
    let order ← namedFamily fixed (← mkExpectedTypeHint inst orderType)
    let orderAt := mkAppN order fixed
    let functional ← namedFamily fixed (← mkExpectedTypeHint F (← mkArrow α α))
    let fn := mkAppN functional fixed
    let monoType ← mkAppOptM ``monotone
      #[α, ← mkAppOptM ``CCPO.toPartialOrder #[α, orderAt],
        α, ← mkAppOptM ``CCPO.toPartialOrder #[α, orderAt], fn]
    let monotone ← namedFamily fixed (mkExpectedPropHint hmono monoType)
    let point ← namedFamily fixed (← mkAppOptM ``fix
      #[α, orderAt, fn, mkAppN monotone fixed])
    let original := mkConst info.declNameNonRec levels
    let expected ← mkEq (mkAppN original fixed) (mkAppN point fixed)
    -- This checked equality is the source link, not a trusted substitution.
    let link ← DocumentFacts.proof (← mkLambdaFVars fixed
      (mkExpectedPropHint (← mkEqRefl (mkAppN point fixed)) expected))
    return { root := info.declNameNonRec
             size := info.declNames.size
             fixedCount := fixed.size
             domain, order, functional, monotone, point, original, link }
  ClosedMetadata.remember interfaces query result
  return result

private def memberKey (doc model : Expr) : MetaM Expr := do
  discard <| metadata model
  if doc.hasFVar || doc.hasMVar || doc.hasLevelMVar || doc.hasLooseBVars then
    throwError "tv.fixed_point.closed"
  mkAppM ``Prod.mk #[doc, model]

def getMember (doc model : Expr) : MetaM Member := do
  let some member ← ClosedMetadata.find? members (← memberKey doc model)
    | throwError "tv.fixed_point.member.unprepared"
  return member

/-- Select a member using the compiler's actual CCPO at every product node.
Synthesizing another instance could silently change the admissibility
predicate. A singleton, and the final suffix, have no product wrapper. -/
private partial def project (type order : Expr) (size index : Nat) : MetaM (Expr × Expr × Expr) := do
  if size == 0 || index >= size then throwError "tv.fixed_point.index"
  if size == 1 then
    return (type, order, ← mkAppOptM ``PackedInduction.Projection.identity #[type, order])
  let some product ← whnfUntil type ``PProd | throwError "tv.fixed_point.product"
  let_expr PProd left right := product | throwError "tv.fixed_point.product"
  let some productOrder ← whnfUntil order ``instCCPOPProd
    | throwError "tv.fixed_point.order"
  let_expr instCCPOPProd _ _ leftOrder rightOrder := productOrder
    | throwError "tv.fixed_point.order"
  if index == 0 then
    return (left, leftOrder, ← mkAppOptM ``PackedInduction.Projection.first
      #[left, right, leftOrder, rightOrder])
  let parent ← mkAppOptM ``PackedInduction.Projection.second
    #[left, right, leftOrder, rightOrder]
  let (target, targetOrder, suffix) ← project right rightOrder (size - 1) (index - 1)
  let result ← mkAppOptM ``PackedInduction.Projection.compose
    #[type, right, target, order, rightOrder, targetOrder, parent, suffix]
  return (target, targetOrder, result)

/-- One member's checked projection and link to its original model. The
projection transports admissibility from exactly the original member order
to exactly the joint order. No other block or document list is visited. -/
def prepareMember (doc model : Expr) : MetaM Member := do
  let prepared ← get doc model
  let query ← memberKey doc model
  if let some member ← ClosedMetadata.find? members query then return member
  let info ← metadata model
  let some index := info.declNames.idxOf? model.constName! | throwError "tv.fixed_point.index"
  let levels := model.constLevels!
  let first ← getConstInfoDefn info.declNames[0]!
  let firstType := first.type.instantiateLevelParams first.levelParams levels
  let own ← getConstInfoDefn model.constName!
  let ownType := own.type.instantiateLevelParams own.levelParams levels
  let result : Member ← info.fixedParamPerms.perms[0]!.forallTelescope firstType fun fixed => do
    let α := mkAppN prepared.domain fixed
    let inst := mkAppN prepared.order fixed
    let (target, targetOrder, projection) ← project α inst prepared.size index
    let domain ← namedFamily fixed target
    let β := mkAppN domain fixed
    let order ← namedFamily fixed (← mkExpectedTypeHint targetOrder (← mkAppM ``CCPO #[β]))
    let projectionType ← mkAppOptM ``PackedInduction.Projection
      #[α, β, inst, mkAppN order fixed]
    let projection ← namedFamily fixed (← mkExpectedTypeHint projection projectionType)
    let selected ← mkAppOptM ``PackedInduction.Projection.get
      #[α, β, inst, mkAppN order fixed, mkAppN projection fixed, mkAppN prepared.point fixed]
    let perm := info.fixedParamPerms.perms[index]!
    let actual ← forallTelescope (← perm.instantiateForall ownType fixed) fun xs _ =>
      mkLambdaFVars xs (mkAppN model (perm.buildArgs fixed xs))
    let expected ← mkEq actual selected
    let link ← DocumentFacts.proof (← mkLambdaFVars fixed
      (mkExpectedPropHint (← mkEqRefl selected) expected))
    return { domain, order, projection, link }
  ClosedMetadata.remember members query result
  return result

/-- Derive the member's unfolding equation using the original joint order.
The kernel checks its right-hand side against the compiler's functional;
the metaprogram does not run the generic unfold theorem's `refl` tactic. -/
def prepareEquation (doc model : Expr) : MetaM Expr := do
  let query ← memberKey doc model
  if let some equation ← ClosedMetadata.find? equations query then return equation
  let joint ← get doc model
  let own ← getMember doc model
  let info ← metadata model
  let some index := info.declNames.idxOf? model.constName! | throwError "tv.fixed_point.index"
  let perm := info.fixedParamPerms.perms[index]!
  let result ← forallTelescope (← inferType model) fun args _ => do
    let fixed := perm.pickFixed args
    let varying := perm.pickVarying args
    let α := mkAppN joint.domain fixed
    let order := mkAppN joint.order fixed
    let β := mkAppN own.domain fixed
    let projection ← mkAppOptM ``PackedInduction.Projection.get
      #[α, β, order, mkAppN own.order fixed, mkAppN own.projection fixed]
    let unfolded ← mkAppOptM ``fix_eq
      #[α, order, mkAppN joint.functional fixed, mkAppN joint.monotone fixed]
    let projected ← mkCongrArg projection unfolded
    let equation ← mkEqTrans (mkAppN own.link fixed) projected
    let atArgs ← withLocalDeclD `member β fun f =>
      mkLambdaFVars #[f] (mkAppN f varying)
    let proof ← mkCongrArg atArgs equation
    let original := info.value.instantiateLevelParams info.levelParams model.constLevels!
    let target ← mkEq (mkAppN model args) (original.beta args)
    let type ← mkForallFVars args target
    let value ← mkLambdaFVars args proof
    let name ← commitIfNoEx <| withOptions (Elab.async.set · false) <| mkAuxLemma [] type value
    return mkConst name
  ClosedMetadata.remember equations query result
  return result

/-- Apply the checked equation without realizing Lean's lazy unfolding theorem. -/
def unfold (doc model : Expr) (args : Array Expr) : MetaM Expr := do
  let some equation ← ClosedMetadata.find? equations (← memberKey doc model)
    | throwError "tv.fixed_point.equation.unprepared: {model.constName!}"
  return mkAppN equation args

elab "achates_tv_fixed_point " doc:term:max model:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTerm doc (some (mkConst ``Sem.Ir.Doc))
    let model ← Elab.Term.elabTerm model none
    discard <| prepare (← instantiateMVars doc) (← instantiateMVars model)

elab "achates_tv_fixed_point_member " doc:term:max model:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTerm doc (some (mkConst ``Sem.Ir.Doc))
    let model ← Elab.Term.elabTerm model none
    discard <| prepareMember (← instantiateMVars doc) (← instantiateMVars model)

elab "achates_tv_fixed_point_equation " doc:term:max model:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTerm doc (some (mkConst ``Sem.Ir.Doc))
    let model ← Elab.Term.elabTerm model none
    discard <| prepareEquation (← instantiateMVars doc) (← instantiateMVars model)

/-- The emitter names loop candidates that can be acyclic or absent. Each
optional preparation checks the same compiler metadata before doing work. -/
def singleton? (candidate : Ident) : Elab.Term.TermElabM (Option Expr) := do
  let names ← resolveGlobalName candidate.getId (enableLog := false)
  let [(name, [])] := names | return none
  let some info := Elab.PartialFixpoint.eqnInfoExt.find? (← getEnv) name | return none
  unless info.declNames.size == 1 do throwError "tv.fixed_point.singleton: {name}"
  return some (mkConst name)

elab "achates_tv_fixed_point_equation " doc:term:max " ? " candidate:ident : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let some model ← singleton? candidate | return
    let doc ← instantiateMVars (← Elab.Term.elabTerm doc (some (mkConst ``Sem.Ir.Doc)))
    discard <| prepare doc model
    discard <| prepareMember doc model
    discard <| prepareEquation doc model

end AchatesProof.Tv.PreparedFixedPoint
