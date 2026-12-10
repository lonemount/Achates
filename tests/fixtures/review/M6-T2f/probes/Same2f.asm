; Reviewer probe for M6-T2f, round 2 (docs/reviews/M6-T2f.md). No fixture marker: run.sh assembles it with the product's assembler and
; runs `achates extract --compiler assembler --closure` on it beside the pinned jar. F1's order (the static field first) with one
; descriptor for both fields: JVMS 4.6 allows no two fields of one name and descriptor, and HotSpot refuses to load SH
; (ClassFormatError: Duplicate field name "b" with signature "B"). The run stops at CF2 (2.6), so 3.2.3 rule 7's instance-field reading
; never meets such a twin.
.class review2f/SH 52
.field public static b B
.field public b B
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class review2f/W 52
.method public static rdH (Lreview2f/SH;)I
  aload_0
  getfield review2f/SH b B
  invokestatic kotlin/UByte constructor-impl (B)B
  ireturn
.end
.method public static mkH (I)I
  new review2f/SH
  dup
  invokespecial review2f/SH <init> ()V
  astore_1
  aload_1
  iload_0
  i2b
  putfield review2f/SH b B
  aload_1
  invokestatic review2f/W rdH (Lreview2f/SH;)I
  ireturn
.end
