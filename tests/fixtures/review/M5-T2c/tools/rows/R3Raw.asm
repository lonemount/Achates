; Round 4 of M5-T2c, by class: the structurer's refusal (step 3, IRREDUCIBLE_CFG, 13.2). Steps 1 and 2 let irreducible through, so it
; has step 3's analysis, E2 3 reads it, and the arraycopy of its two int[] parameters links: the record is IRREDUCIBLE_CFG alone. The
; loop LA -> LB -> LA is entered at LA (ifeq falls through) and at LB (ifeq jumps), as tests/fixtures/java/spec/UnsupIrreducible.asm.
; Version 52: the assembler computes the frames, and the method verifies. Not a fixture: run.sh assembles it (tools/Resources2c.java
; --asm) and pins the record (expected/rows.txt).
.class review/rows/R3Raw 52
.method public static irreducible ([I[II)I
  aload_0
  iconst_0
  aload_1
  iconst_0
  iconst_1
  invokestatic java/lang/System arraycopy (Ljava/lang/Object;ILjava/lang/Object;II)V
  iload_2
  ifeq LB
LA:
  iinc 2 1
  iload_2
  bipush 100
  if_icmpge LEND
LB:
  iinc 2 2
  iload_2
  bipush 100
  if_icmpge LEND
  goto LA
LEND:
  iload_2
  ireturn
.end
