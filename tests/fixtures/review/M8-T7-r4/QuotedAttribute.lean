import Lean
open Lean Elab Command

@[«command_elab» Lean.Parser.Command.check]
def reviewMessage : CommandElab := fun _ =>
  logError "M8_T7_R4_QUOTED: registered elaborator ran"

#check Nat
