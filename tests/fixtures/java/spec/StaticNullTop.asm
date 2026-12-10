// achates-fixture
// source: jvm-spec
// feature: StaticNullTop
// compilers: assembler
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics
// method: readOk(I)I
// method: readNull(I)I
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// method: lengthNull()I
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none

; docs/ir-spec.md 2.7 and L38.5: the walk takes the value of the field itself, and a top-level `null` is NULL_ELEMENTS at the reads
; of every field that reaches it. A `static final int[]` that no initializer assigns holds `null` after initialization (a class file
; may declare it; Java source cannot, since a final must be assigned, and an assigned `null` is an `aconst_null`, which is outside
; the closed form of L38.3 and is CLINIT_SIDE_EFFECT). `NtHolder` has `NULL` (never assigned) and `OK` ({7, 8}); `<clinit>` writes
; only `OK`. The reads of `OK` are accepted, since `OK` does not reach the null; the reads of `NULL` are refused.
.class spec/StaticNullTop 52
.method public static readOk (I)I
  getstatic spec/NtHolder OK [I
  iload_0
  iaload
  ireturn
.end
.method public static readNull (I)I
  getstatic spec/NtHolder NULL [I
  iload_0
  iaload
  ireturn
.end
.method public static lengthNull ()I
  getstatic spec/NtHolder NULL [I
  arraylength
  ireturn
.end
.class final spec/NtHolder 52
.field static final NULL [I
.field static final OK [I
.method static <clinit> ()V
  iconst_2
  newarray int
  dup
  iconst_0
  bipush 7
  iastore
  dup
  iconst_1
  bipush 8
  iastore
  putstatic spec/NtHolder OK [I
  return
.end
