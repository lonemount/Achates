// achates-fixture
// source: promoted:review-M2-T1a
// feature: Pop2AfterIntCall
// compilers: assembler
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

; Reviewer fixture (M2-T1a): L19's statement form. "If the instruction after the call, in the same block, is `pop` (the
; descriptor returns I or Z) or `pop2` (it returns J), the result is dropped". The parentheses are conditions: a `pop2`
; after a call that returns an int drops the result and the entry below it, so it is L2's pop2 and the call keeps its
; temporary (f: `t1 := g(x)`, then both entries are dropped). popAfterLong: `pop2` after a long call is the statement form.
; popNotNext: the pop is not the next instruction of the block (a load comes first), so the call keeps its temporary and
; the two pops are L2's. jumpTarget: the pop after the call is a jump target, so it starts a block of its own (L14) and
; the call keeps its temporary, which the join reads through s0.
.class review/Pop2AfterIntCall 52
.method public static g (I)I
  iload_0
  iconst_1
  iadd
  ireturn
.end
.method public static lg (J)J
  lload_0
  ldc 3L
  lmul
  lreturn
.end
.method public static f (I)I
  iload_0
  iload_0
  invokestatic review/Pop2AfterIntCall g (I)I
  pop2
  iload_0
  ireturn
.end
.method public static popAfterLong (J)I
  lload_0
  invokestatic review/Pop2AfterIntCall lg (J)J
  pop2
  lload_0
  l2i
  ireturn
.end
.method public static popNotNext (I)I
  iload_0
  invokestatic review/Pop2AfterIntCall g (I)I
  iload_0
  pop
  pop
  iload_0
  ireturn
.end
.method public static jumpTarget (I)I
  iload_0
  invokestatic review/Pop2AfterIntCall g (I)I
  iload_0
  ifle P
  iinc 0 5
P:
  pop
  iload_0
  ireturn
.end
