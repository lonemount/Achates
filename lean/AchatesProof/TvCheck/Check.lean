import AchatesProof.TvCheck.Source
import AchatesProof.TvCheck.Replay

/-!
The check compares kernel terms without evaluating a package declaration.
Type classification uses only bounded syntactic delta/beta steps. Instance
synthesis happens in the reconstructed library environment, not in the imported package environment. Kernel replay is the
M12-T9 step before statement checking here.
-/
namespace AchatesProof.TvCheck
open Lean Meta
variable {α : Type}

structure Layout where
  root : System.FilePath
  package : System.FilePath
  modelPrefix : Name
  modules : Array Name
  origins : Std.HashMap Name Name := {}

def Layout.mod (l : Layout) (base : Name) : Name := l.modelPrefix ++ base

partial def sourceModules (dir : System.FilePath) (mod : Name := .anonymous)
    : IO (Array Name) := do
  let mut result := #[]
  for ent in ← dir.readDir do
    let kind := (← ent.path.symlinkMetadata).type
    if kind == .symlink then
      refuse "<package>" "package.file" s!"symbolic link {ent.path}"
    if kind == .dir && !ent.fileName.startsWith "." then
      result := result ++ (← sourceModules ent.path (mod ++ ent.fileName.toName))
    else if kind == .file && ent.path.extension == some (toString `lean) then
      result := result.push (mod ++ (ent.path.fileStem.getD "").toName)
  return result

/-- A reconstruction must never replace a module of a stage's own header.
Toolchain roots are discovered as well as naming the known library roots. -/
def checkModuleRoots (l : Layout) : IO Unit := do
  let system := [(← IO.appDir).parent.get! / "lib/lean"]
  for mod in l.modules do
    unless moduleShape mod do refuse "<package>" "kernel" s!"{mod}: invalid module name"
    let root := mod.getRoot.toString false
    if ["Init", "Std", "Lean", "Lake", "AchatesExec", "AchatesProof"].contains root then
      refuse "<package>" "package.root" s!"reserved module root {root}"
    for dir in system do
      if (← (dir / root).pathExists) || (← (dir / (root ++ ".olean")).pathExists) then
        refuse "<package>" "package.root" s!"toolchain module root {root}"
    if l.modelPrefix.isAnonymous then
      if checkoutRoot mod then
        refuse "<package>" "kernel" s!"{mod}: not the package's file"

def layout (root package : System.FilePath) : IO Layout := do
  let package ← IO.FS.realPath package
  let library := (root / (toString `lean)).toString ++ "/"
  let text := package.toString
  let modelPrefix := if text.startsWith library then
    ((text.drop library.length).toString.replace "/" ".").toName else .anonymous
  let mods ← sourceModules package modelPrefix
  let l := { root, package, modelPrefix, modules := mods : Layout }
  checkModuleRoots l
  for base in [`Types, `Consts, `Funs, `Ir, `Tv] do
    unless mods.contains (modelPrefix ++ base) do
      refuse "<package>" "package.module" s!"missing {base}"
  return l

def withMeta (env : Environment) (action : MetaM α) : IO α := do
  let ctx : Core.Context := { fileName := "<tv-check>", fileMap := default }
  let (a, s) ← action.run' |>.toIO ctx { env }
  checkMessages s.messages
  return a

/-- Read a type head through package definitions, metadata and binders, using
only Expr operations. No Meta or kernel reduction runs on package constants.
Exhaustion is distinct from a head that is a bound variable (e.g. a recursor). -/
def typeHead (unfold : Name → Option ConstantInfo) : Nat → Expr → Except Unit (Option Name)
  | 0, _ => .error ()
  | fuel + 1, e =>
    match e with
    | .mdata _ b => typeHead unfold fuel b
    | .forallE _ _ b _ => typeHead unfold fuel b
    | .letE _ _ v b _ => typeHead unfold fuel (b.instantiate1 v)
    | _ =>
      match e.getAppFn with
      | .mdata _ f => typeHead unfold fuel (mkAppN f e.getAppArgs)
      | .lam .. => typeHead unfold fuel e.headBeta
      | .const n us =>
        match unfold n with
        | some (.defnInfo ci) =>
          if ci.levelParams.length != us.length then .error () else
          typeHead unfold fuel ((ci.value.instantiateLevelParams ci.levelParams us).beta e.getAppArgs)
        | _ => .ok (some n)
      | _ => .ok none

def packageTypeHead (l : Layout) (env : Environment) (n : Name) (ty : Expr) : IO (Option Name) := do
  let unfold := fun name =>
    if l.modules.contains (moduleOf env name l.origins) then env.checked.get.find? name else none
  match typeHead unfold 64 ty with
  | .ok head => return head
  | .error _ => refuse n.toString "type.head" "package type head exceeds fuel or has invalid universe arguments"

def interpretationClass (head : Option Name) : Bool :=
  head.any ([``Sem.Abs, ``Sem.AbsRes, ``Sem.Fn].contains ·)

def checkInterpretations (l : Layout) (trusted env : Environment) : IO Unit := do
  for mod in l.modules do
    for (n, ci) in moduleConstants env mod l.origins do
      if trusted.contains n && moduleOf trusted n != l.mod `Types && moduleOf trusted n != mod then
        refuse "<package>" "library.declaration" s!"{n} replaces a library declaration in {mod}"
      if mod != l.mod `Types && interpretationClass (← packageTypeHead l env n ci.type) then
        refuse "<package>" "instance.module" s!"{n} in {mod} declares a semantic interpretation"

/-- Walk proof dependencies ourselves. In particular no axiom summary extension
loaded from the package can supply an answer to this check. -/
partial def axiomClosure (env : Environment) (n : Name) : StateT NameSet IO (Array Name) := do
  if (← get).contains n then return #[]
  modify (·.insert n)
  let some ci := env.checked.get.find? n
    | refuse "<package>" "axioms.missing" s!"kernel declaration {n} missing"
  let mut result := match ci with | .axiomInfo _ => #[n] | _ => #[]
  let mut deps := ci.type.getUsedConstants
  if let some value := ci.value? (allowOpaque := true) then deps := deps ++ value.getUsedConstants
  if let .inductInfo info := ci then deps := deps ++ info.ctors.toArray
  for dep in deps do result := result ++ (← axiomClosure env dep)
  return result

def checkAxioms (id : String) (env : Environment) (n : Name) : IO Unit := do
  let axioms ← (axiomClosure env n).run' {}
  for ax in axioms do
    unless [`propext, `Classical.choice, `Quot.sound].contains ax do
      refuse id "axioms.standard" s!"{n} depends on {ax}"

def isTv (l : Layout) (env : Environment) (n : Name) (ci : ConstantInfo) : IO Bool := do
  return (← packageTypeHead l env n ci.type) == some ``Sem.tv

def checkTheoremModules (l : Layout) (env : Environment) : IO Unit := do
  for mod in l.modules do
    if mod == l.mod `Tv then continue
    for (n, ci) in moduleConstants env mod l.origins do
      if ← isTv l env n ci then
        refuse n.toString "theorem.module" s!"Sem.tv theorem is declared in {mod}"

def methodName (types : Environment) (m : Method) : IO Name := do
  match Parser.runParserCategory types `term m.lean with
  | .error e => refuse m.id "manifest.lean" e
  | .ok stx =>
    unless stx.isIdent do refuse m.id "manifest.lean" "expected a single Lean constant name"
    let name := stx.getId
    if (`_root_).isPrefixOf name then
      refuse m.id "manifest.lean" "manifest names must omit _root_"
    return name

def checkMethod (l : Layout) (types imported : Environment) (m : Method) (fn : Name) : IO Unit := do
  let name := fn ++ `tv
  let some ci := imported.checked.get.find? name
    | refuse m.id "theorem.missing" s!"expected {name}"
  unless (ci matches .thmInfo _) do refuse m.id "theorem.kind" s!"{name} is not a theorem"
  unless moduleOf imported name l.origins == l.mod `Tv do
    refuse m.id "theorem.module" s!"{name} is not declared in the model's Tv module"
  let some fci := imported.checked.get.find? fn
    | refuse m.id "statement.function" s!"manifest's constant {fn} does not exist"
  unless fci.levelParams.isEmpty do refuse m.id "statement.function" "polymorphic model"
  let inst ← try
      withMeta types do instantiateMVars (← synthInstance (mkApp (mkConst ``Sem.Fn) fci.type))
    catch e => refuse m.id "instance.synthesis" e.toString
  for n in inst.getUsedConstants do
    unless types.contains n do
      refuse m.id "instance.constant" s!"{n} is outside the reconstructed library environment"
  let expected := mkAppN (mkConst ``Sem.tv) #[fci.type, mkConst (l.mod `Ir ++ `doc),
    toExpr m.id, inst, mkConst fn,
    listExpr (mkConst ``Nat) (m.writes.map natExpr),
    listExpr (mkConst ``Sem.Word) (m.words.map wordExpr)]
  unless Expr.equal ci.type expected do
    let actualArgs := ci.type.getAppArgs
    let expectedArgs := expected.getAppArgs
    let different := (List.range (min actualArgs.size expectedArgs.size)).filter fun i =>
      !Expr.equal actualArgs[i]! expectedArgs[i]!
    for i in different do
      IO.eprintln (shown s!"statement argument {i}: actual {repr actualArgs[i]!}; expected {repr expectedArgs[i]!}")
    refuse m.id "statement.term" s!"{name} differs from the manifest-constructed Sem.tv term (arguments {different})"
  checkAxioms m.id imported name

def scratch (root : System.FilePath) (tag : String) : IO System.FilePath := do
  let dir := root / "build" / s!"tv-check-{tag}-{← IO.monoNanosNow}"
  IO.FS.createDirAll dir
  return dir

def compareIr (terms : Array (Name × ConstantInfo)) (imported : Environment) : IO Unit := do
  for (n, wanted) in terms do
    let some actual := imported.checked.get.find? n
      | refuse "<package>" "ir.term" s!"package declaration {n} missing"
    unless sameConstant wanted actual do
      refuse "<package>" "ir.term" s!"{n} differs from the fresh IR writer's kernel term"

/-- A missing proof may only enter the second case through an explicit
uncovered-construct record for that exact id. This record never validates a
method. Its truth remains the emitter's (decision M12-T7 round 2, E). -/
def uncoveredIds (types : Environment) (source : String) : IO (Array String) := do
  let mut id : Option String := none
  let mut result := #[]
  let mut kinds := false
  for line in source.splitOn "\n" do
    if line.startsWith "-- tv-method: " then
      match Parser.runParserCategory types `term (line.drop 14).toString with
      | .ok stx =>
        let some text := stx.isStrLit?
          | refuse "<package>" "coverage.record" "method id must be a Lean string literal"
        id := some text
      | .error e => refuse "<package>" "coverage.record" e
      kinds := false
    else if line.startsWith "-- tv-kinds: " then
      kinds := !(line.drop 13).toString.trimAscii.isEmpty
    else if line == "-- tv-covered: no" then
      let some name := id | refuse "<package>" "coverage.record" "uncovered record has no method"
      unless kinds && !result.contains name do
        refuse name "coverage.record" "missing construct kinds or duplicate uncovered record"
      result := result.push name
      id := none
    else if line == "-- tv-covered: yes" then id := none
  return result

/-- One package/model replay, shared with the self-test's N-level plants. -/
def replayPackage (l : Layout) : IO (ReplayResult × ReplayInput) := do
  for mod in l.modules do
    unless moduleShape mod do refuse "<package>" "kernel" s!"{mod}: invalid module name"
  let paths ← replayPaths l.root
  disjointEntries l.package paths.entries
  let packageEntry := if l.modelPrefix.isAnonymous then l.package / ".lake/build/lib/lean" else paths.checkout
  if l.modelPrefix.isAnonymous then disjointEntries packageEntry paths.entries
  let library ← baseImport paths l.modules #[`AchatesProof]
  let c : ReplayConfig := {
      paths := paths
      packageModules := l.modules
      packageEntry
      libraryModules := library.header.moduleNames
    }
  let mut roots := #[]
  for mod in l.modules do
    if ← (modToFilePath packageEntry mod "olean").pathExists then roots := roots.push mod
  for name in [`Types, `Consts, `Funs, `Ir, `Tv] do
    unless roots.contains (l.mod name) do
      refuse "<package>" "package.build" s!"build {l.mod name} first"
  let closed ← closure c roots
  -- L already contains (and N4 checked) these modules and their closures.
  -- Import only additional toolchain roots; importing L again retains another
  -- complete environment during each package check.
  let additional := closed.base.filter fun mod => !library.header.moduleNames.contains mod
  let extra ← if additional.isEmpty then pure library else baseImport paths l.modules additional
  let mut input ← replayInput library.toKernelEnv closed.decoded
  -- Only toolchain base modules may extend L. Checkout base modules were
  -- required to belong to L's header by the closure.
  for (name, ci) in extra.toKernelEnv.constants.toList do
    unless (library.checked.get.find? name).isSome do
      if let some decoded := input.constants[name]? then
        unless oneStatement ci decoded do refuse "<package>" "kernel" s!"{name}: declared twice"
        if let .thmInfo t := decoded then input := { input with duplicates := input.duplicates.push t }
        input := { input with constants := input.constants.erase name, origins := input.origins.erase name }
      input := { input with constants := input.constants.insert name ci }
  let replayed ← replayChecked library.toKernelEnv input
  return (replayed, input)

/-- Called only in stage 2's frontend environment: the check's library,
reconstructed Types and fresh writer terms. Package bytes are decoded and replayed without extension
state, and none of its declarations enters a MetaM computation. -/
def validateTerms (l : Layout) (types : Environment) (methods : Array Method)
    : IO String := do
  let (replayed, input) ← replayPackage l
  let imported := Environment.ofKernelEnv replayed.env
  let l := { l with origins := input.origins }
  compareTypes types imported (l.mod `Types) l.origins
  checkInterpretations l types imported
  checkTheoremModules l imported
  let uncovered ← uncoveredIds types (← IO.FS.readFile (l.package / "Tv.lean"))
  let mut validated : Array String := #[]
  let mut skipped : Array String := #[]
  let mut fnNames : NameSet := {}
  let mut validatedNames : NameSet := {}
  for m in methods do
    let fn ← methodName types m
    if fnNames.contains fn then refuse m.id "manifest.duplicate" "duplicate parsed Lean name"
    fnNames := fnNames.insert fn
    if !(imported.checked.get.find? (fn ++ `tv)).isSome && uncovered.contains m.id then
      skipped := skipped.push m.id
    else
      checkMethod l types imported m fn
      validated := validated.push m.id
      validatedNames := validatedNames.insert (fn ++ `tv)
  for (n, ci) in moduleConstants imported (l.mod `Tv) l.origins do
    if (← isTv l imported n ci) && !validatedNames.contains n then
      refuse n.toString "theorem.extra" s!"{n} is not a validated manifest theorem"
  let expected := moduleConstants types (l.mod `Ir)
  compareIr expected imported
  let lines := (validated.map fun id => s!"ok\t{id}\n") ++
    (skipped.map fun id => s!"uncovered\t{id}\tcoverage.record\n")
  return String.join lines.toList ++
    s!"tv-check: {methods.size} accepted, {validated.size} validated, {skipped.size} uncovered\n"

end AchatesProof.TvCheck
