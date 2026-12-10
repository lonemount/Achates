import AchatesExec

set_option linter.unusedVariables false

def g (x : JInt) : JResult JInt := do
  Java.checkDivisor x
  .ok x

def f (p y : JInt) : JResult JInt := do
  let r ← g (Java.iadd p 1000000#32)
  f p r
partial_fixpoint
