// achates-fixture
// source: promoted:review-M2-T1a
// feature: Threaded
// compilers: assembler
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: irreducibleBeforeThreading(I)I
// bound: #0 in -5..100
// method: trivialCycle(I)I
// bound: #0 in 1..100
// method: branchSame(I)I
// method: gotoChain(I)I
// bound: #0 in -5..100

; Reviewer fixture (M2-T1a): jump threading comes before everything else (docs/ir-spec.md 13.1, 13.2). irreducibleBeforeThreading:
; before threading the cycle T -> X -> C -> T has two entries (T from the goto block, X from the branch), which 13.2 would
; refuse; T and C are trivial, so after threading both arms of the branch go to X and X loops on itself: the method is
; lifted, and the branch whose arms meet at one block is `if c { } else { }` (13.5, rule 1). trivialCycle: a cycle of two
; trivial blocks that an arm reaches: a `loop` with an empty body (the method diverges for x <= 0; the bound keeps the
; differential run on x >= 1). branchSame: `ifeq X; goto X; X:` is a branch with both arms to the next block. gotoChain:
; a continue and a break written as gotos to gotos to gotos.
.class review/Threaded 52
.method public static irreducibleBeforeThreading (I)I
  iload_0
  ifgt X
  goto T
T:
  goto X
X:
  iinc 0 -1
  iload_0
  ifle R
  goto T
R:
  iload_0
  ireturn
.end
.method public static trivialCycle (I)I
  iload_0
  ifle T
  iload_0
  ireturn
T:
  goto U
U:
  goto T
.end
.method public static branchSame (I)I
  iload_0
  ifeq X
  goto X
X:
  iload_0
  iconst_3
  iadd
  ireturn
.end
.method public static gotoChain (I)I
  iconst_0
  istore_1
L:
  iload_0
  ifle E1
  iinc 0 -1
  iload_0
  iconst_2
  irem
  ifne C1
  iinc 1 1
  goto C1
C1:
  goto C2
C2:
  goto L
E1:
  goto E2
E2:
  goto E3
E3:
  iload_1
  ireturn
.end
