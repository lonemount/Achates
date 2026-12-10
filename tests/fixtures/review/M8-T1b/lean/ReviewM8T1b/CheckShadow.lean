import ReviewM8T1b.Shadow

/-! Every witness of `ReviewM8T1b.Shadow`, read by `AchatesProof.witnessOf?` (the statement
checker's interface): `rv1b_t` has two (the root one and the one written in the namespace),
`ReviewM8T1b.rv1b_t` none. -/

open Lean Elab Command

run_cmd do
  let env ← getEnv
  let some idx := env.getModuleIdx? `ReviewM8T1b.Shadow | throwError "module not imported"
  let ws := env.constants.fold (init := #[]) fun acc n _ =>
    if env.getModuleIdxFor? n == some idx then
      match AchatesProof.witnessOf? env n with
      | some t => acc.push (n, t)
      | none => acc
    else acc
  let onRoot := ws.filter (·.2 == `rv1b_t)
  let onNs := ws.filter (·.2 == `ReviewM8T1b.rv1b_t)
  unless onNs.isEmpty do
    throwError "F1: the witness checked against rv1b_t's precondition is tagged as a witness of ReviewM8T1b.rv1b_t (precondition False): {onNs.map (·.1)}"
  unless onRoot.size == 2 do
    throwError "F1: expected 2 witnesses of rv1b_t, got {onRoot.size}: {ws}"
