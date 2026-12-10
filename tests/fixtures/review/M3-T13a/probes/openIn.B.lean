import AchatesExec.Java.Prim

namespace Java

namespace Inner
def plusO (a b : JInt) : JInt := a - b
end Inner

/-- The body opens a namespace for itself: `open ... in` is a term here, written in column 0 on the line after `:=`. -/
def twiceO (a : JInt) : JInt :=
open Inner in plusO a a

/-- The same with `set_option ... in`, a term too. -/
def twiceO2 (a : JInt) : JInt :=
set_option maxRecDepth 1024 in Inner.plusO a a

end Java
