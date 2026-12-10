import Funs

-- The values of java/WriteBack (Check.java): the object that the constructor builds, with rows[1][0] := 1, through `go`.
def wbRow (o : q.Out.«#T») (k : Nat) : String :=
  match o.«#rows» with
  | some a => match a.val[k]? with
    | some (some b) => match b.val[0]? with | some e => toString e.toInt | none => "?"
    | _ => "null"
  | none => "null"
#eval show IO Unit from do
  match q.Out.new (some q.Out.«#zero») 4#32 2#32 2#32 with
  | .ok (some o) =>
    let o : q.Out.«#T» := { o with «#rows» := some ⟨[some ⟨[0#32, 0#32], by decide⟩, some ⟨[1#32, 0#32], by decide⟩], by decide⟩ }
    match q.Out.go (some o) 1#32 with
    | .ok (r, some o2) =>
      let inn := match o2.«#inn» with | some i => toString i.«#x».toInt | none => "null"
      IO.println s!"{r.toInt} {inn} {wbRow o2 1} {wbRow o2 0}"
    | _ => IO.println "other"
  | _ => IO.println "other"
