import AchatesProof.Tv.Walk
import AchatesProof.Tv.MethodLookup
import AchatesProof.Tv.Input
import AchatesProof.Tv.ScalarGraph
import AchatesProof.Tv.ValuePreservation
import AchatesProof.Tv.EntryGraph
import AchatesProof.Tv.ReferenceWalk
import AchatesProof.Tv.PreparedTreeType
import AchatesProof.Tv.PreparedVariantCycles
import AchatesProof.Tv.PreparedValueLayout
import AchatesProof.Tv.ReachedRows
import AchatesProof.Tv.ProductionWords
import AchatesProof.Tv.PreparedCalleeReads

namespace Sem.Tv
open Sem.Ir

def scalarRoot : Val → Bool
  | .ref _ => false
  | _ => true

private theorem scalar_unreachable (h : Heap) (v : Val) (n : Nat)
    (scalar : scalarRoot v = true) : ¬ reach h v n := by
  cases v <;> simp_all [scalarRoot, reach]

/-- Primitive boundary values have no reachable cells. Certify the root list
once instead of expanding every pair and every reachability obligation. -/
theorem shape_scalar_roots (doc : Doc) (m : Method) (e : Entry) (returned : Option Val)
    (ordinary : isCtor m = false)
    (scalar : (e.args ++ returned.toList).all scalarRoot = true) :
    shape doc m e e.heap e.statics returned := by
  simp only [shape, declaredArgs, ordinary, Bool.false_eq_true, ite_false]
  have emptyReach (v : Val) (member : v ∈ e.args ++ returned.toList) (n : Nat) :
      ¬ reach e.heap v n := scalar_unreachable _ _ _ (List.all_eq_true.mp scalar v member)
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro v member
    refine ⟨?_, ?_⟩
    · intro a _ _ _ _ footprint
      exact (emptyReach v member a footprint.1).elim
    · intro a _ _ _ footprint
      exact (emptyReach v member a footprint.1).elim
  · apply List.pairwise_of_forall_mem_list
    intro a member _ _ n footprint
    exact (emptyReach a member n footprint.1).elim
  · intro v member n footprint
    exact (emptyReach v (List.mem_append.mpr (Or.inr member)) n footprint.1).elim
  · intro v member n reached
    exact (emptyReach v member n reached).elim

end Sem.Tv

namespace AchatesProof.Tv
open Lean Meta Elab Tactic

/-- Check only the selected record. Absent records take their exact JDK
route, and aggregates are built by the separate source-part command. -/
elab "achates_tv_route_record " doc:term:max id:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    let doc ← instantiateMVars doc
    let id := mkStrLit id.getString
    let selected ← MethodLookup.value doc id
    let flags : PreparedRoutes.Flags ← if selected.isAppOfArity ``Option.some 2 then do
      let record ← withTransparency .all <| whnf selected.appArg!
      unless record.isAppOfArity ``Sem.Ir.MethodRecord.lifted 1 do throwError "tv.route.record.refused"
      let method := record.appArg!
      let heap ← ReferenceCall.needsHeapHere method
      let writes ← ScalarGraph.requiresValueFrameHere doc method
      pure {heap, writes}
    else do
      let scalar ← withTransparency .all <| whnf (← mkAppM ``Sem.Tv.scalarJdk #[id])
      let .lit (.strVal name) := id | throwError "tv.route.record.id"
      pure {heap := scalar.isConstOf ``Bool.true, writes := (JdkArrayRegistry.lookup name).isSome}
    PreparedRoutes.rememberRecord doc id flags

/-- Prepare the component rows of a candidate that survived emission as a
singleton. The fixed-point equation and packed step have separate commands. -/
elab "achates_tv_singleton_component " doc:term:max candidate:ident kind:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let some model ← PreparedFixedPoint.singleton? candidate | return
    let doc ← instantiateMVars (← Elab.Term.elabTerm doc (some (mkConst ``Sem.Ir.Doc)))
    let mode ← match kind.getString with
      | "method" => pure PreparedHelperOrder.Mode.method
      | "loop" => pure PreparedHelperOrder.Mode.loop
      | _ => throwError "tv.helper.order.mode"
    discard <| PreparedComponent.prepareMember doc model 0
    PreparedComponentLayout.prepareBegin doc model
    PreparedComponentLayout.prepareMember doc model 0
    PreparedComponentLayout.prepareFinish doc model 1
    discard <| PreparedComponent.prepareDependencies doc model
    discard <| PreparedComponentStep.prepare doc model
    PreparedHelperOrder.prepareScope doc model .excluded
    PreparedHelperOrder.prepareReached doc model mode
    if mode == .loop then PreparedHelperOrder.prepareReached doc model .all

elab "achates_tv_singleton_step " doc:term:max candidate:ident : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let some model ← PreparedFixedPoint.singleton? candidate | return
    let doc ← instantiateMVars (← Elab.Term.elabTerm doc (some (mkConst ``Sem.Ir.Doc)))
    discard <| PreparedPackedStep.prepare doc model

private def note (name : Name) (proof : Expr) (type? : Option Expr := none) : TacticM Expr := do
  let (id,goal) ← (← getMainGoal).note name proof type?
  setGoals [goal]
  return mkFVar id

private def reduce (e : Expr) : MetaM Expr := withTransparency .all <| whnf e

private def unchangedProof (type : Expr) : TacticM Expr := do
  let proof ← mkFreshExprMVar type
  let saved ← getGoals
  try
    setGoals [proof.mvarId!]
    evalTactic (← `(tactic| simp [Sem.Fn.unchangedAt]))
    unless (← getGoals).isEmpty do throwError "entry parameter frame did not close"
    instantiateMVars proof
  finally
    setGoals saved

/-- The unchanged void boundary is one of the reference walk's terminal
facts. Other successful boundaries are supplied by heap/path updates. -/
private def referenceEntryRelation (doc method : Expr) : TacticM Unit := do
  let target := (← (← getMainGoal).getType).consumeMData
  -- Only a goal relating by `ResultRel` is concerned; another has no such argument.
  let some rel := target.getAppArgs[3]? | return
  unless rel.isAppOfArity ``Sem.Tv.Reference.ResultRel 6 do return
  let args := rel.getAppArgs
  let f := args[0]!
  let inst := args[1]!
  let entry := args[5]!
  let resultType ← mkAppOptM ``Sem.Fn.Result #[some f,some inst]
  unless ← isDefEq resultType (mkConst ``Unit) do return
  unless (← reduce args[4]!).isAppOf ``List.nil do return
  let ctor ← mkAppM ``Sem.isCtor #[method]
  unless (← reduce ctor).isConstOf ``Bool.false do return
  let ret ← mkAppM ``Sem.Ir.Ret.ty #[← mkAppM ``Sem.Ir.Method.ret #[method]]
  unless (← reduce ret).isConstOf ``Sem.Ty.V do return
  let forest := mkFVar (← getLocalDeclFromUserName `tv_entry_forest).fvarId
  let forestType ← inferType forest
  let roots := forestType.getAppArgs.back!
  let values ← mkAppM ``List.map #[mkConst ``Sem.Tv.LiveRoot.value,roots]
  let hargs ← mkAppM ``Eq.symm #[mkFVar (← getLocalDeclFromUserName `tv_entry_args).fvarId]
  unless ← isDefEq (← inferType hargs) (← mkEq values (← mkAppM ``Sem.Entry.args #[entry])) do return
  let heap ← mkAppM ``Sem.Entry.heap #[entry]
  let unchanged ← mkAppOptM ``Sem.Fn.unchangedAt
    #[some f,some inst,some doc,some method,some entry,some heap,some args[4]!,some (mkNatLit 0)]
  let selected := mkFVar (← getLocalDeclFromUserName `tv_entry_method).fvarId
  let empty ← mkListLit (mkConst ``Sem.Component) []
  let proof := mkAppN (mkConst ``Sem.Tv.resultRel_entry_void)
    #[f,inst,doc,method,entry,roots,mkConst ``Unit.unit,selected,← mkEqRefl ctor,
      ← mkEqRefl ret,hargs,forest,← mkEqRefl empty,← unchangedProof unchanged]
  let _ ← note `tv_entry_relation proof

/-- Keep the value-object fast path for empty reads. Static readers additionally
prove the independent read-slot frame before any model input is decoded. -/
private def keepsWriting (doc id method entry words assumed typed : Expr) : MetaM Expr := do
  if let some readsNil ← ReadsNil.proof? doc id then
    let (value,absent) ← ValueGraph.noValuesEquation doc
    if value.isConstOf ``Bool.true then
      return ← mkAppM ``Sem.Tv.keepsReads_of_no_values #[doc,id,entry,readsNil,absent]
  let located ← if (← ReadsNil.proof? doc id).isSome then pure none
    else some <$> EntryGraph.buildSlotsLocated doc id words entry assumed typed
  ValuePreservation.buildKeeps doc method entry located

private def reference (doc id method lookup : Expr) : TacticM Unit := do
  let target := (← (← getMainGoal).getType).consumeMData
  let model := target.getAppArgs[4]!
  let words := target.getAppArgs[6]!
  -- A method of a recursive model block is proved by the block's inductions.
  let recursive ← match model.getAppFn.constName? with
    | some name => pure (Lean.Elab.PartialFixpoint.eqnInfoExt.find? (← getEnv) name).isSome
    | none => pure false
  -- The generic lift supplies the public pair from the same two walks.
  -- Callers can then reuse each constructor's checked heap interface too.
  let prove := if recursive then some ReferenceWalk.recursiveSimulations
    else some ReferenceWalk.heapSimulations
  EntryGraph.build (← getMainGoal) prove
  let goals ← getGoals
  if ← ScalarGraph.requiresValueFrame doc method then
    goals[0]!.withContext do
      let proof ← forallTelescope (← goals[0]!.getType) fun fields _ => do
        mkLambdaFVars fields (← keepsWriting doc id method fields[0]! words fields[1]! fields[3]!)
      goals[0]!.assign proof
  else
    let preservation ← if ← PreparedRoutes.enabled doc then ScalarGraph.publicPreserve doc id method
      else ScalarGraph.buildPreserve doc method
    goals[0]!.withContext do
      let proof ← forallTelescope (← goals[0]!.getType) fun fields _ => do
        let body ← mkAppM ``Sem.Tv.keepsReads_of_body #[doc,id,method,lookup,preservation,fields[0]!]
        mkLambdaFVars fields body
      goals[0]!.assign proof
  -- Closed callee certificates are built once and shared by both directions.
  let memo ← IO.mkRef {}
  for goal in goals.toArray[1:] do
    setGoals [goal]
    goal.withContext do
      referenceEntryRelation doc method
      let goal ← getMainGoal
      goal.withContext do
        let facts ← ReferenceWalk.localFacts
        ReferenceWalk.buildBody goal {facts with referenceCalls := {facts.referenceCalls with memo := some memo}}
  setGoals []

private def boundary : TacticM Unit :=
  withOptions (fun o => o.setBool `linter.unusedSimpArgs false) do
    evalTactic (← `(tactic| simp +decide [$(mkIdent `tv_lookup):ident, $(mkIdent `tv_selected_method):ident,
      $(mkIdent `tv_args):ident, $(mkIdent `tv_not_ctor):ident,
      Sem.Tv.pack, Sem.Agree, Sem.components, Sem.resultTy,
      Sem.AbsRes.agrees, Sem.abstract, Sem.Abs.abs, Sem.Abs.descr, Sem.carrierMatches,
      Sem.carrierTy, Sem.Fn.unchangedAt, Sem.ordinaryParams, and_assoc, or_assoc, or_imp, forall_and]))
    unless (← getGoals).isEmpty do
      evalTactic (← `(tactic| apply Sem.Tv.shape_scalar_roots
        (ordinary := $(mkIdent `tv_not_ctor):ident) <;>
        (rw [$(mkIdent `tv_args):ident] <;> rfl)))

/-- Publish entry totality before the public theorem, for either proof route. -/
elab "achates_tv_scalar_entry " doc:term:max id:str model:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType doc (mkConst ``Sem.Ir.Doc)
    let model ← Elab.Term.elabTerm model none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    let doc ← instantiateMVars doc
    let idText := id.getString
    let id := mkStrLit idText
    let method ← Walk.preparedCallee doc idText
    let metadata ← PreparedMetadata.get doc idText
    TotalEntry.prepare doc id method (← instantiateMVars model) metadata.words (← MethodLookup.proof doc id)

private structure Decode where
  doc : Expr
  id : Expr
  method : Expr
  model : Expr
  typed : Expr
  lookup : Expr
  entry : Expr
  result : Expr
  ctor : Expr
  inputs : Array Expr := #[]
  values : Array Expr := #[]

private partial def decode (c : Decode) (current hApply front hFront : Expr) (index : Nat) : TacticM Unit := do
  (← getMainGoal).withContext do
    let modelType ← whnf (← inferType current)
    let eargs ← mkAppM ``Sem.Entry.args #[c.entry]
    let i := mkNatLit index
    -- Naming's nullary dummy is not an entry argument. The library instance
    -- delegates at the same index, so hApply retains its type definitionally.
    if modelType.isForall && modelType.bindingDomain!.isConstOf ``Unit then
      return ← decode c (mkApp current (mkConst ``Unit.unit)) hApply front hFront index
    if modelType.isForall then
      let params ← mkAppM ``Sem.ordinaryParams #[c.method]
      let application ← mkAppM ``getElem? #[params,i]
      let selected ← withTransparency .all <| whnf application
      unless selected.isAppOfArity ``Option.some 2 do throwError "missing scalar parameter {index}"
      let param := selected.appArg!
      let ty ← mkAppM ``Sem.Ir.Param.ty #[param]
      let tyValue ← withTransparency .all <| whnf ty
      let tag := tyValue.getAppFn.constName!.getString!
      unless tag ∈ ["I","J","Z","B","S","C"] do throwError "non-scalar input {index}"
      -- Infer only the function and its instance. The kernel checks the
      -- concrete parameter lookup without repeating its list walk in Meta.
      let decoder ← mkAppM (Name.str `Sem.Tv ("input_" ++ tag)) #[current]
      let decoded := mkAppN decoder
        #[c.doc,c.method,c.entry,i,param,c.result,← mkEqRefl application,← mkEqRefl ty,c.ctor,hApply]
      let input ← EntryGraph.unpack decoded
      let x := input[0]!
      let fields ← EntryGraph.unpack input[1]!
      (← getMainGoal).withContext do
        let hget := fields[0]!
        let hnext := fields[1]!
        let v := (← inferType hget).getAppArgs[2]!.appArg!
        let values := c.values.push v
        let nextFront ← mkListLit (mkConst ``Sem.Val) values.toList
        let hp ← mkAppM ``Sem.Tv.args_next #[eargs,front,i,v,hFront,hget]
        decode {c with inputs := c.inputs.push x, values}
          (mkApp current x) hnext nextFront hp (index+1)
    else
      let done ← mkAppM ``Sem.Tv.input_result #[current,c.doc,c.method,c.entry,i,c.result,hApply]
      let hlength ← mkAppM ``And.left #[done]
      let hmodel ← mkAppM ``And.right #[done]
      let hargs ← mkAppM ``Sem.Tv.args_done #[eargs,front,i,hFront,hlength]
      let heap ← mkAppM ``Sem.Entry.heap #[c.entry]
      let statics ← mkAppM ``Sem.Entry.statics #[c.entry]
      let both := mkAppN c.typed (c.inputs ++ #[heap,statics])
      let typed ← mkAppM ``And.left #[both]
      let typedType ← whnf (← inferType typed)
      let packed := typedType.getAppArgs[2]!
      let encode := packed.getAppArgs[1]!
      let params ← mkAppM ``Sem.Ir.Method.params #[c.method]
      let bound ← mkAppM ``Sem.bindParams #[c.doc,heap,mkConst ``Bool.false,params,front]
      let boundValue ← withTransparency .all <| whnf bound
      unless boundValue.isAppOfArity ``Option.some 2 do throwError "typed scalar parameters did not bind"
      let locals := boundValue.appArg!
      let hr := mkAppN (mkConst ``Sem.Tv.run_bound)
        #[c.doc,c.id,c.method,front,heap,statics,locals,c.lookup,← mkEqRefl bound]
      let runFn ← withLocalDeclD `args (← inferType eargs) fun args => do
        mkLambdaFVars #[args] (← mkAppM ``Sem.run #[c.doc,c.id,args,heap,statics])
      let hargsRun ← mkAppM ``congrArg #[runFn,hargs]
      let packFn ← withLocalDeclD `r (← inferType c.result) fun r => do
        mkLambdaFVars #[r] (← mkAppM ``Sem.Tv.pack #[encode,heap,statics,r])
      let hmodelPack ← mkAppM ``congrArg #[packFn,hmodel]
      let result ← mkEqTrans hargsRun (← mkEqTrans hr (← mkEqTrans typed hmodelPack))
      let _ ← note `tv_args hargs
      let _ ← note `tv_run result
      evalTactic (← `(tactic| rw [$(mkIdent `tv_run):ident]))
      let branches ← (← getMainGoal).cases c.result.fvarId!
      for branch in branches do
        setGoals [branch.mvarId]
        boundary
        unless (← getGoals).isEmpty do throwError "scalar result boundary did not close: {← (← getMainGoal).getType}"
      setGoals []

/-- Join the pending theorem checks at the end of a large package's batch. -/
elab "achates_tv_checked " theoremName:ident : command => do
  let name ← Lean.resolveGlobalConstNoOverload theoremName
  match (← getEnv).toKernelEnv.find? name with
  | some (.thmInfo _) => pure ()
  | _ => throwErrorAt theoremName "expected a checked theorem"

/-- Metadata by decision, then the generic body proofs,
then the library's scalar decoder. The decoder never splits a `Val`. -/
elab "achates_tv" : tactic => withoutRecover <| Lean.Elab.Term.withoutErrToSorry do
  let target := (← (← getMainGoal).getType).consumeMData
  unless target.isAppOfArity ``Sem.tv 7 do throwError "achates_tv: expected Sem.tv"
  let args := target.getAppArgs
  let doc := args[1]!
  let id := args[2]!
  let model := args[4]!
  let methodId := match id with | .lit (.strVal s) => s | _ => toString id
  tryCatchRuntimeEx (do
    let lookup ← mkAppM ``Sem.findMethod #[doc,id]
    let selected ← MethodLookup.value doc id
    unless selected.isAppOfArity ``Option.some 2 do throwError "method not found"
    let record ← withTransparency .all <| whnf selected.appArg!
    unless record.isAppOfArity ``Sem.Ir.MethodRecord.lifted 1 do throwError "method refused"
    let method := record.appArg!
    let selectedMethod ← mkAppM ``Option.some #[← mkAppM ``Sem.Ir.MethodRecord.lifted #[method]]
    let some selectedProof ← MethodLookup.checked? doc id selectedMethod |
      throwError "method selection disagrees with its record"
    let lookupProof ← note `tv_lookup selectedProof (some (← mkEq lookup selectedMethod))
    if ← ReferenceCall.needsHeap doc method then
      reference doc id method lookupProof
      return
    let _ ← (← getMainGoal).withContext do
      note `tv_selected_method (← mkAppM ``Sem.Tv.method_of_findMethod #[lookupProof])
    evalTactic (← `(tactic| constructor))
    let goals ← getGoals
    setGoals [goals[0]!]
    try
      (← getMainGoal).withContext do
        let signature ← mkAppM ``Sem.sigOk #[doc,id,args[5]!,args[6]!,
          mkAppN (mkConst ``Sem.sigOfFn) #[args[0]!,args[3]!]]
        (← getMainGoal).assign
          (← EntryGraph.signatureEquation signature lookupProof method)
    catch err =>
      if err.isMaxHeartbeat || err.isMaxRecDepth then throw err
      throwError "signature metadata mismatch"
    setGoals [goals[1]!]
    let total ← (← getMainGoal).withContext do
      let totalType ← mkAppOptM ``Sem.Tv.EntryTotal
        #[some args[0]!,some args[3]!,some doc,some id,some model,some args[6]!]
      if ← PreparedRoutes.enabled doc then TotalEntry.get totalType doc id model
      else TotalEntry.prove totalType doc id method model args[6]! lookupProof
    let modelType ← whnf (← inferType model)
    let bodyModel := if modelType.isForall && modelType.bindingDomain!.isConstOf ``Unit
      then mkApp model (mkConst ``Unit.unit) else model
    let typedProof ← withLetDecl `tvMethod (mkConst ``Sem.Ir.Method) method fun m => do
      mkLetFVars #[m] (← Walk.buildTyped doc m bodyModel)
    let typed ← note `tv_body typedProof
    let preservation ← ScalarGraph.publicPreserve doc id method
    let preserves ← note `tv_preserves preservation
    let mut goal ← getMainGoal
    let (e,g) ← goal.intro1P
    goal := g
    let mut premises := #[mkFVar e]
    for _ in [:4] do
      let (h,g) ← goal.intro1P
      premises := premises.push (mkFVar h)
      goal := g
    setGoals [goal]
    evalTactic (← `(tactic| constructor))
    let goals ← getGoals
    setGoals [goals[0]!]
    (← getMainGoal).withContext do
      let proof ← mkAppM ``Sem.Tv.keepsReads_of_body #[doc,id,method,lookupProof,preserves,mkFVar e]
      (← getMainGoal).assign proof
    setGoals [goals[1]!]
    evalTactic (← `(tactic| constructor))
    let agreementGoals ← getGoals
    agreementGoals[0]!.withContext do
      agreementGoals[0]!.assign (mkAppN total premises)
    setGoals [agreementGoals[1]!]
    let (r,resultGoal) ← (← getMainGoal).intro1P
    let (hApply,applyGoal) ← resultGoal.intro1P
    setGoals [applyGoal]
    applyGoal.withContext do
      let ctorCall ← mkAppM ``Sem.isCtor #[method]
      let ctorProof ← mkEqRefl ctorCall
      let ctor ← note `tv_not_ctor ctorProof (some (← mkEq ctorCall (mkConst ``Bool.false)))
      (← getMainGoal).withContext do
        let e := mkFVar e
        let r := mkFVar r
        let applied ← EntryGraph.selectedApplication doc id method model e r lookupProof (mkFVar hApply)
        let (_,decodedGoal) ← (← getMainGoal).note `tv_apply applied
        setGoals [decodedGoal]
        decodedGoal.withContext do
          let h ← getLocalDeclFromUserName `tv_apply
          let front ← mkListLit (mkConst ``Sem.Val) []
          let eargs ← mkAppM ``Sem.Entry.args #[e]
          let take ← mkAppM ``List.take #[mkNatLit 0,eargs]
          decode {doc,id,method,model,typed,lookup:=lookupProof,entry:=e,result:=r,ctor}
            model (mkFVar h.fvarId) front (← mkEqRefl take) 0
    unless (← getGoals).isEmpty do throwError "unclosed scalar validation goal") fun err =>
      throwError "achates_tv: {methodId}: {err.toMessageData}"


elab "achates_tv_forward_target " document:term:max record:term:max model:term:max route:str : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let doc ← Elab.Term.elabTermEnsuringType document (mkConst ``Sem.Ir.Doc)
    let record ← Elab.Term.elabTermEnsuringType record (mkConst ``Sem.Ir.MethodRecord)
    let model ← Elab.Term.elabTerm model none
    Elab.Term.synthesizeSyntheticMVarsNoPostponing
    let doc ← instantiateMVars doc
    let record ← reduce (← instantiateMVars record)
    let model ← instantiateMVars model
    unless record.isAppOfArity ``Sem.Ir.MethodRecord.lifted 1 do
      throwError "tv.forward.method"
    let method := record.appArg!
    let id ← reduce (← mkAppM ``Sem.Ir.Method.id #[method])
    let .lit (.strVal name) := id | throwError "tv.forward.id"
    match route.getString with
    | "scalar" =>
      let type ← whnf (← inferType model)
      let model := if type.isForall && type.bindingDomain!.isConstOf ``Unit
        then mkApp model (mkConst ``Unit.unit) else model
      Walk.prepareForwardTarget doc id method model
    | "reference" =>
      let row ← PreparedMetadata.get doc name
      ReferenceWalk.prepareForwardTarget doc model {id, method, writes := row.writes, words := row.words}
    | _ => throwError "tv.forward.route"

/-- Precompute an eligible marker's relational certificate under this command's
own default heartbeat budget. The scalar path deliberately adds nothing. -/
elab "achates_tv_helper " docSyntax:term:max idSyntax:str fnSyntax:term : command =>
  Elab.Command.liftTermElabM <| Elab.Term.withoutErrToSorry do
    let id := idSyntax.getString
    tryCatchRuntimeEx (do
      let doc ← Elab.Term.elabTermEnsuringType docSyntax (mkConst ``Sem.Ir.Doc)
      let fn ← Elab.Term.elabTerm fnSyntax none
      Elab.Term.synthesizeSyntheticMVarsNoPostponing
      let doc ← instantiateMVars doc
      let fn ← instantiateMVars fn
      let metadata ← ReferenceCall.helperMetadata doc id
      let target := mkStrLit id
      let selected ← MethodLookup.value doc target
      unless selected.isAppOfArity ``Option.some 2 do throwError "method not found"
      let record ← withTransparency .all <| whnf selected.appArg!
      unless record.isAppOfArity ``Sem.Ir.MethodRecord.lifted 1 do throwError "method refused"
      let method := record.appArg!
      if ← ReferenceCall.needsHeap doc method then
        let selectedProof ← MethodLookup.proof doc target
        let table ← ReferenceScalarCall.methodTable doc
        let memo ← IO.mkRef {}
        withLetDecl `tv_reference_lookup (← inferType selectedProof) selectedProof fun selected => do
          let dummy ← mkFreshExprMVar (mkConst ``True)
          discard <| Elab.Tactic.run dummy.mvarId! do
            let (type,_) ← ReferenceCall.universal (ReferenceWalk.proveCallee table)
              doc target method fn metadata.writes metadata.words selected {memo := some memo}
            unless ← ReferenceCall.recorded type do throwError "certificate was not recorded closed"
            setGoals [])
      (fun err => throwError "achates_tv_helper: {id}: {err.toMessageData}")

end AchatesProof.Tv
