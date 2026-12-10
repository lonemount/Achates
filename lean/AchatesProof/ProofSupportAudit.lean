import AchatesProof
import AchatesProof.StepShapes
import AchatesProof.TemplateChecks
import AchatesProof.TemplateWitnessChecks
import AchatesProof.RegistryChecks

/-! Audit every theorem in the M8 proof-support modules, including generated
operation specs. Native bit-vector dependencies are allowed only in the
bit-level demonstration; all other theorems use standard logical assumptions.
Each theorem also gets the ordinary `#print axioms` output. -/

namespace AchatesProof.ProofSupportAudit
open Lean Meta Elab Command

/-- v4.34.1's `nativeEqTrue` creates theorem-local dependencies with this
exact name shape (M8's carried D1 finding). -/
def isBVDependency (theoremName dependency : Name) : Bool :=
  match dependency with
  | .str (.str (.str owner "_native") "bv_decide") tail =>
    owner == theoremName && match tail.splitOn "_" with
      | ["ax", a, b] => !a.isEmpty && !b.isEmpty &&
        a.toList.all Char.isDigit && b.toList.all Char.isDigit
      | _ => false
  | _ => false

run_cmd do
  let env ← getEnv
  let modules := #[`AchatesProof.Spec, `AchatesProof.SpecAttr, `AchatesProof.Step,
    `AchatesProof.OperationSpecs, `AchatesProof.CommonSpecs, `AchatesProof.BV,
    `AchatesProof.Templates, `AchatesProof.StepShapes, `AchatesProof.TemplateChecks,
    `AchatesProof.TemplateWitnessChecks, `AchatesProof.RegistryChecks]
  let names := (env.constants.fold (init := #[]) fun acc name info =>
    if info.isTheorem && ((env.getModuleIdxFor? name).any fun idx =>
        modules.contains env.header.moduleNames[idx]!) then acc.push name else acc).qsort Name.lt
  let mut native : Nat := 0
  for name in names do
    let axs ← liftTermElabM <| collectAxioms name
    for ax in axs do
      unless [``propext, ``Classical.choice, ``Quot.sound].contains ax do
        unless [``StepShapes.bit_identity, ``StepShapes.carry_spec].contains name &&
            (ax == ``Lean.ofReduceBool || isBVDependency name ax) do
          throwError "proof-support audit: {name} depends on unexpected {ax}"
        native := native + 1
    elabCommand (← `(#print axioms $(mkIdent name)))
  unless names.size ≥ 130 do throwError "proof-support audit missed operation specs"
  logInfo m!"proof-support audit: {names.size} theorems checked; {native} native dependency(s), bit-level examples only"

end AchatesProof.ProofSupportAudit
