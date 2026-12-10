import AchatesProof.Tv.PreparedComponentLayout

/-! Each induction-step family reads one equation and its direct recursive
edges. It abstracts over the fixed arguments and only the motives the step
uses. Contextual consumers do not infer a component-sized application to
discover a step type, or telescope an unused member's contextual goal. -/
namespace AchatesProof.Tv.PreparedComponentStep
open Lean Meta

structure Row where
  /-- Own motive first, followed by the other directly used motives. -/
  motives : Array Nat
  typeFamily : Expr
  trivialFamily : Expr
  deriving Inhabited

private initialize rows : EnvExtension (ClosedMetadata.Cache Row) ←
  ClosedMetadata.register Row

private def key (doc model : Expr) : MetaM Expr := do
  unless model.isConst && !model.hasMVar && !model.hasLevelMVar &&
      !doc.hasFVar && !doc.hasMVar && !doc.hasLevelMVar && !doc.hasLooseBVars do
    throwError "tv.component.step.closed"
  mkAppM ``Prod.mk #[doc, model]

private def build (doc model : Expr) (layout : PreparedComponentLayout.Layout) : MetaM Row := do
  let some index := layout.indices.find? model.constName!
    | throwError "tv.component.index"
  let member := (layout.row index).member
  let used ← PreparedComponent.usedMembers doc model member.info
  let motives := #[index] ++ used.filter (· != index)
  let perm := member.info.fixedParamPerms.perms[index]!
  perm.forallTelescope member.type fun fixed => do
    withLocalDeclsD (motives.map fun i => (`motive, fun _ => pure (layout.motiveTypeAt fixed i))) fun ms => do
      let positions : Std.HashMap Nat Expr := .ofArray (motives.zip ms)
      withLocalDeclsD (used.map fun i => (`approx, fun _ => pure (layout.typeAt fixed i))) fun approxs => do
        let ihTypes := used.mapIdx fun p i => mkApp positions[i]! approxs[p]!
        withLocalDeclsD (ihTypes.map fun ty => (`ih, fun _ => pure ty)) fun ihs => do
          let approximants : Std.HashMap Name (Nat × Expr) := .ofArray <|
            used.mapIdx fun p i => ((layout.model i).constName!, (i,approxs[p]!))
          let value ← forallTelescope (layout.typeAt fixed index) fun xs _ => do
            let original := member.info.value.instantiateLevelParams member.info.levelParams model.constLevels!
            let value := (original.beta (perm.buildArgs fixed xs)).replace fun e => do
              let (j, approx) ← approximants[e.getAppFn.constName?.getD .anonymous]?
              return mkAppN approx (member.info.fixedParamPerms.perms[j]!.pickVarying e.getAppArgs)
            mkLambdaFVars xs value
          let type ← mkForallFVars (approxs ++ ihs) (mkApp ms[0]! value)
          let typeFamily ← mkLambdaFVars (fixed ++ ms) type
          -- The step observes no value when its own motive is True. Its
          -- direct IHs retain arbitrary motives, including a self edge.
          let trivial := layout.trivialAt fixed index
          let trivialIHs := ihTypes.map (·.replaceFVars #[ms[0]!] #[trivial])
          let trivialFamily ← withLocalDeclsD
              (trivialIHs.map fun ty => (`ih, fun _ => pure ty)) fun trivialIHs => do
            let proof ← mkLambdaFVars (approxs ++ trivialIHs) (mkConst ``True.intro)
            mkLambdaFVars (fixed ++ ms.extract 1 ms.size) proof
          unless #[typeFamily,trivialFamily].all (fun e =>
              !e.hasFVar && !e.hasMVar && !e.hasLevelMVar && !e.hasLooseBVars) do
            throwError "tv.component.step.closed"
          return {motives,typeFamily,trivialFamily}

def prepare (doc model : Expr) : MetaM Row := do
  let query ← key doc model
  if let some row ← ClosedMetadata.find? rows query then return row
  let layout ← PreparedComponentLayout.getPrepared doc model
  let row ← build doc model layout
  ClosedMetadata.remember rows query row
  return row

def prepareAt (doc anchor : Expr) (index : Nat) : MetaM Row := do
  prepare doc (← PreparedComponent.modelAt doc anchor index)

def get (doc model : Expr) (layout : PreparedComponentLayout.Layout) : MetaM Row := do
  if let some row ← ClosedMetadata.find? rows (← key doc model) then return row
  if ← PreparedComponent.registered doc then throwError "tv.component.step.unprepared"
  build doc model layout

def Row.typeAt (row : Row) (fixed : Array Expr) (motives : Nat → Expr) : Expr :=
  (mkAppN row.typeFamily (fixed ++ row.motives.map motives)).headBeta

def Row.trivialAt (row : Row) (fixed : Array Expr) (motives : Nat → Expr) : Expr :=
  (mkAppN row.trivialFamily (fixed ++ (row.motives.extract 1 row.motives.size).map motives)).headBeta

elab "achates_tv_component_step " doc:term:max model:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTerm doc (some (mkConst ``Sem.Ir.Doc))
    let model ← Elab.Term.elabTerm model none
    discard <| prepare (← instantiateMVars doc) (← instantiateMVars model)

elab "achates_tv_component_step_at " doc:term:max anchor:term:max index:num : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTerm doc (some (mkConst ``Sem.Ir.Doc))
    let anchor ← Elab.Term.elabTerm anchor none
    discard <| prepareAt (← instantiateMVars doc) (← instantiateMVars anchor) index.getNat

end AchatesProof.Tv.PreparedComponentStep
