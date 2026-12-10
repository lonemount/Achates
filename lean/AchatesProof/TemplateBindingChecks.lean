import AchatesProof.TemplateWitnessChecks

namespace AchatesProof.TemplateBindingChecks
open Lean Elab Command Term

/-- Test only actual declarations accepted by the public verifier. -/
def expectBindings (verified : Array Name) (expected : Array (Name × String)) : TermElabM Unit := do
  for decl in verified do Templates.verify decl
  let actual := Templates.checkBindings (← getEnv) verified
  unless actual == expected do
    throwError "binding failures differ: expected {repr expected}, got {repr actual}"

def witnessesOf (env : Environment) (statement : Name) : Array Name :=
  env.constants.toList.toArray.filterMap fun (n, _) => do
    let witness ← Templates.witnessAttr.getParam? env n
    if witness.theoremName == statement then some n else none

def missingWitness (statement : Name) : Name × String :=
  (statement,
    s!"theorem {statement} has no witness: no verified declaration of its module carries achates_witness_of {statement}")

def missingStatement (witness statement : Name) : Name × String :=
  (witness, s!"witness {witness} names {statement}, which is no verified statement of its module")

achates_theorem exnFree plain (x : JInt) where
  (pre := fun _ => True) (model := _root_.AchatesProof.Models.h) := by exact ⟨x, rfl⟩
achates_witness exnFree plain 0#32

namespace «a	b»
achates_theorem exnFree «statement	name» (x : JInt) where
  (pre := fun _ => True) (model := _root_.AchatesProof.Models.h) := by exact ⟨x, rfl⟩
achates_witness exnFree «statement	name» 0#32
end «a	b»

namespace «a
b»
achates_theorem exnFree «statement
name» (x : JInt) where
  (pre := fun _ => True) (model := _root_.AchatesProof.Models.h) := by exact ⟨x, rfl⟩
achates_witness exnFree «statement
name» 0#32
end «a
b»

achates_theorem exnFree falsePrecondition (x : JInt) where
  (pre := fun _ => False) (model := _root_.AchatesProof.Models.h) := by exact ⟨x, rfl⟩

-- This statement's only witness is declared in the importing test module.
achates_theorem exnFree otherModule (x : JInt) where
  (pre := fun _ => True) (model := _root_.AchatesProof.Models.h) := by exact ⟨x, rfl⟩

/-- info: binding checks: empty, paired, missing, two witnesses, absent target, quoted names, exact targets -/
#guard_msgs in
run_cmd liftTermElabM do
  let env ← getEnv
  expectBindings #[] #[]
  -- The existing imported statement has multiple witnesses in its own module.
  let statement := ``TemplateWitnessChecks.array_exn
  let witnesses := witnessesOf env statement
  unless witnesses.size ≥ 2 do throwError "expected two imported witnesses"
  unless Templates.moduleOf env statement == `AchatesProof.TemplateWitnessChecks do
    throwError "wrong imported module"
  expectBindings #[statement, witnesses[0]!] #[]
  expectBindings #[statement, witnesses[0]!, witnesses[1]!] #[]
  expectBindings #[statement] #[missingWitness statement]
  expectBindings #[witnesses[0]!] #[missingStatement witnesses[0]! statement]
  -- Plain and quoted spellings follow the same entire decision matrix.
  for target in #[``plain, ``«a	b».«statement	name», ``«a
b».«statement
name»] do
    unless Templates.moduleOf env target == env.mainModule do
      throwError "wrong local module"
    let ws := witnessesOf env target
    unless ws.size == 1 do throwError "expected exactly one local witness"
    let w := ws[0]!
    expectBindings #[target, w] #[]
    expectBindings #[w, target] #[]
    expectBindings #[target] #[missingWitness target]
    expectBindings #[w] #[missingStatement w target]
    -- A witness of another statement cannot satisfy this false precondition.
    expectBindings #[``falsePrecondition, w]
      #[missingWitness ``falsePrecondition, missingStatement w target]
    expectBindings #[w, ``falsePrecondition]
      #[missingStatement w target, missingWitness ``falsePrecondition]
  expectBindings #[``otherModule] #[missingWitness ``otherModule]
  logInfo "binding checks: empty, paired, missing, two witnesses, absent target, quoted names, exact targets"

end AchatesProof.TemplateBindingChecks
