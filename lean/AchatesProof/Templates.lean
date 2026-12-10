import Lean
import AchatesExec

/-!
The four schemas of the M8-T5b draft, read without merging that branch.
The command elaborates their bytes with checked closed holes, then the kernel
checks the proof. Fingerprints include the schemas' final newlines.
See `docs/notes/m8-t5c.md`, `docs/notes/m8-t5e.md` and
`docs/notes/m8-t5j.md` for the design steps and inspected Lean APIs.
-/

namespace AchatesProof.Templates
open Lean Meta Elab Command Term

def fingerprints : List (String × String) := [
  ("exnFree", "6d59ed958ba5694dafa5ded95d9f6acd62c8ae7dcde2bd8158f2fda940899b55"),
  ("loopInv", "44fddaf6808f6b04cf36fe7b7dcbc5f204cb9f7fa9b71de0c8889e2c14f6fe8d"),
  ("funCorrect", "833ae01b89fa4d084862292f8d582fa5efb7e1be00e41272fe6dac8fc6d971de"),
  ("equivModel", "cfa1f2167148634d7818273f78a28b18fc04c114322a44640d0d3d4971d7399a")]

syntax (name := achates_template) "achates_template" str str ident : attr
syntax (name := achates_witness_of) "achates_witness_of" ident : attr

/-- Checked expressions, retained so an imported declaration can be recomputed.
The record is data; only `verify` judges whether it describes the declaration. -/
structure Instance where
  kind : String
  fingerprint : String
  model : Name
  binders : Array (Name × Expr) := #[]
  pre : Expr
  spec : Option Expr := none
  post : Option Expr := none
  fn : Option Expr := none
  witness : Array Expr := #[]
  deriving Inhabited

structure Witness where
  theoremName : Name
  inputs : Array Expr := #[]
  deriving Inhabited

initialize templateAttr : ParametricAttribute Instance ← registerParametricAttribute {
  name := `achates_template
  descr := "locked Achates statement schema and its SHA-256 fingerprint"
  getParam := fun _ stx => do
    let kind := (⟨stx[1]⟩ : TSyntax `str).getString
    let hash := (⟨stx[2]⟩ : TSyntax `str).getString
    unless fingerprints.lookup kind == some hash do
      throwError "unknown Achates template or schema fingerprint"
    let model ← resolveGlobalConstNoOverload stx[3]
    -- The source scan refuses this hand-written form. It supplies no holes;
    -- the command sets the complete record directly after elaboration.
    pure { kind, fingerprint := hash, model, pre := mkConst ``True }
}

initialize witnessAttr : ParametricAttribute Witness ← registerParametricAttribute {
  name := `achates_witness_of
  descr := "decidable witness of an Achates theorem's precondition"
  getParam := fun _ stx => do
    let thm ← resolveGlobalConstNoOverload stx[1]
    unless (templateAttr.getParam? (← getEnv) thm).isSome do
      throwError "witness target has no Achates template: {thm}"
    pure { theoremName := thm }
}

declare_syntax_cat achatesParam
syntax "(" ident " : " term ")" : achatesParam

syntax (name := achatesTheorem) "achates_theorem " ident ident achatesParam* " where "
  " (" &"pre" " := " term ")" " (" &"model" " := " ident ")"
  (&"spec" " := " "(" term ")")? (&"post" " := " "(" term ")")?
  (&"fn" " := " "(" term ")")? (&"witness" " := " "(" term,* ")")?
  " := " term : command

/-- The bytes between the markers are checked against the promise by M8-T5d.
The substitution below is shared by all four schemas. -/
def schemas : List (String × String) := [
  ("exnFree", (r"
theorem $thm $binders* (hpre : $pre $args*) :
    ∃ r, $model $args* = _root_.JResult.ok r
").drop 1 |>.toString),
  ("loopInv", (r"
theorem $thm :
    (∀ $binders* (hpre : $pre $args*), ∀ r, $model $args* = _root_.JResult.ok r → $post $args* r) ∧
    (∃ r, $model $witness* = _root_.JResult.ok r)
").drop 1 |>.toString),
  ("funCorrect", (r"
theorem $thm $binders* (hpre : $pre $args*) :
    $model $args* = _root_.JResult.ok ($spec $args*)
").drop 1 |>.toString),
  ("equivModel", (r"
theorem $thm $binders* (hpre : $pre $args*) :
    $fn $args* = $model $args*
").drop 1 |>.toString)]

private def moduleOf? (env : Environment) (c : Name) : Option Name := do
  let i ← env.getModuleIdxFor? c
  env.header.moduleNames[i.toNat]?

/-- The declaring module of an imported declaration, or the current module
for a declaration being elaborated. Namespaces do not determine modules. -/
def moduleOf (env : Environment) (decl : Name) : Name :=
  match env.getModuleIdxFor? decl with
  | some i => env.header.moduleNames[i.toNat]!
  | none => env.mainModule

private def isModelModule (p : Name) (m : Name) : Bool :=
  p != m && p.isPrefixOf m

private def generatedParent? (env : Environment) (modelPrefix c : Name) : Option Name := Id.run do
  let mut parent := c.getPrefix
  while !parent.isAnonymous do
    if (env.find? parent).isSome && (moduleOf? env parent).any (isModelModule modelPrefix) then
      return some parent
    parent := parent.getPrefix
  return none

/-- Lean records the packed implementation of a partial-fixpoint or well-founded
block under each member. A structural block has no packed definition: the
model's own functional already lies under its name. -/
private def modelReachRoots (env : Environment) (model : Name) : TermElabM (Array Name) := do
  let mut roots := #[model]
  if let some info := PartialFixpoint.eqnInfoExt.find? env model then
    roots := roots.push info.declNameNonRec
  if let some info := WF.eqnInfoExt.find? env model then
    roots := roots.push info.declNameNonRec
  return roots

/-- Copy of CollectAxioms' dependency walk, retaining *all* names rather than
only axioms. Do not use its imported axiom summaries: they lose model names.
The visited set is shared across holes of this command, whose forbidden roots
are fixed. A failure reports the hole that first reaches the offending name. -/
private partial def checkReach (env : Environment) (roots : Array Name) (hole : Syntax)
    (c : Name) : StateT NameSet TermElabM Unit := do
  -- Matchers hold the arms as parameters and may be shared between methods.
  -- Exempt only the registry's matchers from the name test, then walk them.
  if !Meta.isMatcherCore env c && roots.any (·.isPrefixOf c) then
    throwErrorAt hole "hole reach rule: reaches model declaration {c}"
  if (← get).contains c then return
  modify (·.insert c)
  let some info := env.find? c
    | throwErrorAt hole "hole reach rule: cannot inspect {c}"
  for d in info.type.getUsedConstants do checkReach env roots hole d
  match info with
  | .defnInfo v => for d in v.value.getUsedConstants do checkReach env roots hole d
  | .thmInfo v => for d in v.value.getUsedConstants do checkReach env roots hole d
  | .opaqueInfo v => for d in v.value.getUsedConstants do checkReach env roots hole d
  | .inductInfo v => for d in v.ctors do checkReach env roots hole d
  | _ => pure ()

private def requireClosed (ref : Syntax) (e : Expr) : TermElabM Unit := do
  if e.hasFVar || e.hasMVar || e.hasLooseBVars || e.hasSorry then
    throwErrorAt ref "hole closed rule: term must be closed with no metavariables"

/-- Coercion insertion is recorded by the pinned Lean elaborator. Inspect just
this hole's info trees, including postponed assignments, even outside the editor. -/
private partial def hasCoercion (s : InfoState) (t : InfoTree) : Bool :=
  match t with
  | .context _ t => hasCoercion s t
  | .node i ts =>
      (match i with
      | .ofCustomInfo c => (c.value.get? CoeExpansionTrace).isSome
      | _ => false) || ts.any (hasCoercion s)
  | .hole id => match s.assignment.find? id with
      | some t => hasCoercion s t
      | none => false

private def elabClosed (ref : Syntax) (ty : Expr) : TermElabM Expr := withRef ref do
  let enabled := (← getInfoState).enabled
  let saved ← getResetInfoTrees
  modifyInfoState fun s => { s with enabled := true }
  try
    let e ← elabTermEnsuringType ref ty
    synthesizeSyntheticMVarsNoPostponing
    let e ← instantiateMVars e
    requireClosed ref e
    let s ← getInfoState
    if s.trees.any (hasCoercion s) then
      throwError "coercions are not allowed"
    return e
  catch ex => throwError "hole closed/typed rule: {ex.toMessageData}"
  finally
    let trees := (← getInfoState).trees
    modifyInfoState fun s => { s with enabled, trees := saved ++ trees }

/-- Every statement hole and witness input takes this path. The caller starts
with an empty local context and a fresh reach cache for the statement's model. -/
private def checkHole (ref : Syntax) (e ty : Expr) (model : Name) : StateT NameSet TermElabM Unit := do
  requireClosed ref e
  let actual ← inferType e
  unless ← isDefEq actual ty do
    throwErrorAt ref "hole typed rule: expected {ty}, got {actual}"
  let env := (← getEnv).setExporting false
  let roots ← modelReachRoots env model
  for d in e.getUsedConstants do checkReach env roots ref d

private def elabHole (ref : Syntax) (ty : Expr) (model : Name) : StateT NameSet TermElabM Expr := do
  let e ← elabClosed ref ty
  checkHole ref e ty model
  return e

/-- Substitute only tokens in the schema, never text introduced by a hole. -/
private def fillSchema (schema : String) (holes : List (String × String)) : Except String String := do
  let chunks := schema.splitOn "$"
  let mut result := chunks.head!
  for chunk in chunks.tail! do
    let some (key, value) := holes.find? fun (key, _) => chunk.startsWith key
      | throw s!"unknown schema hole: ${chunk}"
    result := result ++ value ++ (chunk.drop key.length).toString
  return result

private def exactHoles (kind : String) (spec post fn witness : Bool) : Bool :=
  match kind with
  | "exnFree" => !spec && !post && !fn && !witness
  | "funCorrect" => spec && !post && !fn && !witness
  | "loopInv" => !spec && post && !fn && witness
  | "equivModel" => !spec && !post && fn && !witness
  | _ => false

private def modelSignature (modelPrefix c : Name) : TermElabM (Expr × Array Expr × Expr) := do
  let env ← getEnv
  unless (moduleOf? env c).any (isModelModule modelPrefix) do
    throwError "model module rule: model must be imported from {modelPrefix}."
  if let some parent := generatedParent? env modelPrefix c then
    throwError "model prefix rule: proper prefix {parent} is a generated declaration"
  let ty ← instantiateMVars (← getConstInfo c).type
  let mut result := ty
  let mut domains := #[]
  while result.isForall do
    domains := domains.push result.bindingDomain!
    result := result.bindingBody!
  unless result.isAppOfArity ``JResult 1 && !result.hasLooseBVars do
    throwError "model rule: not a model function"
  return (ty, domains, result.appArg!)

/-- The single table used by name checks and schema substitution. -/
private def placeholders (arity : Nat) : List (String × Name) :=
  (["model", "pre", "spec", "post", "fn", "proof"] ++
    (List.range arity).flatMap (fun i => [s!"T{i + 1}", s!"w{i + 1}"])).map
      fun key => (key, Name.mkSimple s!"achates.{key}")

private def placeholder (arity : Nat) (key : String) : TermElabM Name := do
  let some n := (placeholders arity).lookup key | throwError "unknown schema placeholder: {key}"
  return n

private def placeholderText (arity : Nat) (key : String) : TermElabM String := do
  return s!"«{(← placeholder arity key).getString!}»"

private def checkBinderName (arity : Nat) (seen : Array Name) (n : Name) : TermElabM Unit := do
  if n.getRoot == `_root_ then
    throwError "binders names rule: _root_ is reserved by the schema"
  if seen.contains n || n == `r || n == `hpre then
    throwError "binders names rule: distinct names, not r or hpre"
  if let some (_, reserved) := (placeholders arity).find? fun (_, p) =>
      n.toString (escape := false) == p.getString! then
    throwError "binders names rule: placeholder {reserved} is reserved by the schema"

private def checkBinderType (actual domain : Expr) : TermElabM Unit := do
  unless actual.equal domain do
    throwError "binders type rule: expected exactly {domain}, got {actual}"
  requireClosed (← getRef) actual

private def functionType (domains : Array Expr) (r : Expr) : Expr :=
  domains.foldr (fun t r => mkForall .anonymous .default t r) r

private def checkFn (modelPrefix : Name) (e : Expr) : TermElabM Unit := do
  let .const d _ := e | throwError "fn constant rule: expected a consumer constant"
  if let some m := moduleOf? (← getEnv) d then
    if isModelModule modelPrefix m || ["Init", "Std", "Lean", "Lake", "AchatesExec", "AchatesProof"].contains m.getRoot.toString then
      throwError "fn module rule: expected a consumer constant outside models and libraries"

/-- Quote tokens too, then check the name round trip: a recorded Name need not
have come from an identifier. Never let its spelling introduce schema syntax. -/
private def nameText (n : Name) : TermElabM String := do
  let text := n.toStringWithToken true (fun _ => true)
  let parsed ← ofExcept (Parser.runParserCategory (← getEnv) `term text)
  unless parsed.isIdent && parsed.getId == n do
    throwError "schema names rule: name does not round-trip as an identifier: {n}"
  return text

/-- Elaborate only the schema's bytes, inserting the same recorded expressions
on the command path and on the imported-declaration path. -/
private def schemaType (decl : Name) (inst : Instance) : TermElabM Expr := do
  let some schema := schemas.lookup inst.kind | throwError "missing Achates schema"
  let arity := inst.binders.size
  let mut binderText := #[]
  let mut argText := #[]
  let mut replacements : Array (Name × Expr) := #[]
  for (n, ty) in inst.binders, i in [:arity] do
    let x ← nameText n
    binderText := binderText.push s!"({x} : {← placeholderText arity s!"T{i + 1}"})"
    argText := argText.push x
    replacements := replacements.push (← placeholder arity s!"T{i + 1}", ty)
  replacements := replacements ++ #[(← placeholder arity "model", Lean.mkConst inst.model),
    (← placeholder arity "pre", inst.pre)]
  for (key, e) in [("spec", inst.spec), ("post", inst.post), ("fn", inst.fn)] do
    if let some e := e then replacements := replacements.push (← placeholder arity key, e)
  for e in inst.witness, i in [:inst.witness.size] do
    replacements := replacements.push (← placeholder arity s!"w{i + 1}", e)
  let substitutions := [("thm", ← nameText decl),
    ("binders*", String.intercalate " " binderText.toList),
    ("args*", String.intercalate " " argText.toList),
    ("witness*", String.intercalate " " (← (List.range arity).mapM fun i => placeholderText arity s!"w{i + 1}"))] ++
    (placeholders arity).map (fun (key, n) => (key, s!"«{n.getString!}»"))
  let text ← ofExcept (fillSchema schema substitutions)
  let parsed ← ofExcept (Parser.runParserCategory (← getEnv) `command
    (text ++ s!" := {← placeholderText arity "proof"}"))
  let `(theorem $_ $binders* : $body := $_) := parsed | throwError "schema parse rule: expected a theorem"
  let syntaxReplacements ← replacements.mapM fun (n, e) => return (n, (← exprToSyntax e).raw)
  let replace := fun (s : Syntax) => s.rewriteBottomUp fun t =>
    if t.isIdent then ((syntaxReplacements.find? fun (n, _) => t.getId == n).map Prod.snd).getD t else t
  let ty ← elabBinders (binders.map fun b => replace b.raw) fun xs => do
    let body ← elabType (replace body)
    synthesizeSyntheticMVarsNoPostponing
    mkForallFVars xs (← instantiateMVars body)
  let ty ← instantiateMVars ty
  requireClosed (← getRef) ty
  return ty

/-- All rules about expressions or the environment, followed by the schema.
Syntax-only rules (root spelling, inserted coercions, written holes) are checked
while elaborating the command and cannot be recovered from a closed expression. -/
private def checkedType (decl : Name) (inst : Instance) : TermElabM Expr := do
  unless fingerprints.lookup inst.kind == some inst.fingerprint do
    throwError "unknown Achates template or schema fingerprint"
  unless exactHoles inst.kind inst.spec.isSome inst.post.isSome inst.fn.isSome (inst.kind == "loopInv") do
    throwError "template holes rule: unexpected or missing hole for {inst.kind}"
  if inst.kind != "loopInv" && !inst.witness.isEmpty then
    throwError "template holes rule: unexpected witness for {inst.kind}"
  let stmtModule := (moduleOf? (← getEnv) decl).getD (← getMainModule)
  let modelPrefix := Name.str stmtModule.getRoot "Models"
  let (modelType, domains, ret) ← modelSignature modelPrefix inst.model
  unless inst.binders.size == domains.size do
    throwError "binders arity rule: expected {domains.size}, got {inst.binders.size}"
  let mut seen := #[]
  for (n, actual) in inst.binders, domain in domains do
    checkBinderName domains.size seen n
    seen := seen.push n
    checkBinderType actual domain
  discard <| (do
    checkHole (← getRef) inst.pre (functionType domains (mkSort .zero)) inst.model
    if let some e := inst.spec then checkHole (← getRef) e (functionType domains ret) inst.model
    if let some e := inst.post then
      checkHole (← getRef) e (functionType domains (mkForall `r .default ret (mkSort .zero))) inst.model
    if let some e := inst.fn then
      checkHole (← getRef) e modelType inst.model
      checkFn modelPrefix e
    if inst.kind == "loopInv" then
      unless inst.witness.size == domains.size do
        throwError "witness arity rule: expected {domains.size}, got {inst.witness.size}"
      for e in inst.witness, t in domains do checkHole (← getRef) e t inst.model
    : StateT NameSet TermElabM Unit).run' {}
  schemaType decl inst

private def requireTheorem (decl : Name) : TermElabM Unit := do
  let info ← getConstInfo decl
  if info matches .thmInfo _ then return
  let kind := match info with
    | .thmInfo _ => "thmInfo"
    | .axiomInfo _ => "axiomInfo"
    | .defnInfo _ => "defnInfo"
    | .opaqueInfo _ => "opaqueInfo"
    | .quotInfo _ => "quotInfo"
    | .inductInfo _ => "inductInfo"
    | .ctorInfo _ => "ctorInfo"
    | .recInfo _ => "recInfo"
  throwError "declaration {decl} is {kind}, not a theorem"

private def verifyStatement (decl : Name) (inst : Instance) : TermElabM Unit := do
  requireTheorem decl
  let expected ← checkedType decl inst
  let actual := (← getConstInfo decl).type
  unless actual.equal expected do
    throwError "template {inst.kind} type rule for {decl}:\nexpected: {expected}\nactual: {actual}"

private def checkWitnessInputs (inst : Instance) (inputs : Array Expr) : TermElabM Unit := do
  unless inputs.size == inst.binders.size do
    throwError "witness must supply exactly the model parameters"
  discard <| (do
    for e in inputs, (_, ty) in inst.binders do checkHole (← getRef) e ty inst.model
    : StateT NameSet TermElabM Unit).run' {}
  if inst.kind == "loopInv" then
    for a in inputs, b in inst.witness do
      unless ← isDefEq a b do throwError "loopInv witness differs from statement witness"

/-- Recompute a tagged declaration from its recorded data. This entry point is
also used immediately after each command declares and tags its own output. -/
def verify (decl : Name) : TermElabM Unit :=
  withLCtx {} {} <| withoutAutoBoundImplicit <| withoutErrToSorry do
    requireTheorem decl
    let env ← getEnv
    match templateAttr.getParam? env decl, witnessAttr.getParam? env decl with
    | some _, some _ => throwError "declaration has both Achates tags: {decl}"
    | some inst, none => verifyStatement decl inst
    | none, some w =>
      let some inst := templateAttr.getParam? env w.theoremName
        | throwError "witness target has no Achates template: {w.theoremName}"
      verifyStatement w.theoremName inst
      checkWitnessInputs inst w.inputs
      let expected := mkAppN inst.pre w.inputs
      let actual := (← getConstInfo decl).type
      unless (Kernel.isDefEq (← getEnv) {} actual expected) matches .ok true do
        throwError "witness type rule for {decl}:\nexpected: {expected}\nactual: {actual}"
    | none, none => throwError "declaration has no Achates tag: {decl}"

/-- Check the bindings among declarations already accepted by `verify` in this
environment. Only names in `verified` can supply a statement or its witness;
both must belong to the same declaring module. Failure pairs follow input
order. Printed names occur only in explanations, never in the decision. -/
def checkBindings (env : Environment) (verified : Array Name) : Array (Name × String) := Id.run do
  let mut failures := #[]
  for decl in verified do
    if (templateAttr.getParam? env decl).isSome then
      let hasWitness := verified.any fun w =>
        match witnessAttr.getParam? env w with
        | some witness => witness.theoremName == decl && moduleOf env w == moduleOf env decl
        | none => false
      unless hasWitness do
        failures := failures.push (decl,
          s!"theorem {decl} has no witness: no verified declaration of its module carries achates_witness_of {decl}")
    else if let some witness := witnessAttr.getParam? env decl then
      let hasStatement := verified.any fun d =>
        d == witness.theoremName && (templateAttr.getParam? env d).isSome &&
          moduleOf env d == moduleOf env decl
      unless hasStatement do
        failures := failures.push (decl,
          s!"witness {decl} names {witness.theoremName}, which is no verified statement of its module")
  return failures

@[command_elab achatesTheorem] def elabTheorem : CommandElab := fun stx => do
  let `(achates_theorem $kind:ident $name:ident $params:achatesParam* where
      (pre := $pre) (model := $model:ident)
      $[spec := ($spec)]? $[post := ($post)]? $[fn := ($fn)]?
      $[witness := ($witness,*)]? := $proof) := stx | throwUnsupportedSyntax
  let k := kind.getId.toString
  let some hash := fingerprints.lookup k | throwErrorAt kind "unknown Achates template"
  unless exactHoles k spec.isSome post.isSome fn.isSome witness.isSome do
    throwErrorAt kind "template holes rule: unexpected or missing hole for {k}"
  let modelPrefix := Name.str (← getMainModule).getRoot "Models"
  let currNamespace ← getCurrNamespace
  runTermElabM fun _ => withLCtx {} {} <| withoutAutoBoundImplicit <| withoutErrToSorry do
    unless (`_root_).isPrefixOf model.getId do
      throwErrorAt model "model rule: model must be named from _root_"
    let c ← resolveGlobalConstNoOverload model
    let (modelType, domains, ret) ← withRef model <| modelSignature modelPrefix c
    unless params.size == domains.size do
      throwErrorAt name "binders arity rule: expected {domains.size}, got {params.size}"
    let mut seen := #[]
    let mut binders := #[]
    for p in params, domain in domains do
      let `(achatesParam| ($x:ident : $ty)) := p | throwUnsupportedSyntax
      let n := x.getId
      withRef x <| checkBinderName domains.size seen n
      seen := seen.push n
      let actual ← elabType ty
      synthesizeSyntheticMVarsNoPostponing
      let actual ← instantiateMVars actual
      withRef ty <| checkBinderType actual domain
      binders := binders.push (n, actual)
    let inst ← (do
      let pre ← elabHole pre (functionType domains (mkSort .zero)) c
      let spec ← spec.mapM fun s => elabHole s (functionType domains ret) c
      let post ← post.mapM fun p => elabHole p
        (functionType domains (mkForall `r .default ret (mkSort .zero))) c
      let fn ← fn.mapM fun f => do
        let e ← elabHole f modelType c
        withRef f <| checkFn modelPrefix e
        pure e
      let mut inputs := #[]
      if let some ws := witness then
        unless ws.getElems.size == domains.size do
          throwErrorAt (mkNullNode ws.elemsAndSeps) "witness arity rule: expected {domains.size}, got {ws.getElems.size}"
        for w in ws.getElems, t in domains do inputs := inputs.push (← elabHole w t c)
      return { kind := k, fingerprint := hash, model := c, binders, pre, spec, post, fn, witness := inputs : Instance }
      : StateT NameSet TermElabM Instance).run' {}
    let declName := (← Term.expandDeclId currNamespace [] name {}).declName
    let ty ← checkedType declName inst
    let value ← Term.withDeclName declName do
      if k == "loopInv" then elabTermEnsuringType proof ty
      else forallBoundedTelescope ty (some (domains.size + 1)) fun xs body => do
        let e ← elabTermEnsuringType proof body
        synthesizeSyntheticMVarsNoPostponing
        mkLambdaFVars xs (← instantiateMVars e)
    synthesizeSyntheticMVarsNoPostponing
    let value ← instantiateMVars value
    requireClosed proof value
    addDecl (.thmDecl { name := declName, levelParams := [], type := ty, value })
    setEnv (← ofExcept (templateAttr.setParam (← getEnv) declName inst))
    verify declName
    addDeclarationRangesFromSyntax declName stx name
    withSaveInfoContext do
      Term.addTermInfo' name (mkConst declName) (isBinder := true)

syntax (name := achatesWitness) "achates_witness " ident ident term,* : command

@[command_elab achatesWitness] def elabWitness : CommandElab := fun stx => do
  let kind := stx[1].getId.toString
  let thm ← liftTermElabM <| realizeGlobalConstNoOverloadWithInfo stx[2]
  let some inst := templateAttr.getParam? (← getEnv) thm
    | throwError "theorem has no Achates template: {thm}"
  unless kind == inst.kind do throwError "witness template differs from theorem template"
  let args := stx[3].getSepArgs
  let (pre, inputs) ← runTermElabM fun _ => withLCtx {} {} <| withoutAutoBoundImplicit <| withoutErrToSorry do
    verify thm
    let (pre, inputs) ← (do
      let mut ty := (← getConstInfo thm).type
      if kind == "loopInv" then ty := ty.getArg! 0
      let mut inputs := #[]
      for arg in args do
        unless ty.isForall && !(← isProp ty.bindingDomain!) do
          throwError "too many witness inputs"
        let input ← elabHole arg ty.bindingDomain! inst.model
        inputs := inputs.push input
        ty := ty.bindingBody!.instantiate1 input
      unless ty.isForall && (← isProp ty.bindingDomain!) do
        throwError "witness must supply exactly the model parameters"
      pure (ty.bindingDomain!, inputs)
      : StateT NameSet TermElabM (Expr × Array Expr)).run' {}
    checkWitnessInputs inst inputs
    return (pre, inputs)
  let pre ← liftTermElabM <| withoutErrToSorry do
    requireClosed stx pre
    let preSyntax ← withOptions (fun opts => opts.setBool `pp.fullNames true
        |>.setBool `pp.explicit true |>.setBool `pp.proofs true) <|
      PrettyPrinter.delab pre
    let roundTrip ← elabTermEnsuringType preSyntax (mkSort .zero)
    synthesizeSyntheticMVarsNoPostponing
    let roundTrip ← instantiateMVars roundTrip
    unless (Kernel.isDefEq (← getEnv) {} pre roundTrip) matches .ok true do
      throwError "witness precondition did not round-trip through syntax"
    discard <| elabTermEnsuringType (← `(by decide)) roundTrip
    synthesizeSyntheticMVarsNoPostponing
    pure preSyntax
  let name ← liftMacroM <| mkUnusedBaseName `achatesWitness
  let currNamespace ← getCurrNamespace
  let declName ← liftTermElabM do
    return (← Term.expandDeclId currNamespace [] (mkIdent name) {}).declName
  elabCommand (← `(theorem $(mkIdent name) : $pre := by decide))
  liftTermElabM do
    setEnv (← ofExcept (witnessAttr.setParam (← getEnv) declName { theoremName := thm, inputs }))
    verify declName

end AchatesProof.Templates

namespace AchatesProof

/-- The locked schema name and fingerprint stored on a statement. -/
def templateOf? (env : Lean.Environment) (decl : Lean.Name) : Option (String × String) :=
  (Templates.templateAttr.getParam? env decl).map fun inst => (inst.kind, inst.fingerprint)

/-- The resolved model recorded by the statement command, used by witnesses. -/
def modelOf? (env : Lean.Environment) (decl : Lean.Name) : Option Lean.Name :=
  (Templates.templateAttr.getParam? env decl).map (·.model)

/-- The resolved full theorem name stored on a named witness declaration. -/
def witnessOf? (env : Lean.Environment) (decl : Lean.Name) : Option Lean.Name :=
  (Templates.witnessAttr.getParam? env decl).map (·.theoremName)

end AchatesProof
