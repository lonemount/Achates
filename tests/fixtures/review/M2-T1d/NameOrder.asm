// achates-fixture
// source: promoted:review-M2-T1d
// feature: NameOrder
// compilers: assembler
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

; Reviewer fixture (M2-T1d): the creation order of stack variables (docs/ir-spec.md 2.5, as M2-T1d worded it: a stack
; variable is needed by the first block whose entry stack has its position and type, or by the flush that first assigns it,
; whichever the walk meets first). The two readings of the M2-T1a text differ exactly when one position holds two types in
; different blocks and the flushes come in the other order than the entries. flushOrder: the flush of block 1 assigns
; position 0 as a long and the flush of block 2 assigns it as an int, while the block that is entered with the int (LI)
; comes before the block entered with the long (LJ): by the walk the long is s0 and the int s0_1; by the entries it would
; be the other way round. twoPositions: the same with two positions, so that the order of the locals list is pinned too.
.class review/NameOrder 52
.method public static flushOrder (I)I
  iload_0
  ifeq L1
  lconst_1
  goto LJ
L1:
  iconst_1
  goto LI
LI:
  iload_0
  iadd
  ireturn
LJ:
  l2i
  ireturn
.end
.method public static twoPositions (IJ)J
  iload_0
  ifeq L1
  lload_1
  goto LJ
L1:
  iload_0
  lload_1
  goto LIJ
LJ:
  lreturn
LIJ:
  l2i
  iadd
  i2l
  lreturn
.end
