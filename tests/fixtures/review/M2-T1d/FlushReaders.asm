// achates-fixture
// source: promoted:review-M2-T1d
// feature: FlushReaders
// compilers: assembler
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: twoRead(II)I
// method: cmpBothRead(I)I
// bound: #0 in -100000..100000
// method: selectorReads(I)I
// bound: #0 in -5..100

; Reviewer fixture (M2-T1d): the flush of L15 where the entries and the terminator's operands read the stack variables it
; assigns (Translator.flush and its readers index, place 1 of the request). twoRead: block A is entered with [s0, s1];
; `dup2 iadd dup_x2` leaves [s0+s1, s0, s1, s0+s1]: position 3 reads both s0 and s1, so it is stored once (at s0) and
; the re-test at s1 must find that it no longer reads s1; position 1 (load s0) is stored before s0 changes; position 2
; (load s1) before s1 changes; the stores come bottom to top. The block before A swaps, so A is a join of two orders.
; cmpBothRead: both operands of an if_icmplt read s0 while the flush assigns s0 := s0 + 1; each is stored to a temporary,
; the left one first, and the branch compares the temporaries. selectorReads: a tableswitch whose selector reads s0 while
; the flush assigns s0; the selector is stored first. The loops end: p0 is decremented at every back edge, and each
; method's bound keeps the count small (cmpBothRead's compare s0 < s0 + p0 is taken at once for 0 < p0 <= 2^30 and
; never for p0 <= 0; above 2^30 the sum wraps and the loop counts p0 down, which the bound leaves out since M2-T2c).
.class review/FlushReaders 52
.method public static twoRead (II)I
  iload_0
  iload_1
  iload_0
  ifeq A
  swap
A:
  dup2
  iadd
  dup_x2
  goto J
J:
  isub
  isub
  isub
  ireturn
.end
.method public static cmpBothRead (I)I
  iload_0
L:
  dup
  iconst_1
  iadd
  swap
  dup
  iload_0
  iadd
  if_icmplt X
  iinc 0 -1
  iload_0
  ifgt L
X:
  ireturn
.end
.method public static selectorReads (I)I
  iload_0
L:
  dup
  iconst_1
  iadd
  swap
  tableswitch 0: A B default: D
A:
  iconst_2
  iadd
  ireturn
B:
  ireturn
D:
  iinc 0 -1
  iload_0
  ifgt L
  ireturn
.end
