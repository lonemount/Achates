// achates-fixture
// source: jvm-spec
// feature: VerifierChoiceConstant
// compilers: assembler
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: at49(I)I
// method: at51(I)I
// method: scalar49()I
// method: scalar51()I
// method: at50(I)I
// verdict: REJECT
// reason: VERIFIER_CHOICE
// evidence: none
// method: size50()I
// verdict: REJECT
// reason: VERIFIER_CHOICE
// evidence: none
// method: scalar50()I
// verdict: REJECT
// reason: VERIFIER_CHOICE
// evidence: none

; PLAN 7: a read of an extracted constant is refused at the `getstatic` with `VERIFIER_CHOICE` when the constant's class has major
; version 50. The class is the `static final` holder of docs/ir-spec.md L38: a class that extends `Object`, with no superinterface,
; whose only initializer is in the form of L38.3 (`newarray`, `dup`, `iconst`, `iastore`, `putstatic`, `return`; a scalar is a
; `putstatic` of an `iconst`). The extraction would define and link the class (L38.4), which is the verification the paragraph
; leaves to the JVM at version 50. The readers are in a class at 51 whose own link verifies nothing at 50.
; REJECT: `at50` and `size50` read the table `VcTab50.T`, `scalar50` the `int` constant `VcScalar50.K`, each in a class at 50.
; ACCEPT, the near-misses: the same holders at 49 and at 51, read the same way. `at` needs no `bound`: the index runs past the
; table's four elements on the JVM and in the model alike (StaticTableRead).
; docs/ir-spec.md L38.4 and L38.5: the version is checked after L38.1, L38.2 and the grammar of L38.3, so only a holder in the grammar's form gets the code.
.class spec/VerifierChoiceConstant 51
.method public static at50 (I)I
  getstatic spec/VcTab50 T [I
  iload_0
  iaload
  ireturn
.end
.method public static size50 ()I
  getstatic spec/VcTab50 T [I
  arraylength
  ireturn
.end
.method public static scalar50 ()I
  getstatic spec/VcScalar50 K I
  ireturn
.end
.method public static at49 (I)I
  getstatic spec/VcTab49 T [I
  iload_0
  iaload
  ireturn
.end
.method public static at51 (I)I
  getstatic spec/VcTab51 T [I
  iload_0
  iaload
  ireturn
.end
.method public static scalar49 ()I
  getstatic spec/VcScalar49 K I
  ireturn
.end
.method public static scalar51 ()I
  getstatic spec/VcScalar51 K I
  ireturn
.end
.class spec/VcTab50 50
.field public static final T [I
.method static <clinit> ()V
  iconst_4
  newarray int
  dup
  iconst_0
  iconst_3
  iastore
  dup
  iconst_1
  iconst_1
  iastore
  dup
  iconst_2
  iconst_4
  iastore
  dup
  iconst_3
  iconst_1
  iastore
  putstatic spec/VcTab50 T [I
  return
.end
.class spec/VcTab49 49
.field public static final T [I
.method static <clinit> ()V
  iconst_4
  newarray int
  dup
  iconst_0
  iconst_3
  iastore
  dup
  iconst_1
  iconst_1
  iastore
  dup
  iconst_2
  iconst_4
  iastore
  dup
  iconst_3
  iconst_1
  iastore
  putstatic spec/VcTab49 T [I
  return
.end
.class spec/VcTab51 51
.field public static final T [I
.method static <clinit> ()V
  iconst_4
  newarray int
  dup
  iconst_0
  iconst_3
  iastore
  dup
  iconst_1
  iconst_1
  iastore
  dup
  iconst_2
  iconst_4
  iastore
  dup
  iconst_3
  iconst_1
  iastore
  putstatic spec/VcTab51 T [I
  return
.end
.class spec/VcScalar50 50
.field public static final K I
.method static <clinit> ()V
  bipush 42
  putstatic spec/VcScalar50 K I
  return
.end
.class spec/VcScalar49 49
.field public static final K I
.method static <clinit> ()V
  bipush 42
  putstatic spec/VcScalar49 K I
  return
.end
.class spec/VcScalar51 51
.field public static final K I
.method static <clinit> ()V
  bipush 42
  putstatic spec/VcScalar51 K I
  return
.end
