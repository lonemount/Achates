import AchatesExec.Java.Prim

namespace Java

/-- The same command with an atom that starts with `#`, as `#eval` does: `#java_op f v`. -/
macro "#java_op " n:ident v:term : command => `(def $n (a : JInt) : JInt := $v a)

def anchorH (a : JInt) : JInt := a

#java_op plusH (fun a => a - a)

/-- Reaches `plusH` by name; no `def plusH` is written anywhere. -/
def viaH (a : JInt) : JInt := plusH a

end Java
