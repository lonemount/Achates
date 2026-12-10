import AchatesExec

set_option linter.unusedVariables false

def f (p y : JInt) : JResult JInt := do
  f (Java.iadd p 1000000#32) y
partial_fixpoint
