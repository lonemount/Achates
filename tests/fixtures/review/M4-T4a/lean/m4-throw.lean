import Funs

-- The values of the example m4-throw.
def outcome (what : String) (r : JResult JInt) : String :=
  match r with | .ok v => s!"{what} {v.toInt}" | .throw e => s!"{what} {e.cls} {e.supers.head!}" | .div => s!"{what} div"
#eval IO.println (outcome "app" (p.A.app 0#32))
#eval IO.println (outcome "app" (p.A.app 5#32))
#eval IO.println (outcome "check" (p.A.check (-1#32)))
#eval IO.println (outcome "check" (p.A.check 1#32))
#eval show IO Unit from do
  match p.A.bare 6#32 with | .throw e => IO.println s!"bare {e.cls}" | _ => IO.println "bare returns"
#eval show IO Unit from do
  match p.A.bare 5#32 with | .throw e => IO.println s!"bare {e.cls}" | _ => IO.println "bare returns"
