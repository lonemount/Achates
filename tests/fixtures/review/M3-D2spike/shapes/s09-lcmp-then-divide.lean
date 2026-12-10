import AchatesExec

set_option linter.unusedVariables false

def f (p : JInt) (q : JLong) : JResult JInt := do
  if Java.icmpeq (Java.lcmp (Java.i2l p) 1000000000000#64) 0#32 then
    let r ← Java.idiv p (Java.lcmp (Java.ladd q 1000000000000#64) 0#64)
    f r q
  else
    f (Java.iadd p 1#32) q
partial_fixpoint
