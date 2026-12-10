import Lean.Elab.Frontend

/-!
# Source refusal before the proof suite is built

A syntax kind is admitted only if its elaboration runs no code supplied by the
file. The initial 157 kinds were measured on the 39 files of the M8 three-prover
snapshot, using Lean v4.34.1's parser; the emitter census and the criterion for
its additions are recorded in `docs/notes/m8-t5l.md`. Every node is judged,
including nodes nested in terms, tactics and `open … in` commands. Every
identifier's name components are checked against `nativeReductionNames`;
atoms are inert. The measurement and the leaf rule are recorded in
`docs/notes/m8-t5n.md`.

Only Lean's namespace/section/end/open commands are elaborated, after their
whole tree passes. Suite modules are never imported. The caller loads the
non-suite import closure with extensions enabled, then supplies that environment
here; enabling initializer execution belongs to the script, not this library.
-/

namespace AchatesProof.Scan
open Lean Elab

/-- Reviewed syntax vocabulary; a new kind needs the same criterion and review. -/
def admittedKinds : NameSet := NameSet.ofList [
  `AchatesProof.Templates.«achatesParam(_:_)»,
  `AchatesProof.Templates.achatesTheorem,
  `AchatesProof.Templates.achatesWitness,
  `BitVec.«term__#__»,
  `fieldIdx,
  `group,
  `hygieneInfo,
  `Lean.binderIdent,
  `Lean.cdot,
  `Lean.cdotTk,
  `Lean.explicitBinders,
  `Lean.Parser.Command.declaration,
  `Lean.Parser.Command.declId,
  `Lean.Parser.Command.declModifiers,
  `Lean.Parser.Command.declSig,
  `Lean.Parser.Command.declValSimple,
  `Lean.Parser.Command.definition,
  `Lean.Parser.Command.docComment,
  `Lean.Parser.Command.end,
  `Lean.Parser.Command.in,
  `Lean.Parser.Command.instance,
  `Lean.Parser.Command.moduleDoc,
  `Lean.Parser.Command.mutual,
  `Lean.Parser.Command.namespace,
  `Lean.Parser.Command.open,
  `Lean.Parser.Command.openSimple,
  `Lean.Parser.Command.optDeclSig,
  `Lean.Parser.Command.set_option,
  `Lean.Parser.Tactic.apply,
  `Lean.Parser.Tactic.bvDecide,
  `Lean.Parser.Tactic.cases,
  `Lean.Parser.Tactic.clear,
  `Lean.Parser.Tactic.congr,
  -- Lean closes the goal itself; no code supplied by the file runs.
  -- Required by tests/fixtures/review/M8-T7-r5/RootVacuous.lean.
  `Lean.Parser.Tactic.contradiction,
  `Lean.Parser.Tactic.decide,
  `Lean.Parser.Tactic.dsimp,
  `Lean.Parser.Tactic.elimTarget,
  `Lean.Parser.Tactic.exact,
  `Lean.Parser.Tactic.generalize,
  `Lean.Parser.Tactic.generalizeArg,
  `Lean.Parser.Tactic.induction,
  `Lean.Parser.Tactic.inductionAlt,
  `Lean.Parser.Tactic.inductionAltLHS,
  `Lean.Parser.Tactic.inductionAlts,
  `Lean.Parser.Tactic.intro,
  `Lean.Parser.Tactic.location,
  `Lean.Parser.Tactic.locationHyp,
  `Lean.Parser.Tactic.locationType,
  `Lean.Parser.Tactic.locationWildcard,
  `Lean.Parser.Tactic.obtain,
  `Lean.Parser.Tactic.omega,
  `Lean.Parser.Tactic.optConfig,
  `Lean.Parser.Tactic.paren,
  `Lean.Parser.Tactic.rcases,
  `Lean.Parser.Tactic.rcasesPat.clear,
  `Lean.Parser.Tactic.rcasesPat.ignore,
  `Lean.Parser.Tactic.rcasesPatLo,
  `Lean.Parser.Tactic.rcasesPatMed,
  `Lean.Parser.Tactic.rcasesPat.one,
  `Lean.Parser.Tactic.rcasesPat.tuple,
  `Lean.Parser.Tactic.refine,
  `Lean.Parser.Tactic.rwRule,
  `Lean.Parser.Tactic.rwRuleSeq,
  `Lean.Parser.Tactic.rwSeq,
  `Lean.Parser.Tactic.show,
  `Lean.Parser.Tactic.simp,
  `Lean.Parser.Tactic.simpa,
  `Lean.Parser.Tactic.simpaArgsRest,
  `Lean.Parser.Tactic.simpLemma,
  `Lean.Parser.Tactic.simpPre,
  `Lean.Parser.Tactic.split,
  `Lean.Parser.Tactic.subst,
  `Lean.Parser.Tactic.«tactic_<;>_»,
  `Lean.Parser.Tactic.tacticBv_omega,
  `Lean.Parser.Tactic.tacticHave__,
  `Lean.Parser.Tactic.tacticInfer_instance,
  `Lean.Parser.Tactic.tacticLet__,
  `Lean.Parser.Tactic.tacticRepeat_,
  `Lean.Parser.Tactic.tacticRfl,
  `Lean.Parser.Tactic.tacticSeq,
  `Lean.Parser.Tactic.tacticSeq1Indented,
  `Lean.Parser.Tactic.unfold,
  `Lean.Parser.Term.anonymousCtor,
  `Lean.Parser.Term.app,
  `Lean.Parser.Term.arrow,
  `Lean.Parser.Term.attrKind,
  `Lean.Parser.Term.basicFun,
  `Lean.Parser.Term.byTactic,
  `Lean.Parser.Term.byTactic',
  `Lean.Parser.Term.do,
  `Lean.Parser.Term.doExpr,
  `Lean.Parser.Term.doIdDecl,
  `Lean.Parser.Term.doIf,
  `Lean.Parser.Term.doIfProp,
  `Lean.Parser.Term.doLet,
  `Lean.Parser.Term.doLetArrow,
  `Lean.Parser.Term.doPatDecl,
  `Lean.Parser.Term.doSeqIndent,
  `Lean.Parser.Term.doSeqItem,
  `Lean.Parser.Term.dotIdent,
  `Lean.Parser.Term.explicitBinder,
  `Lean.Parser.Term.forall,
  `Lean.Parser.Term.fromTerm,
  `Lean.Parser.Term.fun,
  `Lean.Parser.Term.hole,
  `Lean.Parser.Term.hygienicLParen,
  `Lean.Parser.Termination.decreasingBy,
  `Lean.Parser.Termination.partialFixpoint,
  `Lean.Parser.Termination.suffix,
  `Lean.Parser.Termination.terminationBy,
  `Lean.Parser.Term.let,
  `Lean.Parser.Term.letConfig,
  `Lean.Parser.Term.letDecl,
  `Lean.Parser.Term.letId,
  `Lean.Parser.Term.letIdDecl,
  `Lean.Parser.Term.match,
  `Lean.Parser.Term.matchAlt,
  `Lean.Parser.Term.matchAlts,
  `Lean.Parser.Term.matchDiscr,
  `Lean.Parser.Term.namedArgument,
  `Lean.Parser.Term.paren,
  `Lean.Parser.Term.proj,
  `Lean.Parser.Term.prop,
  `Lean.Parser.Term.show,
  `Lean.Parser.Term.subst,
  `Lean.Parser.Term.syntheticHole,
  `Lean.Parser.Term.tuple,
  `Lean.Parser.Term.typeAscription,
  `Lean.Parser.Term.typeSpec,
  `Lean.unbracketedExplicitBinders,
  `null,
  `num,
  `patternIgnore,
  `«tacticBy_cases_:_»,
  `«term-_»,
  `«term[_]»,
  `«term_%_»,
  `«term_&&&_»,
  `«term_*_»,
  `«term_+_»,
  `«term_-_»,
  `«term_/_»,
  `«term_<_»,
  `«term_=_»,
  `«term_>>>_»,
  `«term_^^^_»,
  `«term_^_»,
  `«term__[_]'_»,
  `«term__[_]_?»,
  `«term_×_»,
  `«term_∧_»,
  `«term_≠_»,
  `«term_≤_»,
  `«term¬_»,
  `«term‹_›»,
  `«term∃_, _»,
  `termIfThenElse,
  `token.«⊢»,
  -- Pinned spelling of the note's existential kind (decision M8-T5l).
  `«term∃_,_»,
  -- Emitter census: all 2,128 goldens; criteria and first fixtures in the note.
  `str,
  `Lean.Parser.Term.structInst,
  `Lean.Parser.Term.structInstFields,
  `Lean.Parser.Term.structInstField,
  `Lean.Parser.Term.structInstLVal,
  `Lean.Parser.Term.structInstFieldDef,
  `Lean.Parser.Term.optEllipsis,
  `Lean.Parser.Command.structure,
  `Lean.Parser.Command.structureTk,
  `Lean.Parser.Command.structFields,
  `Lean.Parser.Command.structSimpleBinder,
  `Lean.Parser.Command.optDeriving,
  `choice,
  `«term{}»,
  `«term_||_»,
  `Lean.Parser.Command.inductive,
  `Lean.Parser.Command.ctor
]

def admittedOptions : NameSet := NameSet.ofList [`linter.unusedVariables, `maxRecDepth]

def admittedImportRoots : NameSet := NameSet.ofList [
  `Init, `AchatesExec, `AchatesProof, `ProofRegression
]

/-- Last components of the two constants whose reduction runs compiled code
(`Lean.reduceBool`, `Lean.reduceNat`), and of every constant in the library's
import closure whose type or value refers to either. `ScanTest` remeasures
this set in the environment of `import AchatesProof`, including opaque and
theorem values. Check components, since `open` changes name resolution and
the parser has already resolved quoted identifiers. -/
def nativeReductionNames : NameSet := NameSet.ofList [
  `reduceBool, `reduceNat, `ofReduceBool, `ofReduceNat
]

/-- `pos` is retained until a source map supplies the file, line and column.
`subject` names the actual kind, identifier, option, import or parser error; `list` names
its rule. Lines are one-based, columns zero-based, as in Lean's diagnostics. -/
structure Refusal where
  file : System.FilePath := ""
  line : Nat := 0
  column : Nat := 0
  pos : String.Pos.Raw := 0
  subject : String
  list : String
  /-- The matched component for a native-reduction refusal. -/
  nativeComponent? : Option Name := none
  deriving Inhabited, Repr

instance : ToString Refusal where
  toString r :=
    let relation := match r.nativeComponent? with
      | some c => s!"in {r.list} (the component {c})"
      | none => s!"outside {r.list}"
    s!"{r.file}:{r.line}:{r.column}: {r.subject} {relation}"

private def atSyntax (stx : Syntax) (subject list : String)
    (nativeComponent? : Option Name := none) : Refusal :=
  { pos := stx.getPos?.getD 0, subject, list, nativeComponent? }

/-- Judge every node and identifier leaf, even below a refused parent.
An identifier is refused if any whole name component permits native reduction;
atoms and missing syntax are inert. -/
partial def judge (stx : Syntax) : Array Refusal := Id.run do
  if stx.isIdent then
    if let some component := stx.getId.components.find? nativeReductionNames.contains then
      return #[atSyntax stx stx.getId.toString "nativeReductionNames" (some component)]
    return #[]
  let .node _ kind args := stx | return #[]
  let mut result := #[]
  unless admittedKinds.contains kind do
    result := result.push (atSyntax stx kind.toString "admittedKinds")
  if kind == ``Parser.Command.set_option then
    let option := stx[1]
    unless option.isIdent && admittedOptions.contains option.getId do
      result := result.push (atSyntax option option.getId.toString "admittedOptions")
  for arg in args do
    result := result ++ judge arg
  return result

private def locate (ctx : Parser.InputContext) (r : Refusal) : Refusal :=
  let p := ctx.fileMap.toPosition r.pos
  { r with file := ctx.fileName, line := p.line, column := p.column }

private def errors (messages : MessageLog) : IO (Array Refusal) := do
  let mut result := #[]
  for m in messages.toList do
    if m.severity == .error then
      result := result.push {
        file := m.fileName
        line := m.pos.line
        column := m.pos.column, subject := (← m.data.toString), list := "Lean parser/scope" }
  return result

private def importRefusals (ctx : Parser.InputContext) (header : HeaderSyntax) : Array Refusal := Id.run do
  let mut result := #[]
  -- The imports include Lean's implicit Init imports. Explicit syntax supplies
  -- positions (and handles quoted module names exactly as Lean does).
  for imp in header.raw[2].getArgs do
    let mod := imp[4]
    unless admittedImportRoots.contains mod.getId.getRoot do
      result := result.push (locate ctx (atSyntax mod mod.getId.toString "admittedImportRoots"))
  return result

/-- Non-suite imports in the transitive closure of suite headers. The caller
imports exactly these modules, with extensions loaded, before `scanFile`.
Refusals must be checked before importing anything. File read errors propagate. -/
structure ImportClosure where
  imports : Array Import := #[]
  refusals : Array Refusal := #[]

private partial def visit (readFile : System.FilePath → IO String) (suite : Array (Name × System.FilePath))
    (active done : NameSet) (name : Name) (file : System.FilePath)
    (result : ImportClosure) : IO (NameSet × ImportClosure) := do
  let ctx := Parser.mkInputContext (← readFile file) file.toString
  let (header, _, messages) ← Parser.parseHeader ctx
  let mut result := { result with refusals := result.refusals ++ (← errors messages) ++ importRefusals ctx header }
  if messages.hasErrors then return (done.insert name, result)
  let mut done := done
  for imp in headerToImports header do
    let mod := imp.module
    let ref := (header.raw[2].getArgs.findSome? fun stx =>
      if stx[4].getId == mod then some stx[4] else none).getD header.raw
    unless admittedImportRoots.contains mod.getRoot do continue
    if let some (_, path) := suite.find? (fun entry => entry.1 == mod) then
      if (active.insert name).contains mod then
        result := { result with refusals := result.refusals.push <|
          (locate ctx (atSyntax ref s!"import cycle at {mod}" "suite import closure")) }
      else unless done.contains mod do
        let (seen, next) ← visit readFile suite (active.insert name) done mod path result
        done := seen
        result := next
    else if (`ProofRegression).isPrefixOf mod then
      result := { result with refusals := result.refusals.push <|
        (locate ctx (atSyntax ref s!"missing suite import {mod}" "suite import closure")) }
    else if !result.imports.any (· == imp) then
      result := { result with imports := result.imports.push imp }
  return (done.insert name, result)

/-- Read only headers of suite modules. No suite module is imported or elaborated,
including during cycle and missing-file detection. The reader parameter permits
in-memory tests of the same traversal; the driver uses the default file reader. -/
def importClosure (suite : Array (Name × System.FilePath)) (file : System.FilePath)
    (readFile : System.FilePath → IO String := IO.FS.readFile) : IO ImportClosure := do
  let some (name, _) := suite.find? (fun entry => entry.2 == file)
    | return { refusals := #[{ file, line := 1, subject := "file missing from suite", list := "suite import closure" }] }
  return (← visit readFile suite {} {} name file {}).2

private def isScope (stx : Syntax) : Bool :=
  [``Parser.Command.namespace, ``Parser.Command.section, ``Parser.Command.end,
   ``Parser.Command.open].contains stx.getKind

/-- Parser loop shared by the scanner and the vocabulary measurement. `kinds`
records all node kinds, even refused ones, in first-encounter order. -/
structure Result where
  refusals : Array Refusal := #[]
  kinds : Array Name := #[]
  commands : Nat := 0

private partial def kindsIn (stx : Syntax) (seen : Array Name) : Array Name := Id.run do
  let .node _ kind args := stx | return seen
  let mut seen := if seen.contains kind then seen else seen.push kind
  for arg in args do seen := kindsIn arg seen
  return seen

/-- Parse using precisely the supplied import environment. This function never
imports a module. Only an admitted, whole, top-level scope command is elaborated;
`open … in <cmd>` is parsed and judged whole, without elaborating its body. -/
def scanSource (env : Environment) (file : System.FilePath) (source : String) : IO Result := do
  let ctx := Parser.mkInputContext source file.toString
  let (header, initial, messages) ← Parser.parseHeader ctx
  let mut result : Result := { refusals := (← errors messages) ++ importRefusals ctx header }
  if messages.hasErrors then return result
  let mut parserState := initial
  let mut commandState := Command.mkState env
  repeat
    let scope := commandState.scopes.head!
    let pmctx : Parser.ParserModuleContext := {
      env := commandState.env, options := scope.opts,
      currNamespace := scope.currNamespace, openDecls := scope.openDecls }
    let (stx, next, messages) := Parser.parseCommand ctx pmctx parserState {}
    parserState := next
    result := { result with refusals := result.refusals ++ (← errors messages) }
    if stx.isOfKind ``Parser.Command.eoi then break
    let refused := judge stx
    result := { result with
      commands := result.commands + 1
      kinds := kindsIn stx result.kinds
      refusals := result.refusals ++ refused.map (locate ctx) }
    if !messages.hasErrors && refused.isEmpty && isScope stx then
      let cmdCtx : Command.Context := {
        cmdPos := stx.getPos?.getD 0, fileName := file.toString, fileMap := ctx.fileMap
        snap? := none, cancelTk? := none }
      match ← (Command.elabCommandTopLevel stx #[] cmdCtx).run commandState |>.toIO' with
      | .error ex =>
        result := { result with refusals := result.refusals.push <|
          (locate ctx (atSyntax stx (← ex.toMessageData.toString) "Lean parser/scope")) }
      | .ok (_, state) =>
        commandState := state
        result := { result with refusals := result.refusals ++ (← errors state.messages) }
  return result

/-- Check the header closure again and scan in the environment the caller made
from its non-suite imports. The environment is trusted input from the driver;
no environment imported from the suite may be supplied. -/
def scanFile (suite : Array (Name × System.FilePath)) (file : System.FilePath)
    (env : Environment) : IO (Array Refusal) := do
  let closure ← importClosure suite file
  unless closure.refusals.isEmpty do return closure.refusals
  return (← scanSource env file (← IO.FS.readFile file)).refusals

end AchatesProof.Scan
