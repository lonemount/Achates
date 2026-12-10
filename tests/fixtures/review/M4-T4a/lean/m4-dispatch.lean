import Funs

-- The values of the example m4-dispatch.
#eval show IO Unit from do
  match p.A.viaIface 7#32 with | .ok v => IO.println s!"viaIface {v.toInt}" | _ => IO.println "other"
#eval show IO Unit from do
  match p.«A$Sq».new (some p.«A$Sq».«#zero») 3#32 with
  | .ok q => match p.A.viaClass q, p.A.cast q with | .ok v, .ok c => IO.println s!"viaClass {v.toInt} cast {c.toInt}" | _, _ => IO.println "other"
  | _ => IO.println "other"
