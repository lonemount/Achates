/-
The source refusal of the proof regression suite (M8-T5m; plan/M8-tasks.md, "M8-T5m", item 2; decision "M8-T5b", round 6, items 52, 56 and 57;
docs/notes/m8-t5b-binding.md, "The scan (M8-T5l, M8-T5m; round 6)").

  scripts/proof-suite.sh's table | env -C lean lake env lean --run ../scripts/scan_sources.lean --root <dir> --script <this file>

scripts/check-proof-statements.sh --scan runs this after `lake build AchatesProof`. It reads, on standard input, one line `<module><TAB><path>` for
each file of the suite (`suite_modules` and `suite_files` of scripts/proof-suite.sh, the one definition; the path is relative to <dir>), and judges each
file with `AchatesProof.Scan.scanFile`, the library's loop: Lean's own parser in the file's own import environment, every node of every command against
the library's allow-list of kinds (`admittedKinds`), the options (`admittedOptions`) and the import roots (`admittedImportRoots`). The list is not here:
`lean/AchatesProof/Scan.lean` holds it (trusted, reviewed), and this script holds no rule of its own.

The environment of a file is made as Lean makes it for the file: the file's imports, followed through the headers of the suite's own files (read by
parsing their headers, never imported: nothing of the suite is elaborated here), substituted by the non-suite modules they name, `importModules` of
those with the extensions loaded and the initializers of the imported libraries run (`enableInitializersExecution`: `Init`, `AchatesExec` and
`AchatesProof`, library code), so that the token table and the syntax categories are exactly those Lean builds the file with. A file whose header
closure is refused (an import root outside the list, a cycle, a missing suite module, a parse error in a header) is refused before anything is imported
for it. Files with the same imports share one environment, and each environment is made in a process of its own: the parent process, which reads the
table and the headers only, starts this script again for each group of files (`--child`, with the suite and the group's files on its standard input).
Measured on the three-prover snapshot of M8-T5m: one process that made the environment of every group peaked at 7.6 GB of resident memory for four
groups and was killed (exit 137, the container's 7.5 GB limit) at a fifth, because `importModules` leaves data behind for the life of the process
(docs/notes/m8-t5l.md, "Raw evidence", saw the same on the census); a process for each group peaks at the cost of one environment.

Output: on standard error, one line `scan_sources: REFUSED, <file>:<line>:<column>: <kind, option, import or parse error> outside <list>` for every
refusal and a last line with the counts; on standard output, `scan_sources: <n> files admitted` when there is none. Exit 0 when every file is admitted
(also when there is none), 1 when a refusal was written, 2 on a usage error, a file that cannot be read or an environment that cannot be made (the
library not built). Paths in the lines are the paths on the input: relative to <dir>, the current directory once the search path is set.
-/
import AchatesProof.Scan
open Lean AchatesProof.Scan

private def usage : IO UInt32 := do
  IO.eprintln "usage: scripts/proof-suite.sh's table | lake env lean --run scripts/scan_sources.lean --root <dir> --script <this file>"
  return 2

/-- A line of text: line breaks are blanks, so that a refusal is one line. -/
private def oneLine (s : String) : String :=
  s.map fun c => if c == '\n' || c == '\r' then ' ' else c

private def readLines : IO (Array String) := do
  let stdin ← IO.getStdin
  let mut lines := #[]
  repeat
    let line ← stdin.getLine
    if line.isEmpty then break
    lines := lines.push (line.dropEndWhile '\n').toString
  return lines

/-- The child: the suite and the files of one group on standard input (`S<TAB><module><TAB><path>`, `F<TAB><path>`); the refusals, one on each line of standard output. -/
private unsafe def child (dir : String) : IO UInt32 := do
  initSearchPath (← findSysroot)
  let mut suite : Array (Name × System.FilePath) := #[]
  let mut files : Array System.FilePath := #[]
  for line in ← readLines do
    match line.splitOn "\t" with
    | ["S", name, path] => suite := suite.push (name.toName, System.FilePath.mk path)
    | ["F", path] => files := files.push (System.FilePath.mk path)
    | _ =>
      IO.eprintln s!"scan_sources: unreadable input line: {repr line}"
      return 2
  if files.isEmpty then return 0
  try IO.Process.setCurrentDir dir catch e =>
    IO.eprintln s!"scan_sources: cannot enter {dir}: {e}"
    return 2
  let closure ← try importClosure suite files[0]! catch e =>
    IO.eprintln s!"scan_sources: cannot read {files[0]!}: {e}"
    return 2
  -- The flag is set before the import (measured on v4.34.1: with it set once, the second `importModules (loadExts := true)` of a process refuses).
  enableInitializersExecution
  let env ← try importModules closure.imports {} (loadExts := true) catch e =>
    IO.eprintln s!"scan_sources: cannot make the environment of {files[0]!} ({closure.imports.map (·.module)}): {e}"
    return 2
  for file in files do
    let found ← try scanFile suite file env catch e =>
      IO.eprintln s!"scan_sources: cannot read {file}: {e}"
      return 2
    for r in found do IO.println (oneLine (toString r))
  return 0

/-- Writes the input and gives the handle up: the child sees the end of its input. -/
private def feed (h : IO.FS.Handle) (s : String) : IO Unit := do
  h.putStr s
  h.flush

/-- The parent: the closure of every file first, before any import (a refused header imports nothing), the files with the same imports in one group, one process for each group. -/
private unsafe def parent (dir script : String) : IO UInt32 := do
  initSearchPath (← findSysroot)
  let mut suite : Array (Name × System.FilePath) := #[]
  let mut judged : Array System.FilePath := #[]
  for line in ← readLines do
    if line.trimAscii.isEmpty then continue
    match line.splitOn "\t" with
    | [name, path] =>
      suite := suite.push (name.toName, System.FilePath.mk path)
      judged := judged.push (System.FilePath.mk path)
    | [name, path, "product"] => suite := suite.push (name.toName, System.FilePath.mk path)
    | _ =>
      IO.eprintln s!"scan_sources: unreadable input line: {repr line}"
      return 2
  try IO.Process.setCurrentDir dir catch e =>
    IO.eprintln s!"scan_sources: cannot enter {dir}: {e}"
    return 2
  let mut refusals : Array String := #[]
  let mut groups : Array (Array Import × Array System.FilePath) := #[]
  for entry in suite do
    unless judged.contains entry.2 do continue
    let closure ← try importClosure suite entry.2 catch e =>
      IO.eprintln s!"scan_sources: cannot read {entry.2}: {e}"
      return 2
    unless closure.refusals.isEmpty do
      refusals := refusals ++ closure.refusals.map (oneLine ∘ toString)
      continue
    match groups.findIdx? (·.1 == closure.imports) with
    | some i => groups := groups.modify i fun (imports, files) => (imports, files.push entry.2)
    | none => groups := groups.push (closure.imports, #[entry.2])
  let input := String.join (suite.toList.map fun (n, p) => s!"S\t{n}\t{p}\n")
  for (_, files) in groups do
    let proc ← IO.Process.spawn { cmd := (← IO.appPath).toString, args := #["--run", script, "--root", dir, "--child"],
                                  stdin := .piped, stdout := .piped, stderr := .inherit }
    let (stdin, proc) ← proc.takeStdin
    feed stdin (input ++ String.join (files.toList.map fun p => s!"F\t{p}\n"))
    let out ← proc.stdout.readToEnd
    let code ← proc.wait
    if code != 0 then
      IO.eprintln s!"scan_sources: the process for {files[0]!} ended with {code}"
      return 2
    refusals := refusals ++ ((out.splitOn "\n").filter (· != "")).toArray
  if refusals.isEmpty then
    IO.println s!"scan_sources: {judged.size} files admitted"
    return 0
  let mut seen : Array String := #[]
  for r in refusals do
    IO.eprintln s!"scan_sources: REFUSED, {r}"
    let file := (r.splitOn ":").head!
    unless seen.contains file do seen := seen.push file
  IO.eprintln s!"scan_sources: REFUSED, {refusals.size} refusal(s) in {seen.size} file(s) of lean/ProofRegression/ at the source level: nothing was built"
  return 1

unsafe def main (args : List String) : IO UInt32 :=
  match args with
  | ["--root", dir, "--child"] => child dir
  | ["--root", dir, "--script", script] => parent dir script
  | _ => usage
