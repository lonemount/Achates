; Reviewer program (M3-T1c, item 2 of the request): a class HotSpot rejects (iaload on a long[]) whose method step 1 refuses for an
; instruction of its own (athrow). A refusal is about what the method contains (L12): the document is the refusal, nothing fails,
; and no analysis runs.
.class review/OrderScan 52
.method public static scanned ([JI)I
  aload 0
  iload 1
  iaload
  aconst_null
  athrow
.end
