import AchatesProof.TvCheck.Input
import Lean.Elab.Frontend

/-! Parse Types in the library environment. Never elaborate package commands
other than the library's two datatype macros and inert class zero values.
Compare their declarations with the imported kernel terms as well as checking
their source. -/
namespace AchatesProof.TvCheck
open Lean Elab Parser.Term

def moduleOf (env : Environment) (n : Name) (origins : Std.HashMap Name Name := {}) : Name :=
  match origins[n]? with
  | some mod => mod
  | none => match env.getModuleIdxFor? n with
    | some i => env.header.moduleNames[i.toNat]!
    | none => env.mainModule

/-- The imported module table lists exactly its constants (including private
ones). Look up the imported environment's actual declaration for each name. -/
def moduleConstants (env : Environment) (mod : Name)
    (origins : Std.HashMap Name Name := {}) : Array (Name × ConstantInfo) := Id.run do
  let mut result := #[]
  for name in env.header.moduleNames, data in env.header.moduleData do
    if name == mod then
      for n in data.constNames do
        if let some ci := env.checked.get.find? n then result := result.push (n, ci)
  for (n, source) in origins do
    if source == mod then
      if let some ci := env.checked.get.find? n then result := result.push (n, ci)
  return result

def checkMessages (messages : MessageLog) : IO Unit := do
  for m in messages.toList do
    if m.severity == .error then refuse "<package>" "source.parse" (← m.data.toString)

/-- Name.toString can leave unrepresentable components unescaped. Require an
exact identifier round trip before inserting a model name into stage source. -/
def admitModuleName (library : Environment) (name : Name) : IO Unit := do
  match Parser.runParserCategory library `term name.toString with
  | .ok stx =>
    unless stx.isIdent && stx.getId == name do
      refuse "<package>" "package.module" "module name is not a source identifier"
  | .error _ => refuse "<package>" "package.module" "module name cannot round trip through source"

/-- The type arguments of achates_class are inert type applications, and its
flags are literal booleans. No tactic, quotation or elaborator supplied by the
package can occur inside a macro argument. -/
partial def inertType (s : Syntax) : Bool :=
  if s.isIdent then true else
  match s with
  | `(($v:term)) => inertType v
  | `($f:term $args:term*) => inertType f && args.all (inertType ·)
  | _ => false

def unroot (n : Name) : Name :=
  if (`_root_).isPrefixOf n then n.replacePrefix `_root_ .anonymous else n

def literalFlag (s : Syntax) : Bool :=
  s.isIdent && [``Bool.true, ``Bool.false, `true, `false].contains (unroot s.getId)

/-- Only the value grammar of the emitter's class zero definitions. In
particular, neither a tactic nor an arbitrary notation can be evaluated. -/
partial def inertZero (s : Syntax) : Bool :=
  if s.isIdent || s.isNatLit?.isSome then true else
  match s with
  | `($n:num#$w:num) => n.raw.isNatLit?.isSome && w.raw.isNatLit?.isSome
  | `(($v:term)) => inertZero v
  | `($f:term $args:term*) => inertZero f && args.all (inertZero ·)
  | _ => false

partial def inertZeroStruct (s : Syntax) : Bool :=
  -- The parser represents {} as a choice between the empty-collection
  -- notation and the empty structure. Every alternative must be inert.
  if s.isOfKind `choice then !s.getArgs.isEmpty && s.getArgs.all inertZeroStruct else
  if s.isOfKind `«term{}» then
    s.getNumArgs == 2 && s[0].isAtom && s[0].getAtomVal == "{" &&
      s[1].isAtom && s[1].getAtomVal == "}" else
  match s with
  | `({ $fields:structInstField,* }) => fields.getElems.all fun f => match f with
    | `(structInstField| $_:ident := $value:term) => inertZero value
    | _ => false
  | _ => false

def admittedTypeCommand (classes : NameSet) (s : Syntax) : Bool := Id.run do
  -- Inspect the macro syntax by its quotation, independent of parser-generated names.
  match s with
  | `(achates_class $_:str $_:ident $fields:semField*) =>
    return fields.all fun f => match f with
      | `(semField| ($_ : $ty:term)) => inertType ty
      | `(semField| ($_ : $ty:term, $n:term, $u:term)) =>
        inertType ty && literalFlag n && literalFlag u
      | _ => false
  | `(achates_node $_:str $_:ident $[($_:str $_:ident)]*) => return true
  | `(def $name:ident : $ty:ident := $value:term) =>
    let ty := unroot ty.getId
    return classes.contains ty && ty.getString! == "#T" &&
      unroot name.getId == ty.getPrefix ++ Name.mkSimple "#zero" && inertZeroStruct value
  | _ => return false

/-- Build from the library macro's constructor telescope, never from the zero
definition's body. Only emitter field types have a zero here (IR §1, L31;
ObjectTypes.zero). The quotations below are check-owned literal syntax. -/
def classZero (ty : Name) : Term.TermElabM Expr := do
  let .ctorInfo ctor ← getConstInfo (ty ++ `mk)
    | throwError "class zero has no structure constructor: {ty}"
  unless ctor.numParams == 0 && ctor.levelParams.isEmpty do
    throwError "class zero has a parameterized constructor: {ty}"
  Meta.forallTelescope ctor.type fun fields result => do
    unless Expr.equal result (mkConst ty) && fields.size == ctor.numFields do
      throwError "class zero has an unexpected constructor type: {ty}"
    let mut values := #[]
    for field in fields do
      let ft ← Meta.inferType field
      let zero ←
        if Expr.equal ft (mkConst ``Bool) then `(_root_.Bool.false)
        else if Expr.equal ft (mkConst ``JByte) then `(0#8)
        else if Expr.equal ft (mkConst ``JShort) || Expr.equal ft (mkConst ``JChar) then `(0#16)
        else if Expr.equal ft (mkConst ``JInt) then `(0#32)
        else if Expr.equal ft (mkConst ``JLong) then `(0#64)
        else if ft.isAppOfArity ``Option 1 || ft.isAppOfArity ``JArrayRef 1 then
          `(_root_.Option.none)
        else throwError "class zero has an unsupported field type: {ft}"
      values := values.push (← Term.elabTermAndSynthesize zero (some ft))
    instantiateMVars (mkAppN (mkConst ctor.name) values)

/-- Exact kernel-expression comparison after instantiation, without reduction.
This runs in the reconstruction's library environment before the independent
comparison of every Types constant with the decoded package in compareTypes. -/
def checkClassZero (ty name : Name) : Command.CommandElabM Bool := do
  let expected ← Command.liftTermElabM (classZero ty)
  let some (.defnInfo actual) := (← getEnv).checked.get.find? name
    | return false
  return actual.levelParams.isEmpty && Expr.equal actual.type (mkConst ty) &&
    Expr.equal actual.value expected

/-- The imports are parsed but never loaded from the package. -/
def elaborateSource (env : Environment) (mod : Name) (file : System.FilePath)
    (source : String) (typesOnly : Bool) : IO Environment := do
  let ctx := Parser.mkInputContext source file.toString
  let (header, initial, messages) ← Parser.parseHeader ctx
  checkMessages messages
  for imp in header.raw[2].getArgs do
    let name := imp[4].getId
    unless env.header.moduleNames.contains name do
      refuse "<package>" "types.import" s!"{name} is not a library import"
  let mut parserState := initial
  let mut classes : NameSet := {}
  let mut state := Command.mkState (env.setMainModule mod) {} (({} : Options).setBool `autoImplicit false |>.setBool `compiler.reuse false)
  repeat
    let scope := state.scopes.head!
    let pmctx : Parser.ParserModuleContext := {
      env := state.env, options := scope.opts,
      currNamespace := scope.currNamespace, openDecls := scope.openDecls }
    let (stx, next, messages) := Parser.parseCommand ctx pmctx parserState {}
    parserState := next
    checkMessages messages
    if stx.isOfKind ``Parser.Command.eoi then break
    if typesOnly && !admittedTypeCommand classes stx then
      refuse "<package>" "types.command" s!"{stx.getKind}"
    if let `(achates_class $_:str $name:ident $_:semField*) := stx then
      classes := classes.insert (unroot name.getId)
    let cmdCtx : Command.Context := {
      cmdPos := stx.getPos?.getD 0, fileName := file.toString,
      fileMap := ctx.fileMap, snap? := none, cancelTk? := none }
    match ← (Command.elabCommandTopLevel stx #[] cmdCtx).run state |>.toIO' with
    | .error ex => refuse "<package>" "source.elaboration" (← ex.toMessageData.toString)
    | .ok (_, next) =>
      state := next
      checkMessages state.messages
    if typesOnly then
      if let `(def $name:ident : $ty:ident := $_:term) := stx then
        match ← (checkClassZero (unroot ty.getId) (unroot name.getId) cmdCtx).run state |>.toIO' with
        | .error ex => refuse "<package>" "types.zero" (← ex.toMessageData.toString)
        | .ok (valid, _) => unless valid do
          refuse "<package>" "types.zero" s!"{name.getId} differs from the class's field-wise zero"
  return state.env

/-- Exercise the production admission and zero comparison on every Types
source in a directory, each in a fresh copy of the library environment. -/
partial def checkTypesDirectory (library : Environment) (dir : System.FilePath)
    : IO (Nat × Nat) := do
  let mut files := 0
  let mut zeros := 0
  for entry in (← dir.readDir).qsort (fun a b => a.fileName < b.fileName) do
    if (← entry.path.isDir) then
      let (f, z) ← checkTypesDirectory library entry.path
      files := files + f
      zeros := zeros + z
    else if entry.fileName == "Types.lean" then
      let env ← elaborateSource library `Types entry.path (← IO.FS.readFile entry.path) true
      files := files + 1
      zeros := zeros + env.checked.get.constants.foldStage2 (fun count n ci =>
        if n.getString! == "#zero" && (ci matches .defnInfo _) then count + 1 else count) 0
  return (files, zeros)

/-- Compare kind, kernel type, body and inductive/recursor metadata. -/
def sameConstant (a b : ConstantInfo) : Bool :=
  a.levelParams == b.levelParams && Expr.equal a.type b.type &&
    match a, b with
    | .defnInfo x, .defnInfo y =>
      x.safety == y.safety && Expr.equal x.value y.value
    | .thmInfo x, .thmInfo y => Expr.equal x.value y.value
    | .opaqueInfo x, .opaqueInfo y => x.isUnsafe == y.isUnsafe && Expr.equal x.value y.value
    | .inductInfo x, .inductInfo y =>
      x.numParams == y.numParams && x.numIndices == y.numIndices &&
      x.all == y.all && x.ctors == y.ctors && x.numNested == y.numNested &&
      x.isRec == y.isRec && x.isUnsafe == y.isUnsafe && x.isReflexive == y.isReflexive
    | .ctorInfo x, .ctorInfo y =>
      x.induct == y.induct && x.cidx == y.cidx && x.numParams == y.numParams &&
      x.numFields == y.numFields && x.isUnsafe == y.isUnsafe
    | .recInfo x, .recInfo y =>
      x.all == y.all && x.numParams == y.numParams && x.numIndices == y.numIndices &&
      x.numMotives == y.numMotives && x.numMinors == y.numMinors &&
      x.k == y.k && x.isUnsafe == y.isUnsafe && x.rules.length == y.rules.length &&
      (x.rules.zip y.rules).all (fun (p, q) => p.ctor == q.ctor && p.nfields == q.nfields &&
        Expr.equal p.rhs q.rhs)
    | _, _ => false

def compareTypes (reconstructed imported : Environment) (mod : Name)
    (origins : Std.HashMap Name Name := {}) : IO Unit := do
  for (n, actual) in moduleConstants imported mod origins do
    match reconstructed.checked.get.find? n with
    | some expected =>
      unless moduleOf reconstructed n == mod && sameConstant expected actual do
        refuse "<package>" "types.term" s!"{n} differs from the library macro's declaration"
    | none => refuse "<package>" "types.term" s!"unexpected declaration {n}"
  for (n, expected) in moduleConstants reconstructed mod do
    unless (imported.checked.get.find? n).any (sameConstant expected) do
      refuse "<package>" "types.term" s!"missing or changed declaration {n}"

end AchatesProof.TvCheck
