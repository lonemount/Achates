import AchatesExec

set_option linter.unusedVariables false

def f (p y : JInt) : JResult JInt := do
  if Java.icmpeq p 1000000007#32 then
    let r ← Java.idiv y (Java.iadd p (-1#32))
    f p r
  else if Java.icmpeq p (-2147483648#32) then
    let r ← Java.irem y (Java.imul p 1000000007#32)
    f r y
  else if Java.icmpeq p 2147483647#32 then
    let r ← Java.idiv y (Java.isub p 1000000007#32)
    f r y
  else
    .ok y
partial_fixpoint
