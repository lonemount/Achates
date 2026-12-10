; Reviewer probe for M6-T2f, round 1, finding F1 (docs/reviews/M6-T2f.md). No fixture marker: run.sh assembles it with the product's
; assembler (tools/Probe2f.java asm) and lifts it with `achates extract --compiler assembler --closure`, the pinned jar on the class path.
; A class may declare a static and an instance field of one name with two descriptors (JVMS 4.6: no two fields of one name AND
; descriptor; V-CLS-1 counts instance names only, so the class is written with its instance field). 3.2.3 rule 7: a heap read of "a
; field of such a type" is in range by the type of the field the place names, an instance field (an IR `field` place). KU2 applies
; L19 (d) to the K rows: "An arbitrary int outside that proof never links."
;   twin    G's instance field b is an I; G's static b, declared first, is a B. The UByte row's argument has no 3.2.3 proof:
;           UNKNOWN_EXTERNAL:kotlin.UByte#constructor-impl(B)B at the instruction (7.1, KU2), the run's other methods as they are.
;   user    the same read as the argument of the program's own idB(B)I: UNKNOWN_EXTERNAL:review2f.T#idB(B)I (L19 (d)).
;   wit     builds a G with the int it is given and calls user: refused with user (7.1). If user were linked, idB's model would
;           take toByte of the int: the JVM returns 200 for 200, a model -56.
;   twinOk  H's instance field b is a B, its static b, declared first, an I: rule 7 proves the UByte row's argument; it links.
;   witOk   builds an H with i2b of its int and calls twinOk: accepted; --deep runs it against the JVM.
.class review2f/G 52
.field public static b B
.field public b I
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class review2f/H 52
.field public static b I
.field public b B
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class review2f/T 52
.method public static twin (Lreview2f/G;)I
  aload_0
  getfield review2f/G b I
  invokestatic kotlin/UByte constructor-impl (B)B
  ireturn
.end
.method public static user (Lreview2f/G;)I
  aload_0
  getfield review2f/G b I
  invokestatic review2f/T idB (B)I
  ireturn
.end
.method public static idB (B)I
  iload_0
  ireturn
.end
.method public static wit (I)I
  new review2f/G
  dup
  invokespecial review2f/G <init> ()V
  astore_1
  aload_1
  iload_0
  putfield review2f/G b I
  aload_1
  invokestatic review2f/T user (Lreview2f/G;)I
  ireturn
.end
.method public static twinOk (Lreview2f/H;)I
  aload_0
  getfield review2f/H b B
  invokestatic kotlin/UByte constructor-impl (B)B
  ireturn
.end
.method public static witOk (I)I
  new review2f/H
  dup
  invokespecial review2f/H <init> ()V
  astore_1
  aload_1
  iload_0
  i2b
  putfield review2f/H b B
  aload_1
  invokestatic review2f/T twinOk (Lreview2f/H;)I
  ireturn
.end
