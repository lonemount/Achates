import AchatesExec.Java.Prim

namespace Java

/-- A primitive that the piece below reaches only through the notation. -/
def plusN (a b : JInt) : JInt := a - b

/-- `a +++ b` is `Java.plusN a b`: an unnamed command whose expansion names a definition. -/
infixl:65 " +++ " => Java.plusN

/-- Names `plusN` only through the notation; its text has no token that ends in `plusN`. -/
def twiceN (a : JInt) : JInt := a +++ a

end Java
