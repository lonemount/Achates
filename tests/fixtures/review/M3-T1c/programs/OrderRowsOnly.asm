; Reviewer program (M3-T1c, item 2 of the request): a method that a type row of step 3 refuses on a class HotSpot rejects for the
; method's own code (L12: the rows are asked before the verifier). The slot holds [I on one path and [J on the other and is read
; (UNSUPPORTED_INSN:aload at the aload: the merge is another reference); the method also does an iaload on its long[] parameter,
; which the analysis lets pass (it compares no assignability) and HotSpot does not. The document is the refusal, nothing fails,
; and the reason is true of the method.
.class review/OrderRowsOnly 52
.method public static merged ([JI)I
  aload 0
  iload 1
  iaload
  pop
  iload 1
  ifeq L
  iconst_1
  newarray int
  astore 2
  goto M
L:
  iconst_1
  newarray long
  astore 2
M:
  aload 2
  ifnull N
  iconst_1
  ireturn
N:
  iconst_0
  ireturn
.end
