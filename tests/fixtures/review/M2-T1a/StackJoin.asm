// achates-fixture
// source: promoted:review-M2-T1a
// feature: StackJoin
// compilers: assembler
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: swapJoin(II)I
// method: longUnder(JI)J
// method: headerStack(I)I
// bound: #0 in -5..100
// method: cmpReadsStackVar(II)I
// bound: #1 in -5..100
// method: dupJoin(I)I
// method: twoDeep(III)I
// method: permute(II)I

; Reviewer fixture (M2-T1a): the stack at the boundary of a block on shapes no compiler writes (docs/ir-spec.md L15, place
; 1 of the author's list). swapJoin: one arm swaps the two entries, the other does not; the join subtracts. longUnder: a
; long under an int at a join; one arm adds 5, the other squares with dup2. headerStack: a loop whose header is entered
; with a value on the stack (the accumulator lives on the stack across iterations): the back edge flushes into s0, L3
; stores the pending `s0 + x` before `iinc` changes x. cmpReadsStackVar: the terminator's operand reads s0 while the flush
; assigns s0 (the operand is stored to a temporary first). dupJoin: the arms compute different expressions over the same
; held entry. twoDeep: two entries below a branch, read in the other order at the join. permute: dup_x1 and swap before a
; branch, the arms store into the slots the entries read (L3 before the flush).
.class review/StackJoin 52
.method public static swapJoin (II)I
  iload_0
  iload_1
  iload_0
  ifgt N
  swap
  goto J
N:
J:
  isub
  ireturn
.end
.method public static longUnder (JI)J
  lload_0
  iload_2
  ifgt N
  ldc 5L
  ladd
  goto J
N:
  dup2
  lmul
J:
  lreturn
.end
.method public static headerStack (I)I
  iconst_0
L:
  iload_0
  iadd
  iinc 0 -1
  iload_0
  ifgt L
  ireturn
.end
.method public static cmpReadsStackVar (II)I
  iload_0
L1:
  iload_1
  swap
  ifle X
  iinc 1 -1
  goto L1
X:
  ireturn
.end
.method public static dupJoin (I)I
  iload_0
  dup
  ifle L
  iconst_1
  iadd
  goto J
L:
  iconst_2
  isub
J:
  ireturn
.end
.method public static twoDeep (III)I
  iload_0
  iload_1
  iload_2
  ifgt S
  iadd
  goto J
S:
  swap
  isub
J:
  ireturn
.end
.method public static permute (II)I
  iload_0
  iload_1
  dup_x1
  swap
  iload_0
  ifle B
  istore_0
  iadd
  goto J
B:
  istore_1
  isub
  iload_1
  iadd
J:
  ireturn
.end
