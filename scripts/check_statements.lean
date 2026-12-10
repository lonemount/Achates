/-
The statements and witnesses of the proof regression suite, the axioms of every declaration of the suite and of the library, and the schemas of the built
library (M8-T4, task 2b; plan/M8-tasks.md, "M8-T4", item 5; decision "M8-plan", item 6; M8-T5f: decision "M8-T5b", round 2, items 20 and 21;
M8-T5m: round 6, items 54 and 59; docs/notes/m8-t5f.md, docs/notes/m8-t5m.md).

  env -C lean lake env lean --run ../scripts/check_statements.lean <suite module>... [--library <library module>...] \
    [--manifest <Ir.doc> <manifest> <IR>]...    the listing
  env -C lean lake env lean --run ../scripts/check_statements.lean --schemas <dir>    the library's schemas and fingerprints, written to <dir>
  env -C lean lake env lean --run ../scripts/check_statements.lean --self-test        the private-name identity listing used by the programs' self-tests

THE LISTING. Imports the modules named (scripts/check-proof-statements.sh and scripts/proofs.sh name them from scripts/proof-suite.sh, the one
definition of the suite: `suite_modules`, every module of the suite, the root and `Models/` included, and, after `--library`, `lean_modules` of
`AchatesProof`) and lists to stdout, by one enumeration of the environment's constants by the module that declares each (no test of a name):

  # check_statements: <n> modules, <m> declarations, <k> without a source range left out, <a> axioms left to the audit, <v> verified, <r> refused, <b> bindings refused; <l> declarations of the library audited
  # left out: <declaration>                                              a declaration of the suite no command wrote (below), one line each
  # left out (axiom, the audit's): <declaration>                         an untagged axiom of the suite, one line each
  statement<TAB><declaration><TAB><template name><TAB><fingerprint>     a declaration of the suite with `@[achates_template "<name>" "<fingerprint>"]`
  statement<TAB><declaration><TAB>-<TAB>-                               a proposition a command wrote, with no such attribute
  witness<TAB><declaration><TAB><theorem>                               a declaration with `@[achates_witness_of <theorem>]`
  module<TAB><declaration><TAB><module>                                 after each statement and each witness: the module that declares it
  refused<TAB><declaration><TAB><reason>                                 a tagged declaration that `AchatesProof.Templates.verify` refuses, then each binding
                                                                        that `AchatesProof.Templates.checkBindings` refuses (below), one line each
  verdict<TAB>bindings<TAB>ok                                           exactly one, the last of the records of the suite: `ok` when `checkBindings` refuses
  verdict<TAB>bindings<TAB>refused                                      nothing, `refused` otherwise (the records above say what)
  axiom<TAB><declaration><TAB><axiom>                                   one line for each pair of a declaration of the suite or of the library and an axiom
                                                                        it depends on (`Lean.collectAxioms`, the transitive closure), in name order
  type<TAB><axiom><TAB><its type>                                       one line for each distinct axiom outside the five the audit knows by name
                                                                        (`propext`, `Classical.choice`, `Quot.sound`, `Lean.ofReduceBool`, `sorryAx`)
  entry<TAB><Ir.doc><TAB><method><TAB><manifest words><TAB><expected>    one per ACCEPTED manifest row; expected is `Sem.expectedWords doc method`
  missing<TAB><Ir.doc><TAB><method>                                      also present when that accepted method is absent from the kernel term of `Ir.doc`
                                                                        The `entry` and `missing` records are the listing's first lines. Before any
                                                                        record, every input module's ordinary and IR extension entries are checked
                                                                        against the inert allow-list. The document is evaluated in bounded definitions
                                                                        built from the kernel values of its input definitions without reducing its
                                                                        data (`wordsAudit`). Each unit is checked for residual input constants.
                                                                        A document `M.doc` is read from the module `M`, which the
                                                                        suite must hold; a document, or a definition of the suite that its term names,
                                                                        that is no safe definition or has `implemented_by`, `extern` or `init` is a
                                                                        refusal (exit 1), and so is a `doc : Sem.Ir.Doc` of the suite that no
                                                                        `--manifest` names
  tv<TAB><theorem>                                                       one per theorem whose type has head `Sem.tv`; a misplaced one also has a refusal

`<n>` is the suite's modules (the positional ones), `<m>` the declarations they declare, `<l>` the declarations of the modules after `--library`. The
`axiom` and `type` lines are for every one of the `<m> + <l>` declarations, internal names included (`_proof_1`, `match_1`, `eq_1`, a proof `_nd`: the
audit of the second opinion's F18 and the reviewer's observation of M8-T5j, O1: a name is no reason to leave a declaration out, and the old listing of
scripts/print_axioms.lean, which went, left out every internal-detail name). Every field that names a declaration uses Lean's full name. In particular,
a private name retains `_private.<module>.0.`, so equal user spellings in different modules remain different declarations. A user's spelling occurs
only in rule data compared with the doc, such as a template name. scripts/audit-axioms.sh reads the `axiom` and `type` lines and the header's counts and decides; the
statement check, scripts/check-proof-statements.sh, reads the rest. A listing with no `--library` audits the suite's declarations alone
(tests/fixtures/review/M8-T1b/run.sh gives a module so).

THE ENCODING (M8-T5v; decision "M8-T5b", round 10, items 97 and 98; docs/notes/m8-t5v.md). A name, a reason and a type are text that this program
prints and two shell programs split on tabs and newlines; a name of the suite can hold a tab or a newline (`Name.toString` quotes a component that is no
identifier in `«…»` and leaves a tab or a newline in it as it is), so a name could make one record read as several (the second opinion's F1,
tests/fixtures/review/M8-T7-r9/). Every field after the kind of every record (`statement`, `witness`, `module`, `refused`, `verdict`, `axiom`, `type`),
and the name of each `# left out` line, goes through `enc`, one function of the UTF-8 bytes of the text: a byte from 0x20 to 0x7E other than `%` is
itself, and every other byte (a control, DEL, a byte of 0x80 and above, `%` itself) is `%` and two uppercase hexadecimal digits. It is injective, and an
encoded field holds no tab, newline or carriage return, so a record is one line of its fields and nothing else. A plain ASCII name is unchanged. The two
readers validate every field (`^([ -$&-~]|%[0-9A-F]{2})*$`, each `%XX` canonical: `XX` below `20`, `7F` and above, or `25`) and decode none: equal
encoded fields are equal names.

THE VERDICT ON THE BINDINGS (M8-T5v). Whether each statement has its witness, in its module, and each witness its statement, is decided here in Lean,
by `AchatesProof.Templates.checkBindings` (M8-T5u) over the declarations of the suite that `verify` accepted in this process (an array kept beside the
count) and nothing else, by `Name` and module index; the shell is given the verdict and the pairs the function returns (one `refused` record each, the
reason the library's), and reads no `witness` or `module` record for a decision. `moduleOf` is the library's, as the `module` records use it.

The type is written by `typeForm`, one line, no universe level: the constants and applications of the type as written, so that `bv_decide`'s
certificate check reads

  type<TAB>P.t._native.bv_decide.ax_5<TAB>Eq Bool (Std.Tactic.BVDecide.Reflect.verifyBVExpr P.t._expr_def_1 P.t._cert_def_1) Bool.true

(found by `#print` on the auxiliary of a theorem that `achates_theorem` elaborates and `bv_decide` proves; docs/notes/m8-t4c.md).

THE STATEMENT RULES, for the declarations of the suite (unchanged by M8-T5m):

The rule has no name in it (round 2, item 20; the second opinion's F1, tests/fixtures/review/M8-T7-r2/ReviewHidden.lean: a rule that skipped
what looks like Lean's own, `_hidden`, `proof_123`, `match_123`, let a theorem tagged `_vacuous` with `pre := fun _ => False` and no witness
disappear). In this order, for every declaration of the modules:
  1. A tag decides, whatever the name: `AchatesProof.templateOf?` is some (a `statement` line with the template and the fingerprint, a proposition
     or not), and `AchatesProof.witnessOf?` is some (a `witness` line). A declaration with both tags has both lines.
  2. An untagged declaration is judged by its kind first (M8-T5h; decision "M8-T5b", round 4, item 32): an `axiomInfo` is left out with a line of its
     own, `# left out (axiom, the audit's): <name>`, counted apart in the header. An axiom cannot be a statement of the suite, whatever wrote it: it has
     no proof. What a proof rests on is the axiom audit's (scripts/audit-axioms.sh, in the same `make proofs` and the same gate step `proofs`): the three
     standard axioms and `bv_decide`'s certificates, by name and type together, and every other axiom refused, so a tree with an axiom the audit
     refuses does not pass, and leaving an axiom out of this listing admits nothing.
  3. Every other untagged declaration is judged by its declaration range (`Lean.declRangeExt.find? env n`): none, and no command of the person wrote
     it, Lean made it (`match_<n>`, `_proof_<n>`, `_unsafe_rec`, `.mutual`, a realized `eq_def` or `eq_<n>`, `injEq`, `sizeOf_spec`, `casesOn`, ...):
     a `# left out:` line, which the shell reads as a comment. Some, and its type is a proposition: `statement<TAB><name><TAB>-<TAB>-`, which the
     shell refuses for the want of a template. Some, and its type is not a proposition: nothing (a definition, a structure's projection).
What was measured, and on what (M8-T5h; docs/notes/m8-t5h.md): the library's modules (round 2: AchatesProof and a probe on Lean v4.34.1) and the snapshot
of the suite's twelve proofs (the three provers' branches on main), every declaration of the statement modules by kind and by whether it has a range.
The two directions are apart. Soundness: every declaration a command of the file wrote has a range (so a hand-written proposition is a statement line
with no template, whatever its name), and the commands that add a declaration without one are refused before any build, by the scan (the allow-list of kinds of lean/AchatesProof/Scan.lean admits no command that adds one)
(M8-T5m: the deny lists went). Completeness: what Lean makes itself has no range, the `bv_decide` certificate
axiom excepted: `bv_decide` declares it, as an axiom, at the tactic call's own range. The kind rule leaves that one to the audit. A theorem that Lean
made with a range would be listed as a statement without a template and refused, and the tree would not pass until this rule is amended with the
measurement (none is known). A name Lean made is left out whatever it looks like, and a name written by hand is a statement whatever it looks like.

THE RECOMPUTATION (M8-T5k; decision "M8-T5b", round 5, item 42; docs/notes/m8-t5k.md; docs/promise/proof-templates.md, section 1). A tag is data, not
evidence: its setter is a public function of the library, so a tag can reach a declaration by a route that runs code, and the listing does not take its
word. For every declaration that has a tag (a statement's or a witness's, whatever its name), this script calls the library's own
`AchatesProof.Templates.verify` (M8-T5j), which recomputes from the tag's record what `achates_theorem` and `achates_witness` computed: the model by
provenance, the binders against the model's domains, each hole closed, of its type and reaching no root, `$fn`'s module, and the declaration's type from
the schema's bytes at the recorded holes (`Expr.equal`); for a witness, the theorem it names and its inputs against `$pre`. It runs in a `TermElabM`
over the environment this script imports, with the extensions loaded (the parser of the schema's text is the imported one). A refusal is a line
`refused<TAB><declaration><TAB><reason>`, the library's message encoded like any other field, after the declaration's other lines;
scripts/check-proof-statements.sh refuses every such line by name and reason. The exit status stays 0 when the listing is written: a refusal is a line,
not a failure of this script. The header counts the declarations that were verified and the ones refused.

The module (M8-T5d; docs/notes/m8-t5d.md): `AchatesProof.Templates.moduleOf` (M8-T5u), `env.getModuleIdxFor?` of the declaration, then the module's
name; the current module's for none (a declaration listed here is imported, so none does not arise). The binding check refuses a witness whose module
differs from its statement's, in Lean (above). The `module` record is a line of its own, not a column of the two lines above:
tests/fixtures/review/M8-T1b/run.sh matches those two lines whole.
Exit 0 when the listing is written, 1 when a module cannot be imported, 2 on a usage error.

THE SCHEMAS (M8-T5f; round 2, item 21). `--schemas <dir>` imports `AchatesProof.Templates` and writes the values that the built library holds:
  <dir>/<name>           each entry of `AchatesProof.Templates.schemas`, the string's bytes as they are (UTF-8, no newline added);
  <dir>/<name>.<k>       the k-th entry (k = 2, 3, ...) of a name that `schemas` holds more than once (`schemas.lookup` takes the first only);
  <dir>/fingerprints.tsv one line `<name><TAB><fingerprint>` for each entry of `AchatesProof.Templates.fingerprints`, in order.
The value is what `achates_theorem` looks up (`schemas.lookup k`, `fingerprints.lookup k`), so a change anywhere in the expression that makes it
changes what scripts/check-proof-statements.sh hashes. A name of an entry that is not a letter followed by letters, digits and underscores (the form
of a template's name in the doc), or a fingerprint that is not 64 lowercase hexadecimal digits, would make a file name or a table line that says
something else: it is refused (`check_statements: REFUSED, ...` on stderr, exit 1) and nothing is written. Exit 0 when the files are written, 1 on
such a refusal, 2 on a usage error or a directory that cannot be written.

It reads the two tags through the functions of `AchatesProof.Templates` (M8-T1b), which writes the attributes:
  AchatesProof.templateOf? (env : Lean.Environment) (decl : Lean.Name) : Option (String × String)   -- (name, fingerprint)
  AchatesProof.witnessOf?  (env : Lean.Environment) (decl : Lean.Name) : Option Lean.Name           -- the theorem named
-/
import Lean
import AchatesProof.Templates
import AchatesProof.TvCheck.Input
import AchatesExec.Sem
open Lean

structure ManifestInput where
  doc : Name
  manifest : System.FilePath
  ir : System.FilePath

def parseManifestInputs : List String → Except String (Array ManifestInput)
  | [] => pure #[]
  | "--manifest" :: doc :: manifest :: ir :: rest => do
    let tail ← parseManifestInputs rest
    pure <| #[{ doc := doc.toName, manifest, ir }] ++ tail
  | _ => throw "each manifest input is --manifest <Ir.doc> <manifest> <IR>"

/-- The validation check and this audit both use the kernel term of `Ir.doc`. Retain the
stronger source discipline established by M12-T7e: every input constant in that term's closure
must also be a safe definition with no alternate implementation. Fuel bounds first inspections
by the environment's constant count plus one. Repeated references use the same inspection. -/
def tvCompiledApart? (env : Environment) (untrusted : Array Name) (doc : Name) : Option (Name × String) := Id.run do
  let mut seen : NameSet := {}
  let mut todo : Array Name := #[doc]
  let mut fuel := env.constants.fold (init := 1) fun n _ _ => n + 1
  while !todo.isEmpty do
    let n := todo.back!
    todo := todo.pop
    if seen.contains n then continue
    if fuel == 0 then return some (n, "closure walk exhausted before every term was inspected")
    fuel := fuel - 1
    seen := seen.insert n
    if n == ``Lean.reduceBool || n == ``Lean.reduceNat || n == ``Lean.ofReduceBool || n == ``Lean.ofReduceNat then return some (n, "invokes native reduction on its term")
    let some i := env.getModuleIdxFor? n | continue
    unless untrusted.contains env.header.moduleNames[i.toNat]! do continue
    let some ci := env.find? n | continue
    todo := todo ++ ci.type.getUsedConstants
    match ci with
    | .defnInfo d =>
      if d.safety != .safe then return some (n, "is no safe definition")
      if (Compiler.getImplementedBy? env n).isSome then return some (n, "has the attribute implemented_by")
      if isExtern env n then return some (n, "has the attribute extern")
      if hasInitAttr env n || isIOUnitInitFn env n then return some (n, "has the attribute init")
      todo := todo ++ d.value.getUsedConstants
    | .ctorInfo _ | .inductInfo _ | .recInfo _ => pure ()
    | _ => return some (n, "is no definition")
  return none

/-- Native reduction is the one later listing operation that evaluates compiled code named by a
term. Inspect every expression that WHNF can reach from an input declaration, including recursor
rules (which are not a `ConstantInfo` value), before the extension-enabled listing begins. The two
`ofReduce` axioms are included because their trusted types contain the corresponding native
reduction application. Theorem and opaque values are not unfolded by the listing; their types are
still inspected below. -/
def inputNativeReduction? (env : Environment) (untrusted : Array Name) : Option (Name × Name × String) :=
  env.constants.fold (init := none) fun found owner ci =>
    if found.isSome then found else
    match env.getModuleIdxFor? owner with
    | none => none
    | some i =>
      if !untrusted.contains env.header.moduleNames[i.toNat]! then none else
      let nativeIn? (e : Expr) := e.getUsedConstants.find? fun n =>
        n == ``Lean.reduceBool || n == ``Lean.reduceNat ||
        n == ``Lean.ofReduceBool || n == ``Lean.ofReduceNat
      if let some n := nativeIn? ci.type then some (owner, n, "type") else
      match ci with
      | .defnInfo d => (nativeIn? d.value).map fun n => (owner, n, "value")
      | .recInfo r =>
        r.rules.foldl (init := none) fun found rule =>
          found.orElse fun _ => (nativeIn? rule.rhs).map fun n => (owner, n, "recursor rule")
      | _ => none

def tvWordText (w : Sem.Word) : String := match w with
  | .nonnull i => s!"nonnull({i})" | .unshared i => s!"unshared({i})"
  | .disjoint i j => s!"disjoint({i},{j})" | .inRange i => s!"in_range({i})"
  | .clinitOk => "clinit_ok" | .extractedConstants => "extracted_constants" | .closedWorld => "closed_world"
  | .noStackOverflow => "no_stack_overflow" | .noOom => "no_oom"
def tvWordsText (xs : List Sem.Word) : String := ",".intercalate (xs.map tvWordText)

def tvDocArg? (ci : ConstantInfo) : Option Expr := do
  match ci with | .thmInfo _ => pure () | _ => none
  let .const n _ := ci.type.getAppFn | none
  if n != ``Sem.tv then none else
  let args := ci.type.getAppArgs
  if args.size == 7 then some args[1]! else none

def tvConstName? : Expr → Option Name | .const n _ => some n | _ => none

/-- A generated theorem belongs only to the `Tv` sibling of the model `Ir`
module whose document its statement names. -/
def tvModuleRefusal? (decl actual doc : Name) : Option String :=
  if doc.getString! != "doc" || doc.getPrefix.getString! != "Ir" then
    some s!"Sem.tv theorem {decl}'s document {doc} is not a model Ir.doc"
  else
    let expected := doc.getPrefix.getPrefix.str "Tv"
    if actual == expected then none
    else some s!"Sem.tv theorem {decl} is declared in module {actual}, not its model's Tv module {expected}"

structure TvDeclarationCheck where
  decl : Name
  doc : Name
  refusal? : Option String

/-- The suite and library declarations in the order used by every later listing pass. -/
def listingDeclarations (env : Environment) (suite library : Array Name) : Array Name × Array Name :=
  let (named, audited) : Array Name × Array Name := env.constants.fold (init := (#[], #[])) fun (named, audited) n _ =>
    match env.getModuleIdxFor? n with
    | some i =>
      let m := env.header.moduleNames[i.toNat]!
      if suite.contains m then (named.push n, audited.push n) else if library.contains m then (named, audited.push n) else (named, audited)
    | none => (named, audited)
  let byName : Name → Name → Bool := fun a b => decide (a.toString < b.toString)
  (named.qsort byName, audited.qsort byName)

/-- Refusals decided solely by input declarations. Run them on the inert environment before any
input term is reduced, evaluated or elaborated; cache the result so the record-producing pass does
not repeat a refusal after those operations. -/
def inputDeclarationChecks (env : Environment) (named : Array Name)
    (manifests : Array ManifestInput) : Except String (Array TvDeclarationCheck) := Id.run do
  let mut tvChecks : Array TvDeclarationCheck := #[]
  for n in named do
    let some ci := env.find? n | continue
    if ci.type == mkConst ``Sem.Ir.Doc && n.getString! == "doc" && !manifests.any (·.doc == n) then
      return .error s!"the document {n} has no --manifest input: its ACCEPTED manifest entries would not be audited"
    match tvDocArg? ci with
    | some docExpr =>
      let some docName := tvConstName? docExpr
        | return .error s!"{n}: Sem.tv's document is not a constant"
      tvChecks := tvChecks.push {
        decl := n
        doc := docName
        refusal? := tvModuleRefusal? n (AchatesProof.Templates.moduleOf env n) docName
      }
    | none => pure ()
  return .ok tvChecks

/-- A template's name, as the doc spells it: a letter, then letters, digits and underscores (ASCII). -/
def isTemplateName (s : String) : Bool :=
  match s.toList with
  | c :: cs => (c.isUpper || c.isLower) && cs.all fun d => d.isUpper || d.isLower || d.isDigit || d == '_'
  | [] => false

/-- A SHA-256 fingerprint as `sha256sum` prints it: 64 lowercase hexadecimal digits. -/
def isFingerprint (s : String) : Bool :=
  s.length == 64 && s.all fun c => c.isDigit || ('a' ≤ c && c ≤ 'f')

/-- An uppercase hexadecimal digit. -/
def hexDigit (d : Nat) : Char := if d < 10 then Char.ofNat (48 + d) else Char.ofNat (55 + d)

/-- The encoding of a field (M8-T5v; the header): of the UTF-8 bytes of the text, a byte from 0x20 to 0x7E other than `%` is itself and every other byte
(a control, DEL, a byte of 0x80 and above, `%`) is `%` and two uppercase hexadecimal digits. Injective; the result holds no tab, newline or carriage return. -/
def enc (s : String) : String :=
  s.toUTF8.data.foldl (init := "") fun acc b =>
    if 0x20 ≤ b ∧ b ≤ 0x7E ∧ b ≠ 0x25 then acc.push (Char.ofNat b.toNat)
    else ((acc.push '%').push (hexDigit (b.toNat / 16))).push (hexDigit (b.toNat % 16))

/-- A record of the listing: its kind, then its fields, each encoded, separated by tabs. Every record the listing prints goes through here, so that no field
is written unencoded (the header). -/
def record (kind : String) (fields : List String) : String := "\t".intercalate (kind :: fields.map enc)

/-- A declaration as the text of a field: Lean's full name, including a private declaration's module prefix. -/
def declarationText (n : Name) : String := toString n

/-- The persistent extensions whose import function only folds inert data into an environment
state. This is the complete set carried by the honest suite and fixture packages measured for
M12-T7f. In particular it excludes initializer, parser, macro and elaborator extensions. -/
def admittedInputExtensions : List Name :=
  [`AchatesProof.Templates.templateAttr,
   `AchatesProof.Templates.witnessAttr,
   `Lean.backwardDefeqAttr,
   `Lean.Compiler.inlineAttrs,
   `Lean.Compiler.LCNF.baseExt,
   `Lean.Compiler.LCNF.impureSigExt,
   `Lean.Compiler.LCNF.monoExt,
   `Lean.Compiler.LCNF.monoTypeExt,
   `Lean.Compiler.LCNF.specExtension,
   `Lean.Compiler.LCNF.UnreachableBranches.functionSummariesExt,
   `Lean.auxRecExt,
   `Lean.declRangeExt,
   `Lean.deprecatedModuleExt,
   `Lean.docStringExt,
   `Lean.Elab.PartialFixpoint.eqnInfoExt,
   `Lean.Elab.Term.elabAsElim,
   `Lean.Elab.WF.eqnInfoExt,
   `Lean.IR.declMapExt,
   `Lean.Linter.lintLogExt,
   `Lean.Meta.completionBlackListExt,
   `Lean.Meta.Grind.grindExt,
   `Lean.Meta.instanceExtension,
   `Lean.Meta.Match.Extension.extension,
   `Lean.Meta.simpExtension,
   `Lean.noConfusionExt,
   `Lean.projectionFnInfoExt,
   `Lean.protectedExt,
   "_private.Lean.AuxRecursor.0.Lean.sparseCasesOnExt".toName,
   "_private.Lean.Compiler.LCNF.MonoTypes.0.Lean.Compiler.LCNF.trivialStructureInfoExt".toName,
   "_private.Lean.Compiler.LCNF.Specialize.0.Lean.Compiler.LCNF.Specialize.specCacheExt".toName,
   "_private.Lean.Compiler.LCNF.ToImpureType.0.Lean.Compiler.LCNF.ctorLayoutExt".toName,
   "_private.Lean.Compiler.LCNF.ToImpureType.0.Lean.Compiler.LCNF.impureTrivialStructureInfoExt".toName,
   "_private.Lean.Compiler.LCNF.ToImpureType.0.Lean.Compiler.LCNF.impureTypeExt".toName,
   "_private.Lean.Compiler.ModPkgExt.0.Lean.modPkgExt".toName,
   "_private.Lean.DocString.Extension.0.Lean.moduleDocExt".toName,
   "_private.Lean.ExtraModUses.0.Lean.extraModUses".toName,
   "_private.Lean.Meta.Constructions.SparseCasesOn.0.Lean.Meta.sparseCasesOnInfoExt".toName,
   "_private.Lean.Namespace.0.Lean.namespacesExt".toName,
   "_private.Lean.Structure.0.Lean.structureExt".toName,
   "_private.Lean.Util.CollectAxioms.0.Lean.exportedAxiomsExt".toName,
   `recExt,
   `reducibilityCore,
   `sineQueNon,
   `symbolFrequency]

def pathInside (dir path : System.FilePath) : Bool :=
  let d := dir.toString
  let p := path.toString
  p == d || p.startsWith (d ++ "/")

def checkoutLibraryModule (module : Name) : Bool :=
  module.getRoot == `AchatesExec || module.getRoot == `AchatesProof

/-- Whether the module Lean actually resolved is an input rather than the pinned toolchain or the
checkout's AchatesExec/AchatesProof library. Both the root and the real file path must agree. -/
def inputModule (checkoutLib toolchainLib : System.FilePath) (module : Name) : IO Bool := do
  let path ← IO.FS.realPath (← findOLean module)
  return !pathInside toolchainLib path && !(checkoutLibraryModule module && pathInside checkoutLib path)

def checkProgramImports (root sysroot : System.FilePath) : IO Bool := do
  let checkoutLib ← IO.FS.realPath (root / "lean/.lake/build/lib/lean")
  let toolchainLib ← IO.FS.realPath (sysroot / "lib/lean")
  for module in #[`Lean, `AchatesProof.Templates, `AchatesProof.TvCheck.Input, `AchatesExec.Sem] do
    let path ← IO.FS.realPath (← findOLean module)
    let expected := if module.getRoot == `Lean then toolchainLib else checkoutLib
    unless pathInside expected path do
      IO.eprintln s!"check_statements: REFUSED, program import {module}: Lean resolved {path}, outside {expected}"
      return false
  return true

def refusedExtension? (where_ : String)
    (entries : Array (Name × Array EnvExtensionEntry)) : Option (Name × String) := do
  for (extension, values) in entries do
    if !values.isEmpty && !admittedInputExtensions.contains extension then
      return (extension, where_)
  none

/-- Import every named module without extensions, classify it by the real `.olean` Lean resolved,
and reject every non-inert extension entry of an input module. The `.olean` and `.ir` parts are both
checked before any listing record is written or any import with extensions is attempted. -/
unsafe def inertInputPreflight (root sysroot : System.FilePath) (env : Environment) : IO (Option (Array Name)) := do
  let checkoutLib ← IO.FS.realPath (root / "lean/.lake/build/lib/lean")
  let toolchainLib ← IO.FS.realPath (sysroot / "lib/lean")
  let extensions ← persistentEnvExtensionsRef.get
  let mut inputs : Array Name := #[]
  for h : i in [:env.header.moduleNames.size] do
    let module := env.header.moduleNames[i]
    unless ← inputModule checkoutLib toolchainLib module do continue
    inputs := inputs.push module
    if let some (extension, where_) := refusedExtension? ".olean" env.header.moduleData[i]!.entries then
      IO.eprintln s!"check_statements: REFUSED, input module {module}: extension {extension} in {where_} is not inert"
      return none
    for extension in extensions do
      let values := extension.getModuleIREntries env i
      if !values.isEmpty && !admittedInputExtensions.contains extension.name then
        IO.eprintln s!"check_statements: REFUSED, input module {module}: extension {extension.name} in .ir is not inert"
        return none
  return some inputs

/-- The library's own recomputation of a tagged declaration (M8-T5k; the header): `none` when `AchatesProof.Templates.verify` accepts it, the reason
(unencoded; the record's field encodes it) when it refuses. An exception of the run, and an error that the run logged instead of throwing, are both a refusal. -/
def verifyTagged (env : Environment) (n : Name) : IO (Option String) := do
  let ctx : Core.Context := { fileName := "<check_statements>", fileMap := default }
  try
    let ((), s) ← ((((AchatesProof.Templates.verify n).run').run' : CoreM Unit)).toIO ctx { env }
    match s.messages.toList.find? (·.severity == .error) with
    | some m => return some (← m.data.toString)
    | none => return none
  catch e => return some (toString e)

/-- The axioms the audit knows by name: it asks for no type of them. -/
def knownAxioms : List Name := [`propext, `Classical.choice, `Quot.sound, `Lean.ofReduceBool, `sorryAx]

/-- A type on one line, as the audit reads it: a constant by its name (no universe level), an application as its function and its arguments (an
argument that is itself an application in parentheses), any other term as the name of its kind in angle brackets (`<forallE>`, `<lam>`, `<lit>`, …),
which no rule of the audit accepts. -/
partial def typeForm (e : Expr) : String :=
  match e with
  | .const n _ => n.toString
  | .app .. =>
    let args := e.getAppArgs.toList.map fun a => if a.isApp then s!"({typeForm a})" else typeForm a
    " ".intercalate (typeForm e.getAppFn :: args)
  | _ => s!"<{e.ctorName}>"

/-- Refuse every manifest/document shape and unsafe document closure before the words audit reduces
its first input term. -/
def wordsAuditPreflight (env : Environment) (inputModules suite : Array Name)
    (manifests : Array ManifestInput) : IO UInt32 := do
  if manifests.isEmpty then return 0
  for input in manifests do
    unless suite.contains input.doc.getPrefix do
      IO.eprintln s!"check_statements: manifest document {input.doc} is not declared by a suite module"
      return 1
  for input in manifests do
    let declared := (env.getModuleIdxFor? input.doc).map fun i => env.header.moduleNames[i.toNat]!
    unless declared == some input.doc.getPrefix do
      IO.eprintln s!"check_statements: manifest document {input.doc} is not declared by a suite module"
      return 1
    let some ci := env.find? input.doc | unreachable!
    unless ci.type == mkConst ``Sem.Ir.Doc do
      IO.eprintln s!"check_statements: manifest document {input.doc} is not a Sem.Ir.Doc"
      return 1
    if let some (n, why) := tvCompiledApart? env inputModules input.doc then
      IO.eprintln s!"check_statements: manifest document {input.doc} cannot be audited: {n} {why}, so its compiled code is not its term"
      return 1
  return 0

private def wordsUnitNodes : Nat := 192
private def wordsPieceNodes : Nat := 48

/-- Count expression occurrences, stopping once the budget is spent. The node count includes
the expressions under binders and metadata. -/
private partial def spendWordsNodes (budget : Nat) (e : Expr) : Option Nat := do
  if budget == 0 then none else
    let rest := budget - 1
    match e with
    | .app f a | .lam _ f a _ | .forallE _ f a _ =>
      spendWordsNodes (← spendWordsNodes rest f) a
    | .letE _ t v b _ =>
      spendWordsNodes (← spendWordsNodes (← spendWordsNodes rest t) v) b
    | .mdata _ b | .proj _ _ b => spendWordsNodes rest b
    | _ => some rest

private def scanWordsUnit (env : Environment) (inputModules : Array Name) (e : Expr) : MetaM Unit := do
  for constant in e.getUsedConstants do
    if let some idx := env.getModuleIdxFor? constant then
      let module := env.header.moduleNames[idx.toNat]!
      if inputModules.contains module then
        -- M12-T7f's refusal text is part of the listing's stable record.
        throwError "the reduced term still names input constant {constant} from {module}"

/-- Close over any locals used by a cut, then check the actual declaration sent to the compiler.
The noinline attribute keeps the definition a compilation boundary for its users. -/
private def compileWordsUnit (env : Environment) (inputModules : Array Name)
    (value : Expr) (expectedType : Option Expr := none) : MetaM Expr := withCurrHeartbeats do
  scanWordsUnit env inputModules value
  let type ← Meta.inferType value
  if let some expected := expectedType then
    unless ← Meta.isDefEq type expected do
      throwError "unexpected type in words audit: {type}"
  let unit ← Meta.Closure.mkValueTypeClosure type value false
  unless ((spendWordsNodes wordsUnitNodes unit.type).bind (spendWordsNodes · unit.value)).isSome do
    throwError "words audit unit exceeds {wordsUnitNodes} expression nodes"
  scanWordsUnit env inputModules unit.type
  scanWordsUnit env inputModules unit.value
  let name := mkPrivateName (← getEnv) (← mkFreshUserName `wordsUnit)
  let decl := Declaration.defnDecl {
    name, levelParams := unit.levelParams.toList, type := unit.type,
    value := unit.value, hints := .opaque, safety := .safe }
  addDecl decl
  modifyEnv (markMeta · name)
  Meta.setInlineAttribute name .noinline
  compileDecl decl
  return mkAppN (mkConst name unit.levelArgs.toList) unit.exprArgs

private def boundWordsPiece (env : Environment) (inputModules : Array Name) (e : Expr) : MetaM Expr := do
  if (spendWordsNodes wordsPieceNodes e).isSome then return e
  compileWordsUnit env inputModules e

/-- Replace input definitions by their kernel values and cut larger subexpressions into
independently compiled definitions, in dependency order. `wordsAuditPreflight` has checked
the input definition closure and `inputNativeReduction?` has run. The compiler sees only
the rewritten pieces. The walk introduces locals without instance checks so heartbeat checks
run within a compilation unit. The executable flatten helper builds the combined list at runtime. -/
private partial def closeWordsTerm (env : Environment) (inputModules : Array Name) (e : Expr)
    (expanding : NameSet := {}) : MetaM Expr := do
  let close := fun e => closeWordsTerm env inputModules e expanding
  let piece ← match e with
  | .const n us =>
    -- `List.flatten` is the writer's one logical, noncomputable list helper.  Its
    -- `@[csimp]` theorem `List.flatten_eq_flattenTR` proves this executable spelling equal.
    if n == ``List.flatten then return .const ``List.flattenTR us
    let input := (env.getModuleIdxFor? n).any fun i =>
      inputModules.contains env.header.moduleNames[i.toNat]!
    if !input then return e
    if expanding.contains n then throwError "input definition closure is recursive at {n}"
    match env.find? n with
    | some (.defnInfo d) =>
      unless d.levelParams.length == us.length do
        throwError "input definition {n} has {d.levelParams.length} level parameters but its occurrence has {us.length}"
      let value := d.value.instantiateLevelParams d.levelParams us
      return ← closeWordsTerm env inputModules value (expanding.insert n)
    | _ => return e
  | .app f a =>
    pure (.app (← close f) (← close a))
  | .lam n t b bi =>
    let t ← close t
    Meta.withLocalDeclNoLocalInstanceUpdate n bi t fun x => do
      let b ← close (b.instantiate1 x)
      pure (.lam n t (b.abstract #[x]) bi)
  | .forallE n t b bi =>
    let t ← close t
    Meta.withLocalDeclNoLocalInstanceUpdate n bi t fun x => do
      let b ← close (b.instantiate1 x)
      pure (.forallE n t (b.abstract #[x]) bi)
  | .letE n t v b nondep =>
    let t ← close t
    let v ← close v
    let id ← mkFreshFVarId
    -- Extend the context as withLetDeclImp does before its local instance check.
    withReader (fun (ctx : Meta.Context) => { ctx with lctx := ctx.lctx.mkLetDecl id n t v nondep }) do
      let x := mkFVar id
      let b ← close (b.instantiate1 x)
      pure (.letE n t v (b.abstract #[x]) nondep)
  | .mdata md b => pure (.mdata md (← close b))
  | .proj n i b => pure (.proj n i (← close b))
  | _ => return e
  boundWordsPiece env inputModules piece

private unsafe def evalWordsDoc (env : Environment) (inputModules : Array Name) (doc : Name) :
    MetaM Sem.Ir.Doc :=
  -- Use Meta.evalExpr's synchronous compilation settings so a unit is ready before its users.
  withOptions (Elab.async.set · false) <|
  withOptions (Compiler.compiler.postponeCompile.set · false) <|
  withOptions (Compiler.compiler.relaxedMetaCheck.set · true) do
    let value ← closeWordsTerm env inputModules (mkConst doc)
    let root ← compileWordsUnit env inputModules value (some (mkConst ``Sem.Ir.Doc))
    let .const name [] := root | throwError "words audit did not close the document"
    Lean.evalConst Sem.Ir.Doc name

/-- THE WORDS AUDIT, run before any listing record and after `wordsAuditPreflight`. The route passes
the same manifest and IR that its validation check read immediately before this listing; the trusted
input parser supplies every ACCEPTED manifest row and its words; Ir.entries is deliberately no input:
an uncovered row and a package whose table is empty are still audited. `env` is the inert environment
already checked by `inertInputPreflight`. The units compiled by this program contain kernel values
and references to earlier units, so no compiled code of an input module is evaluated. -/
unsafe def wordsAudit (env : Environment) (inputModules : Array Name)
    (manifests : Array ManifestInput) : IO UInt32 := do
  if manifests.isEmpty then return 0
  let ctx : Core.Context := { fileName := "<check_statements>", fileMap := default }
  let mut lines : Array String := #[]
  for input in manifests do
    try
      let (doc, _) ← (evalWordsDoc env inputModules input.doc).toIO ctx { env }
      let manifest ← AchatesProof.TvCheck.readJson input.manifest
      let ir ← AchatesProof.TvCheck.readJson input.ir
      let methods ← AchatesProof.TvCheck.readMethods manifest ir
      for method in methods do
        lines := lines.push (record "entry" [declarationText input.doc, method.id, tvWordsText method.words,
          tvWordsText (Sem.expectedWords doc method.id)])
        if (Sem.method doc method.id).isNone then
          lines := lines.push (record "missing" [declarationText input.doc, method.id])
    catch e =>
      IO.eprintln s!"check_statements: cannot audit {input.manifest} against {input.doc}: {e}"
      return 1
  for line in lines do IO.println line
  (← IO.getStdout).flush
  return 0

/-- The listing: `suite` are the modules whose declarations get the statement rules, `library` the modules whose declarations are audited besides (the header). -/
unsafe def listing (suite library : Array Name) (manifests : Array ManifestInput) : IO UInt32 := do
  let checkout? ← IO.getEnv "ACHATES_LISTING_CHECKOUT"
  let root ← match checkout? with
    | some checkout => IO.FS.realPath (System.FilePath.mk checkout)
    | none =>
      -- Old review drivers run the checked script directly through the checkout's own
      -- `lake env`.  Lake puts that package's build before the inherited LEAN_PATH; recover
      -- only this form here, then `checkProgramImports` below verifies the real files that won.
      let cwd ← IO.FS.realPath (← IO.currentDir)
      if cwd.fileName != some ("le" ++ "an") then
        IO.eprintln "check_statements: REFUSED, ACHATES_LISTING_CHECKOUT is absent and the current directory is not the checkout's lean directory"
        return 1
      let some root := cwd.parent | do
        IO.eprintln "check_statements: REFUSED, the checkout's lean directory has no parent"
        return 1
      pure root
  let sysroot ← findSysroot
  initSearchPath sysroot
  unless ← checkProgramImports root sysroot do return 1
  let inertEnv ← try importModules ((suite ++ library).map fun m => { module := m : Import }) {} (loadExts := false) catch e =>
    IO.eprintln s!"check_statements: cannot import inert modules: {e}"
    return 1
  let some inputModules ← inertInputPreflight root sysroot inertEnv | return 1
  if let some (owner, native, where_) := inputNativeReduction? inertEnv inputModules then
    IO.eprintln s!"check_statements: input declaration {owner}'s {where_} names {native}, so a later listing reduction could run input-module compiled code"
    return 1
  let (named, audited) := listingDeclarations inertEnv suite library
  let preflight ← wordsAuditPreflight inertEnv inputModules suite manifests
  if preflight != 0 then return preflight
  let tvChecks ← match inputDeclarationChecks inertEnv named manifests with
    | .ok checks => pure checks
    | .error why =>
      IO.eprintln s!"check_statements: {why}"
      return 1
  let words ← wordsAudit inertEnv inputModules manifests
  if words != 0 then return words
  -- The extensions are loaded only after the inert preflight. `verify` needs the checkout library's parsers and attributes; every input entry admitted above
  -- has an import function that folds inert data and evaluates no constant named by an entry.
  enableInitializersExecution
  let env ← try importModules ((suite ++ library).map fun m => { module := m : Import }) {} (loadExts := true) catch e =>
    IO.eprintln s!"check_statements: cannot import: {e}"
    return 1
  -- One enumeration (M8-T5m; decision "M8-T5b", round 6, items 54 and 59): every constant of the inert environment, by the module that declares it, no test of a name.
  -- The extension-enabled import changes extension state, not the constants enumerated above.
  let ctx : Core.Context := { fileName := "<check_statements>", fileMap := default }
  let mut left : Array Name := #[]
  let mut axioms : Array Name := #[]
  let mut lines : Array String := #[]
  let mut verifiedNames : Array Name := #[]
  let mut refused := 0
  for n in named do
    let some ci := env.find? n | continue
    match tvChecks.find? (·.decl == n) with
    | some check =>
      lines := lines.push (record "tv" [declarationText n])
      if let some why := check.refusal? then
        refused := refused + 1
        lines := lines.push (record "refused" [declarationText n, why])
    | none =>
      let tpl := AchatesProof.templateOf? env n
      let wit := AchatesProof.witnessOf? env n
      if tpl.isSome || wit.isSome then
        if let some (name, fp) := tpl then lines := lines.push (record "statement" [declarationText n, name, fp])
        if let some t := wit then lines := lines.push (record "witness" [declarationText n, declarationText t])
        lines := lines.push (record "module" [declarationText n, toString (AchatesProof.Templates.moduleOf env n)])
        match ← verifyTagged env n with
        | none => verifiedNames := verifiedNames.push n
        | some why =>
          refused := refused + 1
          lines := lines.push (record "refused" [declarationText n, why])
      else
        -- The kind before the range (M8-T5h): an axiom is the audit's, whatever its range (`bv_decide`'s certificate carries the tactic call's).
        match ci with
        | .axiomInfo _ => axioms := axioms.push n
        | _ =>
          match declRangeExt.find? env n with
          | none => left := left.push n
          | some _ =>
            let (isProp, _) ← (Meta.isProp ci.type).toIO ctx { env }
            if isProp then
              lines := lines.push (record "statement" [declarationText n, "-", "-"])
              lines := lines.push (record "module" [declarationText n, toString (AchatesProof.Templates.moduleOf env n)])
  -- The bindings (M8-T5v; the header): decided by the library over the declarations `verify` accepted just above, and over nothing else.
  let failures := AchatesProof.Templates.checkBindings env verifiedNames
  for (d, why) in failures do
    lines := lines.push (record "refused" [declarationText d, why])
  lines := lines.push (record "verdict" ["bindings", if failures.isEmpty then "ok" else "refused"])
  IO.println s!"# check_statements: {suite.size} modules, {named.size} declarations, {left.size} without a source range left out, {axioms.size} axioms left to the audit, {verifiedNames.size} verified, {refused} refused, {failures.size} bindings refused; {audited.size - named.size} declarations of the library audited"
  for n in left do
    IO.println s!"# left out: {enc (declarationText n)}"
  for n in axioms do
    IO.println s!"# left out (axiom, the audit's): {enc (declarationText n)}"
  for l in lines do
    IO.println l
  -- The axioms of every declaration of both lists (`Lean.collectAxioms`, the transitive closure), in name order; then the type of each axiom the audit does not know by name.
  let mut used : NameSet := {}
  for n in audited do
    let (axs, _) ← (collectAxioms (m := CoreM) n).toIO ctx { env }
    for a in (axs : Array Name).qsort (fun a b => a.toString < b.toString) do
      IO.println (record "axiom" [declarationText n, toString a])
      used := used.insert a
  for a in used.toList.toArray.qsort (fun a b => a.toString < b.toString) do
    unless knownAxioms.contains a do
      match env.find? a with
      | some ci => IO.println (record "type" [toString a, typeForm ci.type])
      | none => IO.println (record "type" [toString a, "<missing>"])
  return 0

/-- The private-name identity plant: the same user spelling in two modules is two declaration fields. Its stdout is a complete listing that the gate's
self-test feeds to the real audit, pinning that the two records are accepted rather than deduplicated or conflated. -/
def selfTest : IO UInt32 := do
  let preserve := "_private.AchatesProof.Tv.Preserve.0.Sem.runStmt.match_29.eq_1".toName
  let step := "_private.AchatesProof.Tv.Step.0.Sem.runStmt.match_29.eq_1".toName
  let expectedUser := "Sem.runStmt.match_29.eq_1".toName
  unless privateToUserName? preserve == some expectedUser && privateToUserName? step == some expectedUser do
    IO.eprintln "check_statements self-test FAIL: the two private names do not have one user spelling"
    return 1
  let preserveRecord := record "axiom" [declarationText preserve, "propext"]
  let stepRecord := record "axiom" [declarationText step, "propext"]
  if preserveRecord == stepRecord then
    IO.eprintln "check_statements self-test FAIL: private declarations in two modules have one declaration field"
    return 1
  let tvDecl := "p.A.f.tv".toName
  let tvDoc := "ProofRegression.Models.java.spec.A.Ir.doc".toName
  let tvModule := "ProofRegression.Models.java.spec.A.Tv".toName
  unless tvModuleRefusal? tvDecl tvModule tvDoc == none &&
      tvModuleRefusal? tvDecl "ProofRegression.Other".toName tvDoc ==
        some "Sem.tv theorem p.A.f.tv is declared in module ProofRegression.Other, not its model's Tv module ProofRegression.Models.java.spec.A.Tv" do
    IO.eprintln "check_statements self-test FAIL: a Sem.tv theorem's module is not its model's Tv sibling"
    return 1
  let ordinary (name : String) (ty : Sem.Ty) : Sem.Ir.Param := { name, ty }
  let marker (name : String) : Sem.Ir.Param := { name, ty := .other "Lmarker;", kind := .marker }
  let leaf : Sem.Ir.Class := { name := "p.Leaf", kind := "class" }
  let node : Sem.Ir.Class := { name := "p.Node", kind := "class", «sealed» := some ["p.V"] }
  let holder : Sem.Ir.Class := { name := "p.Holder", fields := [{ name := "n", ty := .cls "p.Node" }] }
  let variant : Sem.Ir.Class := { name := "p.V", super := "p.Node" }
  let helperBody : List Sem.Ir.Stmt :=
    [Sem.Ir.Stmt.assign "x" (Sem.Ir.Expr.load (Sem.Ir.Place.static "p.S" "x" .I)) false,
      Sem.Ir.Stmt.ret none]
  let helper : Sem.Ir.Method := { id := "p.C#helper()V", body := helperBody }
  let ctorId := "p.C#<init>(Lp/Leaf;ZLmarker;)V"
  let ctorMethod : Sem.Ir.Method :=
    { id := ctorId,
      params := [ordinary "this" (.cls "p.C"), ordinary "leaf" (.cls "p.Leaf"), ordinary "z" .Z, marker "tag"],
      body := [.ite (.cmp "icmpeq" (.const .I "0") (.const .I "1"))
        [.call "p.C#helper()V" [] (some "cha")] [], .ret none] }
  let doc : Sem.Ir.Doc := { methods := [.lifted ctorMethod, .lifted helper], classes := [leaf] }
  let ctorWant := "nonnull(1),unshared(1),in_range(2),clinit_ok,extracted_constants,closed_world,no_stack_overflow,no_oom"
  unless tvWordsText (Sem.expectedWords doc ctorMethod.id) == ctorWant do
    IO.eprintln s!"check_statements self-test FAIL: constructor receiver/marker, dead CHA call or transitive static read: {tvWordsText (Sem.expectedWords doc ctorMethod.id)}"
    return 1
  let nodeMethod : Sem.Ir.Method := { id := "p.C#node(Lp/Holder;)V", params := [ordinary "h" (.cls "p.Holder")], body := [.ret none] }
  let nodeDoc : Sem.Ir.Doc := { methods := [.lifted nodeMethod], classes := [holder, node, variant] }
  unless (Sem.expectedWords nodeDoc nodeMethod.id).contains .closedWorld do
    IO.eprintln "check_statements self-test FAIL: class-field closure did not reach a sealed node"
    return 1
  let constMethod : Sem.Ir.Method :=
    { id := "p.C#constant()V",
      locals := [{ name := "x", ty := .I }], body := [.assign "x" (.const (.cls "p.Leaf") "null") false, .ret none] }
  let constDoc : Sem.Ir.Doc := { methods := [.lifted constMethod], classes := [leaf] }
  if (Sem.expectedWords constDoc constMethod.id).contains .closedWorld then
    IO.eprintln "check_statements self-test FAIL: the class type of a const entered the closed_world name set"
    return 1
  IO.println "# check_statements: 0 modules, 0 declarations, 0 without a source range left out, 0 axioms left to the audit, 0 verified, 0 refused, 0 bindings refused; 2 declarations of the library audited"
  IO.println preserveRecord
  IO.println stepRecord
  return 0

/-- The library's schemas and fingerprints, written to `dir` (the header). -/
def writeSchemas (dir : String) : IO UInt32 := do
  initSearchPath (← findSysroot)
  -- The values are the library's own: this script imports `AchatesProof.Templates`, and the interpreter runs its compiled definitions.
  let schemas : List (String × String) := AchatesProof.Templates.schemas
  let fingerprints : List (String × String) := AchatesProof.Templates.fingerprints
  let mut refused := false
  for (name, _) in schemas do
    unless isTemplateName name do
      IO.eprintln s!"check_statements: REFUSED, a schemas entry named {repr name}: a name is a letter, then letters, digits and underscores"; refused := true
  for (name, fp) in fingerprints do
    unless isTemplateName name do
      IO.eprintln s!"check_statements: REFUSED, a fingerprints entry named {repr name}: a name is a letter, then letters, digits and underscores"; refused := true
    unless isFingerprint fp do
      IO.eprintln s!"check_statements: REFUSED, the fingerprints entry {repr name} has the value {repr fp}: it is not 64 lowercase hexadecimal digits"; refused := true
  if refused then return 1
  try
    IO.FS.createDirAll dir
    let mut seen : Std.HashMap String Nat := {}
    for (name, bytes) in schemas do
      let k := seen.getD name 0 + 1
      seen := seen.insert name k
      let file := if k == 1 then name else s!"{name}.{k}"
      IO.FS.writeBinFile (System.FilePath.mk dir / file) bytes.toUTF8
    let table := String.join (fingerprints.map fun (name, fp) => s!"{name}\t{fp}\n")
    IO.FS.writeBinFile (System.FilePath.mk dir / "fingerprints.tsv") table.toUTF8
  catch e =>
    IO.eprintln s!"check_statements: cannot write {dir}: {e}"
    return 2
  IO.println s!"# check_statements: {schemas.length} schemas and {fingerprints.length} fingerprints written to {dir}"
  return 0

unsafe def main (args : List String) : IO UInt32 := do
  match args with
  | [] =>
    IO.eprintln "usage: lake env lean --run scripts/check_statements.lean <suite module>... [--library <library module>...] [--manifest <Ir.doc> <manifest> <IR>]... | --schemas <dir> | --self-test"
    return 2
  | ["--self-test"] => selfTest
  | "--schemas" :: rest =>
    match rest with
    | [dir] => writeSchemas dir
    | _ =>
      IO.eprintln "usage: lake env lean --run scripts/check_statements.lean --schemas <dir>"
      return 2
  | _ =>
    -- Suite modules come first, then optional library modules, then explicit manifest/IR inputs.
    let suite := args.takeWhile fun a => a != "--library" && a != "--manifest"
    let rest := args.drop suite.length
    let (library, manifestArgs) := match rest with
      | "--library" :: tail =>
        let library := tail.takeWhile (· != "--manifest")
        (library, tail.drop library.length)
      | _ => ([], rest)
    let manifests ← match parseManifestInputs manifestArgs with
      | .ok inputs => pure inputs
      | .error e =>
        IO.eprintln s!"usage: {e}"
        return 2
    if suite.isEmpty || suite.contains "--schemas" || suite.contains "--self-test" || library.contains "--library" then
      IO.eprintln "usage: lake env lean --run scripts/check_statements.lean <suite module>... [--library <library module>...] [--manifest <Ir.doc> <manifest> <IR>]... | --schemas <dir> | --self-test"
      return 2
    listing (suite.toArray.map String.toName) (library.toArray.map String.toName) manifests
