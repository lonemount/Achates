// achates-fixture
// source: jvm-spec
// feature: StaticWriterUncalled
// compilers: assembler
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics
// method: cleanAt(I)I
// method: at(I)I
// verdict: REJECT
// reason: MUTABLE_STATIC
// evidence: static-read

; docs/ir-spec.md L38.2: a method of D other than `<clinit>` that holds `putstatic` with F's name and descriptor makes the reads of
; F MUTABLE_STATIC "whatever owner that instruction names, reachable or not". `WuHolder.stash` writes `WuHolder.T` and nothing
; calls it: not `at`, not any method of the listing. A final static can be written by another method of its class below major 53
; (this class is 52), and `stash` is never run; the class loads and verifies. The reader `at` is refused for that writer alone
; (`WuHolder` is a closed-form table of a class that extends Object). `cleanAt` reads `WuClean`, the same table without the writer:
; the accepted control. Java source cannot hold the case, since a final field is assigned only in the initializer. The reject's
; evidence is SR1 (b) of docs/fixture-format.md 6.2, which reads every instruction of D "reachable or not".
.class spec/StaticWriterUncalled 52
.method public static at (I)I
  getstatic spec/WuHolder T [I
  iload_0
  iaload
  ireturn
.end
.method public static cleanAt (I)I
  getstatic spec/WuClean T [I
  iload_0
  iaload
  ireturn
.end
.class final spec/WuHolder 52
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
  putstatic spec/WuHolder T [I
  return
.end
.method static stash ()V
  iconst_1
  newarray int
  putstatic spec/WuHolder T [I
  return
.end
.class final spec/WuClean 52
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
  putstatic spec/WuClean T [I
  return
.end
