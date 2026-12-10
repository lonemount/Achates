import Funs

-- The values of java/RegionRoot (Check.java): findOut(4) on x = 3; mixed(5) on x = 8; mixed(3) on x = 0.
#eval show IO Unit from do
  match r2.Acc.findOut (some { «#x» := 3#32 }) 4#32 with
  | .ok (r, some c) => IO.println s!"{r.toInt} {c.«#x».toInt}"
  | _ => IO.println "other"
#eval show IO Unit from do
  match r2.Acc.mixed (some { «#x» := 8#32 }) 5#32 with
  | .ok (r, some c) => IO.println s!"{r.toInt} {c.«#x».toInt}"
  | _ => IO.println "other"
#eval show IO Unit from do
  match r2.Acc.mixed (some { «#x» := 0#32 }) 3#32 with
  | .ok (r, some c) => IO.println s!"{r.toInt} {c.«#x».toInt}"
  | _ => IO.println "other"
