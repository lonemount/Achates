import Funs

-- The values of java/LoopRoot (Check.java): count(3) on x = 5; sum([1, 2, 3]) and what it writes.
#eval show IO Unit from do
  match t.Counter.new (some t.Counter.«#zero») 5#32 with
  | .ok c =>
    match t.Counter.count c 3#32 with
    | .ok (some c2) => IO.println s!"{c2.«#x».toInt}"
    | _ => IO.println "other"
  | _ => IO.println "other"
#eval show IO Unit from do
  match t.Counter.sum (some { «#x» := 8#32 }) (some ⟨[1#32, 2#32, 3#32], by decide⟩) with
  | .ok (s, some c3, some a) => IO.println s!"{s.toInt} {c3.«#x».toInt} {a.val[0]!.toInt} {a.val[2]!.toInt}"
  | _ => IO.println "other"
#eval show IO Unit from do
  match t.Counter.rec (some { «#x» := 6#32 }) 3#32 with
  | .ok (some c) => IO.println s!"{c.«#x».toInt}"
  | _ => IO.println "other"
#eval show IO Unit from do
  match t.Counter.until (some { «#x» := 9#32 }) 12#32 with
  | .ok (u, some c) => IO.println s!"{u.toInt} {c.«#x».toInt}"
  | _ => IO.println "other"
