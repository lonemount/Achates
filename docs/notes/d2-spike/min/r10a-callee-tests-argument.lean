import AchatesExec

set_option linter.unusedVariables false

def g (x : JInt) : JResult JInt :=
  if Java.icmpeq x 0#32 then .ok 1#32 else .ok x

def f (p y : JInt) : JResult JInt := do
  let r ← g (Java.iadd p 1000000#32)
  f p r
partial_fixpoint
