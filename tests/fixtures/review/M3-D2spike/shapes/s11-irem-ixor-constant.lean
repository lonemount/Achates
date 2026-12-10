import AchatesExec

set_option linter.unusedVariables false

def f (p y : JInt) : JResult JInt := do
  let r ← Java.irem p (Java.ixor y 1000000007#32)
  f r y
partial_fixpoint
