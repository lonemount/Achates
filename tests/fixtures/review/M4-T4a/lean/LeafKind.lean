import Funs

-- The values of java/LeafKind (Check.java): read(make(7)).
#eval show IO Unit from do
  match y.L.make 7#32 with
  | .ok l => match y.L.read l with | .ok r => IO.println s!"{r.toInt}" | _ => IO.println "other"
  | _ => IO.println "other"
