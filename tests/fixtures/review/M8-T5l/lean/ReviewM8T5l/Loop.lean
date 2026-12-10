import AchatesProof.Scan

/-! M8-T5l review: `Scan.scanSource` and `Scan.judge`. Refusals carry the file, line and column (characters);
an option is judged by its whole name at its identifier; a refused node's refused children are named too; the parse
of `open … in` and of a namespace's scoped syntax is Lean's own; scope-command errors refuse, each once; `structure`
and `inductive` are admitted bare, never with a deriving clause; the existential kind is the pinned spelling; a
`choice` node's every alternative is read to the leaves. Builds with no message. -/

namespace ReviewM8T5l.Loop
open Lean Elab Command AchatesProof.Scan

private def scan (source : String) : CommandElabM Result := do
  liftIO <| scanSource (← getEnv) "Review.lean" ("import AchatesProof\n" ++ source)

private def desc (r : Result) : String := s!"{r.refusals.map toString}"

private def expect (source : String) (p : Refusal → Bool) (what : String) : CommandElabM Unit := do
  let r ← scan source
  unless r.refusals.any p do throwError "{what}: {desc r}"

private def clean (source : String) : CommandElabM Unit := do
  let r ← scan source
  unless r.refusals.isEmpty do throwError "refused: {desc r}"

-- positions: line from the file's first line, column in characters after multi-byte text
#guard_msgs in
run_cmd do
  expect "def x : Prop := ∃ n, (n : Nat) = n\n#check Nat\n"
    (fun r => r.subject == "Lean.Parser.Command.check" && r.file.toString == "Review.lean" && r.line == 3 && r.column == 0) "check position"
  expect "def ℓ : ∀ n : Nat, n = n := fun n => (sorry)\n"
    (fun r => r.subject == "Lean.Parser.Term.sorry" && r.line == 2 && r.column == 38) "nested position"

-- the option is judged at its identifier, by its whole name
#guard_msgs in
run_cmd do
  expect "set_option maxHeartbeats 1 in\ndef a := 1\n"
    (fun r => r.subject == "maxHeartbeats" && r.list == "admittedOptions" && r.line == 2 && r.column == 11) "option position"
  expect "set_option linter.unusedVariables.funArgs false\n"
    (fun r => r.subject == "linter.unusedVariables.funArgs" && r.list == "admittedOptions") "option suffix"
  expect "set_option linter false\n" (fun r => r.subject == "linter" && r.list == "admittedOptions") "option prefix"
  clean "set_option maxRecDepth 16384 in\ndef a := 1\n"

-- a refused node and its refused children are each named
#guard_msgs in
run_cmd do
  let r ← scan "#check (sorry : Nat)\n"
  unless r.refusals.any (·.subject == "Lean.Parser.Command.check") &&
      r.refusals.any (·.subject == "Lean.Parser.Term.sorry") do throwError "children: {desc r}"

-- open … in: the body is judged; Lean's own `in` parser (`withOpen`) activates the
-- opened namespace's scoped syntax for the body, so the scan reads the notation as Lean does
#guard_msgs in
run_cmd do
  expect "open AchatesProof in\n#check Nat\n" (·.subject == "Lean.Parser.Command.check") "in body"
  expect "open Lean.Order in\ndef x := ⊥\n" (fun r => r.subject == "Lean.Order.«term⊥»" && r.line == 3) "in body parsed as Lean"

-- namespace entry activates the namespace's scoped syntax for the next command (as Lean)
#guard_msgs in
run_cmd do
  expect "namespace Lean.Order\ndef x := ⊥\nend Lean.Order\n" (·.subject == "Lean.Order.«term⊥»") "namespace scoped"

-- scope errors refuse: mismatched end, unknown namespace in open
#guard_msgs in
run_cmd do
  expect "namespace A\nend B\n" (fun r => r.list == "Lean parser/scope" && r.line == 3) "end mismatch"
  expect "open ReviewNoSuchNamespace\n" (fun r => r.list == "Lean parser/scope" && r.line == 2) "unknown open"

-- structure and inductive admitted bare; a deriving clause refused
#guard_msgs in
run_cmd do
  clean "structure S where\n  n : Nat\n  b : Bool\n"
  clean "inductive I where\n  | a\n  | b (n : Nat)\n"
  let r ← scan "structure S where\n  n : Nat\nderiving Repr\n"
  if r.refusals.isEmpty then throwError "structure deriving admitted"
  let r ← scan "inductive I where\n  | a\nderiving DecidableEq\n"
  if r.refusals.isEmpty then throwError "inductive deriving admitted"

-- the pinned existential spelling, and not the design's
#guard_msgs in
run_cmd do
  let r ← scan "def x : Prop := ∃ n : Nat, n = n\n"
  unless r.refusals.isEmpty && r.kinds.contains `«term∃_,_» && !r.kinds.contains `«term∃_, _» do
    throwError "existential kinds {r.kinds}"

-- choice: a refused grandchild under an admitted alternative is found
#guard_msgs in
run_cmd do
  let deep := mkNode ``Parser.Term.paren #[mkNode ``Parser.Term.app #[mkNode "Lean.Parser.Term.sorry".toName #[], mkNullNode]]
  let stx := mkNode choiceKind #[mkIdent `x, deep]
  unless (judge stx).any (·.subject == "Lean.Parser.Term.sorry") do throwError "grandchild skipped"
  let wrapped := mkNode `Lean.Parser.Command.check #[mkNode choiceKind #[mkIdent `x, mkIdent `y]]
  unless (judge wrapped).any (·.subject == "Lean.Parser.Command.check") do throwError "parent skipped"

-- two scope errors: each refused once, at its own line (no message carried into later commands)
#guard_msgs in
run_cmd do
  let r ← scan "open ReviewNoA\nnamespace N\nend N\nopen ReviewNoB\nnamespace M\n"
  unless r.refusals.size == 2 && r.refusals.any (·.line == 2) && r.refusals.any (·.line == 5) do
    throwError "scope errors: {desc r}"

end ReviewM8T5l.Loop
