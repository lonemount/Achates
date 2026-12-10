import AchatesExec.Java.Prim

/-!
# `lcmp` and the `int` comparisons (PLAN §8 "Comparisons", D1; JVMS §6.5)

The IR has two comparison nodes (`docs/ir-spec.md` 3.2.1 and 3.2.2): the operation `lcmp` (two `long`s, an
`int` of -1, 0 or 1), and the condition `cmp` of an `if`, whose `op` is one of `icmpeq icmpne icmplt
icmpge icmpgt icmple` over two `int` expressions. A comparison of two `long`s is a `cmp` of an
`lcmp` with 0, as the JVM does it. The IR names an op like the instruction `if_icmp<cond>` without the
`if_`, and each is the `Java` definition of the same name. The one-operand instructions `ifeq` to
`ifle` compare with 0 (JVMS §6.5: the value "is popped from the operand stack and compared against zero"): they are the same definitions with
`0#32` as the second operand, and have none of their own.

**Every comparison is signed.** `JInt` and `JLong` are `BitVec`, whose `<` and `≤` are unsigned
(`BitVec.ult`, `BitVec.ule`): `-1 < 1` is `false` there. D1 rule 3 forbids them for a Java operation;
the signed `BitVec.slt` and `BitVec.sle` (`x.toInt < y.toInt`, `x.toInt ≤ y.toInt`) are what the
JVMS means by "int comparison". The six conditions are `Bool`-valued (not a `Prop`), so that the
emitter writes `if Java.icmplt a b then …` and the result can be computed by `decide` or by
`#eval`. The first argument is the JVMS's `value1`, the one pushed first (as everywhere in
`AchatesExec`).

No comparison can throw, so none returns `JResult`.
-/

namespace Java

/-- `lcmp`: `1` when `a > b`, `0` when `a = b`, `-1` when `a < b`, comparing the two longs as signed
integers (JVMS §6.5 `lcmp`). -/
sealed def lcmp (a b : JLong) : JInt := if a = b then 0#32 else if a.slt b then -1#32 else 1#32

/-- `if_icmpeq`: the jump is taken when `a` equals `b`. -/
sealed def icmpeq (a b : JInt) : Bool := a == b

/-- `if_icmpne`: the jump is taken when `a` does not equal `b`. -/
sealed def icmpne (a b : JInt) : Bool := a != b

/-- `if_icmplt`: the jump is taken when `a < b`, as signed integers. -/
sealed def icmplt (a b : JInt) : Bool := a.slt b

/-- `if_icmpge`: the jump is taken when `a ≥ b`, as signed integers. -/
sealed def icmpge (a b : JInt) : Bool := b.sle a

/-- `if_icmpgt`: the jump is taken when `a > b`, as signed integers. -/
sealed def icmpgt (a b : JInt) : Bool := b.slt a

/-- `if_icmple`: the jump is taken when `a ≤ b`, as signed integers. -/
sealed def icmple (a b : JInt) : Bool := a.sle b

end Java
