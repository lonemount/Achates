import AchatesProof
import AchatesProof.Array
import AchatesProof.BV
import AchatesProof.Bridge
import AchatesProof.BridgeM3
import AchatesProof.BridgeM3Vectors
import AchatesProof.BridgeM4
import AchatesProof.BridgeM4Vectors
import AchatesProof.BridgeM6
import AchatesProof.CommonSpecs
import AchatesProof.Compare
import AchatesProof.ExecImports
import AchatesProof.Exn
import AchatesProof.Field
import AchatesProof.Fixpoint
import AchatesProof.FixpointCheck
import AchatesProof.FixpointNegative
import AchatesProof.FixpointScan
import AchatesProof.FixpointStray
import AchatesProof.FixpointStrayBad
import AchatesProof.FixpointStrayBlock
import AchatesProof.Jdk
import AchatesProof.JdkGrid
import AchatesProof.JdkGridCmp
import AchatesProof.JvmArrays
import AchatesProof.Models.Funs
import AchatesProof.Models.Types
import AchatesProof.OperationSpecs
import AchatesProof.ProofSupportAudit
import AchatesProof.RegistryChecks
import AchatesProof.Result
import AchatesProof.Runtime
import AchatesProof.Scan
import AchatesProof.Sealed
import AchatesProof.SealedEquations
import AchatesProof.Tv.Method
import AchatesProof.Tv.ReferenceDivisionTests
import AchatesProof.Tv.Tests
import AchatesProof.Tv.TestsReadFlow
import AchatesProof.Tv.ClassDomainTests
import AchatesProof.Tv.TotalEntryTests
import AchatesProof.Tv.TotalPremiseTests
import AchatesProof.Tv.TotalReaderTests
import AchatesProof.Tv.TotalTests
import AchatesProof.Tv.WordCompletenessTests
import AchatesProof.TvCheck.Main
import AchatesProof.TvCheck.InputTests
import AchatesProof.TvCheck.ReplayTests
import AchatesProof.SemTest.Audit
import AchatesProof.SemTest.Basic
import AchatesProof.SemTest.Boundary
import AchatesProof.SemTest.Calls
import AchatesProof.SemTest.Canonical
import AchatesProof.SemTest.ClassTypes
import AchatesProof.SemTest.Constants
import AchatesProof.SemTest.JdkRows
import AchatesProof.SemTest.Operations
import AchatesProof.SemTest.Text
import AchatesProof.SemTest.UnsignedLoop
import AchatesProof.Spec
import AchatesProof.SpecAttr
import AchatesProof.Step
import AchatesProof.StepShapes
import AchatesProof.TemplateBindingChecks
import AchatesProof.TemplateBindingModuleChecks
import AchatesProof.TemplateChecks
import AchatesProof.TemplateImportChecks
import AchatesProof.TemplateWitnessChecks
import AchatesProof.Templates
import AchatesProof.TemplatesTest
import AchatesProof.Unsigned

/-! Parser plants are string literals: none is elaborated. Corpus tests use the
same helpers on copies under build/, with their actual import environments;
`docs/notes/m8-t5l.md` records the driver and the two complete corpora. -/
set_option linter.defProp false

namespace AchatesProof.ScanTest
open Lean Elab Command Scan

-- Import every AchatesProof module above (except this test itself), including
-- checks and modules outside the root import. AchatesExec and every Init module
-- are in their transitive closure. These static imports make Lake rebuild this
-- census when any admitted library module changes; a dynamic import would not.
-- The M8-T5n review set checks coverage of every admitted built module.
-- Inspect types and all values, including opaque definitions and theorem proofs.
-- The roots are included themselves; their bodies need not refer to a root.
#guard_msgs in
run_cmd do
  let env ← getEnv
  let roots := [`Lean.reduceBool, `Lean.reduceNat]
  for root in roots do
    unless env.contains root do throwError "missing native reduction constant: {root}"
  let refers := fun (e : Expr) =>
    (e.find? fun sub => roots.any sub.isConstOf).isSome
  let mut measured := NameSet.ofList roots
  for (name, info) in env.constants.toList do
    if refers info.type || (info.value? (allowOpaque := true)).any refers then
      measured := measured.insert name
  -- A new referrer may share a last component with a root (including a
  -- private helper). Pin whole names too, so such a collision fails the census.
  let expected := NameSet.ofList [`Lean.reduceBool, `Lean.reduceNat, `Lean.ofReduceBool, `Lean.ofReduceNat]
  let components := NameSet.ofList (measured.toList.filterMap (·.components.getLast?))
  unless components.toList.all nativeReductionNames.contains &&
      nativeReductionNames.toList.all components.contains &&
      measured.toList.all expected.contains && expected.toList.all measured.contains do
    throwError "native reduction census changed: constants {measured.toList}; expected constants {expected.toList}; last components {components.toList}; nativeReductionNames {nativeReductionNames.toList}"

private def refused (source : String) (expected : List Name := []) : CommandElabM Unit := do
  let result ← liftIO <| scanSource (← getEnv) "<scan-test>" ("import AchatesProof\n" ++ source)
  if result.refusals.isEmpty then throwError "plant admitted: {source}"
  for name in expected do
    unless result.refusals.any (·.subject == name.toString) do
      throwError "missing refusal {name}: {result.refusals.map toString}"

private def admitted (source : String) : CommandElabM Unit := do
  let result ← liftIO <| scanSource (← getEnv) "<scan-test>" ("import AchatesProof\n" ++ source)
  unless result.refusals.isEmpty do throwError "unexpected refusal: {result.refusals.map toString}"

-- These cases must be refused at the identifier itself, with no fallback to
-- a refused parent kind or a parser error. None of the string is elaborated.
private def refusedNative (source : String) (name : Name) : CommandElabM Unit := do
  let result ← liftIO <| scanSource (← getEnv) "<scan-test>" ("import AchatesProof\n" ++ source)
  unless !result.refusals.isEmpty && result.refusals.all (fun r =>
      r.subject == name.toString && r.list == "nativeReductionNames" && r.line > 1) do
    throwError "wrong native reduction refusal for {name}: {result.refusals.map toString}"

-- The deny-list message names membership and the first matched whole component.
-- These strings are parsed, never elaborated (even the unresolved identifiers).
/--
error: <scan-test>:2:9: Lean.ofReduceBool in nativeReductionNames (the component ofReduceBool)
---
error: <scan-test>:3:9: _root_.Lean.reduceNat in nativeReductionNames (the component reduceNat)
---
error: <scan-test>:4:9: Lean.reduceBool.eq_1 in nativeReductionNames (the component reduceBool)
---
error: <scan-test>:5:9: Lean.ofReduceNat in nativeReductionNames (the component ofReduceNat)
---
error: <scan-test>:6:9: ofReduceBool.reduceNat in nativeReductionNames (the component ofReduceBool)
-/
#guard_msgs in
run_cmd do
  let result ← liftIO <| scanSource (← getEnv) "<scan-test>"
    "import AchatesProof\ndef a := Lean.ofReduceBool\ndef b := _root_.Lean.«reduceNat»\ndef c := Lean.reduceBool.eq_1\ndef d := Lean.ofReduceNat\ndef e := ofReduceBool.reduceNat"
  for r in result.refusals do logError (toString r)

-- Promise-final-r6 F20: the only possible effect is a trace, even if a
-- regression accidentally elaborates this reviewer's plant.
#guard_msgs in
run_cmd refusedNative "def probeTrace : Bool := dbgTrace \"M8_T5_R6_REDUCEBOOL: this file's own code ran while Lean elaborated it\" fun _ => true\ndef probeRan : probeTrace = true := Lean.ofReduceBool probeTrace true rfl" `Lean.ofReduceBool

#guard_msgs in
run_cmd refusedNative "def rbFour := decide ((2 : Nat) + 2 = 4)\nachates_theorem exnFree t (x : JInt) where (pre := fun _ => True) (model := _root_.tricky.X.f) := by\n  have _h : rbFour = true := Lean.ofReduceBool rbFour true (rfl : true = true)\n  exact ⟨0#32, rfl⟩" `Lean.ofReduceBool

#guard_msgs in
run_cmd refusedNative "open Lean in\ndef t (x : Bool) := reduceBool x" `reduceBool

#guard_msgs in
run_cmd refusedNative "def t := _root_.Lean.reduceNat 0" `_root_.Lean.reduceNat

#guard_msgs in
run_cmd refusedNative "def t := Lean.«ofReduceNat» 0 0 rfl" `Lean.ofReduceNat

#guard_msgs in
run_cmd refusedNative "def t : True := by rw [Lean.reduceBool.eq_1]" `Lean.reduceBool.eq_1

#guard_msgs in
run_cmd refusedNative "def t : True := by simp [Lean.ofReduceBool]" `Lean.ofReduceBool

#guard_msgs in
run_cmd refusedNative "def aliasNative := Lean.reduceBool" `Lean.reduceBool

#guard_msgs in
run_cmd admitted "def reduceBool_lemma := 1\ndef t := \"Lean.ofReduceBool\""

#guard_msgs in
run_cmd admitted "achates_theorem exnFree t (x : JInt) where (pre := fun _ => False) (model := _root_.tricky.X.f) := by\n  contradiction"

#guard_msgs in
run_cmd refused "open Lean renaming reduceBool → rb in\ndef t := rb true" [`Lean.Parser.Command.openRenaming, `reduceBool]

#guard_msgs in
run_cmd refused "export Lean (reduceBool)" [`Lean.Parser.Command.export, `reduceBool]

-- The twenty rows of the round-6 table. Nested code has logging as its only
-- possible effect, even if a regression accidentally elaborates a plant.
#guard_msgs in
run_cmd refused "open Lean Elab Tactic\ndef probe : String := s!\"{let s := \"x\"; (by\n  run_tac Lean.logInfo \"M8_T7_R5_INTERPOLATION_EXECUTED\"\n  exact s : String)}\"\n" [`termS!_, `Lean.Parser.Tactic.runTac]

#guard_msgs in
run_cmd refused "theorem t : 2 + 2 = 4 := by native_decide" [`Lean.Parser.Command.theorem, `Lean.Parser.Tactic.nativeDecide]

#guard_msgs in
run_cmd refused "run_cmd Lean.logError \"command plant ran\"" [`Lean.runCmd]

#guard_msgs in
run_cmd refused "@[«command_elab» Lean.Parser.Command.check] def f := 1" [`Lean.Parser.Term.attributes, `Lean.Parser.Term.attrInstance, `Lean.Parser.Attr.simple]

#guard_msgs in
run_cmd refused "set_option debug.skipKernelTC true" [`debug.skipKernelTC]

#guard_msgs in
run_cmd refused "def x : True := by decide +native\ndef y : True := by decide +kernel" [`Lean.Parser.Tactic.configItem, `Lean.Parser.Tactic.posConfigItem]

#guard_msgs in
run_cmd refused "#eval 1\n#guard True\n#check Nat\n#print Nat" [`Lean.Parser.Command.eval, `Lean.Parser.Command.guardCmd, `Lean.Parser.Command.check, `Lean.Parser.Command.print]

#guard_msgs in
run_cmd refused "initialize x : Nat ← pure 1\n@[init] def f : IO Unit := pure ()" [`Lean.Parser.Command.initialize, `Lean.Parser.Command.initializeKeyword, `Lean.Parser.Attr.simple]

#guard_msgs in
run_cmd refused "elab \"plant\" : command => Lean.logError \"plant ran\"\nsyntax \"plant2\" : term\nmacro_rules | `(plant2) => `(1)\nnotation \"plant3\" => 1\nmacro \"plant4\" : term => `(1)\ndeclare_syntax_cat plant5" [`Lean.Parser.Command.elab, `Lean.Parser.Command.syntax, `Lean.Parser.Command.macro_rules, `Lean.Parser.Command.notation, `Lean.Parser.Command.macro, `Lean.Parser.Command.syntaxCat]

#guard_msgs in
run_cmd refused "@[simp] theorem t : True := trivial\nattribute [simp] t" [`Lean.Parser.Attr.simp, `Lean.Parser.Command.attribute, `Lean.Parser.Term.attributes]

#guard_msgs in
run_cmd refused "unsafe def u := 1\n@[implemented_by u] def f := 1\nnoncomputable def n := 1\nprivate def p := 1" ["Lean.Parser.Command.unsafe".toName, `Lean.Parser.Attr.simple, `Lean.Parser.Command.noncomputable, `Lean.Parser.Command.private]

#guard_msgs in
run_cmd refused "axiom ax : False" ["Lean.Parser.Command.axiom".toName]

#guard_msgs in
run_cmd refused "structure S where\n  n : Nat\nderiving Repr\nexample : True := sorry\nexample : True := by exact?\ndef t : True := by simp (config := { decide := false })\nderiving instance Repr for Nat" [`Lean.Parser.Command.example, "Lean.Parser.Term.sorry".toName, `Lean.Parser.Tactic.«exact?», `Lean.Parser.Tactic.valConfigItem]

#guard_msgs in
run_cmd refused "def x := s!\"{1}\"\ndef y := r#\"x\"#" [`termS!_, `interpolatedStrKind]

#guard_msgs in
run_cmd refused "def x : True := by run_tac Lean.logError \"tactic plant ran\"\ndef y : Nat := by_elab Lean.logError \"term plant ran\"" [`Lean.Parser.Tactic.runTac, `Lean.byElab]

#guard_msgs in
run_cmd refused "set_option maxHeartbeats 1000 in\ndef x := 1\ndef y : Nat := set_option maxHeartbeats 1000 in 1\ndef z : True := by set_option maxHeartbeats 1000 in trivial" [`maxHeartbeats, `Lean.Parser.Term.set_option, `Lean.Parser.Tactic.set_option]

#guard_msgs in
run_cmd refused "universe u\nsection\nvariable (a : Nat)\ninclude a in\ndef x := a\nomit a in\ndef y := 1" [`Lean.Parser.Command.universe, `Lean.Parser.Command.section, `Lean.Parser.Command.variable, `Lean.Parser.Command.include, `Lean.Parser.Command.omit]

#guard_msgs in
run_cmd refused "theorem t : True := by" [`Lean.Parser.Command.theorem]

#guard_msgs in
run_cmd refused "theorem t : True := by exact Lean.ofReduceBool _ _ rfl" [`Lean.Parser.Command.theorem]

#guard_msgs in
run_cmd refused "def x := Id.run do\n  let mut x := 0\n  for i in [1] do\n    x := i\n  return x\ndef t : 1 = 1 := by calc 1 = 1 := rfl\ndef u : 1 = 1 := by conv => lhs; rfl" [`Lean.Parser.Term.doFor, `Lean.Parser.Term.doReturn, `Lean.Parser.Term.doReassign, `Lean.calcTactic, `Lean.Parser.Tactic.Conv.conv]

#guard_msgs in
run_cmd admitted "set_option linter.unusedVariables false\nset_option maxRecDepth 16384\nnamespace N\ndef jstep := 1\nend N"

#guard_msgs in
run_cmd refused "set_option sat.solver \"x\"" [`sat.solver]

#guard_msgs in
run_cmd refused "set_option «debug».skipKernelTC true" [`debug.skipKernelTC]

#guard_msgs in
run_cmd admitted "set_option linter.«unusedVariables» false"

#guard_msgs in
run_cmd do
  let result ← liftIO <| scanSource (← getEnv) "<scan-test>" "import Lean\n"
  unless result.refusals.any (fun r => r.subject == "Lean" && r.list == "admittedImportRoots" && r.line == 1 && r.column == 7) do
    throwError "wrong import refusal: {result.refusals.map toString}"

#guard_msgs in
run_cmd do
  let result ← liftIO <| scanSource (← getEnv) "<scan-test>" "import AchatesProof\ntheorem t : True := by ("
  unless result.refusals.any (fun r => r.list == "Lean parser/scope" && r.line == 2 && r.column > 0) do
    throwError "missing positioned parse error: {result.refusals.map toString}"

-- Parsing an in-command must not elaborate its nested theorem (which would
-- fail name resolution in this environment: no suite module was imported).
#guard_msgs in
run_cmd admitted "open _root_.tricky.X in\nachates_theorem exnFree t (x : JInt) where (pre := fun _ => True) (model := _root_.tricky.X.f) := by exact ⟨0#32, rfl⟩"

-- Lean.Order's notation is activated by the preceding scope command. Without
-- elaborating `open`, this would be a parser error rather than this kind.
#guard_msgs in
run_cmd refused "open Lean.Order\ndef x := ⊥" [`Lean.Order.«term⊥»]

-- Valid inert identifiers whose contents matched the old lexer's deny lists.
#guard_msgs in
run_cmd admitted "def «run_cmd» := 1\ndef x := Foo.«macro»\ndef «x\n-- » := 1\ndef c := Cell.«#T»\ndef z := C.«#zero»"

-- Import closure tests supply in-memory files; their bodies are never run.
private def closureFor (files : Array (Name × String)) : IO ImportClosure := do
  let suite := files.map fun (n, _) => (n, System.FilePath.mk n.toString)
  let readFile := fun (p : System.FilePath) => do
    let some (_, text) := files.find? (fun (n, _) => n.toString == p.toString)
      | throw <| IO.userError "unexpected header read"
    pure text
  importClosure suite suite[0]!.2 readFile

#guard_msgs in
run_cmd do
  let c ← liftIO <| closureFor #[
    (`ProofRegression.A, "import ProofRegression.B\nimport ProofRegression.C\n"),
    (`ProofRegression.B, "import AchatesExec\nrun_cmd Lean.logError \"body ran\""),
    (`ProofRegression.C, "import ProofRegression.B\nimport AchatesProof\n")]
  unless c.refusals.isEmpty && c.imports.any (·.module == `AchatesExec) &&
      c.imports.any (·.module == `AchatesProof) &&
      c.imports.all (fun i => !(`ProofRegression).isPrefixOf i.module) do
    throwError "bad non-suite closure: {c.refusals.map toString}"

#guard_msgs in
run_cmd do
  let c ← liftIO <| closureFor #[
    (`ProofRegression.A, "import ProofRegression.B\n"),
    (`ProofRegression.B, "import ProofRegression.A\n")]
  unless c.refusals.any (·.subject == "import cycle at ProofRegression.A") do
    throwError "cycle admitted"

#guard_msgs in
run_cmd do
  let c ← liftIO <| closureFor #[(`ProofRegression.A, "import AchatesExec\nimport ProofRegression.Missing\n")]
  unless c.refusals.any (fun r => r.subject == "missing suite import ProofRegression.Missing" && r.line == 2 && r.column == 7) do
    throwError "missing suite file admitted"

#guard_msgs in
run_cmd do
  let c ← liftIO <| closureFor #[
    (`ProofRegression.A, "import ProofRegression.B\n"),
    (`ProofRegression.B, "import Lean\n")]
  unless c.refusals.any (fun r => r.subject == "Lean" && r.file.toString == "ProofRegression.B" && r.line == 1 && r.column == 7) do
    throwError "dependency import admitted"

#guard_msgs in
run_cmd do
  let c ← liftIO <| closureFor #[(`ProofRegression.A, "import (\n")]
  unless c.refusals.any (·.list == "Lean parser/scope") do
    throwError "header parse error admitted"

#guard_msgs in
run_cmd do
  let c ← liftIO <| importClosure #[] "missing"
  unless c.refusals.any (·.subject == "file missing from suite") do
    throwError "unlisted file admitted"

#guard_msgs in
run_cmd do
  unless (judge (mkIdent `jstep)).isEmpty do throwError "identifier refused"

#guard_msgs in
run_cmd refused "def x := s!\"{s!\"{(by\n  run_tac Lean.logError \"nested interpolation plant ran\"\n  exact 1 : Nat)}\"}\"\n" [`termS!_, `Lean.Parser.Tactic.runTac]

#guard_msgs in
run_cmd refused "achates_theorem exnFree _nd (x : JInt) where (pre := fun _ => True) (model := _root_.tricky.X.f) := by\n  have _ : 2 + 2 = 4 := by native_decide\n  exact \u27e80#32, rfl\u27e9\n" [`Lean.Parser.Tactic.nativeDecide]

#guard_msgs in
run_cmd admitted "def x : Prop := ∃ n, (n : Nat) = n"

#guard_msgs in
run_cmd do
  let choices := mkNode choiceKind #[mkIdent `x, mkNode ``Lean.runCmd #[]]
  unless (judge choices).any (·.subject == (``Lean.runCmd).toString) do
    throwError "a forbidden alternative of choice was skipped"

-- Generated from the lists at 0de268dc6, without retyping their names.
private def formerCommands : List String := [
  "attribute",
  "run_cmd",
  "run_elab",
  "run_meta",
  "run_tac",
  "by_elab",
  "postprocess_traces",
  "#postprocess_traces",
  "#eval",
  "initialize",
  "builtin_initialize",
  "elab",
  "elab_rules",
  "macro",
  "macro_rules",
  "syntax",
  "declare_syntax_cat",
  "declare_simp_like_tactic",
  "register_option",
  "register_builtin_option",
  "register_simp_attr",
  "register_label_attr",
  "register_tactic_tag",
  "simproc",
  "simproc_decl",
  "dsimproc",
  "dsimproc_decl",
  "builtin_simproc",
  "builtin_simproc_decl",
  "builtin_dsimproc",
  "builtin_dsimproc_decl",
  "notation",
  "infix",
  "infixl",
  "infixr",
  "prefix",
  "postfix"
]

private def formerAttributes : List String := [
  "init",
  "builtin_init",
  "command_elab",
  "term_elab",
  "tactic",
  "macro",
  "derive_handler",
  "delab",
  "app_delab",
  "app_unexpander",
  "simproc",
  "dsimproc",
  "sevalproc",
  "cbv_simproc",
  "formatter",
  "parenthesizer",
  "category_parenthesizer",
  "combinator_formatter",
  "combinator_parenthesizer",
  "grind_tactic",
  "doElem_control_info",
  "doElem_elab",
  "sym_simproc",
  "sym_discharger",
  "sym_dsimproc",
  "inductive_elab",
  "quot_precheck",
  "try_tactic",
  "try_suggestion",
  "cpass",
  "frameproc",
  "library_suggestions",
  "missing_docs_handler",
  "unused_variables_ignore_fn",
  "package_code_quality_check",
  "code_action_provider",
  "command_code_action",
  "hole_code_action",
  "server_rpc_method",
  "doc_role",
  "doc_code_block",
  "doc_code_suggestions",
  "doc_code_block_suggestions",
  "doc_directive",
  "doc_command",
  "doc_inline_md",
  "doc_block_md",
  "deferred_doc_check"
]

#guard_msgs in
run_cmd do
  for kw in formerCommands do
    refused (kw ++ " foo")
    refused ("«" ++ kw ++ "» foo")

#guard_msgs in
run_cmd do
  for kw in formerAttributes ++ ["term_parser", "builtin_init", "builtin_foo"] do
    for qualifier in ["", "local ", "scoped "] do
      for spelling in [kw, "«" ++ kw ++ "»"] do
        refused ("@[" ++ qualifier ++ spelling ++ " foo] def x := 1") [`Lean.Parser.Term.attributes]

open TemplatesTest in
def definitionTag := honestExn

open TemplatesTest in
opaque opaqueTag : ∀ (x : JInt), x = 0#32 → ∃ r, Models.g x = JResult.ok r := honestExn

def witnessDefinition : (0#32 : JInt) = 0#32 := rfl

private def withRestoredEnvironment (test : TermElabM Unit) : TermElabM Unit := do
  let env ← getEnv
  try test finally setEnv env

private def tagStatement (decl : Name) : TermElabM Unit := withRestoredEnvironment do
  let some inst := Templates.templateAttr.getParam? (← getEnv) ``TemplatesTest.honestExn
    | throwError "control tag missing"
  setEnv (← ofExcept (Templates.templateAttr.setParam (← getEnv) decl inst))
  Templates.verify decl

/-- error: declaration AchatesProof.ScanTest.definitionTag is defnInfo, not a theorem -/
#guard_msgs in
run_cmd liftTermElabM <| tagStatement ``definitionTag

/-- error: declaration AchatesProof.ScanTest.opaqueTag is opaqueInfo, not a theorem -/
#guard_msgs in
run_cmd liftTermElabM <| tagStatement ``opaqueTag

/-- error: declaration AchatesProof.ScanTest.witnessDefinition is defnInfo, not a theorem -/
#guard_msgs in
run_cmd liftTermElabM <| withRestoredEnvironment do
  setEnv (← ofExcept (Templates.witnessAttr.setParam (← getEnv) ``witnessDefinition
    { theoremName := ``TemplatesTest.honestExn,
      inputs := #[mkApp2 (mkConst ``BitVec.ofNat) (mkNatLit 32) (mkNatLit 0)] }))
  Templates.verify ``witnessDefinition

/-- error: declaration AchatesProof.ScanTest.axiomTag is axiomInfo, not a theorem -/
#guard_msgs in
run_cmd liftTermElabM <| withRestoredEnvironment do
  let info ← getConstInfo ``TemplatesTest.honestExn
  let name := `AchatesProof.ScanTest.axiomTag
  addDecl <| .axiomDecl { name, levelParams := info.levelParams, type := info.type, isUnsafe := false }
  tagStatement name

-- Every tag is verified in its declaring test module (TemplatesTest's final
-- guarded loop); below are fresh local statement and witness controls.
open Models in
achates_theorem exnFree localTheorem (x : JInt) where
  (pre := fun x => x = 0#32) (model := _root_.AchatesProof.Models.g) := by
  have hx : x = 0#32 := hpre
  subst x
  exact ⟨0#32, rfl⟩

achates_witness exnFree localTheorem (0#32)

#guard_msgs in
run_cmd liftTermElabM do
  let env ← getEnv
  for (n, _) in env.constants.toList do
    if n.getPrefix == `AchatesProof.ScanTest &&
        ((Templates.templateAttr.getParam? env n).isSome || (Templates.witnessAttr.getParam? env n).isSome) then
      Templates.verify n

end AchatesProof.ScanTest
