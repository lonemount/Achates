; Reviewer program (M3-T1c, item 2 of the request: the order of the checks, L12). No fixture marker: HotSpot rejects the class, for
; wrongLoad (an iaload on a long[]; the analysis passes, since it compares no assignability, and no row fires), so wrongLoad is a
; failure of the tool, and the document fails with it (expected/assembler/OrderRows.ir.json pins the FAILURE line). merged, on the
; same class, is refused by a type row before the verifier is asked: its slot holds [I on one path and [J on the other, the merge is
; another reference (java/lang/Object), and the aload of it is UNSUPPORTED_INSN:aload; OrderRowsOnly.asm shows that record.
.class review/OrderRows 52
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
  ifnull N
  iconst_1
  ireturn
N:
  iconst_0
  ireturn
.end
.method public static wrongLoad ([JI)I
  aload 0
  iload 1
  iaload
  ireturn
.end
