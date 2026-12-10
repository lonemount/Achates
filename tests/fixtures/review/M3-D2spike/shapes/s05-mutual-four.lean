import AchatesExec

set_option linter.unusedVariables false

mutual
def a (p : JInt) (q : JLong) : JResult JInt := do
  let r ← Java.idiv 7#32 (Java.iadd p (-1#32))
  b r q
partial_fixpoint
def b (p : JInt) (q : JLong) : JResult JInt := do
  Java.checkDivisor (Java.lsub (-5#64) q)
  c p q
partial_fixpoint
def c (p : JInt) (q : JLong) : JResult JInt := do
  let r ← Java.lrem q (Java.i2l (Java.imul p 1000000007#32))
  d p r
partial_fixpoint
def d (p : JInt) (q : JLong) : JResult JInt := do
  if Java.icmplt (Java.l2i q) p then .ok p else
  let s ← Java.irem p (Java.l2i (Java.ladd q 1000000000000#64))
  a s q
partial_fixpoint
end
