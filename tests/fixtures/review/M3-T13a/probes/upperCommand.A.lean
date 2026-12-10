import AchatesExec.Java.Prim

namespace Java

/-- The same command with an atom that starts upper-case: `JavaOp f v`. -/
macro "JavaOp " n:ident v:term : command => `(def $n (a : JInt) : JInt := $v a)

def anchorU (a : JInt) : JInt := a

JavaOp plusU (fun a => a + a)

/-- Reaches `plusU` by name; no `def plusU` is written anywhere. -/
def viaU (a : JInt) : JInt := plusU a

end Java
