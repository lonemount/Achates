import AchatesProof
import TvTimer
import Ir
import Funs

set_option maxRecDepth 16384
set_option Elab.async false

set_option Elab.async false

-- Translation validation, stage 4 (design m12-t1 sections 7 and 9).
-- Each record has a Lean string method id, sorted construct kinds, and coverage.

set_option profiler true
set_option trace.Kernel true
set_option trace.profiler true
set_option trace.profiler.threshold 100
set_option profiler.threshold 50
-- tv-method: "rv.Ctl#rdK(I)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.local,place.static,stmt.assign,stmt.return,type.I
-- tv-covered: yes
tv_cost 2 in
theorem rv.Ctl.rdK.tv : _root_.Sem.tv _root_.Ir.doc "rv.Ctl#rdK(I)I" _root_.rv.Ctl.rdK [] [.clinitOk, .extractedConstants, .noStackOverflow, .noOom] := by
  achates_tv

run_cmd Lean.Elab.Command.liftTermElabM do
  for kind in ["_proof_", "_tv_data_"] do
    for i in [:30] do
      let name := Lean.Name.mkSimple "rv" |>.str "Ctl" |>.str "rdK" |>.str "tv" |>.str (kind ++ toString i)
      if let some ci := (← Lean.getEnv).find? name then
        let type := ci.type
        let lhs := if type.isAppOfArity ``Eq 3 then type.getAppArgs[1]! else type
        let printed ← Lean.Meta.ppExpr lhs
        Lean.logInfo m!"AUXTYPE {name}: {(printed.pretty.take 600).toString}"
