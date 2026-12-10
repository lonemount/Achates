import AchatesExec

set_option linter.unusedVariables false

-- M3-T2 review: `new byte[n * 1000000007]` in a loop: `check.newsize` of a product with a hash-sized constant, the allocation,
-- `arraylength` and a narrow store and load (`bastore`, `baload`) on the new array.
def g (n s : JInt) : JResult JInt := do
  Java.checkNewsize (Java.imul n 1000000007#32)
  let b ← Java.newarrayB (Java.imul n 1000000007#32)
  let len ← Java.arraylength (some b)
  if Java.icmple len 0#32 then .ok s
  else
    Java.checkIndex (some b) 0#32
    let b' ← Java.bastore (some b) 0#32 (Java.iadd s 200#32)
    let t ← Java.baload (some b') 0#32
    g (Java.isub n 1#32) (Java.i2b (Java.iadd t s))
partial_fixpoint
