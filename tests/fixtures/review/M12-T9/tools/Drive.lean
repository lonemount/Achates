import AchatesProof.TvCheck.Check
/-! Reviewer tool (M12-T9, the build's review): the product's package replay on each package directory in turn.
A helper: it prints, `run.sh` judges. One line for a package:
`<directory name>⇥ok⇥<added>⇥<not added>⇥<dropped>⇥<constants with a module>` or `<directory name>⇥<the refusal's line>`.

  Drive.lean <root> <package>...            `replayPackage` itself (the step `validateTerms` starts with), which
                                            imports the library for each package (about 2.4 CPU s and half a
                                            gigabyte each: one process for a package)
  Drive.lean --shared <root> <package>...   the library imported once (the product's `baseImport`), then for each
                                            package the steps of `replayPackage` by the product's own functions:
                                            `disjointEntries`, `closure` (N1, N2, the sides, the decoder),
                                            `replayInput` (12.6) and `replayChecked` (the pre-check, the toolchain's
                                            replay, the post-check, the copies). A package whose closure holds a
                                            toolchain module that the library lacks is not for this mode.
Since M12-T7h the product names the two trusted entries (`ReplayPaths`: the toolchain's and the checkout's) and
chooses a module's entry by its root's owner, so the shared mode's configuration is `paths` and the package's own
entry, as `replayPackage` builds it for a package that is not a model of the suite. -/
open Lean AchatesProof.TvCheck

/-- `replayPackage`'s steps for a package (not a model of the suite), on a library that the caller imported. -/
def sharedReplay (l : Layout) (paths : ReplayPaths) (library : Environment) : IO (ReplayResult × ReplayInput) := do
  for mod in l.modules do
    unless moduleShape mod do refuse "<package>" "kernel" s!"{mod}: invalid module name"
  disjointEntries l.package paths.entries
  let packageEntry := l.package / ".lake/build/lib/lean"
  disjointEntries packageEntry paths.entries
  let c : ReplayConfig := {
      paths := paths
      packageModules := l.modules
      packageEntry
      libraryModules := library.header.moduleNames
    }
  let mut roots := #[]
  for mod in l.modules do
    if ← (modToFilePath packageEntry mod "olean").pathExists then roots := roots.push mod
  let closed ← closure c roots
  unless closed.base.all library.header.moduleNames.contains do
    throw (IO.userError "Drive.lean --shared: the closure holds a toolchain module that the library lacks")
  let input ← replayInput library.toKernelEnv closed.decoded
  return (← replayChecked library.toKernelEnv input, input)

def main (args : List String) : IO UInt32 := do
  let shared := args.head? == some "--shared"
  let args := if shared then args.tail! else args
  let root : System.FilePath := args[0]!
  let paths ← replayPaths root
  let library? ← if shared then some <$> baseImport paths #[] #[`AchatesProof] else pure none
  for dir in args.tail! do
    let name := (System.FilePath.mk dir).fileName.getD dir
    try
      let l ← layout root dir
      let (r, input) ← match library? with
        | some library => sharedReplay l paths library
        | none => replayPackage l
      IO.println s!"{name}\tok\t{r.added}\t{r.skipped}\t{r.dropped}\t{input.origins.size}"
    catch e =>
      IO.println s!"{name}\t{← exceptionLine e}"
    (← IO.getStdout).flush
  return 0
