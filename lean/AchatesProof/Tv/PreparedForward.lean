import AchatesProof.Tv.DocumentFacts
import AchatesProof.Tv.WithCalls
import AchatesProof.Tv.Induction

/-! Closed targets and admissibility proofs for one method of a forward
induction. The caller supplies the reached order and builds the body step. -/
namespace AchatesProof.Tv.PreparedForward
open Lean Meta

inductive Route where
  | scalar
  | reference

structure Fact where
  motive : Expr
  admissible : Expr
  parameterCount : Nat

private initialize facts : EnvExtension (ClosedMetadata.Cache Fact) ←
  ClosedMetadata.register Fact
private initialize registered : EnvExtension (ClosedMetadata.Cache Unit) ←
  ClosedMetadata.register Unit

private def key (route : Route) (doc id model : Expr) : Expr :=
  mkAppN doc #[id, model, toExpr (match route with | .scalar => false | .reference => true)]

def find? (route : Route) (doc id model : Expr) : CoreM (Option Fact) := do
  let fact ← ClosedMetadata.find? facts (key route doc id model)
  if fact.isNone && (← ClosedMetadata.find? registered doc).isSome then
    throwError "tv.forward.unprepared: {id}, {model}"
  return fact

def prepare (route : Route) (doc id model : Expr)
    (build : Expr → MetaM (Expr × Nat)) : MetaM Unit := do
  let query := key route doc id model
  if query.hasFVar || query.hasMVar || query.hasLevelMVar || query.hasLooseBVars then
    throwError "tv.forward.open"
  if (← ClosedMetadata.find? facts query).isSome then return
  withLocalDeclD `calls (mkConst ``Sem.Tv.WithCalls.Calls) fun calls => do
    let (target, parameterCount) ← build calls
    let motive ← mkLambdaFVars #[calls] target
    let admissible ← DocumentFacts.proof (← Induction.admissible motive)
    unless admissible.isConst do throwError "tv.forward.admissibility.open"
    let motive ← DocumentFacts.namedValue motive
    ClosedMetadata.remember facts query {motive, admissible, parameterCount}
    ClosedMetadata.remember registered doc ()

end AchatesProof.Tv.PreparedForward
