import AchatesExec

set_option linter.unusedVariables false

def f (p : JInt) (q : JLong) : JResult JLong := do
  let r ← Java.lrem (Java.lneg 9223372036854775807#64) (Java.lsub q 1#64)
  f p r
partial_fixpoint
