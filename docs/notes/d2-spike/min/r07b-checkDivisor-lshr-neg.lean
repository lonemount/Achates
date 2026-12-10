import AchatesExec

set_option linter.unusedVariables false

def f (p y : JInt) : JResult JInt := do
  Java.checkDivisor (Java.lshr (-5#64) p)
  f p y
partial_fixpoint
