// achates-fixture
// source: promoted:review-M2-T2a
// feature: LoopShapes
// compilers: assembler
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: headerBlock0(I)I
// bound: #0 in -5..100
// method: headerIsJoin(I)I
// bound: #0 in -5..100
// method: siblingsShareExit(II)I
// bound: #0 in -5..40, #1 in -5..40
// method: exitsAreReturns(II)I
// bound: #0 in -5..40, #1 in -5..40
// method: nestedSameExit(II)I
// bound: #0 in -5..40, #1 in -5..40
// method: trivialBlock0Loop(I)I
// bound: #0 in -5..100
// method: twoBackEdges(II)I
// bound: #0 in -5..40, #1 in -5..40
// method: guardThenLoop(II)I
// bound: #0 in -5..5, #1 in 5..60
// method: loopThenSameExitAsBranch(II)I
// bound: #0 in -5..40, #1 in -5..40

; Reviewer fixture (M2-T2a): loops and their exits (docs/ir-spec.md 13.2 to 13.4), the shapes the review request asks for.
; headerBlock0: block 0 is a loop header (no Z parameter, no entry block) with one back edge from itself. headerIsJoin:
;   the header is reached by two forward arms (the taken arm of the first branch and the fall-through of the block after
;   it) and one back edge: the loop unit has two edges in, so it is labeled and a `block` closes before it. siblingsShareExit:
;   two loops in a row leave to one block E; the second loop unit has the first as its immediate dominator (labeled) and no
;   labeled child of its own, so its `loop` has no exit entry and its breaks are breaks of the enclosing `block`.
;   exitsAreReturns: a loop whose exits are both returns, with an inner loop whose test is a `continue` of the outer loop and
;   whose other exit is one of the returns. nestedSameExit: an inner loop breaks to the outer loop's exit block.
;   trivialBlock0Loop: block 0 is only `goto L` (javac's `while` layout): it stays the entry and the loop's back edge, written
;   to block 0, threads to L. twoBackEdges: a loop with two back edges, one a `goto` to the header and one the taken arm of
;   a branch, and a `continue` written as a goto to a goto. guardThenLoop: a guard that returns, then a loop whose exit block is
;   a return of its own (the guard's taken arm is a return, so the rest of the method follows the `if`: rule 5); its loop
;   counts p1 down to p0 - 1, so p1 < p0 wraps through 2^32 steps: the bounds keep p1 >= p0 (since M2-T2c).
;   loopThenSameExitAsBranch: the loop's exit block is also the taken arm of a branch before the loop (two edges in).
.class review/LoopShapes 52
.method public static headerBlock0 (I)I
L:
  iinc 0 -1
  iload_0
  ifgt L
  iload_0
  ireturn
.end
.method public static headerIsJoin (I)I
  iload_0
  ifeq H
  iinc 0 5
H:
  iinc 0 -1
  iload_0
  ifgt H
  iload_0
  ireturn
.end
.method public static siblingsShareExit (II)I
L1:
  iload_0
  ifle L2
  iinc 0 -1
  iload_0
  iload_1
  if_icmpeq E
  goto L1
L2:
  iload_1
  ifle E
  iinc 1 -1
  iload_1
  iconst_5
  if_icmpeq E
  goto L2
E:
  iload_0
  iload_1
  iadd
  ireturn
.end
.method public static exitsAreReturns (II)I
OUT:
  iinc 0 -1
  iload_0
  ifle RET1
IN:
  iinc 1 -1
  iload_1
  ifle OUT
  iload_1
  iload_0
  if_icmpeq RET2
  goto IN
RET1:
  iload_0
  ireturn
RET2:
  iload_1
  ireturn
.end
.method public static nestedSameExit (II)I
OUT:
  iload_0
  ifle E
  iinc 0 -1
IN:
  iload_1
  ifle OUT
  iinc 1 -1
  iload_1
  iload_0
  if_icmpeq E
  goto IN
E:
  iload_0
  iload_1
  iadd
  ireturn
.end
.method public static trivialBlock0Loop (I)I
  goto L
B:
  iinc 0 -1
L:
  iload_0
  ifgt B
  iload_0
  ireturn
.end
.method public static twoBackEdges (II)I
L:
  iload_0
  ifle E
  iinc 0 -1
  iload_0
  iconst_2
  irem
  ifeq L
  iinc 1 1
  iload_1
  iconst_4
  irem
  ifne C
  iinc 1 100
C:
  goto C2
C2:
  goto L
E:
  iload_1
  ireturn
.end
.method public static guardThenLoop (II)I
OUT:
  iload_0
  ifle E
  iinc 0 -1
IN:
  iinc 1 -1
  iload_1
  iload_0
  if_icmpne IN
  iload_1
  ireturn
E:
  iload_0
  ireturn
.end
.method public static loopThenSameExitAsBranch (II)I
  iload_1
  ifeq E
L:
  iload_0
  ifle E
  iinc 0 -1
  iinc 1 1
  goto L
E:
  iload_0
  iload_1
  iadd
  ireturn
.end
