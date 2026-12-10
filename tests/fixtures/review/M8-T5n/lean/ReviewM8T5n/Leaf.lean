import AchatesProof

/-! M8-T5n review: `Scan.judge` reads every identifier leaf against `nativeReductionNames`, at every depth, by whole
name component. Each plant is a string given to `scanSource` (nothing of it is elaborated) or a hand-built tree given to
`judge`; each must be refused at the identifier, with `list = nativeReductionNames`, `subject` the identifier's parsed
name, and the identifier's own line and column, and its line must read `<file>:<line>:<col>: <identifier> in
nativeReductionNames (the component <c>)`, `<c>` the first of the identifier's components among the four (M8-T5q;
decision "M8-T5b", round 8, item 79). The controls (a component that merely contains a word, a string, a doc comment, a
single escaped component that Lean does not resolve) are admitted. Builds with no message. -/

namespace ReviewM8T5n.Leaf
open Lean Elab Command AchatesProof.Scan

private def scan (source : String) : CommandElabM Result := do
  liftIO <| scanSource (← getEnv) "Leaf.lean" ("import AchatesProof\n" ++ source)

private def desc (r : Result) : String := s!"{r.refusals.map toString}"

/-- The four, written here, not read from the library. -/
private def four : List String := ["reduceBool", "reduceNat", "ofReduceBool", "ofReduceNat"]

/-- The line of a deny-list refusal (M8-T5q): the identifier, then the first of its components among the four. The
identifiers here have no escaped component, so the components are the words between dots. -/
private def deniedLine (pos name : String) : String :=
  s!"{pos}: {name} in nativeReductionNames (the component {((name.splitOn ".").find? four.contains).getD "?"})"

/-- Refused at the identifier `name`, at `line`:`column` of the file (the header is line 1). -/
private def native (source : String) (name : String) (line column : Nat) : CommandElabM Unit := do
  let r ← scan source
  unless r.refusals.any (fun x => x.list == "nativeReductionNames" && x.subject == name && x.line == line && x.column == column
      && toString x == deniedLine s!"Leaf.lean:{line}:{column}" name) do
    throwError "not refused at the identifier {name} ({line}:{column}) with the line {deniedLine s!"Leaf.lean:{line}:{column}" name}: {desc r}"

private def clean (source : String) : CommandElabM Unit := do
  let r ← scan source
  unless r.refusals.isEmpty do throwError "refused: {desc r}"

-- terms: dot identifier, field access, projection, named argument, structure field, binder, match arm, explicit, universe
#guard_msgs in
run_cmd do
  native "def t : Bool → Bool := .reduceBool" "reduceBool" 2 24
  native "def t (x : Bool) := x.ofReduceBool" "x.ofReduceBool" 2 20
  native "def t (x : Bool) := (x).ofReduceBool" "ofReduceBool" 2 24
  native "def t (x : Bool) := x |>.ofReduceNat" "ofReduceNat" 2 25
  native "def t := f (ofReduceBool := 1)" "ofReduceBool" 2 12
  native "def t : S := { ofReduceBool := 1 }" "ofReduceBool" 2 15
  native "def t := fun reduceNat => reduceNat" "reduceNat" 2 13
  native "def t (b : Bool) : Bool := match b with | true => Lean.reduceBool b | false => b" "Lean.reduceBool" 2 50
  native "def t := @Lean.reduceBool" "Lean.reduceBool" 2 10
  native "def t := Lean.reduceBool.{0}" "Lean.reduceBool" 2 9
  native "def t := ``Lean.reduceNat" "Lean.reduceNat" 2 11
  native "def t := Lean.reduceBool.1" "Lean.reduceBool" 2 9
  native "def t := ?reduceBool" "reduceBool" 2 10
  native "def t := if true then (fun _ => ⟨Lean.ofReduceNat 1 1 rfl⟩) () else 0" "Lean.ofReduceNat" 2 33

-- declarations, local definitions, scopes, options, the library's own commands
#guard_msgs in
run_cmd do
  native "def ofReduceBool := 1" "ofReduceBool" 2 4
  native "def t := u where u := Lean.reduceNat 1" "Lean.reduceNat" 2 22
  native "def t := let rec u := Lean.reduceNat 1; u" "Lean.reduceNat" 2 22
  native "namespace Lean\ndef t := reduceBool true\nend Lean" "reduceBool" 3 9
  native "namespace Lean.reduceBool\nend Lean.reduceBool" "Lean.reduceBool" 2 10
  native "namespace A\nend A\nsection reduceNat\nend reduceNat" "reduceNat" 4 8
  native "open Lean (reduceBool)" "reduceBool" 2 11
  native "open Lean hiding reduceBool" "reduceBool" 2 17
  native "set_option reduceBool true" "reduceBool" 2 11
  native "achates_theorem exnFree t (x : JInt) where (pre := fun _ => True) (model := _root_.Lean.reduceBool) := by\n  exact ⟨0#32, rfl⟩" "_root_.Lean.reduceBool" 2 76
  native "achates_witness exnFree t Lean.ofReduceNat" "Lean.ofReduceNat" 2 26

-- tactics, at depth, under `open … in` twice, and below refused parents
#guard_msgs in
run_cmd do
  native "achates_theorem exnFree t (x : JInt) where (pre := fun _ => True) (model := _root_.tricky.X.f) := by\n  first | rfl | exact (Lean.ofReduceBool true true rfl ▸ ⟨0#32, rfl⟩)" "Lean.ofReduceBool" 3 23
  native "theorem t : True := by unfold Lean.reduceBool; trivial" "Lean.reduceBool" 2 30
  native "theorem t : True := by simp only [Lean.reduceBool]" "Lean.reduceBool" 2 34
  native "theorem t : True := by rw [Lean.reduceNat.eq_def]; trivial" "Lean.reduceNat.eq_def" 2 27
  native "open Lean in\nopen Lean in\ntheorem t : True := by\n  have := ofReduceNat 1 1 rfl\n  trivial" "ofReduceNat" 5 10
  native "#eval Lean.reduceBool true" "Lean.reduceBool" 2 6

-- hand-built trees: an identifier in the second alternative of `choice`, below a refused parent, with macro scopes,
-- with a numeric component, and an identifier whose raw text is innocent but whose parsed name is not
#guard_msgs in
run_cmd do
  let refusedAt (stx : Syntax) (name : String) : CommandElabM Unit := do
    unless (judge stx).any (fun r => r.list == "nativeReductionNames" && r.subject == name &&
        toString r == deniedLine ":0:0" name) do
      throwError "judge missed {name}: {(judge stx).map toString}"
  refusedAt (mkNode choiceKind #[mkIdent `x, mkIdent `Lean.ofReduceBool]) "Lean.ofReduceBool"
  refusedAt (mkNode choiceKind #[mkIdent `x,
    mkNode ``Parser.Term.paren #[mkNode "Lean.Parser.Term.sorry".toName #[mkIdent `Lean.reduceNat]]]) "Lean.reduceNat"
  refusedAt (mkIdent (Name.mkNum `Lean.reduceBool 3)) (Name.mkNum `Lean.reduceBool 3).toString
  let hyg := addMacroScope `Review `Lean.ofReduceNat 7
  refusedAt (mkIdent hyg) hyg.toString
  refusedAt (Syntax.ident .none "x".toRawSubstring `Lean.reduceBool []) "Lean.reduceBool"

-- controls: the word inside a longer component, a primed component, a string, a doc comment, a single escaped component
#guard_msgs in
run_cmd do
  clean "def reduceBoolX := 1\ndef xreduceNat := 2\ndef ofReduceNat' := 3\ndef reduceBool_lemma := 4"
  clean "def t := \"Lean.ofReduceBool\""
  clean "/-- `Lean.reduceBool` and `Lean.ofReduceNat` -/\ndef t := 1"
  clean "def t := «Lean.reduceBool»"

-- … and Lean does not resolve that single component to the constant
/-- error: Unknown identifier `«Lean.reduceBool»` -/
#guard_msgs in
#check «Lean.reduceBool»

end ReviewM8T5n.Leaf
