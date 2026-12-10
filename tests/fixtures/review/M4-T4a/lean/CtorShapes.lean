import Funs

-- The values of java/CtorShapes (Check.java).
def px (b : w.Box.«#T») : String := match b.«#p» with | some p => toString p.«#x».toInt | none => "null"
def py (b : w.Box.«#T») : String := match b.«#p» with | some p => toString p.«#y».toInt | none => "null"
#eval show IO Unit from do
  match w.Box.new_I_V (some w.Box.«#zero») 3#32 with
  | .ok b => match w.Box.sum b with | .ok r => IO.println s!"sum {r.toInt}" | _ => IO.println "other"
  | _ => IO.println "other"
#eval show IO Unit from do
  match w.Box.new__V (some w.Box.«#zero») with | .ok (some b) => IO.println s!"box {px b} {py b} {b.«#n».toInt}" | _ => IO.println "other"
#eval show IO Unit from do
  match w.Box.fresh 4#32 with | .ok (some f) => IO.println s!"fresh {f.«#n».toInt} {px f}" | _ => IO.println "other"
