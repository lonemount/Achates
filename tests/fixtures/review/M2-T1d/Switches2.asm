// achates-fixture
// source: promoted:review-M2-T1d
// feature: Switches2
// compilers: assembler
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

; Reviewer fixture (M2-T1d): switches and branches on shapes javac does not write (docs/ir-spec.md L18, L16, 13.1).
; longUnder: a long held under the selector of a tableswitch whose low key is Integer.MIN_VALUE; the arms add, negate and
; square it (dup2 lmul in the default) and the join returns it. maxHigh: a tableswitch whose high key is Integer.MAX_VALUE
; (the keys are low..high one by one; no overflow). emptyLookup: a lookupswitch with no pair (every selector goes to the
; default; `keys` is empty and the only arm is the default's). keyToDefault: a key whose target is the default's block
; (kept by the lifter, left out by 13.1's grouping) between two keys to one arm. sameArms: a conditional branch to the
; next instruction with a value held on the stack: both arms are the next block, and the flush assigns s0 first.
.class review/Switches2 52
.method public static longUnder (JI)J
  lload_0
  iload_2
  tableswitch -2147483648: A B default: D
A:
  ldc 5L
  ladd
  goto J
B:
  lneg
  goto J
D:
  dup2
  lmul
J:
  lreturn
.end
.method public static maxHigh (I)I
  iload_0
  tableswitch 2147483646: A B default: D
A:
  iconst_1
  ireturn
B:
  iconst_2
  ireturn
D:
  iconst_0
  ireturn
.end
.method public static emptyLookup (I)I
  iload_0
  lookupswitch default:D
D:
  bipush 7
  ireturn
.end
.method public static keyToDefault (I)I
  iload_0
  lookupswitch 1:A 2:D 3:A default:D
A:
  iconst_1
  ireturn
D:
  iconst_0
  ireturn
.end
.method public static sameArms (II)I
  iload_0
  iload_1
  ifeq N
N:
  ireturn
.end
