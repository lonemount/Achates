import AchatesProof.TvCheck.Check
/-! Reviewer tool (M12-T7h): the product's own choice of a module's file and its package and suite replay, under
build states and search paths of this set's making. A helper: it prints, `run.sh` judges.

  Own.lean roots <module>...
      the product's `checkoutRoot` on each name: `<module>⇥<true or false>`.
  Own.lean resolve <dir>
      `ReplayConfig.resolveModule`, `baseModuleFile` and the suite mode's command-line rule on trees of empty
      files under <dir> (no file is read: the choice of the entry is the subject). One tree for each state of
      the checkout's build and of the search path; one line for each case, `<case>⇥<its result in the first
      state>`, and one more line for each state where the result is another: `<case>⇥in the state "<state>":
      <result>`. A result is the entry that the file was taken from, or `refused: <the refusal's detail>`.
  Own.lean shared <root> (<state root> <package>)...
      the library imported once from <root> (the product's `baseImport`); then for each pair the product's
      `layout` (the root rule, `checkModuleRoots`) and the steps of `replayPackage` for a package that is no
      model of the suite, with the state root's entries (its library files are the same files). One line:
      `<state>/<package>⇥ok⇥<added>⇥<not added>⇥<dropped>⇥<constants with a module>` or `…⇥<the refusal>`.
  Own.lean real (<state root> <package>)...
      `layout` and `replayPackage` themselves, the library imported from the state root for each pair.
  Own.lean suite (<state root> <replay directory or -> <module>)...
      the suite mode (`replayModules`) on one module; `<state>/<module>⇥<its ok line or its refusal>`. -/
open Lean AchatesProof.TvCheck

def touch (entry : System.FilePath) (mods : List Name) : IO Unit := do
  for mod in mods do
    let f := modToFilePath entry mod "olean"
    if let some d := f.parent then IO.FS.createDirAll d
    IO.FS.writeFile f ""

structure Tree where
  t : System.FilePath
  c : System.FilePath
  p : System.FilePath
  x : System.FilePath
  d : System.FilePath

def packageFiles : List Name :=
  [`Own, `Own.Mod, `Solo, `ProofRegression, `ProofRegression.Shadow, `AchatesProof.Allowed, `AchatesProof.Missing,
   `AchatesProof.Evil, `AchatesExec, `Init.Evil, `Init.Core, `LeanChecker, `LeanChecker.Sub, `Std.Data, `Std,
   `Other.Mod, `ProofRegression.Models.M.Funs, `ProofRegression.Models.N.Funs]

/-- The toolchain's entry has a root with a directory and a file (`Init`), one that is a file beside no directory
(`LeanChecker`, as the pinned toolchain's) and one that is a directory beside no file (`Std`). The package's
entry, the replay directory and the decoy hold a file at every name that a case asks for. -/
def mkTree (dir : System.FilePath) : IO Tree := do
  let tr : Tree := { t := dir / "toolchain", c := dir / "checkout", p := dir / "package", x := dir / "replay-dir", d := dir / "decoy" }
  for e in [tr.t, tr.c, tr.p, tr.x, tr.d] do IO.FS.createDirAll e
  touch tr.t [`Init, `Init.Core, `LeanChecker, `Std.Data]
  touch tr.c [`AchatesProof, `AchatesProof.Allowed, `AchatesExec]
  touch tr.p packageFiles
  touch tr.x [`Sx, `Sx.Mod, `Own, `ProofRegression.Plant, `AchatesProof.Allowed, `AchatesProof.Compare, `Init.Core, `Init.Evil, `LeanChecker]
  touch tr.d (packageFiles ++ [`Sx, `Sx.Mod, `ProofRegression.Plant, `AchatesProof.Compare, `AchatesProof])
  return tr

def link (target name : System.FilePath) : IO Unit := do
  let out ← IO.Process.output { cmd := "ln", args := #["-s", target.toString, name.toString] }
  unless out.exitCode == 0 do throw (IO.userError s!"ln -s {target} {name}: {out.stderr}")

def plain (tr : Tree) : ReplayPaths := { toolchain := tr.t, checkout := tr.c }

/-- A state changes the checkout's build beside the library's modules, or the search path, or how an entry is
reached. Each gets a tree of its own. -/
def states : List (String × (System.FilePath → Tree → IO ReplayPaths)) := [
  ("the library alone in the checkout's build", fun _ tr => pure (plain tr)),
  ("the suite's root an empty directory", fun _ tr => do
    IO.FS.createDirAll (tr.c / "ProofRegression"); pure (plain tr)),
  ("the suite's root a file beside no directory", fun _ tr => do
    touch tr.c [`ProofRegression]; pure (plain tr)),
  ("the suite built, with a file at each name asked for", fun _ tr => do
    touch tr.c [`ProofRegression, `ProofRegression.Shadow, `ProofRegression.Plant, `ProofRegression.Models.M.Types,
      `ProofRegression.Models.M.Funs, `ProofRegression.Models.N.Funs]
    pure (plain tr)),
  ("the package's and the replay directory's roots in the checkout's build", fun _ tr => do
    touch tr.c [`Own, `Own.Mod, `Solo, `Other.Mod, `Sx, `Sx.Mod]; pure (plain tr)),
  ("the package's roots there as empty directories", fun _ tr => do
    for r in ["Own", "Solo", "Other", "Sx"] do IO.FS.createDirAll (tr.c / r)
    pure (plain tr)),
  ("toolchain roots in the checkout's build", fun _ tr => do
    touch tr.c [`Init, `Init.Core, `Init.Evil, `LeanChecker, `LeanChecker.Sub, `Std, `Std.Data]; pure (plain tr)),
  ("files under the library's roots that are no module of the library", fun _ tr => do
    touch tr.c [`AchatesProof.Compare, `AchatesProof.Evil]; pure (plain tr)),
  ("the search path: the package's entry, a decoy and the replay directory first", fun _ tr => do
    searchPathRef.set [tr.p, tr.d, tr.x, tr.t, tr.c]; pure (plain tr)),
  ("the search path: the checkout's entry before the toolchain's, a decoy between", fun _ tr => do
    searchPathRef.set [tr.c, tr.d, tr.t, tr.x, tr.p]; pure (plain tr)),
  ("the search path: a decoy alone", fun _ tr => do
    searchPathRef.set [tr.d]; pure (plain tr)),
  ("both entries reached through symbolic links", fun dir tr => do
    link tr.t (dir / "toolchain-link"); link tr.c (dir / "checkout-link")
    pure { toolchain := dir / "toolchain-link", checkout := dir / "checkout-link" }),
  ("a library root missing from the checkout's build", fun _ tr => do
    IO.FS.removeDirAll (tr.c / "AchatesProof"); IO.FS.removeFile (tr.c / "AchatesProof.olean"); pure (plain tr))]

def entryName (tr : Tree) (paths : ReplayPaths) (e : System.FilePath) : String :=
  if e == paths.toolchain then "the toolchain's entry" else if e == paths.checkout then "the checkout's entry"
  else if e == tr.p then "the package's entry" else if e == tr.x then "the replay directory"
  else s!"ANOTHER ENTRY {e}"

def cases (tr : Tree) (paths : ReplayPaths) : IO (Array (String × String)) := do
  let run (label : String) (act : IO ModuleFile) : IO (String × String) := do
    try
      let f ← act
      return (label, entryName tr paths f.entry)
    catch e => return (label, "refused: " ++ (← exceptionDetail e))
  let lib := #[`AchatesProof, `AchatesProof.Allowed, `AchatesProof.Missing, `AchatesExec, `Init, `Init.Core, `Std.Data, `LeanChecker]
  let own := #[`Own, `Own.Mod, `Solo]
  let pkg : ReplayConfig := { paths, packageEntry := tr.p, packageModules := own, libraryModules := lib }
  let mut out := #[]
  for m in own.toList do
    out := out.push (← run s!"a package, its module {m}" (pkg.resolveModule m))
  for m in [`ProofRegression.Shadow, `ProofRegression, `AchatesProof.Allowed, `AchatesProof.Evil, `AchatesExec,
      `Init.Evil, `Init.Core, `LeanChecker, `LeanChecker.Sub, `Std.Data, `Std] do
    out := out.push (← run s!"a package, a module of its own named {m}"
      (({ pkg with packageModules := own.push m } : ReplayConfig).resolveModule m))
  for m in [`AchatesProof, `AchatesProof.Allowed, `AchatesProof.Missing, `AchatesProof.Evil, `AchatesProof.Compare,
      `AchatesExec, `ProofRegression, `ProofRegression.Shadow, `ProofRegression.Models.M.Funs, `Other.Mod, `Sx,
      `Init.Core, `Init.Evil, `LeanChecker, `LeanChecker.Sub, `Std.Data, `Std] do
    out := out.push (← run s!"a package, an import of {m}" (pkg.resolveModule m))
  let model : ReplayConfig := {
    paths, packageEntry := paths.checkout, libraryModules := lib
    packageModules := #[`ProofRegression.Models.M.Types, `ProofRegression.Models.M.Funs] }
  for m in [`ProofRegression.Models.M.Funs, `ProofRegression.Models.N.Funs, `AchatesProof.Allowed, `Init.Core, `Own] do
    out := out.push (← run s!"a model of the suite (ProofRegression.Models.M), {m}" (model.resolveModule m))
  let suiteDir : ReplayConfig := { paths, suite := true, replayDir := some tr.x }
  for m in [`Sx, `Sx.Mod, `Own, `ProofRegression.Plant, `ProofRegression.Models.M.Funs, `AchatesProof.Allowed,
      `AchatesProof.Compare, `Init.Core, `Init.Evil, `LeanChecker] do
    out := out.push (← run s!"the suite mode with a replay directory, {m}" (suiteDir.resolveModule m))
  let suite : ReplayConfig := { paths, suite := true }
  for m in [`Sx, `ProofRegression.Models.M.Funs, `AchatesProof.Allowed, `Init.Core] do
    out := out.push (← run s!"the suite mode, {m}" (suite.resolveModule m))
  for m in [`AchatesProof.Allowed, `AchatesProof.Compare, `ProofRegression.Shadow, `Other.Mod, `Own, `Init.Core, `Init.Evil] do
    out := out.push (← run s!"a module of a base import's header, {m}" (baseModuleFile paths m))
  for m in [`Init.Core, `LeanChecker] do
    let r ← try
        let _ ← closure suiteDir #[m]
        pure "taken as a root"
      catch e => pure ("refused: " ++ (← exceptionDetail e))
    out := out.push (s!"the suite mode's command line, {m}", r)
  return out

def resolve (dir : System.FilePath) : IO UInt32 := do
  let saved ← searchPathRef.get
  let mut first : Array (String × String) := #[]
  let mut others : Array (String × Array (String × String)) := #[]
  let mut n := 0
  for (state, setup) in states do
    n := n + 1
    let sub := dir / s!"state{n}"
    let tr ← mkTree sub
    searchPathRef.set saved
    let paths ← setup sub tr
    let got ← cases tr paths
    if n == 1 then first := got else others := others.push (state, got)
  searchPathRef.set saved
  for i in [0:first.size] do
    let (label, r) := first[i]!
    IO.println s!"{label}\t{r}"
    for (state, got) in others do
      let (label', r') := got[i]!
      if label' != label || r' != r then IO.println s!"{label}\tin the state \"{state}\": {r'}"
  IO.println s!"{first.size} cases in {states.length} states"
  return 0

/-- `replayPackage`'s steps for a package that is no model of the suite, on a library that the caller imported. -/
def sharedReplay (l : Layout) (paths : ReplayPaths) (library : Environment) : IO (ReplayResult × ReplayInput) := do
  for mod in l.modules do
    unless moduleShape mod do refuse "<package>" "kernel" s!"{mod}: invalid module name"
  disjointEntries l.package paths.entries
  let packageEntry := l.package / ".lake/build/lib/lean"
  disjointEntries packageEntry paths.entries
  let c : ReplayConfig := { paths, packageModules := l.modules, packageEntry, libraryModules := library.header.moduleNames }
  let mut roots := #[]
  for mod in l.modules do
    if ← (modToFilePath packageEntry mod "olean").pathExists then roots := roots.push mod
  let closed ← closure c roots
  unless closed.base.all library.header.moduleNames.contains do
    throw (IO.userError "Own.lean shared: the closure holds a toolchain module that the library lacks")
  let input ← replayInput library.toKernelEnv closed.decoded
  return (← replayChecked library.toKernelEnv input, input)

def tag (stateRoot pkg : String) : String :=
  s!"{(System.FilePath.mk stateRoot).fileName.getD stateRoot}/{(System.FilePath.mk pkg).fileName.getD pkg}"

partial def pairs (run : String → String → IO Unit) : List String → IO UInt32
  | [] => return 0
  | a :: b :: rest => do run a b; (← IO.getStdout).flush; pairs run rest
  | _ => do IO.eprintln "Own.lean: an odd number of words"; return 2

partial def triples (run : String → String → String → IO Unit) : List String → IO UInt32
  | [] => return 0
  | a :: b :: c :: rest => do run a b c; (← IO.getStdout).flush; triples run rest
  | _ => do IO.eprintln "Own.lean: the words are not in threes"; return 2

def main (args : List String) : IO UInt32 := do
  match args with
  | ["resolve", dir] => resolve dir
  | "shared" :: root :: rest =>
    let library ← baseImport (← replayPaths root) #[] #[`AchatesProof]
    pairs (fun stateRoot pkg => do
      try
        let l ← layout stateRoot pkg
        let (r, input) ← sharedReplay l (← replayPaths stateRoot) library
        IO.println s!"{tag stateRoot pkg}\tok\t{r.added}\t{r.skipped}\t{r.dropped}\t{input.origins.size}"
      catch e => IO.println s!"{tag stateRoot pkg}\t{← exceptionLine e}") rest
  | "real" :: rest =>
    pairs (fun stateRoot pkg => do
      try
        let (r, input) ← replayPackage (← layout stateRoot pkg)
        IO.println s!"{tag stateRoot pkg}\tok\t{r.added}\t{r.skipped}\t{r.dropped}\t{input.origins.size}"
      catch e => IO.println s!"{tag stateRoot pkg}\t{← exceptionLine e}") rest
  | "suite" :: rest =>
    triples (fun stateRoot dir mod => do
      let name := (mod.splitOn ".").foldl Name.str Name.anonymous
      let label := s!"{tag stateRoot mod}{if dir == "-" then "" else " with a replay directory"}"
      try
        let out ← IO.FS.withIsolatedStreams
          (replayModules stateRoot #[name] (if dir == "-" then none else some dir))
        IO.println s!"{label}\t{out.1.trimAscii}"
      catch e => IO.println s!"{label}\t{← exceptionLine e}") rest
  | "roots" :: names =>
    for n in names do
      IO.println s!"{n}\t{checkoutRoot ((n.splitOn ".").foldl Name.str Name.anonymous)}"
    return 0
  | _ => do
    IO.eprintln "usage: Own.lean roots <module>... | resolve <dir> | shared <root> (<state root> <package>)... | real (<state root> <package>)... | suite (<state root> <dir|-> <module>)..."
    return 2
