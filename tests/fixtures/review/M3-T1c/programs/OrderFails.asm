; Reviewer program (M3-T1c, item 2 of the request: the order of the checks, L12). No fixture marker: the class does not verify (an
; iaload on a long[]), and section 7 has no row for it: the analysis passes (it compares no reference's assignability), the frames
; agree, no type row fires, and the JVM's verifier rejects the class, which is a failure of the tool for the method that would be
; lifted (expected/assembler/OrderFails.ir.json pins the FAILURE line). The other method is lifted on its own terms but shares the
; class, so it fails too: a failure is per class, never a refusal (A6).
.class review/OrderFails 52
.method public static wrongLoad ([JI)I
  aload 0
  iload 1
  iaload
  ireturn
.end
.method public static fine ([II)I
  aload 0
  iload 1
  iaload
  ireturn
.end
