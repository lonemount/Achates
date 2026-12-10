import AchatesProof.Scan

/-! M8-T5l review: the library's three lists are exactly the reviewed ones (`expected/*.txt`, read by the path in
`REVIEW_M8T5L_EXPECTED`): a name added to or dropped from `admittedKinds`, `admittedOptions` or
`admittedImportRoots` fails this module until a reviewer round updates the expected file. Each line is compared with
`Name.toString` of the library's name (guillemets where Lean prints them, as the design's list writes them). Builds with no message. -/

namespace ReviewM8T5l.Lists
open Lean Elab Command AchatesProof.Scan

private def expected (file : String) : IO (Array String) := do
  let some dir ← IO.getEnv "REVIEW_M8T5L_EXPECTED" | throw <| IO.userError "REVIEW_M8T5L_EXPECTED unset"
  let text ← IO.FS.readFile (System.FilePath.mk dir / file)
  return (text.splitOn "\n").toArray.filter (fun l => !l.isEmpty && !l.startsWith "#")

private def compare (what : String) (actual : NameSet) (file : String) : CommandElabM Unit := do
  let want ← liftIO <| expected file
  let lib := actual.toList.map (·.toString)
  for w in want do
    unless lib.contains w do throwError "{what}: reviewed name {w} missing from the library"
  for h in lib do
    unless want.contains h do throwError "{what}: unreviewed name {h} in the library"
  unless want.size == lib.length do throwError "{what}: {want.size} reviewed, {lib.length} in the library"

#guard_msgs in
run_cmd do
  compare "admittedKinds" admittedKinds "admittedKinds.txt"
  compare "admittedOptions" admittedOptions "admittedOptions.txt"
  compare "admittedImportRoots" admittedImportRoots "admittedImportRoots.txt"

end ReviewM8T5l.Lists
