import AchatesExec

set_option linter.unusedVariables false

def f (p y : JInt) : JResult JInt := do
  Java.checkDivisor (Java.iadd 1000000#32 p)
  f p y
partial_fixpoint
