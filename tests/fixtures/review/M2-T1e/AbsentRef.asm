// achates-fixture
// source: promoted:review-M2-T1e
// feature: AbsentRef
// compilers: assembler
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: plain(I)I
// method: absentThrough(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// method: absentBoth(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// method: absentToInterface(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// method: absentJoin(I)I
// verdict: REJECT
// reason: UNSUPPORTED_INSN, UNKNOWN_EXTERNAL
// evidence: none
// method: swapAbsent(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// method: dupX1Absent(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// method: dupX2Absent(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// method: absentUnderBranch(I)I
// verdict: REJECT
// reason: UNSUPPORTED_INSN, UNKNOWN_EXTERNAL
// evidence: none
// method: absentInCycle(I)I
// verdict: REJECT
// reason: IRREDUCIBLE_CFG, UNKNOWN_EXTERNAL
// evidence: none
// method: arrayThrough(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// method: arrayJoin(I)I
// verdict: REJECT
// reason: UNSUPPORTED_INSN, UNKNOWN_EXTERNAL
// evidence: none
// method: arrayToCloneable(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// method: arrayOfArrays(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none

; Reviewer fixture (M2-T1e, round 3): references whose class the tool cannot have. L12 says the analysis of step 3 compares
; references by kind and reads no class, so the verdict on a method does not depend on which classes the tool itself can
; load. Every reference here is of a class on no class path at all (`nowhere/Gone`, `nowhere/A`, `nowhere/B`, `nowhere/Thing`:
; no listing declares them, no class path has them) or an array type (`[I`, `[J`, `[[I`), moved by the stack instructions
; that step 1 admits (`swap`, `dup_x1`, `dup_x2`, `pop`) and passed between static callees: to `Object`, to an interface
; (`Runnable`, `Cloneable`), as its own class. The pinned JVM verifies review/AbsentRef without loading any of them (JVMS
; 4.10.1.2: a reference is assignable to `Object` and to an interface without loading; two references of the same name agree
; without loading; the frame of a join of `[I` and `[J` is `Object`). Section 7 gives each caller its reasons: steps 1 to 3
; find nothing in a straight line (`absentThrough`, `absentBoth`, `absentToInterface`, `swapAbsent`, `dupX1Absent`,
; `dupX2Absent`, `arrayThrough`, `arrayToCloneable`, `arrayOfArrays`), the stack-entry row of L15 fires at a block entered with
; a reference (`absentJoin`, `arrayJoin`: the join; `absentUnderBranch`: both successors of the branch), the structurer says
; IRREDUCIBLE_CFG for the two-entry cycle whose block B is kept by its call (`absentInCycle`, the form of L19), and step 4 adds
; UNKNOWN_EXTERNAL at each call (the callee's class is absent, or the callee's signature has no model: `Helper.ints`,
; `Helper.longs`, `Helper.grid`, `Helper.use`, `Helper.clone`, which are in the run and refused for their types). `plain` and
; `Helper.inc` are modeled. On the JVM a refused entry throws NoClassDefFoundError (`nowhere/Gone`) or runs (`Helper`).
.class review/AbsentRef 52
.method public static plain (I)I
  iload_0
  invokestatic review/Helper inc (I)I
  ireturn
.end
.method public static absentThrough (I)I
  iload_0
  invokestatic nowhere/Gone make (I)Lnowhere/Thing;
  invokestatic review/Helper use (Ljava/lang/Object;)V
  iload_0
  ireturn
.end
.method public static absentBoth (I)I
  iload_0
  invokestatic nowhere/Gone make (I)Lnowhere/Thing;
  invokestatic nowhere/Gone use (Ljava/lang/Object;)V
  iload_0
  ireturn
.end
.method public static absentToInterface (I)I
  iload_0
  invokestatic nowhere/Gone make (I)Lnowhere/Thing;
  invokestatic review/Helper run (Ljava/lang/Runnable;)V
  iload_0
  ireturn
.end
.method public static absentJoin (I)I
  iload_0
  ifeq L
  iload_0
  invokestatic nowhere/Gone make (I)Lnowhere/Thing;
  goto J
L:
  iload_0
  ineg
  invokestatic nowhere/Gone make (I)Lnowhere/Thing;
J:
  invokestatic review/Helper use (Ljava/lang/Object;)V
  iload_0
  ireturn
.end
.method public static swapAbsent (I)I
  invokestatic nowhere/Gone a ()Lnowhere/A;
  invokestatic nowhere/Gone b ()Lnowhere/B;
  swap
  invokestatic nowhere/Gone take (Lnowhere/B;Lnowhere/A;)V
  iload_0
  ireturn
.end
.method public static dupX1Absent (I)I
  invokestatic nowhere/Gone a ()Lnowhere/A;
  invokestatic nowhere/Gone b ()Lnowhere/B;
  dup_x1
  invokestatic nowhere/Gone take3 (Lnowhere/B;Lnowhere/A;Lnowhere/B;)V
  iload_0
  ireturn
.end
.method public static dupX2Absent (I)I
  invokestatic nowhere/Gone a ()Lnowhere/A;
  iload_0
  invokestatic nowhere/Gone b ()Lnowhere/B;
  dup_x2
  invokestatic nowhere/Gone take4 (Lnowhere/B;Lnowhere/A;ILnowhere/B;)V
  iload_0
  ireturn
.end
.method public static absentUnderBranch (I)I
  invokestatic nowhere/Gone a ()Lnowhere/A;
  iload_0
  ifeq L
  invokestatic nowhere/Gone useA (Lnowhere/A;)V
  iload_0
  ireturn
L:
  invokestatic nowhere/Gone useA (Lnowhere/A;)V
  iload_0
  ineg
  ireturn
.end
.method public static absentInCycle (I)I
  iload_0
  ifeq B
A:
  iinc 0 -1
  iload_0
  ifle R
B:
  iload_0
  invokestatic nowhere/Gone make (I)Lnowhere/Thing;
  pop
  goto A
R:
  iload_0
  ireturn
.end
.method public static arrayThrough (I)I
  iload_0
  invokestatic review/Helper ints (I)[I
  invokestatic review/Helper use (Ljava/lang/Object;)V
  iload_0
  ireturn
.end
.method public static arrayJoin (I)I
  iload_0
  ifeq L
  iload_0
  invokestatic review/Helper ints (I)[I
  goto J
L:
  iload_0
  invokestatic review/Helper longs (I)[J
J:
  invokestatic review/Helper use (Ljava/lang/Object;)V
  iload_0
  ireturn
.end
.method public static arrayToCloneable (I)I
  iload_0
  invokestatic review/Helper ints (I)[I
  invokestatic review/Helper clone (Ljava/lang/Cloneable;)V
  iload_0
  ireturn
.end
.method public static arrayOfArrays (I)I
  iload_0
  invokestatic review/Helper grid (I)[[I
  invokestatic review/Helper rows ([Ljava/lang/Object;)V
  iload_0
  ireturn
.end
.class review/Helper 52
.method public static inc (I)I
  iload_0
  iconst_1
  iadd
  ireturn
.end
.method public static ints (I)[I
  aconst_null
  areturn
.end
.method public static longs (I)[J
  aconst_null
  areturn
.end
.method public static grid (I)[[I
  aconst_null
  areturn
.end
.method public static use (Ljava/lang/Object;)V
  return
.end
.method public static run (Ljava/lang/Runnable;)V
  return
.end
.method public static clone (Ljava/lang/Cloneable;)V
  return
.end
.method public static rows ([Ljava/lang/Object;)V
  return
.end
