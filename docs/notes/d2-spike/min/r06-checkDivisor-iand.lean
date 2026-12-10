import AchatesExec

set_option linter.unusedVariables false

def f (p y : JInt) : JResult JInt := do
  Java.checkDivisor (Java.iand p 1000000#32)
  f p y
partial_fixpoint
