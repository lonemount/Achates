import AchatesProof.TemplateChecks
import AchatesProof.TemplateWitnessChecks

/-! Check the statement checker's public interface after a module import.
In particular, an `example` would leave no imported witness to enumerate. -/

open Lean Elab Command

run_cmd do
  let env ← getEnv
  let expected := #[
    (`AchatesProof.TemplateChecks.identity_exn, "exnFree", 1),
    (`AchatesProof.TemplateChecks.identity_correct, "funCorrect", 1),
    (`AchatesProof.TemplateChecks.identity_equiv, "equivModel", 1),
    (`AchatesProof.TemplateChecks.identity_inv, "loopInv", 1),
    (`AchatesProof.TemplateChecks.zero_exn, "exnFree", 1),
    (`AchatesProof.TemplateChecks.r_parameter, "exnFree", 1),
    (`AchatesProof.TemplateChecks.r_invariant, "loopInv", 1),
    (`AchatesProof.TemplateWitnessChecks.array_exn, "exnFree", 3),
    (`AchatesProof.TemplateWitnessChecks.array_correct, "funCorrect", 1),
    (`AchatesProof.TemplateWitnessChecks.array_equiv, "equivModel", 1),
    (`AchatesProof.TemplateWitnessChecks.array_inv, "loopInv", 1),
    (`AchatesProof.TemplateWitnessChecks.byte_array_exn, "exnFree", 1),
    (`AchatesProof.TemplateWitnessChecks.misleading_exn, "exnFree", 1)]
  let witnesses := env.constants.fold (init := #[]) fun acc name _ =>
    match AchatesProof.witnessOf? env name with
    | some target => acc.push (name, target)
    | none => acc
  for (target, kind, count) in expected do
    unless AchatesProof.templateOf? env target ==
        (AchatesProof.Templates.fingerprints.lookup kind).map (kind, ·) do
      throwError "imported template metadata differs: {target}"
    let model := if target == `AchatesProof.TemplateChecks.zero_exn then `AchatesProof.Models.zero
      else if target == `AchatesProof.TemplateWitnessChecks.byte_array_exn then `AchatesProof.Models.byteArray
      else if target.getPrefix == `AchatesProof.TemplateChecks ||
          target == `AchatesProof.TemplateWitnessChecks.misleading_exn then `AchatesProof.Models.h
      else `AchatesProof.Models.array
    unless AchatesProof.modelOf? env target == some model do
      throwError "imported model metadata differs: {target}"
    let found := witnesses.filter (·.2 == target)
    unless found.size == count do
      throwError "expected {count} imported witnesses for {target}, got {found.size}"
    for (name, _) in found do
      if name.isInternalDetail then throwError "checker would skip witness {name}"
      let some (.thmInfo info) := env.find? name
        | throwError "witness is not a theorem: {name}"
      if info.value.hasSorry then throwError "failed witness declaration persisted: {name}"
  unless (AchatesProof.templateOf? env `AchatesProof.TemplateWitnessChecks.namedArray).isNone &&
      (AchatesProof.witnessOf? env `AchatesProof.TemplateWitnessChecks.namedArray).isNone &&
      (AchatesProof.templateOf? env `noSuchDeclaration).isNone &&
      (AchatesProof.modelOf? env `AchatesProof.TemplateWitnessChecks.namedArray).isNone &&
      (AchatesProof.modelOf? env `noSuchDeclaration).isNone &&
      (AchatesProof.witnessOf? env `noSuchDeclaration).isNone do
    throwError "untagged or missing declarations have metadata"
