import AchatesProof.Templates

/-! Writes the library's values: each entry of `AchatesProof.Templates.schemas` as a file of its name, the entries'
names in order (`schemas.names`) and `AchatesProof.Templates.fingerprints` (`fingerprints.tsv`, `<name><TAB><hash>`).
Run as `lake env lean --run Schemas.lean <dir>` from `lean/`. -/

def main (args : List String) : IO UInt32 := do
  let [dir] := args | do IO.eprintln "usage: Schemas.lean <dir>"; return 2
  let dir := System.FilePath.mk dir
  for (n, s) in AchatesProof.Templates.schemas do
    IO.FS.writeFile (dir / n) s
  IO.FS.writeFile (dir / "schemas.names")
    (String.join (AchatesProof.Templates.schemas.map fun (n, _) => n ++ "\n"))
  IO.FS.writeFile (dir / "fingerprints.tsv")
    (String.join (AchatesProof.Templates.fingerprints.map fun (n, h) => s!"{n}\t{h}\n"))
  return 0
