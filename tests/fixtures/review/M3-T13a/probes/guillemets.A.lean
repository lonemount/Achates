import AchatesExec.Java.Prim

namespace Java

/-- A definition whose name is written between guillemets; Lean reads it as `Java.plusQ`. -/
def «plusQ» (a b : JInt) : JInt := a + b

def viaQ (a b : JInt) : JInt := Java.plusQ a b

end Java
