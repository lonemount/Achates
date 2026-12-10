import Lean
import AchatesExec
/-!
M3-T16b: every line of a vector file through the bridge, in the words of the Java `VectorTest`
(`frontend/value`): an `in` vector types its line by the *parameters* of `sig`, an `out` vector by the
*return* part of `sig` (`V` is `void`) and the descriptors of `post`. The file is read with
`Lean.Json`, never with the reader under test. Usage, from `lean/`:

    lake env lean --run ../docs/notes/value-bridge-m3/Vectors.lean ../tests/values/achates-value-0.1.ndjson
    lake env lean --run ../docs/notes/value-bridge-m3/Vectors.lean ../tests/values/achates-value-0.1-m3.ndjson

Prints one line per failure and a last line `vectors: <n> read, <k> failed`; exit 1 on a failure.
-/
open Bridge

def strOf (j : Lean.Json) (k : String) : Option String :=
  match j.getObjVal? k with
  | .ok (.str s) => some s
  | _ => none

/-- `(IJZ)J` as the parameter descriptors and the return part. -/
def splitSig (sig : String) : String × String :=
  let cs := sig.toList.drop 1
  (String.ofList (cs.takeWhile (· != ')')), String.ofList ((cs.dropWhile (· != ')')).drop 1))

def verdict (dir sig post line : String) : String :=
  let (params, ret) := splitSig sig
  if dir == "in" then
    match Ty.ofDescriptors params with
    | .error e => "ERR " ++ e.id.id
    | .ok tys =>
      match decodeInput tys line with
      | .ok vs => "OK " ++ encodeInput vs
      | .error e => "ERR " ++ e.id.id
  else
    match Ty.ofReturn ret, Ty.ofDescriptors post with
    | .error e, _ => "ERR " ++ e.id.id
    | _, .error e => "ERR " ++ e.id.id
    | .ok rt, .ok pt =>
      match decodeOutcome rt pt line with
      | .ok o => "OK " ++ encodeOutcome o
      | .error e => "ERR " ++ e.id.id

def main (args : List String) : IO UInt32 := do
  let [file] := args | IO.eprintln "usage: Vectors.lean <vector file>"; return 2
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
      bad := bad + 1; IO.println s!"vector {n} {name}: the name is not unique"
    names := name :: names
    let dir := (strOf j "dir").getD ""
    let sig := (strOf j "sig").getD ""
    let post := (strOf j "post").getD ""
    let line := (strOf j "line").getD "<<missing>>"
    let got := verdict dir sig post line
    let expected := match strOf j "error" with
      | some e => "ERR " ++ e
      | none => "OK " ++ ((strOf j "canonical").getD line)
    if got != expected then
      bad := bad + 1
      IO.println s!"vector {n} {name}: got {got}, expected {expected}"
    if (strOf j "error").isNone then
      let canon := (strOf j "canonical").getD line
      if verdict dir sig post canon != "OK " ++ canon then
        bad := bad + 1
        IO.println s!"vector {n} {name}: the canonical text is not a fixed point"
  IO.println s!"vectors: {n} read, {bad} failed"
  return (if bad == 0 then 0 else 1)
