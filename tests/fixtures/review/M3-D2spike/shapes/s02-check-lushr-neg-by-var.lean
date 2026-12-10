import AchatesExec

set_option linter.unusedVariables false

def f (p : JLong) (s : JInt) : JResult JLong := do
  Java.checkDivisor (Java.lushr (-1#64) s)
  f p s
partial_fixpoint
