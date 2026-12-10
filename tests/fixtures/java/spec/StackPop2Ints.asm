// achates-fixture
// source: jvm-spec
// feature: StackPop2Ints
// compilers: assembler
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

; `pop2` has two forms (JVMS 6.5): form 1 pops two category-1 values, form 2 pops one category-2 value (a `long`). The
; compilers emit the second form for a discarded `long` call result (`StackPop`), and never the first. Here `pop2` pops two
; `int`s. f pushes both parameters and drops them, then returns a value computed after; g drops a product and the constant
; under it, keeping the parameter beneath them; h drops two ints with a `long` on the stack under them, which it then adds to
; the widened parameter.
.class spec/StackPop2Ints 52
.method public static f (II)I
  iload_0
  iload_1
  pop2
  bipush 7
  iload_0
  iadd
  ireturn
.end
.method public static g (I)I
  iload_0
  iconst_3
  iload_0
  iconst_5
  imul
  pop2
  iconst_1
  iadd
  ireturn
.end
.method public static h (IJ)J
  lload_1
  iload_0
  iconst_m1
  pop2
  iload_0
  i2l
  ladd
  lreturn
.end
