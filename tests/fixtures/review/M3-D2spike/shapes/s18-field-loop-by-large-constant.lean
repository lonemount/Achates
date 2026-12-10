import AchatesExec

set_option linter.unusedVariables false

-- M4-T1e review: a loop over an object in the form the emitter will write (docs/naming.md, "Fields (M4)"): the IR's
-- `check.nonnull` as a step, a read of an `int` field whose value feeds a divisor check with a hash-sized constant, a write
-- of a `byte` field from a product with that constant, and a write of the `int` field moved by a large constant, each write
-- rebinding the object; the loop ends by a read of the `byte` field. The operations take the projections and the updates
-- of the structure as the emitter writes them. Transparent, `checkDivisor (imul i 1000000007)` is the kernel's bad case (s04).
structure Cell where
  i : JInt := 0#32
  b : JByte := 0#8

def f (o : Option Cell) (n : JInt) : JResult JInt := do
  Java.checkNonnull o
  let i ← Java.getfield o (fun c => c.i)
  Java.checkDivisor (Java.imul i 1000000007#32)
  let q ← Java.idiv n (Java.imul i 1000000007#32)
  let o' ← Java.putfieldB o (fun c v => { c with b := v }) (Java.imul q 1000000007#32)
  let b ← Java.getfieldB (some o') (fun c => c.b)
  if Java.icmpge b n then .ok b
  else
    let o'' ← Java.putfield (some o') (fun c v => { c with i := v }) (Java.iadd i 1000000#32)
    f (some o'') n
partial_fixpoint
