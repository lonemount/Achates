import AchatesExec

set_option linter.unusedVariables false

def h (x : JInt) : JResult JInt := Java.idiv 7#32 x

def g (x : JInt) : JResult JInt := h (Java.iadd x 1000000#32)

def f (p y : JInt) : JResult JInt := do
  let r ← g (Java.iadd p (-1#32))
  f p r
partial_fixpoint
