import Funs

-- The values of java/ThrowShapes (Check.java): the class thrown, or the value.
def outcome (what : String) (r : JResult JInt) : String :=
  match r with | .ok v => s!"{what} {v.toInt}" | .throw e => s!"{what} {e.cls}" | .div => s!"{what} div"
#eval show IO Unit from do
  match u.T.bump (some { «#v» := 0#32 }) 1#32 with | .throw e => IO.println s!"bump {e.cls}" | _ => IO.println "bump returns"
#eval show IO Unit from do
  match u.T.spin 2#32 with | .throw e => IO.println s!"spin {e.cls}" | _ => IO.println "spin returns"
#eval IO.println (outcome "find" (u.T.find (some ⟨[1#32, 2#32, 3#32], by decide⟩) 2#32))
#eval IO.println (outcome "find" (u.T.find (some ⟨[1#32, -1#32], by decide⟩) 5#32))
#eval IO.println (outcome "find" (u.T.find (some ⟨[1#32], by decide⟩) 5#32))
