import AchatesProof.Scan

open Lean AchatesProof.Scan

-- Measurement driver only; suite files are data, never imports. The library
-- deliberately leaves initializer execution to this process. Group files by
-- import closure; scan-processes.py selects one group per fresh process for
-- the full census, since importModules also retains process-global data.
unsafe def main (args : List String) : IO UInt32 := do
  let mode :: table :: rest := args | throw <| IO.userError "usage: <mode> <suite.tsv> [group]"
  let onlyGroup := rest.head?.bind String.toNat?
  initSearchPath (← findSysroot)
  let rows := (← IO.FS.lines table).filterMap fun line =>
    match line.splitOn "\t" with
    | name :: path :: _ => some (name.toName, System.FilePath.mk path)
    | _ => none
  -- Each census row belongs to one independently emitted package. A package
  -- can import its own files and the trusted library only. Narrowing the suite
  -- here also refuses any accidental cross-package dependency.
  let census := mode.endsWith "-census"
  let measure := mode.startsWith "--measure"
  let mut packages : NameMap (Array (Name × System.FilePath)) := {}
  for entry in rows do
    packages := packages.insert entry.1.getPrefix ((packages.find? entry.1.getPrefix).getD #[] |>.push entry)
  let suiteFor := fun n => if census then (packages.find? n.getPrefix).getD #[] else rows
  let mut groups : Array (Array Import × Array (Name × System.FilePath)) := #[]
  let mut failures := 0
  for (name, file) in rows do
    let closure ← importClosure (suiteFor name) file
    unless closure.refusals.isEmpty do
      for r in closure.refusals do IO.eprintln r
      failures := failures + closure.refusals.size
      continue
    if let some i := groups.findIdx? (·.1 == closure.imports) then
      groups := groups.modify i fun (imports, files) => (imports, files.push (name, file))
    else groups := groups.push (closure.imports, #[(name, file)])
  IO.println s!"headers: {rows.size} files, {groups.size} import environments, {failures} refusals"
  (← IO.getStdout).flush
  if mode.startsWith "--headers" then return if failures == 0 then 0 else 1
  let mut kinds : NameSet := {}
  let mut commands := 0
  let mut scanned := 0
  for index in [:groups.size] do
    if onlyGroup.isSome && onlyGroup != some index then continue
    let (imports, files) := groups[index]!
    enableInitializersExecution
    let env ← importModules imports {} (loadExts := true)
    for (name, file) in files do
      let result ← if !measure then
          pure ({ refusals := ← scanFile (suiteFor name) file env } : Result)
        else scanSource env file (← IO.FS.readFile file)
      commands := commands + result.commands
      for kind in result.kinds do
        unless kinds.contains kind do
          IO.println s!"kind\t{kind}\t{file}"
          kinds := kinds.insert kind
      for r in result.refusals do
        if measure && r.list == "admittedKinds" then continue
        IO.eprintln r
        failures := failures + 1
      scanned := scanned + 1
    IO.println s!"progress: {scanned}/{rows.size} files"
    (← IO.getStdout).flush
  if !measure then
    IO.println s!"scan: {scanned} files, {failures} refusals, {groups.size} import environments"
  else
    IO.println s!"scan: {scanned} files, {commands} commands, {kinds.size} kinds, {failures} refusals, {groups.size} import environments"
  return if failures == 0 then 0 else 1
