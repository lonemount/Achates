// Reviewer listing of the M2-T2a set (M4-R1), judged by run.sh through tools/Structure.java and not by the product's pipeline:
// it carries no marker, so it has no golden (the reviewer's allowlist has no tests/fixtures/expected/, and the M3-D2spike set
// fails a marked review fixture without one). The header below is the one docs/fixture-format.md asks for, ready for the day a
// person promotes it (the marker as line 1, then `achates fixtures golden --update` and `achates evidence --all --update`); the
// driver reads its `method:` and `bound:` lines. See the README.
// source: promoted:review-M2-T2a
// feature: IrreducibleCallee
// compilers: assembler
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: twice(I)I
// method: flag(Z)I
// method: nothing()V
// method: callsTwiceInLoop(II)I
// bound: #1 in -4..24
// method: cycle(I)I
// verdict: REJECT
// reason: IRREDUCIBLE_CFG
// evidence: none
// method: callsCycle(II)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:review.IrreducibleCallee#cycle(I)I
// evidence: none
// method: callsCaller(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:review.IrreducibleCallee#callsCycle(II)I
// evidence: none
// method: cycleCallsTwice(I)I
// verdict: REJECT
// reason: IRREDUCIBLE_CFG
// evidence: none
// method: cycleCallsCycle(I)I
// verdict: REJECT
// reason: IRREDUCIBLE_CFG, UNKNOWN_EXTERNAL:review.IrreducibleCallee#cycle(I)I
// evidence: none
// method: boolArg(I)I
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: callsAbs(I)I
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// bound: #0 in -4..24
// method: voidInLoop(I)I
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// bound: #0 in -4..24

; Reviewer fixture (M4-R1, filed in the M2-T2a set): the structurer's verdict is part of S0 (docs/ir-spec.md 7.1, last paragraph;
; section 7, steps 3 and 4), as `Lifter.liftDocument` applies it and `achates extract` writes it. Until M4-R1 this set's driver
; gave `Structurer.structure(List)` the block forms of a class and would have stopped here: the lifter translates callsCycle, the
; structurer refuses its callee, and the document fails V-CALL-2.
; cycle: a cycle A/B entered at A (falling through) and at B (the jump): IRREDUCIBLE_CFG at A (offset 4). twice, flag, nothing:
; callees with a body (flag has a Z parameter, nothing returns void: lifted, but no call node may name them, L19 and V-CALL-1).
; callsCycle: a reducible loop that calls cycle, so it is not in M*: UNKNOWN_EXTERNAL at the call and nothing else (the structurer
; gave it a body). callsCaller: calls callsCycle, out of M* one step further. cycleCallsTwice: irreducible itself, and its callee
; twice is in M*: IRREDUCIBLE_CFG alone, no UNKNOWN_EXTERNAL (the call is satisfied). cycleCallsCycle: both reasons, the offset
; of each. callsTwiceInLoop: calls in a loop and in a switch, every one a call node, run against the JVM with the callee in the
; model (its loop counts p1 down: bound). boolArg: an invokestatic whose descriptor has a Z parameter is UNSUPPORTED_INSN:invokestatic
; (step 1) and nothing else (L19, "What is refused": no UNKNOWN_EXTERNAL for the Z parameter, the callee flag is in M*): the case
; the driver left out until M4-R1, now judged. callsAbs: a callee not on the class path, in a loop. voidInLoop: a reducible loop
; that calls a ()V method of this class, which cannot have a model: the structurer is asked about the form of L19, and the record
; is UNKNOWN_EXTERNAL alone. The listing is version 52 (frames computed) and verifies: four parts would be ACCEPT.
; From M4 (M4-T2a reviewer step) L19 takes a Z parameter where the argument is in range (3.2.3: boolArg's stack variable holds the
; constants 1 and 0) and a V callee: boolArg and voidInLoop are modeled (six parts would be ACCEPT; voidInLoop's loop counts p0 down:
; bound), and the driver's second reading leaves them to the M4 readers (M2-T1a/tools/M4Scope).
; From M5 (M5-T2c, E2 of docs/ir-spec.md 7.2) Math.abs(I)I is an admitted JDK row and callsAbs's call links: callsAbs is lifted, and
; the driver's second reading (Relift2 with E2's scalar rows, Spec2's model of Math.abs) judges it (the M5-T2c reviewer step).
.class review/IrreducibleCallee 52
.method public static cycle (I)I
  iload_0
  ifeq B
A:
  iinc 0 -1
  iload_0
  ifle R
B:
  iinc 0 -1
  iload_0
  ifgt A
R:
  iload_0
  ireturn
.end
.method public static twice (I)I
  iload_0
  iconst_2
  imul
  ireturn
.end
.method public static flag (Z)I
  iload_0
  ifeq F
  iconst_1
  ireturn
F:
  iconst_0
  ireturn
.end
.method public static nothing ()V
  return
.end
.method public static callsCycle (II)I
L:
  iload_1
  ifle R
  iload_0
  invokestatic review/IrreducibleCallee cycle (I)I
  istore_0
  iinc 1 -1
  goto L
R:
  iload_0
  ireturn
.end
.method public static callsCaller (I)I
  iload_0
  iconst_3
  invokestatic review/IrreducibleCallee callsCycle (II)I
  ireturn
.end
.method public static cycleCallsTwice (I)I
  iload_0
  ifeq B
A:
  iload_0
  invokestatic review/IrreducibleCallee twice (I)I
  istore_0
  iload_0
  ifle R
B:
  iinc 0 -1
  iload_0
  ifgt A
R:
  iload_0
  ireturn
.end
.method public static cycleCallsCycle (I)I
  iload_0
  ifeq B
A:
  iload_0
  invokestatic review/IrreducibleCallee cycle (I)I
  istore_0
  iload_0
  ifle R
B:
  iinc 0 -1
  iload_0
  ifgt A
R:
  iload_0
  ireturn
.end
.method public static callsTwiceInLoop (II)I
L:
  iload_1
  ifle R
  iload_1
  iconst_3
  irem
  tableswitch 0: Z0 Z1 default: D
Z0:
  iload_0
  invokestatic review/IrreducibleCallee twice (I)I
  istore_0
  goto N
Z1:
  iload_0
  invokestatic review/IrreducibleCallee twice (I)I
  iload_0
  iadd
  istore_0
  goto N
D:
  iinc 0 1
N:
  iinc 1 -1
  goto L
R:
  iload_0
  ireturn
.end
.method public static boolArg (I)I
  iload_0
  ifle F
  iconst_1
  goto C
F:
  iconst_0
C:
  invokestatic review/IrreducibleCallee flag (Z)I
  ireturn
.end
.method public static callsAbs (I)I
L:
  iload_0
  ifle R
  iload_0
  invokestatic java/lang/Math abs (I)I
  iconst_2
  isub
  istore_0
  goto L
R:
  iload_0
  ireturn
.end
.method public static voidInLoop (I)I
L:
  iload_0
  ifle R
  invokestatic review/IrreducibleCallee nothing ()V
  iinc 0 -1
  goto L
R:
  iload_0
  ireturn
.end
