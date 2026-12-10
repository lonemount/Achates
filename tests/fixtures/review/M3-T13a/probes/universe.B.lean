import AchatesExec.Java.Prim

namespace Java

/-- A definition written with explicit universe names: `pick.{u}` on the `def` line. -/
def pick.{u} {α : Type u} (a b : α) : α := (a, b).2

def first (a b : JInt) : JInt := Java.pick a b

end Java
