import AchatesExec

set_option linter.unusedVariables false

def g (x : JInt) : JResult JInt := Java.idiv 7#32 x

def f (p y : JInt) : JResult JInt := do
  let r ← g (Java.iadd p (-1#32))
  f p r
partial_fixpoint
