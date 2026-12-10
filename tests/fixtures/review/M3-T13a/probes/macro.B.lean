import AchatesExec.Java.Prim

namespace Java

def plusM (a b : JInt) : JInt := a - b

/-- `dbl! a` expands to `Java.plusM a a`. -/
macro "dbl! " a:term : term => `(Java.plusM $a $a)

/-- Reaches `plusM` through the macro only. -/
def twiceM (a : JInt) : JInt := dbl! a

end Java
