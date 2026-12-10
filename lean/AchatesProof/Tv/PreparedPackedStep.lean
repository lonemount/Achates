import AchatesProof.Tv.PreparedFixedPoint
import AchatesProof.Tv.PreparedComponentStep

/-! A named transport from a member's sparse induction step to the actual
joint functional. Its assumptions retain the entire joint predicate and
explicit selectors for each direct IH. Preparation reads one block, the
member's prepared step and its direct prepared projections only. -/
namespace AchatesProof.Tv.PreparedPackedStep
open Lean Meta Lean.Order PackedInduction

structure Row where
  motives : Array Nat
  direct : Array Nat
  observation : Expr
  rule : Expr
  deriving Inhabited

private initialize rows : EnvExtension (ClosedMetadata.Cache Row) ←
  ClosedMetadata.register Row

private def key (doc model : Expr) : MetaM Expr := do
  unless model.isConst && !model.hasLevelMVar && !doc.hasFVar && !doc.hasMVar &&
      !doc.hasLevelMVar && !doc.hasLooseBVars do throwError "tv.packed_step.closed"
  mkAppM ``Prod.mk #[doc, model]

def get (doc model : Expr) : MetaM Row := do
  let some row ← ClosedMetadata.find? rows (← key doc model)
    | throwError "tv.packed_step.unprepared"
  return row

private def named (value : Expr) : MetaM Expr := do
  let value ← instantiateMVars value
  if value.hasLevelMVar then throwError "tv.packed_step.closed"
  DocumentFacts.namedValue value

def prepare (doc model : Expr) : MetaM Row := do
  let query ← key doc model
  if let some row ← ClosedMetadata.find? rows query then return row
  let joint ← PreparedFixedPoint.get doc model
  let own ← PreparedFixedPoint.getMember doc model
  let layout ← PreparedComponentLayout.getPrepared doc model
  let member ← PreparedComponent.get doc model
  let step ← PreparedComponentStep.get doc model layout
  let direct ← PreparedComponent.usedIndices doc model
  let directMembers ← direct.mapM fun i => PreparedFixedPoint.getMember doc (layout.model i)
  let perm := member.info.fixedParamPerms.perms[member.index]!
  let result : Row ← perm.forallTelescope member.type fun fixed => do
    let α := mkAppN joint.domain fixed
    let inst := mkAppN joint.order fixed
    let β := mkAppN own.domain fixed
    let ownOrder := mkAppN own.order fixed
    let projection := mkAppN own.projection fixed
    let observation ← withLocalDeclD `motive (← mkArrow β (mkSort .zero)) fun motive => do
      let hadmType ← mkAppOptM ``admissible #[β, ownOrder, motive]
      withLocalDeclD `hadm hadmType fun hadm => do
        let observation ← mkAppOptM ``Observation.mk #[β, ownOrder, motive, hadm]
        let lifted ← mkAppOptM ``Observation.along #[α, β, inst, ownOrder, observation, projection]
        named (← mkLambdaFVars (fixed ++ #[motive, hadm]) lifted)
    let rule ← withLocalDeclsD
        (step.motives.map fun i => (`motive, fun _ => pure (layout.motiveTypeAt fixed i))) fun ms => do
      let positions : Std.HashMap Nat Expr := .ofArray (step.motives.zip ms)
      let hadmType ← mkAppOptM ``admissible #[β, ownOrder, ms[0]!]
      withLocalDeclD `hadm hadmType fun hadm => do
        withLocalDeclD `source (← mkArrow α (mkSort .zero)) fun source => do
          let selectorTypes ← directMembers.mapIdxM fun p selected => do
            withLocalDeclD `joint α fun x => do
              let value ← mkAppOptM ``Projection.get
                #[α, mkAppN selected.domain fixed, inst, mkAppN selected.order fixed,
                  mkAppN selected.projection fixed, x]
              mkForallFVars #[x] (← mkArrow (mkApp source x) (mkApp positions[direct[p]!]! value))
          withLocalDeclsD (selectorTypes.map fun type => (`select, fun _ => pure type)) fun selectors => do
            withLocalDeclD `step (step.typeAt fixed (positions[·]!)) fun preservation => do
              let proof ← withLocalDeclD `joint α fun x => do
                withLocalDeclD `ih (mkApp source x) fun ih => do
                  let values ← directMembers.mapM fun selected =>
                    mkAppOptM ``Projection.get
                      #[α, mkAppN selected.domain fixed, inst, mkAppN selected.order fixed,
                        mkAppN selected.projection fixed, x]
                  let ihs := selectors.map (fun select => mkApp2 select x ih)
                  mkLambdaFVars #[x, ih] (mkAppN preservation (values ++ ihs))
              let target := mkAppN observation (fixed ++ #[ms[0]!, hadm])
              let type ← mkAppOptM ``Rule #[α, inst, mkAppN joint.functional fixed, source, target]
              -- The kernel checks the step's original-body substitution
              -- against the actual compiler functional, not a copied model.
              named (← mkLambdaFVars
                (fixed ++ ms ++ #[hadm, source] ++ selectors ++ #[preservation])
                (mkExpectedPropHint proof type))
    return {motives := step.motives, direct, observation, rule}
  ClosedMetadata.remember rows query result
  return result

def Row.observationAt (row : Row) (fixed : Array Expr) (motive admissible : Expr) : Expr :=
  mkAppN row.observation (fixed ++ #[motive, admissible])

def Row.ruleAt (row : Row) (fixed : Array Expr) (motives : Nat → Expr)
    (admissible source : Expr) (selectors : Array Expr) (step : Expr) : MetaM Expr := do
  unless selectors.size == row.direct.size do throwError "tv.packed_step.selectors"
  return mkAppN row.rule
    (fixed ++ row.motives.map motives ++ #[admissible, source] ++ selectors ++ #[step])

elab "achates_tv_packed_step " doc:term:max model:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTerm doc (some (mkConst ``Sem.Ir.Doc))
    let model ← Elab.Term.elabTerm model none
    discard <| prepare (← instantiateMVars doc) (← instantiateMVars model)

end AchatesProof.Tv.PreparedPackedStep
