import AchatesExec.Java.Result
import AchatesExec.Java.Sealed

/-!
# Java `int` and `long` operations (PLAN D1, §8; JVMS §6.5)

`JInt := BitVec 32` and `JLong := BitVec 64`. Each operation is a total function
with the exact behavior of the JVM instruction it is named after; the operations
that can throw return `JResult`. The rules come from `docs/decisions.md` D1 and the
table of core functions in `docs/notes/lean-bitvec.md`:

1. **Shifts mask the count first** (`s &&& 31#32` for int, `s &&& 63#32` for long, and the
   long shifts take an `int` count). The core shifts are not modular in the count.
   `>>>` on a `BitVec` is the *logical* shift, so it is Java's `>>>`; Java's `>>` is
   `sshiftRight'`.
2. **Division and remainder test the divisor first** and throw `ArithmeticException`
   for zero. For a nonzero divisor `BitVec.sdiv` and `BitVec.srem` are Java's `/` and `%`
   (truncation toward zero, the sign of the dividend), including `MIN / -1 = MIN` and
   `MIN % -1 = 0`.
3. **Never use** for a Java operation: `/`, `%`, `<` and `≤` on `BitVec` (unsigned),
   `BitVec.smod` (floor modulus), `BitVec.smtSDiv`, or `Int` `/` and `%` through `toInt`
   (Euclidean).

`JByte`, `JShort` and `JChar` are types here. Their operations are in other modules: `i2b`, `i2s`, `i2c`
and the boundary conversions in `Java.Conv`, `baload` and the other array loads and stores in
`Java.Array` (M3).

Names follow `docs/naming.md` ("Runtime"), which gives each definition's JVMS instruction.

Every operation is a `sealed def` (`AchatesExec/Java/Sealed.lean`): the text below is the
definition that a model runs (`Java.iadd.real`) and that a proof rewrites with (`Java.iadd_def`),
and the kernel cannot unfold `Java.iadd` itself.
-/

/-- Java `int`. -/
abbrev JInt := BitVec 32

/-- Java `long`. -/
abbrev JLong := BitVec 64

/-- Java `byte`. -/
abbrev JByte := BitVec 8

/-- Java `short`. -/
abbrev JShort := BitVec 16

/-- Java `char`: an unsigned 16-bit value. -/
abbrev JChar := BitVec 16

namespace Java

/-! ## int -/

/-- `iadd`: the low 32 bits of the sum; overflow wraps. -/
sealed def iadd (a b : JInt) : JInt := a + b

/-- `isub`: the low 32 bits of the difference. -/
sealed def isub (a b : JInt) : JInt := a - b

/-- `imul`: the low 32 bits of the product. -/
sealed def imul (a b : JInt) : JInt := a * b

/-- `ineg`: two's-complement negation; `-MIN = MIN`. -/
sealed def ineg (a : JInt) : JInt := -a

/-- `idiv`: a zero divisor throws `ArithmeticException`; otherwise the quotient rounded toward
zero, and `MIN / -1 = MIN` with no exception. -/
sealed def idiv (a b : JInt) : JResult JInt :=
  if b = 0#32 then .throw JExn.arithmeticException else .ok (a.sdiv b)

/-- `irem`: a zero divisor throws `ArithmeticException`; otherwise `a - (a / b) * b`, which has
the sign of the dividend; `MIN % -1 = 0`. -/
sealed def irem (a b : JInt) : JResult JInt :=
  if b = 0#32 then .throw JExn.arithmeticException else .ok (a.srem b)

/-- `iand`: bitwise and. -/
sealed def iand (a b : JInt) : JInt := a &&& b

/-- `ior`: bitwise or. -/
sealed def ior (a b : JInt) : JInt := a ||| b

/-- `ixor`: bitwise exclusive or. -/
sealed def ixor (a b : JInt) : JInt := a ^^^ b

/-- `ishl`: shift left by the low 5 bits of the count. -/
sealed def ishl (a s : JInt) : JInt := a <<< (s &&& 31#32)

/-- `ishr`: arithmetic (sign-extending) shift right by the low 5 bits of the count. -/
sealed def ishr (a s : JInt) : JInt := a.sshiftRight' (s &&& 31#32)

/-- `iushr`: logical (zero-filling) shift right by the low 5 bits of the count. -/
sealed def iushr (a s : JInt) : JInt := a >>> (s &&& 31#32)

/-! ## long

The count of a long shift is an `int` (the second operand of `lshl`, `lshr`, `lushr`); only its
low 6 bits count. -/

/-- `ladd`: the low 64 bits of the sum. -/
sealed def ladd (a b : JLong) : JLong := a + b

/-- `lsub`: the low 64 bits of the difference. -/
sealed def lsub (a b : JLong) : JLong := a - b

/-- `lmul`: the low 64 bits of the product. -/
sealed def lmul (a b : JLong) : JLong := a * b

/-- `lneg`: two's-complement negation; `-MIN = MIN`. -/
sealed def lneg (a : JLong) : JLong := -a

/-- `ldiv`: as `idiv`, on longs. -/
sealed def ldiv (a b : JLong) : JResult JLong :=
  if b = 0#64 then .throw JExn.arithmeticException else .ok (a.sdiv b)

/-- `lrem`: as `irem`, on longs. -/
sealed def lrem (a b : JLong) : JResult JLong :=
  if b = 0#64 then .throw JExn.arithmeticException else .ok (a.srem b)

/-- `land`: bitwise and. -/
sealed def land (a b : JLong) : JLong := a &&& b

/-- `lor`: bitwise or. -/
sealed def lor (a b : JLong) : JLong := a ||| b

/-- `lxor`: bitwise exclusive or. -/
sealed def lxor (a b : JLong) : JLong := a ^^^ b

/-- `lshl`: shift left by the low 6 bits of the int count. -/
sealed def lshl (a : JLong) (s : JInt) : JLong := a <<< (s &&& 63#32)

/-- `lshr`: arithmetic shift right by the low 6 bits of the int count. -/
sealed def lshr (a : JLong) (s : JInt) : JLong := a.sshiftRight' (s &&& 63#32)

/-- `lushr`: logical shift right by the low 6 bits of the int count. -/
sealed def lushr (a : JLong) (s : JInt) : JLong := a >>> (s &&& 63#32)

/-! ## The divisor check -/

/-- The IR's `check.divisor` (`docs/ir-spec.md` 3.3): a divisor that is zero at its own width,
`int` or `long`, throws `ArithmeticException`; any other does nothing. The emitter writes one of
these steps for each `check.divisor` statement, in statement order, so that a proof sees the check.
It is not a substitute for the zero test inside `idiv`, `irem`, `ldiv` and `lrem`, which stays: those
four are exact by themselves, whatever was checked before. -/
sealed def checkDivisor {w : Nat} (d : BitVec w) : JResult Unit :=
  if d = 0#w then .throw JExn.arithmeticException else .ok ()

end Java
