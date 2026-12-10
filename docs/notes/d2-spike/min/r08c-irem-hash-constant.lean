import AchatesExec

set_option linter.unusedVariables false

def f (p y : JInt) : JResult JInt := do
  let r ← Java.irem p 1000000007#32
  f p r
partial_fixpoint
