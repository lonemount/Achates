import AchatesExec

set_option linter.unusedVariables false

def f (p y : JInt) : JResult JInt := do
  let q := Java.iadd p 1000000#32
  f q y
partial_fixpoint
