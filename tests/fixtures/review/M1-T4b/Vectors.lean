import Lean
import AchatesExec
/-!
Reviewer fixture (M1-T4b): every line of `tests/values/achates-value-0.1.ndjson` through the bridge,
and since M3-T16b every line of `tests/values/achates-value-0.1-m3.ndjson` (`B`, `S`, `C`, arrays, `void`, `post`).
The vector file is read with `Lean.Json`, never with the reader under test. A valid line must be
written back as its `canonical` text (or itself); an invalid line must be refused with exactly its
`error` id; an `unsupported-type` vector fails while the signature is read.

  lake env lean --run Vectors.lean <vector file> [<minimum lines>]
-/
open Bridge

/-- `(IJZ)J` -> (params, ret); `V` is none. Since M3-T16b the return part is read whole (`Ty.ofReturn`:
`[I`, `[[J`), as `Diff.java` reads it with `ValueType.ofDescriptor`; until then one character. -/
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

def strOf (j : Lean.Json) (k : String) : Option String :=
  match j.getObjVal? k with
  | .ok (.str s) => some s
  | _ => none

def main (args : List String) : IO UInt32 := do
  let (file, minLines) ← match args with
    | [file] => pure (file, 183)
    | [file, m] => pure (file, m.toNat!)
    | _ => IO.eprintln "usage: Vectors.lean <vector file> [<minimum lines>]"; return 2
  let text ← IO.FS.readFile file
  let lines := (text.splitOn "\n").filter (· != "")
  let mut bad := 0
  let mut n := 0
  let mut names : List String := []
  for l in lines do
    n := n + 1
    let j ← IO.ofExcept (Lean.Json.parse l)
    let name := (strOf j "name").getD "?"
    if names.contains name then
      bad := bad + 1; IO.println s!"M1-T4b review: vector name {name} is not unique"
    names := name :: names
    let dir := (strOf j "dir").getD ""
    let sig := (strOf j "sig").getD ""
    let post := (strOf j "post").getD ""
    let line := (strOf j "line").getD "<<missing>>"
    let v := verdict dir sig post line
    let expected := match strOf j "error" with
      | some e => "ERR " ++ e
      | none => "OK " ++ ((strOf j "canonical").getD line)
    if v != expected then
      bad := bad + 1
      IO.println s!"M1-T4b review: MISMATCH vector {n} {name}: got {v}, expected {expected}"
    -- an accepted line's canonical text is a fixed point of read-then-write
    if (strOf j "error").isNone then
      let canon := (strOf j "canonical").getD line
      if verdict dir sig post canon != "OK " ++ canon then
        bad := bad + 1
        IO.println s!"M1-T4b review: vector {n} {name}: the canonical text is not a fixed point"
  if n < minLines then
    bad := bad + 1; IO.println s!"M1-T4b review: only {n} vectors read (the file had {minLines} at review time)"
  IO.println s!"M1-T4b review: vectors: {n} lines, {bad} failures"
  return (if bad == 0 then 0 else 1)
