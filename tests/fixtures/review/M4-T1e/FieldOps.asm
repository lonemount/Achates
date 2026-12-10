// achates-fixture
// source: promoted:review-M4-T1e
// feature: FieldOps
// compilers: assembler
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: byteRt(I)I
// bound: #0 in -70000..70000
// method: shortRt(I)I
// bound: #0 in -70000..70000
// method: charRt(I)I
// bound: #0 in -70000..70000
// method: boolRt(I)I
// bound: #0 in -70000..70000
// method: intRt(I)I
// method: longRt(I)I
// method: frame(I)I
// bound: #0 in -70000..70000
// method: twice(II)I
// bound: #0 in -300..300, #1 in -300..300
// method: fresh()I
// method: getNull()I
// method: putNull(I)I
// method: putOrder(I)I
// bound: #0 in -5..5
// method: arrField(I)I
// method: throwIt(I)I
// bound: #0 in -5..5
// method: throwAnon(I)I
// bound: #0 in -5..5

; Reviewer fixture (M4-T1e): what `putfield` and `getfield` do that no compiler's output shows (docs/ir-spec.md section 1, L32;
; docs/naming.md "Fields (M4)"; PLAN D10). javac writes an i2b, i2s or i2c before a store into a narrow field, so the narrowing
; that the instruction does itself is seen only in hand-made bytecode: the int goes into the field as it is. byteRt(300) is 44,
; byteRt(128) is -128, shortRt(32768) is -32768, charRt(-1) is 65535, boolRt(2) is 0 and boolRt(3) is 1 (JVMS 6.5 putfield: the
; int and 1). intRt and longRt store the value as it is (longRt folds the long to an int). frame: a store into one field leaves
; the others alone, and each read widens as its type says. twice: the last store wins. fresh: every scalar field of a new object is
; zero, and the array field is the constructor's (tested with ifnonnull: not null). getNull, putNull: a null receiver throws
; NullPointerException; putOrder: the value (1 / v) is evaluated before the receiver is tested, so v = 0 throws
; ArithmeticException and any other v NullPointerException (the pinned JVM, docs/notes/ir-spec-m4.md section 2). arrField: a
; field of an array type, written through and read back.
; throwIt, throwAnon: an application exception class with a trivial constructor (L35), one under RuntimeException and one under
; it with a `$1` name: the outcome is the class (`review.FieldOps$MyExn`, `review.FieldOps$1`), which the value format prints.
; The class is final with scalar and primitive-array fields (an owned class, docs/ownership.md section 3) so that the checker has
; a structure for it; the exception classes are throwable classes and are no type of the IR. The constructor stores `new int[0]`
; into fA: a constructor that returns with a field of an array type unset is NULLABLE_FIELD (ownership section 4, definite
; assignment, rule 3), and every method that calls it UNKNOWN_EXTERNAL (section 8, "Callees"; M4-T2a, finding A4).
.class final review/FieldOps 52
.field public fZ Z
.field public fB B
.field public fS S
.field public fC C
.field public fI I
.field public fJ J
.field public fA [I
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  aload_0
  iconst_0
  newarray int
  putfield review/FieldOps fA [I
  return
.end
.method public static byteRt (I)I
  new review/FieldOps
  dup
  invokespecial review/FieldOps <init> ()V
  astore_1
  aload_1
  iload_0
  putfield review/FieldOps fB B
  aload_1
  getfield review/FieldOps fB B
  ireturn
.end
.method public static shortRt (I)I
  new review/FieldOps
  dup
  invokespecial review/FieldOps <init> ()V
  astore_1
  aload_1
  iload_0
  putfield review/FieldOps fS S
  aload_1
  getfield review/FieldOps fS S
  ireturn
.end
.method public static charRt (I)I
  new review/FieldOps
  dup
  invokespecial review/FieldOps <init> ()V
  astore_1
  aload_1
  iload_0
  putfield review/FieldOps fC C
  aload_1
  getfield review/FieldOps fC C
  ireturn
.end
.method public static boolRt (I)I
  new review/FieldOps
  dup
  invokespecial review/FieldOps <init> ()V
  astore_1
  aload_1
  iload_0
  putfield review/FieldOps fZ Z
  aload_1
  getfield review/FieldOps fZ Z
  ireturn
.end
.method public static intRt (I)I
  new review/FieldOps
  dup
  invokespecial review/FieldOps <init> ()V
  astore_1
  aload_1
  iload_0
  putfield review/FieldOps fI I
  aload_1
  getfield review/FieldOps fI I
  ireturn
.end
.method public static longRt (I)I
  new review/FieldOps
  dup
  invokespecial review/FieldOps <init> ()V
  astore_1
  aload_1
  iload_0
  i2l
  ldc 4294967297L
  lmul
  putfield review/FieldOps fJ J
  aload_1
  getfield review/FieldOps fJ J
  dup2
  bipush 32
  lshr
  l2i
  istore_2
  l2i
  iload_2
  iadd
  ireturn
.end
.method public static frame (I)I
  new review/FieldOps
  dup
  invokespecial review/FieldOps <init> ()V
  astore_1
  aload_1
  iload_0
  putfield review/FieldOps fI I
  aload_1
  iload_0
  iconst_1
  iadd
  putfield review/FieldOps fB B
  aload_1
  iload_0
  iconst_2
  iadd
  putfield review/FieldOps fC C
  aload_1
  getfield review/FieldOps fI I
  aload_1
  getfield review/FieldOps fB B
  iconst_3
  imul
  iadd
  aload_1
  getfield review/FieldOps fC C
  iconst_5
  imul
  iadd
  ireturn
.end
.method public static twice (II)I
  new review/FieldOps
  dup
  invokespecial review/FieldOps <init> ()V
  astore_2
  aload_2
  iload_0
  putfield review/FieldOps fB B
  aload_2
  iload_1
  putfield review/FieldOps fB B
  aload_2
  getfield review/FieldOps fB B
  ireturn
.end
.method public static fresh ()I
  new review/FieldOps
  dup
  invokespecial review/FieldOps <init> ()V
  astore_0
  aload_0
  getfield review/FieldOps fI I
  aload_0
  getfield review/FieldOps fB B
  iadd
  aload_0
  getfield review/FieldOps fZ Z
  iadd
  aload_0
  getfield review/FieldOps fS S
  iadd
  aload_0
  getfield review/FieldOps fC C
  iadd
  aload_0
  getfield review/FieldOps fJ J
  l2i
  iadd
  aload_0
  getfield review/FieldOps fA [I
  ifnonnull L1
  bipush 100
  goto L2
L1:
  iconst_0
L2:
  iadd
  sipush 1000
  iadd
  ireturn
.end
.method public static getNull ()I
  aconst_null
  getfield review/FieldOps fI I
  ireturn
.end
.method public static putNull (I)I
  aconst_null
  iload_0
  putfield review/FieldOps fB B
  iconst_0
  ireturn
.end
.method public static putOrder (I)I
  aconst_null
  iconst_1
  iload_0
  idiv
  putfield review/FieldOps fI I
  iconst_0
  ireturn
.end
.method public static arrField (I)I
  new review/FieldOps
  dup
  invokespecial review/FieldOps <init> ()V
  astore_1
  aload_1
  iconst_1
  newarray int
  putfield review/FieldOps fA [I
  aload_1
  getfield review/FieldOps fA [I
  iconst_0
  iload_0
  iastore
  aload_1
  getfield review/FieldOps fA [I
  iconst_0
  iaload
  ireturn
.end
.method public static throwIt (I)I
  iload_0
  ifge L1
  new review/FieldOps$MyExn
  dup
  invokespecial review/FieldOps$MyExn <init> ()V
  athrow
L1:
  iload_0
  ireturn
.end
.method public static throwAnon (I)I
  iload_0
  ifge L1
  new review/FieldOps$1
  dup
  invokespecial review/FieldOps$1 <init> ()V
  athrow
L1:
  iload_0
  ireturn
.end
.class review/FieldOps$MyExn 52
.super java/lang/RuntimeException
.method public <init> ()V
  aload_0
  invokespecial java/lang/RuntimeException <init> ()V
  return
.end
.class review/FieldOps$1 52
.super review/FieldOps$MyExn
.method public <init> ()V
  aload_0
  invokespecial review/FieldOps$MyExn <init> ()V
  return
.end
