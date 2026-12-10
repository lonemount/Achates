import Funs

-- The values of java/DropCall (Check.java): make(4), make(-1).
#eval show IO Unit from do
  match z3.K.make 4#32 with
  | .ok r => IO.println s!"{r.toInt}"
  | _ => IO.println "other"
#eval show IO Unit from do
  match z3.K.make (-1#32) with
  | .ok r => IO.println s!"{r.toInt}"
  | _ => IO.println "other"
