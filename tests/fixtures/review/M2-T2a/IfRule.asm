// achates-fixture
// source: promoted:review-M2-T2a
// feature: IfRule
// compilers: assembler
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: nestedSizeTie(II)I
// method: nestedSizeWins(II)I
// method: bothArmsToLabeled(II)I
// method: takenIsHeader(I)I
// bound: #0 in -5..100
// method: armsMeetInsideLoop(II)I
// bound: #0 in -5..40, #1 in -5..40
// method: exitBothArmsToJoin(II)I
// bound: #0 in -5..40, #1 in -5..40
// method: bothArmsBreak(II)I

; Reviewer fixture (M2-T2a): the rule of docs/ir-spec.md 13.5, where the *size* of an array counts the statements it holds.
; nestedSizeTie: the taken arm is three plain statements (size 3); the fall arm is an `if` holding one return, and a return
;   (two statements in the array, size 3): the sizes tie, so the taken arm stays inside (rule 4, "A is not larger"). A
;   reading that counts only the statements of the array (2 against 3) would put the fall arm inside under the negated
;   condition. nestedSizeWins: the fall arm is two `if`s each holding a return, and a return (three in the array, size 5);
;   the taken arm is four plain statements (size 4): the taken arm stays inside; counting the array alone (3 against 4)
;   would keep the fall arm. bothArmsToLabeled: a branch whose two arms go to one block that is also reached from before
;   the branch (the block has three edges in, and is the one the code goes on to): both arms are empty, rule 1 writes
;   `if c { } else { }`, and no `block` is written since no `break` reaches it. exitBothArmsToJoin: after a loop's body, a block
;   whose two arms go to the join after the loop: that block cannot reach the back edge, so it is outside the loop (13.2),
;   a labeled child of the loop unit, and its branch is rule 1 again (both arms are the block that follows). bothArmsBreak:
;   a switch block with two labeled children, the join C1 (three edges in) and X (two edges in: the arm of key 1 and the
;   default's block D, which goes on to X); the code of the switch is written with X as what follows (the inner `block`,
;   which no `break` reaches, is not written), so the branch of key 0's block, whose two arms go to C1, is two `break`s of
;   the outer `block`: rule 4 ties (size 1 each), the taken `break` stays inside the `if` and the other follows it. takenIsHeader: the taken arm is the loop's header (the end of the body) and the fall arm leaves:
;   rule 2, the condition negated. armsMeetInsideLoop: inside a loop, the two arms of a branch meet at a block of the loop
;   (a join that is not the header): a `block` inside the loop body, with the taken arm's code falling to it.
.class review/IfRule 52
.method public static nestedSizeTie (II)I
  iload_0
  ifeq ELSE
  iload_1
  ifeq R2
  iconst_1
  ireturn
R2:
  iconst_2
  ireturn
ELSE:
  iconst_1
  istore_0
  iconst_2
  istore_1
  iload_0
  iload_1
  iadd
  ireturn
.end
.method public static nestedSizeWins (II)I
  iload_0
  ifeq ELSE
  iload_1
  ifeq R2
  iload_1
  iconst_1
  if_icmpeq R3
  iconst_4
  ireturn
R2:
  iconst_2
  ireturn
R3:
  iconst_3
  ireturn
ELSE:
  iconst_1
  istore_0
  iconst_2
  istore_1
  iinc 1 3
  iload_0
  iload_1
  iadd
  ireturn
.end
.method public static bothArmsToLabeled (II)I
  iload_0
  ifeq J
  iinc 1 1
  iload_1
  ifeq J
  goto J
J:
  iload_0
  iload_1
  iadd
  ireturn
.end
.method public static takenIsHeader (I)I
L:
  iinc 0 -1
  iload_0
  ifgt L
  iload_0
  ireturn
.end
.method public static armsMeetInsideLoop (II)I
L:
  iload_0
  ifle E
  iinc 0 -1
  iload_0
  iconst_2
  irem
  ifeq J
  iinc 1 1
  goto J
J:
  iinc 1 2
  goto L
E:
  iload_1
  ireturn
.end
.method public static exitBothArmsToJoin (II)I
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
  ifeq E
  goto E
E:
  iload_0
  iload_1
  iadd
  ireturn
.end
.method public static bothArmsBreak (II)I
  iload_0
  tableswitch 0: U X default: D
U:
  iload_1
  ifeq C1
  goto C1
X:
  iinc 1 5
  goto C1
D:
  iinc 1 7
  goto X
C1:
  iload_0
  iload_1
  iadd
  ireturn
.end
