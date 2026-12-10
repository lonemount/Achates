import Funs

-- The values of java/CallShapes (Check.java).
def cell (m : JArrayRef (JArrayRef JInt)) (i j : Nat) : String :=
  match m with
  | some a => match a.val[i]? with
    | some (some b) => match b.val[j]? with | some e => toString e.toInt | none => "?"
    | _ => "null"
  | none => "null"
#eval show IO Unit from do
  match v.Ops.shapes 2#32 300#32 with | .ok r => IO.println s!"shapes {r.toInt}" | _ => IO.println "other"
#eval show IO Unit from do
  match v.Ops.both (some ⟨[some ⟨[0#32], by decide⟩, some ⟨[0#32], by decide⟩], by decide⟩) with | .ok (r, _) => IO.println s!"both {r.toInt}" | _ => IO.println "other"
#eval show IO Unit from do
  match v.Ops.tricky (some ⟨[some ⟨[0#32, 0#32], by decide⟩, some ⟨[0#32, 0#32], by decide⟩], by decide⟩) 3#32 with | .ok (r, m) => IO.println s!"tricky {r.toInt} {cell m 1 0} {cell m 0 0}" | _ => IO.println "other"
