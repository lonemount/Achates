import AchatesProof.Tv.Walk

namespace AchatesProof.Tv
open Lean Meta Elab Command Term

/-- Check both typed-body simulations in the kernel. This command is used by
the stage measurements before enabling a construct in the emitter's table. -/
elab "check_tv_body " doc:ident id:str model:ident : command => do
  let start ← IO.monoNanosNow
  let methodId := id.getString
  let (name, type, proof) ← liftTermElabM <| Lean.Elab.Term.withoutErrToSorry do
    let doc ← elabTerm doc (some (mkConst ``Sem.Ir.Doc))
    let model ← elabTerm model none
    synthesizeSyntheticMVarsNoPostponing
    let doc ← instantiateMVars doc
    let model ← instantiateMVars model
    tryCatchRuntimeEx (do
      let selected ← withTransparency .all <| whnf (← mkAppM ``Sem.findMethod #[doc,mkStrLit methodId])
      unless selected.isAppOfArity ``Option.some 2 do throwError "method not found"
      let record ← withTransparency .all <| whnf selected.appArg!
      unless record.isAppOfArity ``Sem.Ir.MethodRecord.lifted 1 do throwError "method refused"
      let proof ← withLetDecl `tvMethod (mkConst ``Sem.Ir.Method) record.appArg! fun m => do
        mkLetFVars #[m] (← Walk.buildTyped doc m model)
      let name := model.getAppFn.constName! ++ `tvBody
      return (name, ← inferType proof, proof)) fun err =>
        throwError "achates_tv: {methodId}: {err.toMessageData}"
  liftCoreM <| addAndCompile (.thmDecl { name, levelParams := [], type, value := proof })
  let finish ← IO.monoNanosNow
  logInfo m!"tv-body-cost: {methodId} {(finish-start).toFloat / 1000000000.0}"

end AchatesProof.Tv
