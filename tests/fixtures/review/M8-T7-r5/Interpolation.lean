import Lean
open Lean Elab Tactic
def probe : String := s!"{let s := "x"; (by
  run_tac Lean.logInfo "M8_T7_R5_INTERPOLATION_EXECUTED"
  exact s : String)}"
