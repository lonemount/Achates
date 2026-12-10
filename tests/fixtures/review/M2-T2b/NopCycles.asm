// Reviewer fixture of review/M2-T2b, filed unmarked by the C1-S2-f4 reviewer step (the set's own; no golden of the product)
// method: branchArms(II)I
// bound: #0 in -60..-1
// method: switchKeys(II)I
// bound: #0 in -60..-1
// method: switchKeyAndDefault(II)I
// bound: #0 in -60..-1
// method: gotosFromTwoBlocks(II)I
// bound: #0 in -60..-1
// method: threeOverTwoNops(II)I
// bound: #0 in -60..-1
// method: memberAndIrreducibleElsewhere(II)I
// method: nopsAndAnInstruction(II)I
// method: gotoBeforeNopEntry(II)I
// method: reachedOnceNopsInside(II)I
// bound: #0 in -60..-1
// method: groupInCycleEnteredOnce(II)I
// bound: #0 in -60..-1
// method: groupOutsideCycles(II)I
// method: groupIntoAnotherCycle(II)I
// bound: #0 in -60..-1
// method: startsWithNops(II)I
// bound: #0 in -5..60
// method: startsWithNopsIntoCycle(II)I
// method: nopBetweenBranchAndTarget(II)I
// case: branchArms(II)I member
// case: switchKeys(II)I member
// case: switchKeyAndDefault(II)I member
// case: gotosFromTwoBlocks(II)I member
// case: threeOverTwoNops(II)I member
// case: memberAndIrreducibleElsewhere(II)I member
// case: nopsAndAnInstruction(II)I both
// case: gotoBeforeNopEntry(II)I both
// case: reachedOnceNopsInside(II)I none
// case: groupInCycleEnteredOnce(II)I none
// case: groupOutsideCycles(II)I none
// case: groupIntoAnotherCycle(II)I none
// case: startsWithNops(II)I none
// case: startsWithNopsIntoCycle(II)I none
// case: nopBetweenBranchAndTarget(II)I none

; L21's case (decision "C1-S2-f4"): a cycle of trivial blocks (13.1) that, after threading, the arms from outside it reach at two
; or more of its blocks, the blocks reached starting at labels that only nops separate. With the nops it has two or more entries
; and the method is IRREDUCIBLE_CFG (13.2); without them it has one, an empty loop (3.3), and the method is lifted unless another
; part of it is refused. `// case:` is what the reviewer read from the text for each method (member, both: a cycle of trivial
; blocks with two entries that is refused both ways, none); tools/Cycles.java must read the same from the class with its nops.
; expected/NopCycles.ir.json is the document with the nops, expected/NopCycles.bare.ir.json the one without (tools/Nop.java
; strip, Nop.stripped), each derived by hand from the text (README) and equal to Relift2's.
; Offsets are those of the class with its nops; a guard `iload_0; iflt R` gives the JVM inputs that return (the bounds).
.class review/NopCycles 52

; MinCycle, guarded: B1's two arms reach A (8, a nop) and B (9, goto C); A, B and C are one cycle of trivial blocks.
.method public static branchArms (II)I
  iload_0
  iflt R
  iload_0
  ifeq B
A:
  nop
B:
  goto C
C:
  goto A
R:
  iload_1
  ireturn
.end

; A switch's keys 0 and 1 reach A (28) and B (29); without the nop they are one group, keys [0, 1].
.method public static switchKeys (II)I
  iload_0
  iflt R
  iload_0
  tableswitch 0: A B default: R
A:
  nop
B:
  goto C
C:
  goto A
R:
  iload_1
  ireturn
.end

; Key 0 reaches A (24), the default B (25); without the nop key 0 goes where the default goes and is left out (13.1): no case.
.method public static switchKeyAndDefault (II)I
  iload_0
  iflt R
  iload_0
  tableswitch 0: A default: B
A:
  nop
B:
  goto C
C:
  goto A
R:
  iload_1
  ireturn
.end

; Two blocks with a statement each end with a goto, one to A (20), one to B (21).
.method public static gotosFromTwoBlocks (II)I
  iload_0
  iflt R
  iload_0
  ifeq X
  iinc 1 1
  goto A
X:
  iinc 1 2
  goto B
A:
  nop
B:
  goto C
C:
  goto A
R:
  iload_1
  ireturn
.end

; Three blocks over two nops: keys 0, 1, 2 reach A (32), B (33) and C (34); without the nops one group, keys [0, 1, 2].
.method public static threeOverTwoNops (II)I
  iload_0
  iflt R
  iload_0
  tableswitch 0: A B C default: R
A:
  nop
B:
  nop
C:
  goto D
D:
  goto A
R:
  iload_1
  ireturn
.end

; In the case, and another part irreducible: p0 >= 0 reaches the cycle of MinCycle; p0 < 0 a cycle of X and Y (blocks with a
; statement) entered at both. With the nops IRREDUCIBLE_CFG; without them still IRREDUCIBLE_CFG, at X (the other part).
.method public static memberAndIrreducibleElsewhere (II)I
  iload_0
  iflt Q
  iload_0
  ifeq B
A:
  nop
B:
  goto C
C:
  goto A
Q:
  iload_1
  ifeq Y
X:
  iinc 1 -1
  iload_1
  ifle E
Y:
  iinc 1 -2
  iload_1
  ifgt X
E:
  iload_1
  ireturn
.end

; Reached at A (32, a nop), B (33, goto D) and D (36): A and B only a nop apart, D a goto apart. Two entries without the nop:
; refused both ways (here at A, 32, both ways).
.method public static nopsAndAnInstruction (II)I
  iload_0
  iflt R
  iload_0
  tableswitch 0: A B D default: R
A:
  nop
B:
  goto D
D:
  goto A
R:
  iload_1
  ireturn
.end

; A cycle A (8, goto C), C (15, goto B2), B2 (12, goto A); B (11, a nop) is a group with B2 and threads to it (B2's chain comes
; back to B2). Entered at A and B2: strictly between their first instructions lies only the nop at 11, but A starts with a goto,
; so their labels do not fall on one instruction without the nop: refused both ways (at A, 8, both ways). F3 of the C1-S2-f4
; review: the text's "only nops lie between the first instructions" reads this cycle into the case.
.method public static gotoBeforeNopEntry (II)I
  iload_0
  iflt R
  iload_0
  ifeq B
A:
  goto C
B:
  nop
B2:
  goto A
C:
  goto B2
R:
  iload_1
  ireturn
.end

; A cycle reached at one block only, with nops in it (A's block is nop, nop, nop, goto C: B is no leader): one entry both
; ways, `loop {}` both ways.
.method public static reachedOnceNopsInside (II)I
  iload_0
  iflt R
  iload_0
  ifeq A
A:
  nop
  nop
B:
  nop
  goto C
C:
  nop
  goto A
R:
  iload_1
  ireturn
.end

; A group inside a cycle, entered once: A (7, nop) and B (8, goto C) are labels that only a nop separates, and both are in the
; cycle A, B, C (C goes to A); the arm from outside (G, a goto, threaded) reaches B alone. One entry with the nop and without.
.method public static groupInCycleEnteredOnce (II)I
  iload_0
  iflt R
  goto B
A:
  nop
B:
  goto C
C:
  goto A
R:
  iload_1
  ireturn
.end

; A group of nop-separated labels outside any cycle: A (4) and B (5) thread to C, whose block has a statement.
.method public static groupOutsideCycles (II)I
  iload_0
  ifeq B
A:
  nop
B:
  nop
C:
  iinc 1 3
  iload_1
  ireturn
.end

; A group (A nop, B goto C) whose chain ends in another cycle (C, D) that it does not come back to: the cycle has one entry, C.
.method public static groupIntoAnotherCycle (II)I
  iload_0
  iflt R
  iload_0
  ifeq B
A:
  nop
B:
  goto C
C:
  goto D
D:
  goto C
R:
  iload_1
  ireturn
.end

; Code that starts with nops before a label: block 0 is two nops (trivial, it stays the entry) and H (2) the loop header.
.method public static startsWithNops (II)I
  nop
  nop
H:
  iinc 0 -1
  iload_0
  ifgt H
  iload_0
  ireturn
.end

; Code that starts with a nop before a label that a cycle of trivial blocks comes back to: block 0 (0, nop) is trivial and stays
; the entry; A (1: nop, goto C; B is no leader) and C (5, goto A) are the cycle, entered at A alone; without the nop block 0 is
; A's goto and in the cycle. The method never returns.
.method public static startsWithNopsIntoCycle (II)I
  nop
A:
  nop
B:
  goto C
C:
  goto A
.end

; A nop between a branch and its target: the nop after ifeq is a leader (L14), a trivial block; both arms reach T.
.method public static nopBetweenBranchAndTarget (II)I
  iload_0
  ifeq T
  nop
T:
  iload_1
  ireturn
.end
