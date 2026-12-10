import AchatesExec

set_option linter.unusedVariables false

def f (p : JLong) (s : JInt) : JResult JLong := do
  let r ← Java.ldiv 7#64 (Java.lshl (-5#64) s)
  f r s
partial_fixpoint
