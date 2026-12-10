import AchatesExec

set_option linter.unusedVariables false

def f (p y : JInt) : JResult JInt := do
  let r ← Java.idiv 7#32 (Java.l2i (Java.ladd (Java.i2l p) 1000000000000#64))
  f p r
partial_fixpoint
