import AchatesExec.Java.Prim

namespace Java

/-- `java_op f v` declares `def f (a : JInt) : JInt := v a`: a command the runtime could add, as it added `sealed def`. -/
macro "java_op " n:ident v:term : command => `(def $n (a : JInt) : JInt := $v a)

def anchorC (a : JInt) : JInt := a

java_op plusC (fun a => a + a)

/-- Reaches `plusC` by name; no `def plusC` is written anywhere. -/
def viaC (a : JInt) : JInt := plusC a

end Java
