// achates-fixture
// source: jvm-spec
// feature: StackSwap
// compilers: assembler
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

; `swap` (JVMS 6.5) exchanges the two category-1 values on top of the operand stack. No compiler emits it from source, so
; the method is assembled: f(a, b) pushes a then b, swaps, and subtracts, giving b - a. `g` swaps and swaps again, so the
; operands come back in their own order (a - b), and `h` swaps a computed value (`x - 1`) with a constant under it,
; so it returns x - 1 - 100, which wraps near MIN. All three use `int` values only.
.class spec/StackSwap 52
.method public static f (II)I
  iload_0
  iload_1
  swap
  isub
  ireturn
.end
.method public static g (II)I
  iload_0
  iload_1
  swap
  swap
  isub
  ireturn
.end
.method public static h (I)I
  bipush 100
  iload_0
  iconst_1
  isub
  swap
  isub
  ireturn
.end
