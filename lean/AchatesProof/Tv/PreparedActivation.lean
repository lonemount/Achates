import AchatesProof.Tv.ActivationFacts
import AchatesProof.Tv.SelectedRows
import AchatesProof.Tv.SourceSubset

/-! Explicit activation rounds. A round consumes a selected-call root and two
already prepared subset certificates. A fixed point and the unchanged semantic
round count complete the certificate, without a closure loop in a command. -/

namespace AchatesProof.Tv.PreparedActivation
open Lean Meta

structure State where
  active : Expr
  reached : Expr

structure Fact where
  active : Expr
  equation : Expr

private initialize states : EnvExtension (ClosedMetadata.Cache State) ←
  ClosedMetadata.register State
private initialize stable : EnvExtension (ClosedMetadata.Cache Expr) ←
  ClosedMetadata.register Expr
private initialize facts : EnvExtension (ClosedMetadata.Cache Fact) ←
  ClosedMetadata.register Fact

private def edges (doc : Expr) : MetaM Expr := mkAppM ``Sem.Tv.callIndex #[doc]

private def roundQuery (doc id : Expr) (round : Nat) : MetaM Expr := do
  mkAppM ``Sem.Tv.activationAt #[← edges doc, id, mkNatLit round]

def state (doc id : Expr) (round : Nat) : MetaM State := do
  let some result ← ClosedMetadata.find? states (← roundQuery doc id round)
    | throwError "tv.activation.round.unprepared"
  return result

def get (doc id : Expr) : MetaM Fact := do
  let some result ← ClosedMetadata.find? facts (← mkAppM ``Sem.activation #[doc, id])
    | throwError "tv.activation.unprepared"
  return result

def certify (doc id active proof : Expr) : MetaM Unit := do
  let key ← mkAppM ``Sem.activation #[doc, id]
  let type ← mkAppM ``Sem.Tv.ActivationFacts.Same #[key, active]
  if #[type, proof].any (fun e => e.hasFVar || e.hasMVar || e.hasLooseBVars) then
    throwError "tv.activation.open"
  let equation ← DocumentFacts.proof (mkExpectedPropHint proof type)
  if let some fact ← ClosedMetadata.find? facts key then
    unless fact.active == active do throwError "tv.activation.disagrees"
    return
  ClosedMetadata.remember facts key {active, equation}

private def ensureClosed (key : Expr) : MetaM Unit := do
  if key.hasFVar || key.hasMVar || key.hasLooseBVars then throwError "tv.activation.open"

/-- The initial set is exactly the singleton id. Only a prepared singleton
leaf is accepted; checking it cannot unfold an arbitrary aggregate. -/
def start (doc id active : Expr) : MetaM State := do
  let key ← roundQuery doc id 0
  ensureClosed key
  ensureClosed active
  let node ← Source.get active
  let .leaf items := node.shape | throwError "tv.activation.initial"
  unless items.size == 1 do throwError "tv.activation.initial"
  let singleton ← mkListLit (mkConst ``String) [id]
  let checked ← DocumentFacts.equation node.body singleton
  let checked ← DocumentFacts.proof (← mkEqTrans node.equation checked)
  let reached ← DocumentFacts.proof (← mkAppM ``Sem.Tv.ActivationFacts.start
    #[← edges doc, id, active, checked])
  if let some old ← ClosedMetadata.find? states key then
    unless old.active == active do throwError "tv.activation.round.disagrees"
    return old
  let result := {active, reached}
  ClosedMetadata.remember states key result
  return result

/-- The join must name exactly the active and selected-call roots in order.
It is not proved by reducing a flattened list or executing eraseDups. -/
private def step (doc : Expr) (current : State) (combined next : Expr) : MetaM Expr := do
  ensureClosed combined
  ensureClosed next
  let selected ← SelectedRows.get doc current.active
  let node ← Source.get combined
  let .join children := node.shape | throwError "tv.activation.join"
  unless children == #[current.active, selected.calls.value] do throwError "tv.activation.join"
  let joined ← DocumentFacts.proof (← mkAppM ``Sem.Tv.ActivationFacts.combined_eq
    #[combined, current.active, selected.calls.value, node.equation])
  let forward ← SourceSubset.get combined next
  let backward ← SourceSubset.get next combined
  DocumentFacts.proof (← mkAppM ``Sem.Tv.ActivationFacts.step_of_combined
    #[← edges doc, current.active, selected.calls.value, combined, next,
      selected.stepEquation, joined, forward, backward])

def advance (doc id : Expr) (round : Nat) (combined next : Expr) : MetaM State := do
  let key ← roundQuery doc id (round + 1)
  ensureClosed key
  let current ← state doc id round
  let stepped ← step doc current combined next
  let reached ← DocumentFacts.proof (← mkAppM ``Sem.Tv.ActivationFacts.next
    #[← edges doc, id, mkNatLit round, current.active, next, current.reached, stepped])
  if let some old ← ClosedMetadata.find? states key then
    unless old.active == next do throwError "tv.activation.round.disagrees"
    return old
  let result := {active := next, reached}
  ClosedMetadata.remember states key result
  return result

def prepareFixed (doc id : Expr) (round : Nat) (combined : Expr) : MetaM Expr := do
  let key ← roundQuery doc id round
  ensureClosed key
  if let some proof ← ClosedMetadata.find? stable key then return proof
  let current ← state doc id round
  let proof ← step doc current combined current.active
  ClosedMetadata.remember stable key proof
  return proof

/-- The final bridge reads the named method-count and reached/stable facts.
Missing facts reject; the command never advances a round on demand. -/
def finish (doc id : Expr) (round : Nat) : MetaM Fact := do
  let key ← mkAppM ``Sem.activation #[doc, id]
  ensureClosed key
  if let some result ← ClosedMetadata.find? facts key then return result
  let current ← state doc id round
  let some fixed ← ClosedMetadata.find? stable (← roundQuery doc id round)
    | throwError "tv.activation.fixed.unprepared"
  let source ← Source.getStaged (← mkAppM ``Sem.Ir.Doc.methods #[doc])
  unless round ≤ source.size do throwError "tv.activation.rounds"
  let bound ← mkDecideProof (← mkAppM ``LE.le #[mkNatLit round, source.length])
  let equation ← DocumentFacts.proof (← mkAppM ``Sem.Tv.ActivationFacts.of_facts
    #[doc, id, source.length, mkNatLit round, current.active,
      source.lengthEquation, current.reached, fixed, bound])
  let result := {active := current.active, equation}
  ClosedMetadata.remember facts key result
  return result

elab "achates_tv_activation_start " doc:term:max id:str active:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let active ← Elab.Term.elabTerm active none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| start (← instantiateMVars doc) (mkStrLit id.getString) (← instantiateMVars active)

elab "achates_tv_activation_round " doc:term:max id:str round:num combined:term:max next:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let combined ← Elab.Term.elabTerm combined none
    let next ← Elab.Term.elabTerm next none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| advance (← instantiateMVars doc) (mkStrLit id.getString) round.getNat
      (← instantiateMVars combined) (← instantiateMVars next)

elab "achates_tv_activation_fixed " doc:term:max id:str round:num combined:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let combined ← Elab.Term.elabTerm combined none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| prepareFixed (← instantiateMVars doc) (mkStrLit id.getString) round.getNat
      (← instantiateMVars combined)

elab "achates_tv_activation_finish " doc:term:max id:str round:num : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    discard <| finish (← instantiateMVars doc) (mkStrLit id.getString) round.getNat

end AchatesProof.Tv.PreparedActivation
