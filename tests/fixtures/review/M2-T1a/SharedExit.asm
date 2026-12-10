// achates-fixture
// source: promoted:review-M2-T1a
// feature: SharedExit
// compilers: assembler
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: twoLoopsOneExit(II)I
// bound: #0 in -5..60, #1 in -5..60
// method: defaultIsCase(I)I
// method: allToDefault(I)I
// method: exitsToTwoLevels(II)I
// bound: #0 in -5..30, #1 in -5..30
// method: loopInSwitchArm(II)I
// bound: #0 in -5..30, #1 in -5..30

; Reviewer fixture (M2-T1a): units and labels of docs/ir-spec.md 13.3 and 13.4 (places 3 and 4 of the author's list).
; twoLoopsOneExit: two loops in a row that both leave to one return block, which has two edges in and the first loop unit
; as its immediate dominator. defaultIsCase: a tableswitch whose key 2 goes to the default's block and whose key 3 goes to
; the block after the switch (left out of the cases, and an empty case body). allToDefault: a tableswitch whose every key
; goes where the default goes: `cases` is empty. exitsToTwoLevels: an inner loop whose exits go to the outer loop's header
; (continue), to a block of the outer loop (break of the inner), and to a block after the outer loop (break of a block
; around the outer loop). loopInSwitchArm: a loop inside a switch arm that breaks to the code after the switch.
.class review/SharedExit 52
.method public static twoLoopsOneExit (II)I
  iconst_0
  istore_2
L1:
  iload_0
  ifle L2
  iinc 0 -1
  iinc 2 1
  iload_2
  bipush 50
  if_icmpgt R
  goto L1
L2:
  iload_1
  ifle R
  iinc 1 -1
  iinc 2 3
  goto L2
R:
  iload_2
  ireturn
.end
.method public static defaultIsCase (I)I
  iconst_0
  istore_1
  iload_0
  tableswitch 1: A D F default: D
A:
  iinc 1 10
  goto F
D:
  iinc 1 100
F:
  iload_1
  ireturn
.end
.method public static allToDefault (I)I
  iload_0
  tableswitch 5: D D default: D
D:
  iload_0
  iconst_1
  iadd
  ireturn
.end
.method public static exitsToTwoLevels (II)I
  iconst_0
  istore_2
O:
  iload_0
  ifle E
  iinc 0 -1
  iload_1
  istore_3
I:
  iload_3
  ifle O
  iinc 3 -1
  iload_3
  iload_0
  if_icmpeq M
  iload_2
  bipush 40
  if_icmpgt E
  iinc 2 1
  goto I
M:
  iinc 2 100
  goto O
E:
  iload_2
  ireturn
.end
.method public static loopInSwitchArm (II)I
  iconst_0
  istore_2
  iload_0
  tableswitch 0: Z W default: D
Z:
  iinc 2 1
  goto F
W:
  iload_1
  ifle F
  iinc 1 -1
  iinc 2 2
  goto W
D:
  iinc 2 -1
F:
  iload_2
  ireturn
.end
