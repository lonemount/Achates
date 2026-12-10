import Funs

-- The values of java/CopyOrder (Check.java): cp(new W(1), new U(7)), then w.c.b.v.
#eval show IO Unit from do
  match r.W.new (some r.W.«#zero») 1#32, r.U.new (some r.U.«#zero») 7#32 with
  | .ok w, .ok u =>
    match r.Ops.cp w u with
    | .ok (res, some w2) =>
      let v := match w2.«#c» with | some x => (match x.«#b» with | some b => toString b.«#v».toInt | none => "null") | none => "null"
      IO.println s!"{res.toInt} {v}"
    | _ => IO.println "other"
  | _, _ => IO.println "other"
