// achates-fixture
// source: promoted:review-M2-T1d
// feature: Edges
// compilers: assembler
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: deepOperand(I)I
// bound: #0 in -5..100
// method: deepEntry(I)I
// bound: #0 in -5..100
// method: selfBranch(I)I
// bound: #0 in 1..100

; Reviewer fixture (M2-T1d): the edges of L13, L15 and L14 together. deepOperand: the operand of an ifeq is 63 ineg over
; s0 (depth 64) and the entry below it is the same tree: L13 stores the operand first (t1), then the flush assigns the
; deep tree as it stands to s1 (depth 64 is allowed in an assign), and the branch compares t1 with 0; the fall arm drops
; s0 and loops with the tree in s0. deepEntry: the deep tree is the entry at position 0 under a dup'd s0 that the left
; operand of an if_icmpeq reads: the entry above (t1) and the operand (t2) are stored before s0 := the deep tree, bottom to
; top and then the operands. selfBranch: a conditional branch whose taken arm is its own block, entered with a value on
; the stack (a loop of one block; p0 = 0 never ends on the JVM or in the model, so the bound keeps it out of the
; differential since M2-T2c, and the judge's model runs first and skips it). spin: a goto to itself at offset 0 with no
; return and no statement: one block, goto 0, the structurer's empty loop (3.3); it ends on no input and has no parameter,
; so it is no judged part since M2-T2c (the block form is still checked by tools/Blocks.java, which reads every method).
.class review/Edges 52
.method public static deepOperand (I)I
  iload_0
L:
  dup
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  dup
  ifeq X
  swap
  pop
  iinc 0 -1
  iload_0
  ifgt L
  iload_0
X:
  ireturn
.end
.method public static deepEntry (I)I
  iload_0
L:
  dup
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  swap
  dup
  iload_0
  if_icmpeq X
  pop
  iinc 0 -1
  iload_0
  ifgt L
  iload_0
X:
  ireturn
.end
.method public static selfBranch (I)I
  iload_0
L:
  dup
  ifeq L
  ireturn
.end
.method public static spin ()I
L:
  goto L
.end
