import AchatesProof.TvCheck.Decode
import Lean.Replay

/-! Module resolution, closure, pre-check, replay and post-check. Imports only
read base files; every package/model file is decoded. No package extension
state, cached field or compiled code enters the resulting environment. -/
namespace AchatesProof.TvCheck
open Lean
variable {α : Type}

private def kernelRefuse (detail : String) : IO α := refuse "<package>" "kernel" detail

/-- N1: no numeric or path-bearing component can reach modToFilePath. -/
def moduleShape : Name → Bool
  | .anonymous => false
  | .num .. => false
  | .str p s =>
    !s.isEmpty && s != "." && s != ".." &&
      !(s.toList.any fun c => c == '/' || c == '\\' || c.toNat < 0x20) &&
      (p.isAnonymous || moduleShape p)

def under (path parent : System.FilePath) : Bool :=
  path == parent || path.toString.startsWith (if parent.toString == "/" then "/" else parent.toString ++ "/")

private def realFile (path : System.FilePath) : IO System.FilePath := do
  try IO.FS.realPath path
  catch e => kernelRefuse s!"{path}: {shown e.toString}"

/-- N3: tested on real directories, before reading any module file. -/
def disjointEntries (dir : System.FilePath) (entries : List System.FilePath) : IO Unit := do
  let dir ← realFile dir
  for entry in entries do
    let entry ← realFile entry
    if under dir entry || under entry dir then kernelRefuse s!"{dir}: overlapping entries"

structure ModuleFile where
  entry : System.FilePath
  path : System.FilePath

/-- The library roots declared in the pinned lean/lakefile.toml. The suite
is a checkout library too, even before any of its products exist. Incidental
files in the checkout build never acquire a namespace by being built. -/
def checkoutRoot (mod : Name) : Bool :=
  #[`AchatesExec, `AchatesProof, `ProofRegression].contains mod.getRoot

structure ReplayPaths where
  toolchain : System.FilePath
  checkout : System.FilePath

/-- The only search path used for trusted imports, in its fixed order. -/
def ReplayPaths.entries (p : ReplayPaths) : List System.FilePath :=
  [p.toolchain, p.checkout]

/-- Root ownership is independent of the ambient search path and of unrelated
checkout products. Toolchain roots are discovered only in the pinned image. -/
def ReplayPaths.baseEntry (p : ReplayPaths) (mod : Name) : IO (Option System.FilePath) := do
  unless moduleShape mod do kernelRefuse s!"{mod}: invalid module name"
  let root := mod.getRoot.toString false
  if (← (p.toolchain / root).isDir) || (← (p.toolchain / (root ++ ".olean")).pathExists) then
    return some p.toolchain
  return if checkoutRoot mod then some p.checkout else none

/-- N2: read exactly the owner's entry, with no search-path fallback. N1 and
real-path confinement still precede reading the module. -/
def moduleFile (entry : System.FilePath) (mod : Name) : IO ModuleFile := do
  unless moduleShape mod do kernelRefuse s!"{mod}: invalid module name"
  let path := modToFilePath entry mod "olean"
  unless ← path.pathExists do kernelRefuse s!"{mod}: no module file"
  let real ← realFile path
  unless under real (← realFile entry) do kernelRefuse s!"{mod}: real path outside its entry"
  return { entry, path }

def baseModuleFile (p : ReplayPaths) (mod : Name) : IO ModuleFile := do
  let some entry ← p.baseEntry mod | kernelRefuse s!"{mod}: not a module of the library"
  moduleFile entry mod

/-- N4. Default import level is deliberately retained (.private), including
all data of base files regardless of stored import flags (review O5). -/
def checkHeaderNames (paths : ReplayPaths) (packageModules : Array Name)
    (names : Array Name) : IO Unit := do
  for mod in names do
    let _ ← baseModuleFile paths mod
    if packageModules.contains mod then kernelRefuse s!"{mod}: a base import holds a package module"

def checkImportHeader (paths : ReplayPaths) (packageModules : Array Name)
    (env : Environment) : IO Unit := checkHeaderNames paths packageModules env.header.moduleNames

def baseImport (paths : ReplayPaths) (packageModules : Array Name)
    (mods : Array Name) : IO Environment := do
  for mod in mods do let _ ← baseModuleFile paths mod
  searchPathRef.set paths.entries
  let env ← importModules (mods.map fun mod => { module := mod }) {} (loadExts := false)
  checkImportHeader paths packageModules env
  return env

structure ReplayConfig where
  paths : ReplayPaths
  packageModules : Array Name := #[]
  packageEntry : System.FilePath := default
  libraryModules : Array Name := #[]
  suite : Bool := false
  replayDir : Option System.FilePath := none

/-- Select by namespace ownership before looking for a file. A package's own
modules cannot claim a toolchain or checkout root, including missing modules
under those roots. Suite models share the checkout entry and are decoded. -/
def ReplayConfig.resolveModule (c : ReplayConfig) (mod : Name) : IO ModuleFile := do
  let owner ← c.paths.baseEntry mod
  if !c.suite && c.packageModules.contains mod then
    if let some entry := owner then
      unless entry == c.packageEntry do kernelRefuse s!"{mod}: not the package's file"
    moduleFile c.packageEntry mod
  else if c.suite then
    moduleFile (owner.getD (c.replayDir.getD c.paths.checkout)) mod
  else
    let some entry := owner | kernelRefuse s!"{mod}: not a module of the library"
    if entry == c.paths.checkout && !c.libraryModules.contains mod then
      kernelRefuse s!"{mod}: not a module of the library"
    moduleFile entry mod

structure DecodedModule where
  name : Name
  data : OLean.Module

structure Closure where
  active : NameSet := {}
  done : NameSet := {}
  decoded : Array DecodedModule := #[]
  base : Array Name := #[]

private partial def visit (c : ReplayConfig) (mod : Name)
    (caller : Option Name := none) : StateT Closure IO Unit := do
  if (← get).done.contains mod then return
  if (← get).active.contains mod then kernelRefuse s!"{mod}: import cycle"
  modify fun s => { s with active := s.active.insert mod }
  let file ← try c.resolveModule mod
    catch e =>
      if let some parent := caller then
        kernelRefuse s!"{parent}: import {mod}: {← exceptionDetail e}"
      else kernelRefuse s!"{mod}: {← exceptionDetail e}"
  let decoded := if c.suite then file.entry != c.paths.toolchain else c.packageModules.contains mod
  if decoded then
    let bytes ← try IO.FS.readBinFile file.path
      catch e => kernelRefuse s!"{mod}: {shown e.toString}"
    let data ← match OLean.readModule bytes c.suite with
      | .ok data => pure data
      | .error e => kernelRefuse s!"{mod}: {e}"
    for imp in data.imports do visit c imp.module (some mod)
    modify fun s => { s with decoded := s.decoded.push { name := mod, data } }
  else
    if !c.suite && file.entry == c.paths.checkout && !c.libraryModules.contains mod then
      kernelRefuse s!"{mod}: not a module of the library"
    unless file.entry == c.paths.toolchain || (!c.suite && file.entry == c.paths.checkout) do
      kernelRefuse s!"{mod}: not a base module"
    modify fun s => { s with base := if s.base.contains mod then s.base else s.base.push mod }
  modify fun s => { s with active := s.active.erase mod, done := s.done.insert mod }

/-- Independent of readDir's order (review O2). Imports retain written order. -/
def closure (c : ReplayConfig) (roots : Array Name) : IO Closure := do
  if c.suite then
    for mod in roots do
      let f ← c.resolveModule mod
      unless f.entry == c.paths.checkout || some f.entry == c.replayDir do
        kernelRefuse s!"{mod}: not the checkout's file"
  let action := (roots.qsort (fun a b => a.toString < b.toString)).forM (fun mod => visit c mod)
  return (← action.run {}).2

def constantKind : ConstantInfo → Nat
  | .axiomInfo _ => 0 | .defnInfo _ => 1 | .thmInfo _ => 2 | .opaqueInfo _ => 3
  | .quotInfo _ => 4 | .inductInfo _ => 5 | .ctorInfo _ => 6 | .recInfo _ => 7

/-- The exact theorem arm of finalizeImport's subsumesInfo, for every copy
against the kept copy. Values may differ; each proof is replayed separately. -/
def oneStatement (a b : ConstantInfo) : Bool :=
  match a, b with
  | .thmInfo a, .thmInfo b =>
    a.name == b.name && a.type == b.type && a.levelParams == b.levelParams && a.all == b.all
  | _, _ => false

structure ReplayInput where
  constants : Std.HashMap Name ConstantInfo := {}
  origins : Std.HashMap Name Name := {}
  duplicates : Array TheoremVal := #[]

def replayInput (base : Kernel.Environment) (mods : Array DecodedModule) : IO ReplayInput := do
  let mut input : ReplayInput := {}
  for mod in mods do
    for ci in mod.data.constants do
      let old := (base.find? ci.name).orElse fun _ => input.constants[ci.name]?
      if let some kept := old then
        unless oneStatement kept ci do kernelRefuse s!"{ci.name}: declared twice"
        if let .thmInfo t := ci then input := { input with duplicates := input.duplicates.push t }
      else
        input := { input with constants := input.constants.insert ci.name ci, origins := input.origins.insert ci.name mod.name }
  return input

/-- Make the replay's inductive block lookups total; refuse quotient constants
because quotDecl may return without adding the supplied constant. -/
def replayPrecheck (n : Std.HashMap Name ConstantInfo) : IO Unit := do
  for (_, ci) in n do
    if ci matches .quotInfo _ then kernelRefuse s!"{ci.name}: a quotient constant"
    if let .inductInfo ind := ci then
      unless ind.all.contains ind.name do kernelRefuse s!"{ind.name}: inductive not in its all"
      for name in ind.all do
        let some (.inductInfo member) := n[name]?
          | kernelRefuse s!"{ind.name}: missing inductive {name}"
        for ctor in member.ctors do
          unless (n[ctor]?).any (fun ci => ci matches .ctorInfo _) do
            kernelRefuse s!"{ind.name}: missing constructor {ctor}"

def replayPostcheck (n : Std.HashMap Name ConstantInfo) (r : Kernel.Environment) : IO (Nat × Nat) := do
  let mut added := 0
  let mut skipped := 0
  for (_, ci) in n do
    if ci.isUnsafe || ci.isPartial then skipped := skipped + 1
    else
      unless (r.find? ci.name).any (fun actual => constantKind ci == constantKind actual) do
        kernelRefuse s!"{ci.name}: not added by the kernel"
      added := added + 1
  return (added, skipped)

def replayDetail (text : String) : String := Id.run do
  let replayPrefix := "while replaying declaration '"
  if text.startsWith replayPrefix then
    let parts := (text.drop replayPrefix.length).toString.splitOn "':\n"
    if parts.length ≥ 2 then
      return shown parts[0]! ++ ": " ++ shown ((String.intercalate "':\n" parts.tail!).splitOn "\n")[0]!
  return shown ((text.splitOn "\n")[0]!)

structure ReplayResult where
  env : Kernel.Environment
  added : Nat
  skipped : Nat
  dropped : Nat

def replayChecked (base : Kernel.Environment) (input : ReplayInput) : IO ReplayResult := do
  replayPrecheck input.constants
  let r ← try base.replay input.constants
    catch e => kernelRefuse (replayDetail e.toString)
  let (added, skipped) ← replayPostcheck input.constants r
  let mut serial := 0
  for copy in input.duplicates do
    let mut fresh := `_achates_dup ++ Name.num .anonymous serial
    while (r.find? fresh).isSome do
      serial := serial + 1
      fresh := `_achates_dup ++ Name.num .anonymous serial
    serial := serial + 1
    let renamed := { copy with name := fresh, all := [fresh] }
    let checked ← try r.replay (({} : Std.HashMap Name ConstantInfo).insert fresh (.thmInfo renamed))
      catch e => kernelRefuse s!"{copy.name}: {replayDetail e.toString}"
    unless (checked.find? fresh).any (fun ci => ci matches .thmInfo _) do
      kernelRefuse s!"{copy.name}: not added by the kernel"
  return { env := r, added, skipped, dropped := input.duplicates.size }

def replayPaths (root : System.FilePath) : IO ReplayPaths := do
  -- IO.appDir's parent, not LEAN_PATH, PATH or LEAN_SYSROOT.
  return { toolchain := (← IO.appDir).parent.get! / "lib/lean", checkout := root / "lean/.lake/build/lib/lean" }

/-- Suite mode decodes and compares every checkout module in the closure,
then replays on toolchain-only imports. No extensions are loaded. -/
def replayModules (root : System.FilePath) (names : Array Name)
    (dir : Option System.FilePath := none) : IO Unit := do
  try
    let paths ← replayPaths root
    let extra ← dir.mapM realFile
    if let some dir := extra then disjointEntries dir paths.entries
    let c : ReplayConfig := {
        paths := paths
        suite := true
        replayDir := extra
      }
    let closed ← closure c names
    let base ← baseImport paths (closed.decoded.map (·.name)) closed.base
    let input ← replayInput base.toKernelEnv closed.decoded
    let result ← replayChecked base.toKernelEnv input
    let suffix := if extra.isSome then ", with --replay-dir" else ""
    IO.println s!"replay: ok: {result.added} declarations of {closed.decoded.size} modules replayed from the toolchain, {result.skipped} unsafe or partial not added, {result.dropped} duplicate theorems checked and dropped{suffix}"
  catch e =>
    let line := s!"replay: refused kernel: {shown (← exceptionDetail e)}"
    refusalMark.set (some line)
    throw (IO.userError line)

end AchatesProof.TvCheck
