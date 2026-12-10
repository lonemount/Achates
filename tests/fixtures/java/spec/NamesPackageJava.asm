// achates-fixture
// source: jvm-spec
// feature: NamesPackageJava
// compilers: assembler
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: div(II)I
// method: rem(JJ)J
// method: Java.Java#idiv(II)I
// method: Java.Java#ldiv(JJ)J
// method: Java.Java#quot(II)I
// method: Java.A#f(I)I
// method: JInt.Java#idiv(II)I

; A package called `Java`, with a class `Java` that has `idiv(II)I` (`Java.Java.idiv`), a class `A` (`Java.A.f`), and a package
; `JInt` with a class `Java`. The runtime's `Java.idiv` is another name: the model of `div` below uses it, and it is written
; from the root (`_root_.Java.idiv`) so that the namespace `Java.Java` and the package `Java` hide nothing; `Java.Java.quot`
; divides, and inside the namespace `Java.Java.quot` an unqualified `Java.idiv` is `Java.Java.idiv`, the helper
; (`docs/naming.md`, "Generated code" and "Names"). A Java file cannot put a class in a package called `Java` beside a class
; of `spec`, which is why this is a listing. No branch, no call.
.class spec/NamesPackageJava 52
.method public static div (II)I
  iload_0
  iload_1
  idiv
  ireturn
.end
.method public static rem (JJ)J
  lload_0
  lload_2
  lrem
  lreturn
.end
.class Java/Java 52
.method public static idiv (II)I
  iload_0
  iload_1
  isub
  ireturn
.end
.method public static ldiv (JJ)J
  lload_0
  lload_2
  lmul
  lreturn
.end
.method public static quot (II)I
  iload_0
  iload_1
  idiv
  ireturn
.end
.class Java/A 52
.method public static f (I)I
  iload_0
  bipush 17
  iadd
  ireturn
.end
.class JInt/Java 52
.method public static idiv (II)I
  iload_0
  iload_1
  ixor
  ireturn
.end
