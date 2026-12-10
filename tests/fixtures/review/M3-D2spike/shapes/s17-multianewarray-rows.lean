import AchatesExec

set_option linter.unusedVariables false

-- M3-T2 review: `new boolean[n - 1000000][m + 7]` in a loop, a row read with `aaload`, tested for `null` (`nullcmp`), its
-- length, a `zaload` at an index moved by a large constant, and a `long[]` row written through `lastore` beside it.
def h (n m i : JInt) (acc : JArrayRef JLong) : JResult JInt := do
  Java.checkNewsize (Java.isub n 1000000#32)
  Java.checkNewsize (Java.iadd m 7#32)
  let z ← Java.multianewarrayZ (Java.isub n 1000000#32) [Java.iadd m 7#32]
  let row ← Java.aaload (some z) (Java.iadd i 1000000#32)
  if Java.isnull row then .ok (-1#32)
  else
    let len ← Java.arraylength row
    Java.checkIndex row (Java.isub len 1000000#32)
    let b ← Java.zaload row (Java.isub len 1000000#32)
    Java.checkNonnull acc
    Java.checkIndex acc (Java.iadd i 1000000#32)
    let acc' ← Java.lastore acc (Java.iadd i 1000000#32) (Java.i2l (Java.imul b 1000000007#32))
    if Java.icmpge i n then .ok b else h n m (Java.iadd i 1#32) (some acc')
partial_fixpoint
