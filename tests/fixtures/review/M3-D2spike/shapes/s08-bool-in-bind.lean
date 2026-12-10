import AchatesExec

set_option linter.unusedVariables false

def f (p y : JInt) : JResult JInt := do
  Java.checkDivisor (Java.ofBool (Java.toBool (Java.iadd p 1000000#32)))
  let r ← Java.irem y (Java.ofBool (Java.icmpne (Java.iadd p 1000000#32) 0#32))
  f p r
partial_fixpoint
