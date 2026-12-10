import AchatesExec
/-!
M3-T16b: the bridge's verdict on each case of a case file, in the words of `Diff.java` (the reviewer's driver
of the M1-T4b set, `tests/fixtures/review/M1-T4b/Diff.java`, which prints the Java codec's), for the types of
M3 (`B`, `S`, `C`, arrays, `V` as a return). The signature is read as `Diff.java` reads it: the parameters
with `Ty.ofDescriptors`, the return part whole (`V` is `void`; a string that is no type, or more than one,
is `unsupported-type`), both for `in` and for `out` cases; then `post` for an `out` case.

    lake env lean --run Diff.lean <cases.tsv>

A case is `dir <TAB> sig <TAB> post <TAB> line`; `line` is the text of the line, or `hex:<hex of its
UTF-8 bytes>`. The verdict of case n is `n <TAB> OK <canonical>` or `n <TAB> ERR <id>`.
-/
open Bridge

def parseSig (sig : String) : Except ValueError (List Ty × Option Ty) := do
  match sig.toList with
  | '(' :: rest =>
    let params := rest.takeWhile (· != ')')
    match rest.dropWhile (· != ')') with
    | ')' :: r =>
      let ps ← Ty.ofDescriptors (String.ofList params)
      let ret ← Ty.ofReturn (String.ofList r)
      pure (ps, ret)
    | _ => fail .unsupportedType "bad sig"
  | _ => fail .unsupportedType "bad sig"

def verdict (dir sig post line : String) : String :=
  match parseSig sig with
  | .error e => "ERR " ++ e.id.id
  | .ok (ps, ret) =>
    if dir == "in" then
      match decodeInput ps line with
      | .ok vs => "OK " ++ encodeInput vs
      | .error e => "ERR " ++ e.id.id
    else
      match Ty.ofDescriptors post with
      | .error e => "ERR " ++ e.id.id
      | .ok pt =>
        match decodeOutcome ret pt line with
        | .ok o => "OK " ++ encodeOutcome o
        | .error e => "ERR " ++ e.id.id

def hexVal (c : Char) : Nat :=
  if c.toNat ≥ 97 then c.toNat - 87 else if c.toNat ≥ 65 then c.toNat - 55 else c.toNat - 48

def unhex (s : String) : ByteArray := Id.run do
  let cs := s.toList.toArray
  let mut out := ByteArray.empty
  let mut i := 0
  while i + 1 < cs.size do
    out := out.push (UInt8.ofNat (hexVal cs[i]! * 16 + hexVal cs[i+1]!))
    i := i + 2
  return out

def lineOf (field : String) : String :=
  if field.startsWith "hex:" then
    (String.fromUTF8? (unhex (field.drop 4).toString)).getD "<<invalid utf8>>"
  else field

def main (args : List String) : IO UInt32 := do
  let [file] := args | IO.eprintln "usage: Diff.lean <cases.tsv>"; return 2
  let text ← IO.FS.readFile file
  let out ← IO.getStdout
  let mut n := 0
  for l in text.splitOn "\n" do
    if l == "" || l.startsWith "#" then continue
    n := n + 1
    match l.splitOn "\t" with
    | dir :: sig :: post :: rest =>
      let line := lineOf (rest.headD "")
      out.putStrLn s!"{n}\t{verdict dir sig post line}"
    | _ => out.putStrLn s!"{n}\t<<bad case>>"
  return 0
