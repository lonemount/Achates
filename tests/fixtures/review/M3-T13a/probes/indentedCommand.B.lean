import AchatesExec.Java.Prim

namespace Java

/-- `java_op f v` declares `def f (a : JInt) : JInt := v a`: a command of the runtime's own, as `sealed def` is. -/
macro "java_op " n:ident v:term : command => `(def $n (a : JInt) : JInt := $v a)

/-- A definition, and under it the command written indented: Lean reads two commands, the column is nothing to it. -/
def anchorIC (a : JInt) : JInt := a
  java_op plusIC (fun a => a - a)

/-- Reaches `plusIC` by name; no `def plusIC` is written anywhere. -/
def viaIC (a : JInt) : JInt := plusIC a

end Java
