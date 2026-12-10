// achates-fixture
// source: jvm-spec
// feature: StaticClinitHandler
// compilers: assembler
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics
// method: cleanAt(I)I
// method: at(I)I
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none

; docs/ir-spec.md L38.3: every method named `<clinit>` has "no exception handler". `ChHolder.<clinit>` is the closed-form table
; of `ChClean` inside a try range that catches anything, and its handler holds `pop` and `return`, both in the closed list, so the
; handler is the grammar's only fault: no branch, no call, no instruction outside the list. The range ends before the final
; `return`, so the table is always assigned. No Java static block compiles to this (a `try` needs a call or `athrow`, which the
; grammar refuses). `at` reads `ChHolder.T` and is `CLINIT_SIDE_EFFECT`; `cleanAt` reads `ChClean`, the same initializer without
; the handler: the accepted control.
.class spec/StaticClinitHandler 52
.method public static at (I)I
  getstatic spec/ChHolder T [I
  iload_0
  iaload
  ireturn
.end
.method public static cleanAt (I)I
  getstatic spec/ChClean T [I
  iload_0
  iaload
  ireturn
.end
.class final spec/ChHolder 52
.field static final T [I
.method static <clinit> ()V
  .catch any Lstart Lend Lhandler
Lstart:
  iconst_3
  newarray int
  dup
  iconst_0
  iconst_5
  iastore
  dup
  iconst_1
  bipush 6
  iastore
  dup
  iconst_2
  bipush 7
  iastore
  putstatic spec/ChHolder T [I
Lend:
  return
Lhandler:
  pop
  return
.end
.class final spec/ChClean 52
.field static final T [I
.method static <clinit> ()V
  iconst_3
  newarray int
  dup
  iconst_0
  iconst_5
  iastore
  dup
  iconst_1
  bipush 6
  iastore
  dup
  iconst_2
  bipush 7
  iastore
  putstatic spec/ChClean T [I
  return
.end
