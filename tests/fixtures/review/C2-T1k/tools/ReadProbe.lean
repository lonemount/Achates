import AchatesProof.TvCheck.Input

/-!
C2-T1k review: a driver, not a judged file. It calls the check's own reader
(`readJson`, then `readMethods`) on each case of a directory and prints one line
per case: the methods read, or the refusal line as `exceptionLine` gives it.
Every field is spelled in ASCII (`\u{hex}` for a character outside U+0021 to
U+007E and for a backslash), so a line break or a tab inside a field shows as
text and cannot pass for a field separator.

  <lake env> lean --run ReadProbe.lean <dir>
reads `<dir>/cases.txt` (one case name per line), `<dir>/<name>.manifest.json`
and `<dir>/<name>.ir.json`. tools/cases.py writes them and judges the output.
`run.sh` replaces the import line to run the same driver on a planted reader.
-/
open AchatesProof.TvCheck

def spell (s : String) : String :=
  String.join (s.toList.map fun c =>
    if c.toNat < 0x21 || c.toNat > 0x7e || c == '\\' then
      "\\u{" ++ String.ofList (Nat.toDigits 16 c.toNat) ++ "}"
    else c.toString)

def main (args : List String) : IO UInt32 := do
  let [dir] := args | do IO.eprintln "usage: ReadProbe.lean <dir>"; return 2
  let base := System.FilePath.mk dir
  for name in ← IO.FS.lines (base / "cases.txt") do
    let fields ← try
        let manifest ← readJson (base / s!"{name}.manifest.json")
        let ir ← readJson (base / s!"{name}.ir.json")
        let methods ← readMethods manifest ir
        pure (["read", toString methods.size] ++ methods.toList.map fun m =>
          s!"{spell m.id}|{spell m.lean}|{m.writes}|{m.words.length}")
      catch e =>
        pure ((((← exceptionLine e).replace dir "<dir>").splitOn "\t").map spell)
    IO.println ("\t".intercalate (name :: fields))
  return 0
