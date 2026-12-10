import ReviewM8T5u.A
open Lean Elab Command Term

/-! M8-T5u review: a second module. Its witnesses of `ReviewM8T5u.A`'s statements are declared in the statement's
namespace: the namespace is not the module. -/
namespace ReviewM8T5u.A
achates_witness exnFree onlyB 0#32
achates_witness exnFree s 1#32
end ReviewM8T5u.A

namespace ReviewM8T5u.B
achates_theorem exnFree t (x : JInt) where
  (pre := fun _ => True) (model := _root_.ReviewM8T5u.Models.h) := by exact ⟨x, rfl⟩
achates_witness exnFree t 0#32

/-- The witnesses of `stmt` declared in this module, by the witness tag. -/
def localWitnesses (env : Environment) (stmt : Name) : Array Name :=
  env.constants.toList.toArray.filterMap fun (n, _) => do
    let w ← AchatesProof.Templates.witnessAttr.getParam? env n
    if w.theoremName == stmt && (env.getModuleIdxFor? n).isNone then some n else none

-- While this module is elaborated, its own declarations have no module index: `moduleOf` gives the main module.
/-- info: review B: local -/
#guard_msgs in
run_cmd liftTermElabM do
  let env ← getEnv
  let s := ``ReviewM8T5u.A.s
  let t := ``ReviewM8T5u.B.t
  let onlyB := ``ReviewM8T5u.A.onlyB
  let #[ws] := localWitnesses env s | throwError "want one local witness of s"
  let #[wt] := localWitnesses env t | throwError "want one local witness of t"
  let #[wo] := localWitnesses env onlyB | throwError "want one local witness of onlyB"
  unless env.mainModule == `ReviewM8T5u.B && AchatesProof.Templates.moduleOf env ws == env.mainModule &&
      AchatesProof.Templates.moduleOf env t == env.mainModule && AchatesProof.Templates.moduleOf env s == `ReviewM8T5u.A do
    throwError "moduleOf while elaborating"
  for d in #[s, t, onlyB, ws, wt, wo] do AchatesProof.Templates.verify d
  let noWitness (d : Name) := (d, "theorem " ++ d.toString ++ " has no witness: no verified declaration of its module carries achates_witness_of " ++ d.toString)
  let noStatement (w d : Name) := (w, "witness " ++ w.toString ++ " names " ++ d.toString ++ ", which is no verified statement of its module")
  let check (l : Array Name) (want : Array (Name × String)) : TermElabM Unit := do
    let got := AchatesProof.Templates.checkBindings env l
    unless got == want do throwError "{l}: want {repr want}, got {repr got}"
  check #[t, wt] #[]
  check #[s, ws] #[noWitness s, noStatement ws s]
  check #[wo, onlyB, wt, t, ws] #[noStatement wo onlyB, noWitness onlyB, noStatement ws s]
  logInfo "review B: local"

end ReviewM8T5u.B
