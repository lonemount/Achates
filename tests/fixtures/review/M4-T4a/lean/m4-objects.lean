import Funs

-- The values of the example m4-objects of docs/ir-spec.md section 11 (run.sh compiles its source and runs java/examples/Check.java).
def len (w : JArrayRef JInt) : String := match w with | some a => toString a.val.length | none => "null"
#eval show IO Unit from do
  match p.A.new_II_V (some p.A.«#zero») 7#32 3#32 with
  | .ok (some a) => IO.println s!"{a.«#x».toInt} {len a.«#w»} {a.«#f»} {a.«#b».toInt}"
  | _ => IO.println "other"
#eval show IO Unit from do
  match p.A.new_I_V (some p.A.«#zero») 7#32 with
  | .ok (some a) => IO.println s!"{a.«#x».toInt} {len a.«#w»}"
  | _ => IO.println "other"
#eval show IO Unit from do
  match p.A.make (-5#32) with
  | .ok (some a) => IO.println s!"{a.«#x».toInt} {len a.«#w»}"
  | _ => IO.println "other"
#eval show IO Unit from do
  match p.A.new_II_V (some p.A.«#zero») 0#32 0#32 with
  | .ok s => match p.A.set s 300#32 with
    | .ok (some a) => match p.A.use (some a) 4#32, p.A.first (some { a with «#w» := some ⟨[6#32], by decide⟩ }) with
      | .ok u, .ok f => IO.println s!"{a.«#x».toInt} {a.«#f»} {a.«#b».toInt} {u.toInt} {f.toInt}"
      | _, _ => IO.println "other"
    | _ => IO.println "other"
  | _ => IO.println "other"
