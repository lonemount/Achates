// achates-fixture
// source: promoted:review-M3-T4b
// feature: BoolStore
// compilers: assembler
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:boolean-array, pitfall:narrow-cast
// method: boolTwo([ZI)I
// method: byteWide([BI)I
// method: charNeg([CI)I
// method: shortWide([SI)I
// method: voidWrite([II)V
// method: paramAssign([I[I)I
// method: dupStore([II)I

; Reviewer fixture (M3-T4b): shapes no compiler writes. A store into a `boolean[]`, `byte[]`, `char[]` or `short[]` of an int that no i2b,
; i2s or i2c narrowed (JVMS 6.5: the store narrows; the emitter's zastore, bastore, castore and sastore are chosen by the array's type, so
; boolTwo(z, 2) stores 0 and boolTwo(z, 3) stores 1); a void method that writes its parameter (the result is the parameter alone); a
; parameter assigned another (`astore_0` of `aload_1`, which docs/ir-spec.md 2.3 allows) and then written and read; and a store whose
; array and index are kept on the stack with dup2 across the value's computation.
.class review/BoolStore 52
.method public static boolTwo ([ZI)I
  aload_0
  iconst_0
  iload_1
  bastore
  aload_0
  iconst_0
  baload
  ireturn
.end
.method public static byteWide ([BI)I
  aload_0
  iconst_0
  iload_1
  bastore
  aload_0
  iconst_0
  baload
  ireturn
.end
.method public static charNeg ([CI)I
  aload_0
  iconst_0
  iload_1
  castore
  aload_0
  iconst_0
  caload
  ireturn
.end
.method public static shortWide ([SI)I
  aload_0
  iconst_0
  iload_1
  sastore
  aload_0
  iconst_0
  saload
  ireturn
.end
.method public static voidWrite ([II)V
  aload_0
  iconst_0
  iload_1
  iastore
  return
.end
.method public static paramAssign ([I[I)I
  aload_1
  astore_0
  aload_0
  iconst_0
  iconst_1
  iastore
  aload_1
  iconst_0
  iaload
  ireturn
.end
.method public static dupStore ([II)I
  aload_0
  iconst_0
  dup2
  iaload
  iload_1
  iadd
  iastore
  aload_0
  iconst_0
  iaload
  ireturn
.end
