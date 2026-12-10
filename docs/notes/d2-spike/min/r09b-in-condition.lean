import AchatesExec

set_option linter.unusedVariables false

def f (p y : JInt) : JResult JInt := do
  if Java.icmpeq (Java.iadd p 1000000#32) 0#32 then .ok y else f p y
partial_fixpoint
