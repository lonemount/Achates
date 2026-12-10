// achates-fixture
// source: promoted:review-M3-T1a
// feature: NullShapes
// compilers: assembler
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: swapNull([I)I
// method: dupNull(I)I
// method: dupTwo(I)I
// method: ifnullConst(I)I
// method: lenConst()I
// method: retNull2()[[J
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// method: swapFlush([II)I
// method: nullSwapFlush([II)I
// method: loopNull(I)I
// bound: #0 in -3..40
// method: loopMerge(I[I)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: #0 in -3..40
// method: switchNull(I)I
// method: switchTyped(I[I[J)I
// verdict: ACCEPT
// evidence: diff+monitor
//

; Reviewer fixture (M3-T1a, "where to push" 1: L22 with L15, with the stack instructions javac never writes around a null).
; A null entry through `swap` and `dup` (each `astore` types it by its slot: `[I`, `[J`), a null consumed twice, `ifnull` on
; a null entry (`[I`), `arraylength` of a null entry (a temporary of type `[I`, whose check throws), `areturn` of a null
; (the return type), a null that is flushed at a branch (its position has no variable when every successor sees `null`,
; and `const null` of the successors' type when a path brings an `int[]`), under an entry that reads the same stack
; variable (`nullSwapFlush`: L3 stores the entry first), through a loop header and through a `tableswitch`. All are lifted; the
; checker rejects one (docs/ownership.md `null-elements`, M6-T1a's text): `retNull2` returns `const null` unflagged; in `loopMerge` and
; `switchTyped` the stack variable is `M((P(1)))` and the `nullcmp` refines it before the `arraylength`: accepted (section 4).
.class review/NullShapes 52
.method public static swapNull ([I)I
  aconst_null
  aload 0
  swap
  astore 1
  astore 2
  aload 2
  ifnonnull L1
  aload 1
  arraylength
  ireturn
L1:
  bipush 7
  ireturn
.end
.method public static dupNull (I)I
  aconst_null
  dup
  astore 1
  astore 2
  iload 0
  ifeq L1
  aload 1
  iconst_0
  iaload
  ireturn
L1:
  aload 2
  iconst_0
  laload
  l2i
  ireturn
.end
.method public static dupTwo (I)I
  aconst_null
  dup
  astore 1
  iconst_0
  laload
  l2i
  ireturn
.end
.method public static ifnullConst (I)I
  aconst_null
  ifnull L1
  iconst_0
  ireturn
L1:
  aconst_null
  ifnonnull L2
  iconst_1
  ireturn
L2:
  iconst_2
  ireturn
.end
.method public static lenConst ()I
  aconst_null
  arraylength
  ireturn
.end
.method public static retNull2 ()[[J
  aconst_null
  areturn
.end
.method public static swapFlush ([II)I
  aload 0
  aconst_null
  swap
  iload 1
  ifeq L1
  astore 0
  pop
  iconst_0
  ireturn
L1:
  astore 0
  astore 1
  aload 1
  ifnonnull L2
  iconst_1
  ireturn
L2:
  aload 0
  arraylength
  ireturn
.end
.method public static nullSwapFlush ([II)I
  aload 0
  dup
  pop
  aconst_null
  swap
  iload 1
  ifeq L1
  astore 0
  astore 0
  iconst_0
  ireturn
L1:
  arraylength
  istore 1
  astore 0
  iload 1
  ireturn
.end
.method public static loopNull (I)I
  aconst_null
L1:
  iinc 0 -1
  iload 0
  ifgt L1
  astore 1
  aload 1
  ifnonnull L2
  iconst_1
  ireturn
L2:
  aload 1
  arraylength
  ireturn
.end
.method public static loopMerge (I[I)I
  iload 0
  ifeq L0
  aconst_null
  goto L1
L0:
  aload 1
L1:
  iinc 0 -1
  iload 0
  ifgt L1
  astore 2
  aload 2
  ifnonnull L2
  iconst_1
  ireturn
L2:
  aload 2
  arraylength
  ireturn
.end
.method public static switchNull (I)I
  aconst_null
  iload 0
  tableswitch 0: A B default: C
A:
  astore 1
  aload 1
  ifnonnull E
  iconst_1
  ireturn
B:
  astore 2
  aload 2
  ifnonnull E
  iconst_2
  ireturn
C:
  pop
  iconst_3
  ireturn
E:
  bipush 9
  ireturn
.end
.method public static switchTyped (I[I[J)I
  iload 0
  ifeq L0
  aconst_null
  goto S
L0:
  aload 1
S:
  iload 0
  tableswitch 0: A default: C
A:
  astore 1
  aload 1
  ifnonnull E
  iconst_1
  ireturn
C:
  pop
  iconst_3
  ireturn
E:
  bipush 9
  ireturn
.end
