import Funs

-- The values of the example m4-args.
#eval show IO Unit from do
  match p.A.viaArrays 4#32 with | .ok v => IO.println s!"viaArrays {v.toInt}" | _ => IO.println "other"
#eval show IO Unit from do
  match p.A.useByte 300#32 with | .ok v => IO.println s!"useByte {v.toInt}" | _ => IO.println "other"
#eval show IO Unit from do
  match p.A.useFlag 3#32, p.A.useFlag 0#32 with | .ok v, .ok w => IO.println s!"useFlag {v.toInt} {w.toInt}" | _, _ => IO.println "other"
