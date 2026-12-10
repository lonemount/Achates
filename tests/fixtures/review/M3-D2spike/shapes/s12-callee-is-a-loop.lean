import AchatesExec

set_option linter.unusedVariables false

def g (x acc : JInt) : JResult JInt := do
  if Java.icmpge acc x then .ok acc else g x (Java.iadd acc 1#32)
partial_fixpoint

def f (p y : JInt) : JResult JInt := do
  let r ← g (Java.iadd p 1000000#32) y
  f p r
partial_fixpoint
