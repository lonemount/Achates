// achates-fixture
// source: jvm-spec
// feature: StaticTableV50
// compilers: assembler
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics
// method: at51(I)I
// method: len51()I
// method: at50(I)I
// verdict: REJECT
// reason: VERIFIER_CHOICE
// evidence: none
// method: len50()I
// verdict: REJECT
// reason: VERIFIER_CHOICE
// evidence: none

; docs/ir-spec.md L38.4 (D4) and L12: a class of major version 50 is refused for extraction, every minor version, with
; VERIFIER_CHOICE at its reads, before D is defined. JVMS 4.10.1 permits the fail-over from the type-checking verifier to
; the type-inferring one only at 50.0, and the pinned JVM applies it more widely, so the refusal covers the whole major
; version. The two declaring classes are the same table in the same closed form; `V50Table` is major 50 and `V51Table`
; is major 51 (the type-checking verifier from 51). The reads of V51Table are the accepted control: the only difference
; between the two pairs is the version of D. The primary class, the reader of both, is major 52.
.class spec/StaticTableV50 52
.method public static at50 (I)I
  getstatic spec/V50Table T [I
  iload_0
  iaload
  ireturn
.end
.method public static len50 ()I
  getstatic spec/V50Table T [I
  arraylength
  ireturn
.end
.method public static at51 (I)I
  getstatic spec/V51Table T [I
  iload_0
  iaload
  ireturn
.end
.method public static len51 ()I
  getstatic spec/V51Table T [I
  arraylength
  ireturn
.end
.class final spec/V50Table 50
.field static final T [I
.method static <clinit> ()V
  iconst_3
  newarray int
  dup
  iconst_0
  bipush 7
  iastore
  dup
  iconst_1
  bipush 8
  iastore
  dup
  iconst_2
  bipush 9
  iastore
  putstatic spec/V50Table T [I
  return
.end
.class final spec/V51Table 51
.field static final T [I
.method static <clinit> ()V
  iconst_3
  newarray int
  dup
  iconst_0
  bipush 7
  iastore
  dup
  iconst_1
  bipush 8
  iastore
  dup
  iconst_2
  bipush 9
  iastore
  putstatic spec/V51Table T [I
  return
.end
