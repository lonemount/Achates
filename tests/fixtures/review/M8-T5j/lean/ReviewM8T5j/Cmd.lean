import Lean

/- The set's one helper command (not judged). `#review_refused "<prefix>" in <command>` elaborates the command, requires
that it fail and that its first error's text start with the prefix, then restores the whole command state (environment,
messages), so a refused command leaves nothing behind for later commands. Warnings are ignored. -/
open Lean Elab Command

syntax (name := reviewRefused) "#review_refused " str " in " command : command

@[command_elab reviewRefused] def elabReviewRefused : CommandElab := fun stx => do
  let some pfx := stx[1].isStrLit? | throwUnsupportedSyntax
  let saved ← get
  modify fun s => { s with messages := {} }
  let mut errs : Array String := #[]
  try elabCommand stx[3]
  catch ex => errs := errs.push (← ex.toMessageData.toString)
  for m in (← get).messages.toList do
    if m.severity == .error then errs := errs.push (← m.data.toString)
  set saved
  match errs[0]? with
  | none => throwError "review: the command was not refused (wanted: {pfx})"
  | some e => unless pfx.isPrefixOf e do throwError "review: refused with another message:\n{e}\nwanted the prefix:\n{pfx}"

/- `#review_no_capture <decl> like <reference> in <command>`: the command either fails, with no declaration `<decl>` left
(the state is restored), or declares `<decl>` with a type alpha-equivalent (`Expr.eqv`, binder names ignored) to the
type of `<reference>`. Used where what must hold is that no binder is captured, whichever way the command reaches it. -/
syntax (name := reviewNoCapture) "#review_no_capture " ident " like " ident " in " command : command

@[command_elab reviewNoCapture] def elabReviewNoCapture : CommandElab := fun stx => do
  let saved ← get
  let declName := stx[1].getId
  let refName ← liftCoreM <| realizeGlobalConstNoOverload stx[3]
  let refused ← try elabCommand stx[5]; pure (← get).messages.hasErrors
    catch _ => pure true
  if refused then
    set saved
    return
  let ns ← getCurrNamespace
  let some info := (← getEnv).find? (ns ++ declName) | throwError "review: no declaration {ns ++ declName}"
  let refType := (← getConstInfo refName).type
  unless info.type.eqv refType do
    throwError "review: {ns ++ declName} captures a binder:\n{info.type}\nnot like\n{refType}"
