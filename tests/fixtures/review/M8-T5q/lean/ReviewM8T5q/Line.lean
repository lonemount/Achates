import AchatesProof

/-! M8-T5q review: a refusal names the list and the relation that refused (decision "M8-T5b", round 8, item 79).

* the deny list: `<file>:<line>:<col>: <identifier> in nativeReductionNames (the component <c>)`, where `<identifier>` is
  the parsed name as Lean prints it and `<c>` the first whole component of it, left to right, that is one of the four;
* the three allow-lists: `<subject> outside <list>`, unchanged; the parser/scope and import-closure lines, unchanged.

Every line is compared whole. Nothing of a source is elaborated (`scanSource` parses it; only scope commands run).
(1) one file holding every relation, (2) every name of up to three components over the four and three other words,
spelled plain and quoted, (3) hand-built trees given to `judge`, (4) the import closure, read from memory, (5) parse
and scope errors. The four are written here, not read from the library. Builds with no message. -/

namespace ReviewM8T5q.Line
open Lean Elab Command AchatesProof.Scan

private def four : List Name := [`reduceBool, `reduceNat, `ofReduceBool, `ofReduceNat]

private def scan (file source : String) : CommandElabM (List String) := do
  let r ← liftIO <| scanSource (← getEnv) file source
  return r.refusals.toList.map toString

private def expect (what : String) (got want : List String) : CommandElabM Unit := do
  unless got == want do
    throwError "{what}: the lines differ\n got: {got}\nwant: {want}"

/-- The deny-list line, built from the rule: the identifier as Lean prints the parsed name, then the first of its
components that is one of the four. -/
private def denied (pos : String) (n : Name) : Option String :=
  (n.components.find? four.contains).map fun c => s!"{pos}: {n} in nativeReductionNames (the component {c})"

-- (1) one file: each relation at its identifier's own line and column. Several components of the four in one name (the
-- first reported, wherever it stands), a component Lean must escape, a column after letters of two bytes (a column
-- counts characters), an identifier below a refused command and the same identifier refused by two lists, a declared
-- name, the library's witness command, `open … in`; controls: a dotted single component, words that contain one of
-- the four.
#guard_msgs in
run_cmd do
  let got ← scan "Line.lean" <| String.intercalate "\n" [
    "import AchatesProof",
    "def a := Lean.ofReduceBool",
    "def b := reduceNat.ofReduceBool",
    "def c := Lean.ofReduceNat.reduceBool.reduceNat",
    "def d := x.y.reduceBool",
    "def e := Lean.«reduce Bool».reduceBool",
    "def f := Lean.«reduceBool.x»",
    "#eval Lean.reduceBool true",
    "set_option reduceBool true",
    "def α := Lean.reduceNat 0",
    "def g := «ofReduceNat».«x y»",
    "set_option maxHeartbeats 1 in",
    "def h := 1",
    "open Lean in",
    "def i := reduceBool",
    "def j := Lean.«reduceBool»",
    "def k := reduceBoolX.xreduceNat.ofReduceNat'",
    "achates_witness exnFree t Lean.ofReduceNat",
    "def Foo.ofReduceNat := 1",
    "def «β γ» := (Lean.reduceNat 0, \"α\")"]
  expect "one file" got [
    "Line.lean:2:9: Lean.ofReduceBool in nativeReductionNames (the component ofReduceBool)",
    "Line.lean:3:9: reduceNat.ofReduceBool in nativeReductionNames (the component reduceNat)",
    "Line.lean:4:9: Lean.ofReduceNat.reduceBool.reduceNat in nativeReductionNames (the component ofReduceNat)",
    "Line.lean:5:9: x.y.reduceBool in nativeReductionNames (the component reduceBool)",
    "Line.lean:6:9: Lean.«reduce Bool».reduceBool in nativeReductionNames (the component reduceBool)",
    "Line.lean:8:0: Lean.Parser.Command.eval outside admittedKinds",
    "Line.lean:8:6: Lean.reduceBool in nativeReductionNames (the component reduceBool)",
    "Line.lean:9:11: reduceBool outside admittedOptions",
    "Line.lean:9:11: reduceBool in nativeReductionNames (the component reduceBool)",
    "Line.lean:10:9: Lean.reduceNat in nativeReductionNames (the component reduceNat)",
    "Line.lean:11:9: ofReduceNat.«x y» in nativeReductionNames (the component ofReduceNat)",
    "Line.lean:12:11: maxHeartbeats outside admittedOptions",
    "Line.lean:15:9: reduceBool in nativeReductionNames (the component reduceBool)",
    "Line.lean:16:9: Lean.reduceBool in nativeReductionNames (the component reduceBool)",
    "Line.lean:18:26: Lean.ofReduceNat in nativeReductionNames (the component ofReduceNat)",
    "Line.lean:19:4: Foo.ofReduceNat in nativeReductionNames (the component ofReduceNat)",
    "Line.lean:20:14: Lean.reduceNat in nativeReductionNames (the component reduceNat)"]

-- (2) every name of one to three components over the four and `Lean`, `x`, `_root_` (plain), and over the four, `Lean`,
-- `x y` and `reduceBool.x` (each component quoted): refused by exactly the rule's line when any component is one of the
-- four, admitted otherwise. The expected line is built from the components, never from what the scan returned.
#guard_msgs in
run_cmd do
  let words (ws : List String) : List (List String) :=
    (ws.map ([·])) ++ (ws.flatMap fun a => ws.map ([a, ·])) ++ (ws.flatMap fun a => ws.flatMap fun b => ws.map ([a, b, ·]))
  let plain := (words ["reduceBool", "reduceNat", "ofReduceBool", "ofReduceNat", "Lean", "x", "_root_"]).filter
    fun cs => !(cs.drop 1).contains "_root_"   -- `_root_` is a prefix only
  let quoted := words ["reduceBool", "reduceNat", "ofReduceBool", "ofReduceNat", "Lean", "x y", "reduceBool.x"]
  let mut n : Nat := 0
  for (cs, spell) in plain.map (fun cs => (cs, ".".intercalate cs)) ++
      quoted.map (fun cs => (cs, ".".intercalate (cs.map fun c => s!"«{c}»"))) do
    let name := cs.foldl Name.str .anonymous
    let got ← scan "Gen.lean" s!"import AchatesProof\ndef t := {spell}"
    expect s!"the name {spell}" got (denied "Gen.lean:2:9" name).toList
    n := n + 1
  unless n == 301 + 399 do throwError "the generated names: {n}"

-- (3) hand-built trees: a numeric component, macro scopes (the four in the name and in the scope's module), the second
-- alternative of `choice` below a refused node. No file: the position is `:0:0`.
#guard_msgs in
run_cmd do
  let one (stx : Syntax) (want : List String) : CommandElabM Unit :=
    expect s!"judge {stx}" ((judge stx).toList.map toString) want
  for name in [Name.mkNum `Lean.reduceBool 3, Name.mkNum (Name.mkNum `ofReduceNat 1) 2,
               addMacroScope `Review `Lean.ofReduceNat 7, addMacroScope `Lean.reduceBool `x 1,
               addMacroScope `Review (Name.mkNum `reduceNat 4) 2] do
    one (mkIdent name) (denied ":0:0" name).toList
  one (mkIdent (Name.mkNum `x 3)) []
  one (mkNode choiceKind #[mkIdent `x,
      mkNode "Lean.Parser.Term.sorry".toName #[mkIdent `ofReduceBool.reduceBool]])
    [":0:0: Lean.Parser.Term.sorry outside admittedKinds",
     ":0:0: ofReduceBool.reduceBool in nativeReductionNames (the component ofReduceBool)"]

-- (4) the import closure, from memory: an import root outside the list, a missing suite import, a cycle; the old form.
#guard_msgs in
run_cmd do
  let files : List (String × String) := [
    ("A.lean", "import Lean\nimport ProofRegression.Nope\nimport ProofRegression.B"),
    ("B.lean", "import ProofRegression.A\nimport Std.reduceBool")]
  let suite := #[(`ProofRegression.A, ("A.lean" : System.FilePath)), (`ProofRegression.B, "B.lean")]
  let c ← liftIO <| importClosure suite "A.lean" fun p => pure ((files.lookup p.toString).getD "")
  expect "the import closure" (c.refusals.toList.map toString) [
    "A.lean:1:7: Lean outside admittedImportRoots",
    "A.lean:2:7: missing suite import ProofRegression.Nope outside suite import closure",
    "B.lean:2:7: Std.reduceBool outside admittedImportRoots",
    "B.lean:1:7: import cycle at ProofRegression.A outside suite import closure"]

-- (5) a parse error and a scope error: Lean's message, then `outside Lean parser/scope`; the identifier after them still
-- gets the deny-list line.
#guard_msgs in
run_cmd do
  let got ← scan "P.lean" "import AchatesProof\nnamespace Foo\nend Bar\ndef a := (\ndef b := Lean.reduceBool"
  let parse := got.filter (·.endsWith " outside Lean parser/scope")
  unless parse.length == 2 && (parse.any (·.startsWith "P.lean:3:0: ")) && (parse.any (·.startsWith "P.lean:4:10: ")) do
    throwError "the parse and scope lines: {got}"
  unless got.getLast? == some "P.lean:5:9: Lean.reduceBool in nativeReductionNames (the component reduceBool)" do
    throwError "the line after a parse error: {got}"
  unless got.all (fun l => l.endsWith " outside Lean parser/scope" || l.endsWith " outside admittedKinds" ||
      l == "P.lean:5:9: Lean.reduceBool in nativeReductionNames (the component reduceBool)") do
    throwError "an unexpected line: {got}"

end ReviewM8T5q.Line
