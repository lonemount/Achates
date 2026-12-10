; Reviewer program (M3-T1c, item 2 of the request): the merge of a [I and a [J is java/lang/Object (L12), and an arraylength of it is
; what ASM's analysis cannot execute (its operand check: the text says the analysis "checks the operand of arraylength, aaload and
; aastore as ASM's verifier does"), so the tool fails for the method ("If the analysis throws on such a class ... that is the failure
; of the tool"); HotSpot rejects the class as well. No source compiles to this (a cast would be a checkcast, refused at step 1).
; expected/assembler/OrderMergeLen.ir.json pins the FAILURE line.
.class review/OrderMergeLen 52
.method public static merged (I)I
  iload 0
  ifeq L
  iconst_1
  newarray int
  astore 1
  goto M
L:
  iconst_1
  newarray long
  astore 1
M:
  aload 1
  arraylength
  ireturn
.end
