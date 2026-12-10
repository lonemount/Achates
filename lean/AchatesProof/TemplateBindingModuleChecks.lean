import AchatesProof.TemplateBindingChecks

-- Reuse the statement's namespace: it still belongs to a different module.
namespace AchatesProof.TemplateBindingChecks
open Lean Elab Command Term

achates_witness exnFree otherModule 0#32
achates_witness exnFree «a	b».«statement	name» 0#32
achates_witness exnFree «a
b».«statement
name» 0#32

/-- info: binding module checks: imported targets, local witnesses, quoted names, ordered failures -/
#guard_msgs in
run_cmd liftTermElabM do
  let env ← getEnv
  for target in #[``otherModule, ``«a	b».«statement	name», ``«a
b».«statement
name»] do
    unless Templates.moduleOf env target == `AchatesProof.TemplateBindingChecks do
      throwError "wrong imported statement module"
    let localWitnesses := (witnessesOf env target).filter fun w =>
      Templates.moduleOf env w == env.mainModule
    unless localWitnesses.size == 1 do throwError "expected exactly one local witness"
    let w := localWitnesses[0]!
    expectBindings #[target, w] #[missingWitness target, missingStatement w target]
    expectBindings #[w, target] #[missingStatement w target, missingWitness target]
    -- An imported witness can supply the imported statement; the local one
    -- remains a separate failure even when that statement has a valid pair.
    let importedWitnesses := (witnessesOf env target).filter fun witness =>
      Templates.moduleOf env witness == Templates.moduleOf env target
    for importedWitness in importedWitnesses do
      expectBindings #[target, importedWitness] #[]
      expectBindings #[target, importedWitness, w] #[missingStatement w target]
  logInfo "binding module checks: imported targets, local witnesses, quoted names, ordered failures"

end AchatesProof.TemplateBindingChecks
