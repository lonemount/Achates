; Reviewer program (M3-T1c, item 2 of the request): a class of version 49 (no frames) whose method pops an empty stack. Step 1 and
; step 2 find nothing, the analysis throws (L12: a failure of the tool), and no row is asked: expected/assembler/OrderAnalysis.ir.json
; pins the FAILURE line.
.class review/OrderAnalysis 49
.method public static underflow (I)I
  iload 0
  pop
  pop
  iconst_0
  ireturn
.end
