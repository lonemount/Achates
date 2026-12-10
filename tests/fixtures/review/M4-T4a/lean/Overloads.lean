import Funs

-- The values of java/Overloads (Check.java): every overload called once (the names of "Overloads"), f(3) printed.
#eval show IO Unit from do
  match z.O.new_I_V (some z.O.«#zero») 2#32, z.«O$B».new (some z.«O$B».«#zero») 1#32, z.Un_safe.new (some z.Un_safe.«#zero») 5#32 with
  | .ok o, .ok b, .ok u =>
    let _ := z.O.«g_Lz/O$B;_V» o b
    let _ := z.O.«g_Lz/O;I_V» o o 3#32
    let _ := z.O.«f_[IJ_V» (some ⟨[0#32], by decide⟩) 4#64
    let _ := z.O.«h_Lz/Un_safe;_V» u
    let _ := z.O.h_I_V 6#32
    let _ := z.O.new__V (some z.O.«#zero»)
    match z.O.f_I_I 3#32 with | .ok r => IO.println s!"{r.toInt}" | _ => IO.println "other"
  | _, _, _ => IO.println "other"
