import AchatesExec

set_option linter.unusedVariables false

mutual
def loop0 (n s i : JInt) : JResult JInt := do
  if Java.icmpge i n then
    .ok s
  else
    let r ← Java.idiv s (Java.iadd i (-1#32))
    join1 n r i
partial_fixpoint

def join1 (n s i : JInt) : JResult JInt := do
  Java.checkDivisor (Java.isub (-1000000#32) i)
  let i := Java.iadd i 1#32
  loop0 n s i
partial_fixpoint
end
