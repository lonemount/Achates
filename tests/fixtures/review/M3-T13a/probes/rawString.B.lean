import AchatesExec.Java.Prim

namespace Java

def plusR (a b : JInt) : JInt := a - b

/-- A raw string that ends in a backslash: `r"\"` is the one-character string `\`. -/
def slashR : String := r"\"

/-- Names `plusR` after a string that holds `--`. -/
def twiceR (a : JInt) : JInt := if "--" = "--" then plusR a a else a

end Java
