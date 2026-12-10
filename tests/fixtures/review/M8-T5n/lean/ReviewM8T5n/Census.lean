import AchatesProof

/-! M8-T5n review: the measurement of `nativeReductionNames` covers the environment a suite file can have.

A suite file may import any module whose root the scan admits (`Init`, `AchatesExec`, `AchatesProof`; `ProofRegression`
is the suite, itself scanned), so its environment is the union of those modules, not only `import AchatesProof`. The
library's test (`AchatesProof.ScanTest`, round 7 item 2: "a toolchain or library change that adds a constant fails the
build of the test module") measures only what it imports. Two checks, over every module of the package's build
(`REVIEW_M8T5N_OLEANS`, the package's `lib/lean`) and of the toolchain (`Init`) that the scan admits as an import:

1. **Coverage**: each such module is in the import closure of `AchatesProof.ScanTest`, so a constant added to it is
   measured by the library's own test. (A design that refuses the import instead passes too: such a module is no
   candidate.)
2. **The census itself**, over all of them at once: the constants whose type or value (opaque and theorem values
   included) refers to `Lean.reduceBool` or `Lean.reduceNat`, plus those two, have exactly the last components of
   `nativeReductionNames`, and they are exactly `Lean.reduceBool`, `Lean.reduceNat`, `Lean.ofReduceBool` and
   `Lean.ofReduceNat` (round 2, F2: a new referrer whose last component is already one of the four, such as a
   `private def reduceBool` helper, leaves the components unchanged, and a wrapper of it with any other name is then
   measured by nothing; so the comparison is by whole name as well).

Builds with no message. -/

namespace ReviewM8T5n.Census
open Lean Elab Command AchatesProof.Scan

private partial def modulesIn (dir : System.FilePath) (root : String) : IO (Array Name) := do
  let mut out := #[]
  if ← (dir / (root ++ ".olean")).pathExists then out := out.push (Name.mkSimple root)
  if ← (dir / root).isDir then
    for p in ← (dir / root).walkDir do
      if p.extension == some "olean" then
        let rel := (p.withExtension "").toString.drop (dir.toString.length + 1) |>.toString
        out := out.push ((rel.splitOn "/").foldl Name.str .anonymous)
  return out

#guard_msgs in
run_cmd do
  let some pkg ← liftIO <| IO.getEnv "REVIEW_M8T5N_OLEANS" | throwError "REVIEW_M8T5N_OLEANS unset"
  let toolchain := (← liftIO IO.appDir) / ".." / "lib" / "lean"
  let all := (← liftIO <| modulesIn pkg "AchatesProof") ++ (← liftIO <| modulesIn pkg "AchatesExec") ++
    (← liftIO <| modulesIn toolchain "Init")
  -- the candidates: the modules whose import the scan admits
  let mut candidates := #[]
  for m in all do
    let r ← liftIO <| scanSource (← getEnv) "Census.lean" s!"import {m}\n"
    if r.refusals.isEmpty then candidates := candidates.push m
  unless candidates.contains `AchatesProof.ScanTest do
    throwError "AchatesProof.ScanTest is not among {all.size} modules of the build under {pkg}"
  let env ← liftIO <| importModules (candidates.map ({ module := · })) {} (loadExts := false)
  -- 1. the import closure of the library's test, read from the headers of the imported modules
  let index : Std.HashMap Name Nat := env.header.moduleNames.foldl (init := {}) fun (m : Std.HashMap Name Nat) n => m.insert n m.size
  let mut closure : NameSet := {}
  let mut todo := #[`AchatesProof.ScanTest]
  while h : 0 < todo.size do
    let m := todo[todo.size - 1]
    todo := todo.pop
    if closure.contains m then continue
    closure := closure.insert m
    if let some i := index[m]? then
      for imp in env.header.moduleData[i]!.imports do
        todo := todo.push imp.module
  let missing := candidates.filter (!closure.contains ·)
  -- 2. the census over the union
  let roots := [``Lean.reduceBool, ``Lean.reduceNat]
  let refers := fun (e : Expr) => (e.find? fun sub => roots.any sub.isConstOf).isSome
  let mut measured := NameSet.ofList roots
  for (name, info) in env.constants.toList do
    if refers info.type || (info.value? (allowOpaque := true)).any refers then
      measured := measured.insert name
  let components := NameSet.ofList (measured.toList.filterMap (·.components.getLast?))
  let expected := NameSet.ofList [``Lean.reduceBool, ``Lean.reduceNat, ``Lean.ofReduceBool, ``Lean.ofReduceNat]
  unless components.toList.all nativeReductionNames.contains && nativeReductionNames.toList.all components.contains &&
      measured.toList.all expected.contains && expected.toList.all measured.contains do
    throwError "census over {candidates.size} importable modules: constants {measured.toList}"
  unless missing.isEmpty do
    throwError "{missing.size} of {candidates.size} modules a suite file may import are outside the import closure of AchatesProof.ScanTest, so the library's census does not measure them: {missing.toList}"

end ReviewM8T5n.Census
