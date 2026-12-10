import AchatesExec.Java.Prim

namespace Java

def plusS2 (a b : JInt) : JInt := a - b

/-- A string literal over two lines, the second of which starts with `def`. -/
def twiceS (a : JInt) : JInt := if "a
def b" = "a\ndef b" then plusS2 a a else a

end Java
