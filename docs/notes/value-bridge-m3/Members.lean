import AchatesExec
/-!
M3-T16b: the time of `Json.parse` on an object of n distinct members, `{"m0":1,"m1":1,...}`, and with the first
member repeated at the end (`duplicate-member`). The M1-T4b review's finding: `Json.members` compared each name
with every earlier one, n^2/2 comparisons (1,000 members 64 ms, 4,000 1.0 s, 16,000 22 s, 200,000 did not
finish). Run in the interpreter, from `lean/`:

    lake env lean --run ../docs/notes/value-bridge-m3/Members.lean
-/
open Bridge

def manyMembers (n : Nat) : String :=
  "{" ++ ",".intercalate ((List.range n).map fun k => "\"m" ++ toString k ++ "\":1") ++ "}"

def timeParse (s : String) : IO (Nat × String) := do
  let t0 ← IO.monoMsNow
  let r := match Json.parse s with
    | .ok (.obj ms) => s!"ok {ms.length}"
    | .ok _ => "ok"
    | .error e => "ERR " ++ e.id.id
  IO.println r  -- forces the result
  let t1 ← IO.monoMsNow
  return (t1 - t0, r)

def main : IO Unit := do
  for n in [1000, 4000, 16000, 64000, 200000] do
    let (ms, r) ← timeParse (manyMembers n)
    IO.println s!"{n} members: {ms} ms ({r})"
    let dup := (manyMembers n).dropEnd 1 |>.toString
    let (ms2, r2) ← timeParse (dup ++ ",\"m0\":2}")
    IO.println s!"{n} members and the first repeated: {ms2} ms ({r2})"
