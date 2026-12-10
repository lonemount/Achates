import AchatesExec.Java.Prim

namespace Java

def plusV (a b : JInt) : JInt := a + b

-- A variable with a default value: a definition that uses `k` takes it as an optional argument whose default is this term.
variable (k : JInt := plusV 1#32 1#32)

/-- Reads `k`: its default, `plusV 1 1`, is what a call with no argument gets. -/
def viaV : JInt := k

end Java
