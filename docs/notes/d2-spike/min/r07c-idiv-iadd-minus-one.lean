import AchatesExec

set_option linter.unusedVariables false

def f (p y : JInt) : JResult JInt := do
  let r ← Java.idiv 7#32 (Java.iadd p (-1#32))
  f p r
partial_fixpoint
