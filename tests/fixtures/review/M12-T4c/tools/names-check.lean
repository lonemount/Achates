
#check p.A.«#zero»
#eval match (Sem.Abs.descr (α := Option p.A.«#T»)).shapes with | .object c ds :: _ => (c, ds.map Sem.FieldDescr.name) | _ => ("", [])
#eval match (Sem.Abs.descr (α := Option p.A.«#T»)).shapes with | .object _ ds :: _ => ds.map (fun d => (Sem.FieldDescr.nullable d, Sem.FieldDescr.unsigned d)) | _ => []
