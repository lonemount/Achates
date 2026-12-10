// achates-fixture
// source: jvm-spec
// feature: NamesDropDivisionPop
// compilers: assembler
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

; A division whose result is dropped from the operand stack: `idiv` or `irem` then `pop`, `ldiv` or `lrem` then `pop2`
; (JVMS 6.5). javac and ECJ keep a division of this kind in a local (`NamesDropDivision`); a listing is the only way to get the
; bare form. The division still happens, so a zero divisor throws ArithmeticException, and the model must keep the step.
; dropAmongLive keeps a value on the stack beneath the dropped quotient, dropPair drops a quotient and a remainder together with
; one `pop2` of form 1 (two category-1 values), dropMixed drops a `long` quotient and then an `int` remainder.
; All parameters are named `p0`, `p1`, ... by the lifter: an `.asm` fixture has no debug names.
.class spec/NamesDropDivisionPop 52
.method public static dropInt (II)I
  iload_0
  iload_1
  idiv
  pop
  iload_0
  ireturn
.end
.method public static dropLong (JJ)J
  lload_0
  lload_2
  ldiv
  pop2
  lload_0
  lreturn
.end
.method public static dropRemInt (II)I
  iload_0
  iload_1
  irem
  pop
  iload_1
  ireturn
.end
.method public static dropRemLong (JJ)J
  lload_0
  lload_2
  lrem
  pop2
  lload_2
  lreturn
.end
.method public static dropAmongLive (II)I
  iload_0
  iload_0
  iload_1
  idiv
  pop
  iload_1
  iadd
  ireturn
.end
.method public static dropPair (II)I
  iload_0
  iload_1
  idiv
  iload_0
  iload_1
  irem
  pop2
  iload_1
  ireturn
.end
.method public static dropMixed (JJI)I
  lload_0
  lload_2
  ldiv
  pop2
  iload 4
  iload 4
  irem
  pop
  iload 4
  ireturn
.end
.method public static dropByZero (I)I
  iload_0
  iconst_0
  idiv
  pop
  iload_0
  ireturn
.end
