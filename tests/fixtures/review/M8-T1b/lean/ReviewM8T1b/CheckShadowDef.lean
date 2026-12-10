import ReviewM8T1b.ShadowDef

open Lean Elab Command

run_cmd do
  let env ← getEnv
  let some idx := env.getModuleIdx? `ReviewM8T1b.ShadowDef | throwError "module not imported"
  let ws := env.constants.fold (init := #[]) fun acc n _ =>
    if env.getModuleIdxFor? n == some idx then
      match AchatesProof.witnessOf? env n with
      | some t => acc.push (n, t)
      | none => acc
    else acc
  unless ws.map (·.2) == #[`rv1b_d] do
    throwError "F1 (b): expected one witness of rv1b_d, got {ws}"
