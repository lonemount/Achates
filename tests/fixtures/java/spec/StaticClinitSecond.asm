// achates-fixture
// source: jvm-spec
// feature: StaticClinitSecond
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

; docs/ir-spec.md L38.3: "Inspect every method named `<clinit>`, regardless of descriptor, flags or class-file version." JVMS 2.9.2
; and 4.6: only the static method `<clinit>` with descriptor ()V is the class initializer; a static method of that name with another
; descriptor is an ordinary method, which the JVM never runs as an initializer (from version 51 the pinned JVM refuses to define such a
; class: ClassFormatError, "illegal signature", so both classes here are major 49, where it defines it). `CsHolder` has both. The first
; is the closed-form table (in the form of L38.3 by itself); the second, `<clinit>(I)V`, is later in the class and holds a `nop`,
; which is outside the closed list. So the class is refused for that second method alone, and `at` is `CLINIT_SIDE_EFFECT`.
; No compiler writes two methods of that name. `cleanAt` reads `CsClean`, the same first method with no second: the accepted control.
.class spec/StaticClinitSecond 52
.method public static at (I)I
  getstatic spec/CsHolder T [I
  iload_0
  iaload
  ireturn
.end
.method public static cleanAt (I)I
  getstatic spec/CsClean T [I
  iload_0
  iaload
  ireturn
.end
.class final spec/CsHolder 49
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
  putstatic spec/CsHolder T [I
  return
.end
.method static <clinit> (I)V
  nop
  return
.end
.class final spec/CsClean 49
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
  putstatic spec/CsClean T [I
  return
.end
