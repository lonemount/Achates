// achates-fixture
// source: promoted:review-M2-T1a
// feature: Refusals
// compilers: assembler
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: afterReturnTarget(I)I
// method: innerIrreducible(I)I
// verdict: REJECT
// reason: IRREDUCIBLE_CFG
// evidence: none
// method: lowestBlock(I)I
// verdict: REJECT
// reason: IRREDUCIBLE_CFG
// evidence: none
// method: deadAfterGoto(I)I
// verdict: REJECT
// reason: UNSUPPORTED_INSN:iload
// evidence: none
// method: deadNotReported(I)I
// milestone: M4
// verdict: REJECT
// reason: UNSUPPORTED_INSN:iload
// evidence: none
// method: deadSwitchArm(I)I
// verdict: REJECT
// reason: UNSUPPORTED_INSN:iconst_m1
// evidence: none

; Reviewer fixture (M2-T1a): the refusal rows of docs/ir-spec.md section 7 on assembled control flow (place 8 of the
; author's list). The class is version 49 so that the assembler computes no frames (docs/fixture-format.md section 7) and
; the dead code stays as written (ASM's frame computation would turn it into nop and athrow). afterReturnTarget: the code
; after a return is the target of a jump, so it is not dead: lifted. innerIrreducible: a reducible outer loop (header L)
; around a cycle A/B with two entries (L enters at A by falling through and at B by the jump): IRREDUCIBLE_CFG at the lowest
; of the two (A, offset 4). lowestBlock: two retreating edges that are not back edges, from R to Q and from R to P; the
; reason names the lowest-numbered block, P (offset 4). deadAfterGoto: an instruction after a goto that nothing reaches:
; UNSUPPORTED_INSN:iload at it (step 2). deadNotReported: until M4 the scan found athrow (step 1; aconst_null is translated since M3-T1c, L22), so the
; unreachable code after it was no reason of its own; from M4 an athrow of a null entry is a type row of step 3 (L35), the scan finds nothing,
; and step 2 reports the dead iload at 8 (the type rows are not asked after step 2: section 7, step 3). deadSwitchArm: a lookupswitch
; whose keys all go to the default, and a dead `iconst_m1` after the return (the mnemonic is ASM's name of that opcode).
.class review/Refusals 49
.method public static afterReturnTarget (I)I
  iload_0
  ifle B
  iload_0
  ireturn
B:
  iload_0
  ineg
  ireturn
.end
.method public static innerIrreducible (I)I
L:
  iload_0
  ifgt B
A:
  iinc 0 -1
  iload_0
  bipush 10
  if_icmplt B
  iload_0
  ireturn
B:
  iinc 0 -2
  iload_0
  bipush 20
  if_icmplt A
  iload_0
  ifgt L
  iload_0
  ireturn
.end
.method public static lowestBlock (I)I
  iload_0
  ifgt R
P:
  iinc 0 1
  iload_0
  bipush 10
  if_icmplt Q
  iload_0
  ireturn
Q:
  iinc 0 2
  iload_0
  bipush 20
  if_icmplt R
  iload_0
  ireturn
R:
  iinc 0 3
  iload_0
  bipush 30
  if_icmplt Q
  iload_0
  bipush 40
  if_icmplt P
  iload_0
  ireturn
.end
.method public static deadAfterGoto (I)I
  iload_0
  goto R
  iload_0
  iadd
R:
  ireturn
.end
.method public static deadNotReported (I)I
  iload_0
  ifle T
  iload_0
  ireturn
T:
  aconst_null
  athrow
  iload_0
  ireturn
.end
.method public static deadSwitchArm (I)I
  iload_0
  lookupswitch 1:D 2:D default:D
D:
  iload_0
  ireturn
  iconst_m1
  ireturn
.end
