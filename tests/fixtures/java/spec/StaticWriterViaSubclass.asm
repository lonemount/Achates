// achates-fixture
// source: jvm-spec
// feature: StaticWriterViaSubclass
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

; docs/ir-spec.md L38.2: "No method of D whose name is not `<clinit>` may hold `putstatic` with F's name and descriptor, whatever
; owner that instruction names, reachable or not. Otherwise reads of F are MUTABLE_STATIC." JVMS 5.4.3.2: a field reference is
; resolved in the named class and then its superclasses, so `putstatic WswSub.T` writes the field that `WswHolder` declares. Java
; source cannot hold the case (a final field is assigned only in the initializer), so this is an assembler listing. At major 52 the
; JVM still lets a method of the declaring class write a final static (from 53 only `<clinit>` may), and the class loads and
; verifies; `poke` is never run. `WswHolder` is in the form of L38.2 and L38.3 otherwise: it extends Object, declares no interface,
; and its initializer is a closed-form array. The only reason `at` is refused is the writer in `poke`, which names the subclass
; `WswSub` and not `WswHolder`. `cleanAt` reads `WswClean`, the same table with no writer: the accepted control. The reject's
; evidence is the byte-only read fact SR1 (b) (docs/fixture-format.md 6.2): a method of D, not `<clinit>`, holds a `putstatic` with
; F's name and descriptor, whatever class it names.
.class spec/StaticWriterViaSubclass 52
.method public static at (I)I
  getstatic spec/WswHolder T [I
  iload_0
  iaload
  ireturn
.end
.method public static cleanAt (I)I
  getstatic spec/WswClean T [I
  iload_0
  iaload
  ireturn
.end
.class spec/WswHolder 52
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
  putstatic spec/WswHolder T [I
  return
.end
.method static poke ()V
  iconst_1
  newarray int
  putstatic spec/WswSub T [I
  return
.end
.class final spec/WswSub 52
.super spec/WswHolder
.class final spec/WswClean 52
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
  putstatic spec/WswClean T [I
  return
.end
