import AchatesExec

set_option linter.unusedVariables false

-- M3-T2 review: a loop that reads and writes an array at an index moved by a large constant, with the IR's checks as steps
-- (docs/naming.md, "Arrays (M3)"). Transparent, `checkIndex`'s comparison of `(iadd i 1000000).toNat` is the kernel's bad case.
def f (a : JArrayRef JInt) (i s : JInt) : JResult JInt := do
  Java.checkNonnull a
  Java.checkIndex a (Java.iadd i 1000000#32)
  let t ← Java.iaload a (Java.iadd i 1000000#32)
  let a' ← Java.iastore a (Java.iadd i 1000000#32) (Java.isub t 1000000#32)
  if Java.icmpge t s then .ok t else f (some a') (Java.iadd i 1#32) s
partial_fixpoint
