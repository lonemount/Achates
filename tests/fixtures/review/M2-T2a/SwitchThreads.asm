// achates-fixture
// source: promoted:review-M2-T2a
// feature: SwitchThreads
// compilers: assembler
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: casesToDefault(I)I
// method: defaultTrivial(I)I
// method: chains(I)I
// method: allThreadToDefault(I)I
// method: defaultThreadsToCase(I)I
// method: lookupMerges(I)I
// method: switchInLoop(II)I
// bound: #0 in -5..40, #1 in -50..50
// method: switchBackEdge(I)I
// bound: #0 in 1..60
// method: twoKeysOneTrivial(I)I

; Reviewer fixture (M2-T2a): the switch is grouped after jump threading (docs/ir-spec.md 13.1, the sentence M2-T2a added).
; casesToDefault: keys 1 and 3 are blocks that only `goto END`, and END is the default's block: both keys are left out
;   (cases [0] and [2] remain, the default arm is empty since END follows the block). defaultTrivial: the default's block
;   is itself trivial (`goto END`), and key 1 goes to it: the default threads to END and key 1 is left out. chains: each
;   key's arm is a chain of one or two trivial blocks; keys 0 and 2 end in one block (one case with two keys), key 1 and
;   key 3 in others, the default's chain in a fourth. allThreadToDefault: every key threads to where the default threads:
;   `cases` is empty and the code of the join is inside `default`, since the join has one arm in. defaultThreadsToCase:
;   the default threads to the block of key 0, so key 0 is left out and the arm's code is the default's. lookupMerges:
;   lookupswitch with MIN and MAX: MIN threads to the block of -5 (one case with keys [MIN, -5]), 7 threads to the default's
;   block (left out), MAX threads to its own block. switchInLoop: in a loop, key 0 and the default are `continue`s written
;   as a goto to a goto to the header (key 0 is left out: it threads where the default threads), key 1 falls into key 2's
;   block (two arms in: a `block` with breaks), key 2 breaks through a goto to a goto. switchBackEdge: the only back edge
;   of the loop is the default arm of a switch; the two keys leave the loop. twoKeysOneTrivial: two keys to one block,
;   one directly and one through a trivial block: one case with two keys.
.class review/SwitchThreads 52
.method public static casesToDefault (I)I
  iload_0
  tableswitch 0: A K1 B K3 default: END
K1:
  goto END
K3:
  goto END
A:
  iinc 0 10
  goto END
B:
  iinc 0 20
  goto END
END:
  iload_0
  ireturn
.end
.method public static defaultTrivial (I)I
  iload_0
  tableswitch 0: A D B default: D
D:
  goto END
A:
  iinc 0 10
  goto END
B:
  iinc 0 20
END:
  iload_0
  ireturn
.end
.method public static chains (I)I
  iload_0
  tableswitch 0: T1 T3 T4 T6 default: T8
T1:
  goto T2
T2:
  goto A
T3:
  goto B
T4:
  goto T5
T5:
  goto A
T6:
  goto C
T8:
  goto T9
T9:
  goto D
A:
  iinc 0 1
  goto END
B:
  iinc 0 2
  goto END
C:
  iinc 0 3
  goto END
D:
  iinc 0 4
END:
  iload_0
  ireturn
.end
.method public static allThreadToDefault (I)I
  iload_0
  tableswitch 0: T0 T1 T2 default: T3
T0:
  goto END
T1:
  goto T0
T2:
  goto END
T3:
  goto T2
END:
  iload_0
  iconst_1
  iadd
  ireturn
.end
.method public static defaultThreadsToCase (I)I
  iload_0
  tableswitch 0: A B default: T
T:
  goto A
A:
  iinc 0 1
  goto END
B:
  iinc 0 2
END:
  iload_0
  ireturn
.end
.method public static lookupMerges (I)I
  iload_0
  lookupswitch -2147483648:T1 -5:A 7:T2 2147483647:T3 default:D
T1:
  goto A
T2:
  goto D
T3:
  goto B
A:
  iinc 0 1
  goto END
B:
  iinc 0 2
  goto END
D:
  iinc 0 3
END:
  iload_0
  ireturn
.end
.method public static switchInLoop (II)I
L:
  iload_0
  ifle EXIT
  iinc 0 -1
  iload_0
  iconst_3
  irem
  tableswitch 0: C0 C1 C2 default: DEF
C0:
  goto CONT
C1:
  iinc 1 1
  goto C2
C2:
  iinc 1 10
  goto BRK
DEF:
  goto CONT
CONT:
  goto L
BRK:
  goto EXIT
EXIT:
  iload_1
  ireturn
.end
.method public static switchBackEdge (I)I
L:
  iinc 0 -1
  iload_0
  tableswitch 0: Z ONE default: L
Z:
  iconst_0
  ireturn
ONE:
  iconst_1
  ireturn
.end
.method public static twoKeysOneTrivial (I)I
  iload_0
  tableswitch 0: A T B default: END
T:
  goto A
A:
  iinc 0 1
  goto END
B:
  iinc 0 2
END:
  iload_0
  ireturn
.end
