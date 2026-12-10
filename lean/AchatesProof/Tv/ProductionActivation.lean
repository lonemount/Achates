import AchatesProof.Tv.PreparedReads
import AchatesProof.Tv.SparseSelectedRows

/-! Commands that connect the emitter's activation schedule to the row and
subset certificates. Active-list handles refer only to checked source nodes. -/
namespace Sem.Tv.ActivationFacts
open Ir

/-- One witnessed edge in the unchanged semantic call index. -/
def Calls (doc : Doc) (caller callee : String) : Prop :=
  ∃ targets, (caller, targets) ∈ callIndex doc ∧ callee ∈ targets

theorem calls_of_lookup (doc : Doc) (id target : String) (m : Method)
    (values : List String) (lookup : findMethod doc id = some (.lifted m))
    (same : m.id = id) (row : SelectedRows.callRow (.lifted m) = values)
    (member : values.contains target = true) : Calls doc id target := by
  refine ⟨values, ?_, List.contains_iff_mem.mp member⟩
  apply List.mem_filterMap.mpr
  refine ⟨.lifted m, List.mem_of_find?_eq_some lookup, ?_⟩
  change some (m.id, SelectedRows.callRow (.lifted m)) = some (id, values)
  rw [same, row]

theorem activation_root (doc : Doc) (id : String) : id ∈ activationAt (callIndex doc) id 0 := by
  change id ∈ [id]
  simp

theorem activation_edge (doc : Doc) (root caller callee : String) (n : Nat)
    (prior : caller ∈ activationAt (callIndex doc) root n) (edge : Calls doc caller callee) :
    callee ∈ activationAt (callIndex doc) root (n + 1) := by
  rcases edge with ⟨targets, indexed, called⟩
  change callee ∈ activationStep (callIndex doc) (activationAt (callIndex doc) root n)
  rw [activationStep, List.mem_eraseDups, List.mem_append]
  exact Or.inr (List.mem_flatMap.mpr
    ⟨(caller, targets), List.mem_filter.mpr ⟨indexed, List.contains_iff_mem.mpr prior⟩, called⟩)

theorem reached_final (doc : Doc) (root key : String) (size depth : Nat)
    (length : doc.methods.length = size) (bound : depth ≤ size)
    (reached : key ∈ activationAt (callIndex doc) root depth) : key ∈ activation doc root := by
  change key ∈ activationAt (callIndex doc) root doc.methods.length
  rw [length]
  obtain ⟨steps, rfl⟩ := Nat.exists_eq_add_of_le bound
  clear length bound
  induction steps with
  | zero => exact reached
  | succ n ih =>
    change key ∈ activationStep (callIndex doc) (activationAt (callIndex doc) root (depth + n))
    rw [activationStep, List.mem_eraseDups, List.mem_append]
    exact Or.inl ih

theorem step_subset (edges : List (String × List String)) (left right : List String)
    (subset : left ⊆ right) : activationStep edges left ⊆ activationStep edges right := by
  intro key member
  simp only [activationStep, List.mem_eraseDups, List.mem_append, List.mem_flatMap,
    List.mem_filter, List.contains_iff_mem] at member ⊢
  rcases member with member | ⟨row, ⟨inEdges, prior⟩, inRow⟩
  · exact Or.inl (subset member)
  · exact Or.inr ⟨row, ⟨inEdges, subset prior⟩, inRow⟩

theorem activation_of_closed (doc : Doc) (root : String) (active calls : List String)
    (start : active.contains root = true)
    (selected : activationStep (callIndex doc) active = (active ++ calls).eraseDups)
    (closed : calls ⊆ active) (reached : active ⊆ activation doc root) :
    Same (activation doc root) active := by
  have stable : activationStep (callIndex doc) active ⊆ active := by
    rw [selected]
    intro key member
    rw [List.mem_eraseDups, List.mem_append] at member
    exact member.elim id (fun h => closed h)
  have go (n : Nat) : activationAt (callIndex doc) root n ⊆ active := by
    induction n with
    | zero =>
      intro key member
      change key ∈ [root] at member
      rw [List.mem_singleton.mp member]
      exact List.contains_iff_mem.mp start
    | succ n ih => exact (step_subset (callIndex doc) _ active ih).trans stable
  exact same_of_subsets _ _ (go doc.methods.length) reached

end Sem.Tv.ActivationFacts

namespace AchatesProof.Tv.ProductionActivation
open Lean Meta

private initialize activeLists : EnvExtension (ClosedMetadata.Cache Expr) ←
  ClosedMetadata.register Expr

def activeList (handle : String) : CoreM Expr := do
  let some items ← ClosedMetadata.find? activeLists (mkStrLit handle)
    | throwError "tv.active.unprepared"
  return items

def install (handle : String) (body : Expr) : MetaM Unit := do
  let key := mkStrLit handle
  if (← ClosedMetadata.find? activeLists key).isSome then throwError "tv.active.duplicate"
  let items ← DocumentFacts.namedValue body
  discard <| Source.prepare items
  ClosedMetadata.remember activeLists key items

elab "achates_tv_active_leaf " handle:str " [" ids:str,* "]" : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let ids := ids.getElems
    unless ids.size ≤ Source.limit do throwError "tv.active.bound"
    install handle.getString (← mkListLit (mkConst ``String) (ids.toList.map (mkStrLit ·.getString)))

elab "achates_tv_active_join " handle:str " [" children:str,* "]" : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let children := children.getElems
    unless children.size ≤ Source.limit do throwError "tv.active.bound"
    let items ← children.toList.mapM (activeList ·.getString)
    let lists ← mkListLit (mkApp (mkConst ``List [Level.zero]) (mkConst ``String)) items
    install handle.getString (← mkAppM ``List.flatten #[lists])

elab "achates_tv_active% " handle:str : term => activeList handle.getString

elab "achates_tv_active_key " active:term:max position:num : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let active ← Elab.Term.elabTermEnsuringType active
      (mkApp (mkConst ``List [Level.zero]) (mkConst ``String))
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    ActiveLeaf.prepareActiveKey (← instantiateMVars active) position.getNat

private def selectedMethod (doc id : Expr) : MetaM SourceSelect.Fact := do
  let source ← mkAppM ``Sem.Ir.Doc.methods #[doc]
  let fact ← SourceSelect.get source (← SourceSelect.predicate (mkConst ``Sem.Ir.MethodRecord) id)
  unless fact.value.isAppOfArity ``Option.some 2 do throwError "tv.activation.edge.lookup"
  return fact

elab "achates_tv_record% " doc:term:max id:str : term => do
  let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
  Elab.Term.synthesizeSyntheticMVarsNoPostponing
  let fact ← selectedMethod (← instantiateMVars doc) (mkStrLit id.getString)
  return fact.value.appArg!

private def membershipBatch (active : Expr) : CoreM Nat := do
  let width := match (← Source.get active).shape with
    | .leaf items => items.size
    | .join children => children.size
    | .link _ => 1
  return Source.limit / max 1 width

elab "achates_tv_active_members " active:term:max " [" ids:str,* "]" : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let ids := ids.getElems
    let active ← Elab.Term.elabTerm active none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    let active ← instantiateMVars active
    -- A command examines at most one part's worth of immediate comparisons.
    unless ids.size ≤ (← membershipBatch active) do throwError "tv.active.members.bound"
    for id in ids do discard <| SourceContains.prepare active (mkStrLit id.getString)

elab "achates_tv_active_members_part " source:term:max active:term:max first:num
    filtered:(" filter")? : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let source ← Elab.Term.elabTerm source none
    let active ← Elab.Term.elabTerm active none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    let source ← instantiateMVars source
    let node ← Source.getStaged source
    let .leaf records := node.shape | throwError "tv.active.members.leaf"
    unless node.element == mkConst ``Sem.Ir.MethodRecord do throwError "tv.active.members.type"
    let active ← instantiateMVars active
    if filtered.isSome then
      return ← ActiveLeaf.prepare source active records first.getNat
    let size ← membershipBatch active
    for record in records.extract first.getNat (first.getNat + size) do
      let id ← withTransparency .all <| whnf (← mkAppM ``Sem.Ir.MethodRecord.id #[record])
      discard <| SourceContains.prepare active id

elab "achates_tv_activation_record " record:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let record ← Elab.Term.elabTermEnsuringType record (mkConst ``Sem.Ir.MethodRecord)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    let record ← instantiateMVars record
    SelectedRows.prepareRecord record
    PreparedWordScan.prepareRecord record

private def rawCalls (record : Expr) : MetaM Expr := do
  return (← SourceRows.record record (mkConst ``Sem.Tv.SelectedRows.callRow)).value

private def selectedCalls (source active : Expr) : MetaM Expr := do
  let mapper ← mkAppM ``Sem.Tv.SelectedRows.selected #[active, mkConst ``Sem.Tv.SelectedRows.callRow]
  return (← SourceRows.get source mapper).value

-- Recursion below is confined callee the output of one method record. A source
-- part's output is handled by the one-node commands below these helpers.
private partial def recordContains (source key : Expr) : MetaM Unit := do
  match (← Source.get source).shape with
  | .leaf _ => pure ()
  | .link child => recordContains child key
  | .join children => for child in children do recordContains child key
  discard <| SourceContains.prepare source key

private partial def recordSubset (source target : Expr) : MetaM Unit := do
  match (← Source.get source).shape with
  | .leaf _ => pure ()
  | .link child => recordSubset child target
  | .join children => for child in children do recordSubset child target
  discard <| SourceSubset.prepare source target

elab "achates_tv_call_record_subset " record:term:max target:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let record ← Elab.Term.elabTermEnsuringType record (mkConst ``Sem.Ir.MethodRecord)
    let target ← Elab.Term.elabTerm target none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    recordSubset (← rawCalls (← instantiateMVars record)) (← instantiateMVars target)

elab "achates_tv_call_part_subset " source:term:max active:term:max target:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let source ← Elab.Term.elabTerm source none
    let active ← Elab.Term.elabTerm active none
    let target ← Elab.Term.elabTerm target none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    let calls ← selectedCalls (← instantiateMVars source) (← instantiateMVars active)
    let target ← instantiateMVars target
    let nil ← mkListLit (mkConst ``String) []
    discard <| SourceSubset.prepare nil target
    discard <| SourceSubset.prepare calls target

structure Reached where
  depth : Nat
  proof : Expr

private initialize edges : EnvExtension (ClosedMetadata.Cache Expr) ← ClosedMetadata.register Expr
private initialize reached : EnvExtension (ClosedMetadata.Cache Reached) ← ClosedMetadata.register Reached

private def edgeKey (doc caller callee : Expr) : Expr :=
  mkAppN (mkConst ``Sem.Tv.ActivationFacts.Calls) #[doc, caller, callee]

private def reachKey (doc root key : Expr) : Expr := mkAppN doc #[root, key]

private def prepareEdge (doc caller callee : Expr) : MetaM Unit := do
  let key := edgeKey doc caller callee
  if (← ClosedMetadata.find? edges key).isSome then return
  let fact ← selectedMethod doc caller
  let record := fact.value.appArg!
  let lifted ← withTransparency .all <| whnf record
  unless lifted.isAppOfArity ``Sem.Ir.MethodRecord.lifted 1 do throwError "tv.activation.edge.lookup"
  let method := lifted.appArg!
  let factRow ← SourceRows.record record (mkConst ``Sem.Tv.SelectedRows.callRow)
  recordContains factRow.value callee
  let member ← SourceContains.get factRow.value callee
  unless member.value do throwError "tv.activation.edge.missing"
  let lookup ← DocumentFacts.proof (mkExpectedPropHint fact.equation
    (← mkEq (← mkAppM ``Sem.findMethod #[doc, caller]) fact.value))
  let same ← DocumentFacts.equation (← mkAppM ``Sem.Ir.Method.id #[method]) caller
  let proof ← DocumentFacts.proof (← mkAppM ``Sem.Tv.ActivationFacts.calls_of_lookup
    #[doc, caller, callee, method, factRow.value, lookup, same, factRow.equation, member.equation])
  ClosedMetadata.remember edges key proof

private def certifyReached (doc root key : Expr) (depth : Nat) (proof : Expr) : MetaM Unit := do
  let query := reachKey doc root key
  if (← ClosedMetadata.find? reached query).isSome then return
  let source ← Source.getStaged (← mkAppM ``Sem.Ir.Doc.methods #[doc])
  unless depth ≤ source.size do throwError "tv.activation.rounds"
  let bound ← mkDecideProof (← mkAppM ``LE.le #[mkNatLit depth, source.length])
  let proof ← DocumentFacts.proof proof
  let final ← mkAppM ``Sem.Tv.ActivationFacts.reached_final
    #[doc, root, key, source.length, mkNatLit depth, source.lengthEquation, bound, proof]
  SourceContains.certifyMember (← mkAppM ``Sem.activation #[doc, root]) key final
  ClosedMetadata.remember reached query {depth, proof}

elab "achates_tv_activation_edge " doc:term:max caller:str callee:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    prepareEdge (← instantiateMVars doc) (mkStrLit caller.getString) (mkStrLit callee.getString)

elab "achates_tv_activation_root " doc:term:max root:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    let doc ← instantiateMVars doc
    let root := mkStrLit root.getString
    certifyReached doc root root 0 (← mkAppM ``Sem.Tv.ActivationFacts.activation_root #[doc, root])

elab "achates_tv_activation_reach " doc:term:max root:str caller:str callee:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    let doc ← instantiateMVars doc
    let (root, caller, callee) := (mkStrLit root.getString, mkStrLit caller.getString, mkStrLit callee.getString)
    let some prior ← ClosedMetadata.find? reached (reachKey doc root caller)
      | throwError "tv.activation.reach.unprepared"
    let some edge ← ClosedMetadata.find? edges (edgeKey doc caller callee)
      | throwError "tv.activation.edge.unprepared"
    let proof ← mkAppM ``Sem.Tv.ActivationFacts.activation_edge
      #[doc, root, caller, callee, mkNatLit prior.depth, prior.proof, edge]
    certifyReached doc root callee (prior.depth + 1) proof

elab "achates_tv_activation_included " doc:term:max root:str active:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let active ← Elab.Term.elabTerm active none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    let activation ← mkAppM ``Sem.activation #[← instantiateMVars doc, mkStrLit root.getString]
    discard <| SourceSubset.prepare (← instantiateMVars active) activation

elab "achates_tv_activation_complete " doc:term:max root:str active:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let active ← Elab.Term.elabTerm active none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    let doc ← instantiateMVars doc
    let active ← instantiateMVars active
    let root := mkStrLit root.getString
    let start ← SourceContains.get active root
    unless start.value do throwError "tv.activation.initial"
    let selected ← SelectedRows.get doc active
    let closed ← SourceSubset.get selected.calls.value active
    let activation ← mkAppM ``Sem.activation #[doc, root]
    let inclusion ← SourceSubset.get active activation
    PreparedActivation.certify doc root active (← mkAppM ``Sem.Tv.ActivationFacts.activation_of_closed
      #[doc, root, active, selected.calls.value, start.equation, selected.stepEquation, closed, inclusion])

end AchatesProof.Tv.ProductionActivation
