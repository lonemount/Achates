import AchatesExec.Java.Prim

namespace Java

/-- A definition, and under it another one whose `def` is indented: Lean reads two commands. -/
def base (a : JInt) : JInt := a
  def hidden (a : JInt) : JInt := a * 3#32

def useHidden (a : JInt) : JInt := Java.hidden a

end Java
