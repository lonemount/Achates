// achates-fixture
// source: promoted:review-M3-T1c
// feature: Stack
// compilers: assembler
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: dup2ArrayIndex([II)I
// method: dupX2Value([III)I
// method: dup2X2Long([JIJ)J
// method: dup2X2Form1([I[II)I
// method: dup2X1Row([[II)I
// method: pop2ArrayIndex([II)I
// method: dupArray([I)I
// method: swapArrays([I[I)I
// method: lenInFlush(Z[I[I)I
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: lenReadsStack(Z[I[I)I
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: lenFresh([I[I)I
// method: lenAfterStore([I)I
// method: copyBound([II)I
// method: rowThenNull([[II)I
// method: dupRowStore([[III)V
// method: elemIsNotPending([II)I
// method: lenTwiceSame([I)I

; Reviewer fixture (M3-T1c, item 1 of the request: L2, L3 and L25 with arrays). dup2 over an array and an index (a[i] += 1 by hand);
; dup_x2 of a value under an array and an index (r = a[i] = v); dup2_x2 of a long under them (form 2); dup2_x2 form 1 over two
; one-word references and an index; dup2_x1 over a row and an index; pop2 over an array and an index (the two entries dropped,
; no check); dup and swap on array entries. alen as a pending entry: an alen(s0) above a flush that assigns s0 (L15 with L3: the
; alen is stored to a temporary first), an alen of a stack variable that the flush leaves in place, alen kept fresh across an astore
; to its local and across an istore to another local (no store), an alen whose array is assigned by the next instruction (L3: stored
; first), a tree of more than 256 nodes over alen copied by dup (L3's copy bound: stored first), a row read whose result is then
; replaced by null in the same slot, a dup2 over a row and an index before a store, a heap read never pending (its temporary is
; stored before the next statement), and arraylength twice on one local (two check.nonnull, one entry each). lenInFlush and
; lenReadsStack are lifted and the checker rejects them (M3-T4b review, docs/ownership.md `merge-paths`): the stack variable at the
; join is `Ref((P(1))) ⊔ Ref((P(2)))`, two paths, and the arraylength after the join uses it: AMBIGUOUS_PATH.
.class review/Stack 52
.method public static dup2ArrayIndex ([II)I
  aload 0
  iload 1
  dup2
  iaload
  iconst_1
  iadd
  iastore
  aload 0
  iload 1
  iaload
  ireturn
.end
.method public static dupX2Value ([III)I
  aload 0
  iload 1
  iload 2
  dup_x2
  iastore
  ireturn
.end
.method public static dup2X2Long ([JIJ)J
  aload 0
  iload 1
  lload 2
  dup2_x2
  lastore
  lreturn
.end
.method public static dup2X2Form1 ([I[II)I
  aload 0
  iload 2
  aload 1
  iload 2
  dup2_x2
  iaload
  iastore
  aload 0
  iload 2
  iaload
  swap
  pop
  ireturn
.end
.method public static dup2X1Row ([[II)I
  iconst_0
  aload 0
  iload 1
  dup2_x1
  aaload
  arraylength
  iadd
  istore 2
  pop
  pop
  iload 2
  ireturn
.end
.method public static pop2ArrayIndex ([II)I
  aload 0
  iload 1
  pop2
  iload 1
  ireturn
.end
.method public static dupArray ([I)I
  aload 0
  dup
  arraylength
  swap
  iconst_0
  iaload
  iadd
  ireturn
.end
.method public static swapArrays ([I[I)I
  aload 0
  aload 1
  swap
  arraylength
  swap
  arraylength
  isub
  ireturn
.end
.method public static lenInFlush (Z[I[I)I
  aload 1
  iload 0
  ifeq L
  aload 2
  swap
  arraylength
  goto M
L:
  dup
  arraylength
M:
  swap
  arraylength
  iadd
  ireturn
.end
.method public static lenReadsStack (Z[I[I)I
  aload 1
  iload 0
  ifeq L
  aload 2
  swap
  pop
L:
  dup
  arraylength
  swap
  arraylength
  iadd
  ireturn
.end
.method public static lenFresh ([I[I)I
  aload 0
  arraylength
  aload 1
  astore 0
  aload 0
  arraylength
  iadd
  ireturn
.end
.method public static lenAfterStore ([I)I
  aload 0
  arraylength
  bipush 7
  istore 1
  iload 1
  iadd
  ireturn
.end
.method public static copyBound ([II)I
  aload 0
  arraylength
  iload 1
  iadd
  iload 1
  iadd
  iload 1
  iadd
  iload 1
  iadd
  iload 1
  iadd
  iload 1
  iadd
  iload 1
  iadd
  iload 1
  iadd
  dup
  imul
  dup
  imul
  dup
  imul
  dup
  imul
  dup
  imul
  dup
  imul
  dup
  imul
  dup
  imul
  dup
  imul
  ireturn
.end
.method public static rowThenNull ([[II)I
  aload 0
  iload 1
  aaload
  astore 2
  aload 2
  arraylength
  istore 3
  aconst_null
  astore 2
  aload 2
  ifnonnull L
  iload 3
  ireturn
L:
  iconst_m1
  ireturn
.end
.method public static dupRowStore ([[III)V
  aload 0
  iload 1
  aaload
  iload 2
  dup2
  iaload
  iconst_1
  iadd
  iastore
  return
.end
.method public static elemIsNotPending ([II)I
  aload 0
  iload 1
  iaload
  aload 0
  iload 1
  iconst_5
  iastore
  ireturn
.end
.method public static lenTwiceSame ([I)I
  aload 0
  arraylength
  aload 0
  arraylength
  imul
  ireturn
.end
