import Funs

-- The values of java/Narrow (Check.java): the four narrow fields and the long after set(300) and set(-1); the narrow calls.
def setGet (v : JInt) : String :=
  match x.N.new (some x.N.«#zero») with
  | .ok n => match x.N.set n v with
    | .ok n2 => match x.N.get n2 with | .ok r => toString r.toInt | _ => "other"
    | _ => "other"
  | _ => "other"
#eval IO.println (setGet 300#32)
#eval IO.println (setGet (-1#32))
#eval show IO Unit from do
  match x.N.useHalf 70000#32 with | .ok r => IO.println s!"{r.toInt}" | _ => IO.println "other"
#eval show IO Unit from do
  match x.N.useUp 65535#32 with | .ok r => IO.println s!"{r.toInt}" | _ => IO.println "other"
