// achates-fixture
// source: promoted:review-M2-T1d
// feature: LongThenInt
// compilers: assembler
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

; Reviewer fixture (M2-T1d): one stack position with two types in one method (docs/ir-spec.md L15: one IR local for each
; pair (position, type), as L1 has one for each pair (slot, type)). Position 0 holds the long p0 at the branch (s0, of
; type J) and an int at the join M (s0_1, of type I): the two arms assign s0_1 from s0, one through l2i alone and one
; through l2i and an add that falls into M. The flush of the falling block has the line of nothing (no LineNumberTable).
.class review/LongThenInt 52
.method public static f (JI)I
  lload_0
  iload_2
  ifeq L
  l2i
  goto M
L:
  l2i
  iconst_1
  iadd
M:
  ireturn
.end
