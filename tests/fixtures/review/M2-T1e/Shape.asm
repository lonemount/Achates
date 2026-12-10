// achates-fixture
// source: promoted:review-M2-T1e
// feature: Shape
// compilers: assembler
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: emptyBlockThreads(I)I
// bound: #0 in -100..1000
// method: voidKeepsBlock(I)I
// milestone: M4
// verdict: REJECT
// reason: IRREDUCIBLE_CFG
// evidence: none
// method: doubleDropped(I)I
// verdict: REJECT
// reason: IRREDUCIBLE_CFG, UNKNOWN_EXTERNAL
// evidence: none
// method: doubleHeld(I)I
// verdict: REJECT
// reason: IRREDUCIBLE_CFG, UNKNOWN_EXTERNAL
// evidence: none
// method: doubleArg(I)I
// verdict: REJECT
// reason: IRREDUCIBLE_CFG, UNKNOWN_EXTERNAL
// evidence: none
// method: refDropped(I)I
// milestone: M4
// verdict: REJECT
// reason: IRREDUCIBLE_CFG
// evidence: none
// method: floatToFloat(I)I
// verdict: REJECT
// reason: IRREDUCIBLE_CFG, UNKNOWN_EXTERNAL
// evidence: none
// method: narrowResult(I)I
// milestone: M4
// verdict: REJECT
// reason: IRREDUCIBLE_CFG
// evidence: none
// method: dup2x2OverRefs(I)I
// verdict: REJECT
// reason: IRREDUCIBLE_CFG, UNKNOWN_EXTERNAL
// evidence: none
// method: callBeforeCycle(I)I
// milestone: M4
// verdict: REJECT
// reason: IRREDUCIBLE_CFG
// evidence: none
// method: twoVoidCalls(I)I
// milestone: M4
// verdict: REJECT
// reason: IRREDUCIBLE_CFG
// evidence: none
// method: boolParamCaller(ZI)I
// milestone: M4
// verdict: REJECT
// reason: IRREDUCIBLE_CFG
// evidence: none
// method: iincKeepsBlock(I)I
// verdict: REJECT
// reason: IRREDUCIBLE_CFG
// evidence: none
// method: intKeepsBlock(I)I
// verdict: REJECT
// reason: IRREDUCIBLE_CFG
// evidence: none
// method: refAcrossBlocks(I)I
// milestone: M4
// verdict: REJECT
// reason: IRREDUCIBLE_CFG
// evidence: none
// method: reducibleVoid(I)I
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// bound: #0 in -100..1000

; Reviewer fixture (M2-T1e, round 2): the form that section 7 step 3 asks the structurer about for a caller that is not
; translated (L19 "What is refused": each call given the stack effect of its descriptor, one statement per call), and what
; is taken from the answer. Every method but the last three has the same graph: the first block falls through to A and
; jumps to B, and A and B form a cycle (two entries: 13.2 refuses it), with B a block that would be trivial without its
; call. `emptyBlockThreads` has that B empty: threading (13.1) drops it and the graph is reducible, so the method is
; modeled (A counts p0 down to 0, so its bound keeps p0 small since M2-T2c). `iincKeepsBlock` (an `iinc` in B) and `intKeepsBlock` (a call with a model, its result dropped) are translated
; and refused with IRREDUCIBLE_CFG at A (offset 4). The others are not translated and must give the same IRREDUCIBLE_CFG at
; 4 beside UNKNOWN_EXTERNAL for each call: the call's statement keeps B, whatever the callee's signature: void
; (`voidKeepsBlock`, `twoVoidCalls`), a double dropped by pop2 (the statement `call`, `doubleDropped`), a double held under
; dup2 and dropped twice (`doubleHeld`), a double as an argument (`doubleArg`), a reference dropped by pop (`refDropped`), a
; float passed on (`floatToFloat`), a char result in arithmetic (`narrowResult`), dup2_x2 of a double over two references
; (`dup2x2OverRefs`). `callBeforeCycle` has its call in the first block, so UNKNOWN_EXTERNAL at 0 comes before
; IRREDUCIBLE_CFG at 7 (V-RSN-2, by offset). `boolParamCaller` has L7's entry block before block 0. `refAcrossBlocks` holds
; a reference on the stack into two blocks: in M2 the stack-entry row of L15 fired (UNSUPPORTED_INSN at each such block) and the
; structurer was not asked; since M3-T1c the entry is an array (`[I`, L22), the row does not fire, and the shape of L19 is asked:
; IRREDUCIBLE_CFG at 4 beside the UNKNOWN_EXTERNAL of `r()[I` (as its sibling `refDropped` has since M2). `reducibleVoid` is a plain
; loop with a void call: the structurer is asked and finds nothing, UNKNOWN_EXTERNAL alone. Version 49: no frames.
; From M4 (M4-T2a step 3) L19 takes `nothing()V`, `r()[I` and `c(I)C`: they are in M*, so their callers lose UNKNOWN_EXTERNAL and keep
; IRREDUCIBLE_CFG at the same offset (voidKeepsBlock, refDropped, narrowResult, callBeforeCycle at 7, twoVoidCalls, boolParamCaller,
; refAcrossBlocks; dup2x2OverRefs keeps d()D's), and reducibleVoid is modeled (A counts p0 down: the bound of emptyBlockThreads).
; The double and float callees (d, f, takeD, takeF) are refused (FLOAT) and their callers keep both reasons.
.class review/Shape 49
.method public static nothing ()V
  return
.end
.method public static d ()D
  dconst_0
  dreturn
.end
.method public static f ()F
  fconst_0
  freturn
.end
.method public static r ()[I
  aconst_null
  areturn
.end
.method public static c (I)C
  iload_0
  i2c
  ireturn
.end
.method public static takeF (F)V
  return
.end
.method public static takeD (D)V
  return
.end
.method public static i (I)I
  iload_0
  ireturn
.end
.method public static voidKeepsBlock (I)I
  iload_0
  ifeq B
A:
  iinc 0 -1
  iload_0
  ifle R
B:
  invokestatic review/Shape nothing ()V
  goto A
R:
  iload_0
  ireturn
.end
.method public static iincKeepsBlock (I)I
  iload_0
  ifeq B
A:
  iinc 0 -1
  iload_0
  ifle R
B:
  iinc 0 1
  goto A
R:
  iload_0
  ireturn
.end
.method public static intKeepsBlock (I)I
  iload_0
  ifeq B
A:
  iinc 0 -1
  iload_0
  ifle R
B:
  iload_0
  invokestatic review/Shape i (I)I
  pop
  goto A
R:
  iload_0
  ireturn
.end
.method public static emptyBlockThreads (I)I
  iload_0
  ifeq B
A:
  iinc 0 -1
  iload_0
  ifle R
B:
  goto A
R:
  iload_0
  ireturn
.end
.method public static doubleDropped (I)I
  iload_0
  ifeq B
A:
  iinc 0 -1
  iload_0
  ifle R
B:
  invokestatic review/Shape d ()D
  pop2
  goto A
R:
  iload_0
  ireturn
.end
.method public static doubleHeld (I)I
  iload_0
  ifeq B
A:
  iinc 0 -1
  iload_0
  ifle R
B:
  invokestatic review/Shape d ()D
  dup2
  pop2
  pop2
  goto A
R:
  iload_0
  ireturn
.end
.method public static doubleArg (I)I
  iload_0
  ifeq B
A:
  iinc 0 -1
  iload_0
  ifle R
B:
  invokestatic review/Shape d ()D
  invokestatic review/Shape takeD (D)V
  goto A
R:
  iload_0
  ireturn
.end
.method public static refDropped (I)I
  iload_0
  ifeq B
A:
  iinc 0 -1
  iload_0
  ifle R
B:
  invokestatic review/Shape r ()[I
  pop
  goto A
R:
  iload_0
  ireturn
.end
.method public static floatToFloat (I)I
  iload_0
  ifeq B
A:
  iinc 0 -1
  iload_0
  ifle R
B:
  invokestatic review/Shape f ()F
  invokestatic review/Shape takeF (F)V
  goto A
R:
  iload_0
  ireturn
.end
.method public static narrowResult (I)I
  iload_0
  ifeq B
A:
  iinc 0 -1
  iload_0
  ifle R
B:
  iload_0
  iload_0
  invokestatic review/Shape c (I)C
  iadd
  istore_0
  goto A
R:
  iload_0
  ireturn
.end
.method public static dup2x2OverRefs (I)I
  iload_0
  ifeq B
A:
  iinc 0 -1
  iload_0
  ifle R
B:
  invokestatic review/Shape r ()[I
  invokestatic review/Shape r ()[I
  invokestatic review/Shape d ()D
  dup2_x2
  pop2
  pop
  pop
  pop2
  goto A
R:
  iload_0
  ireturn
.end
.method public static callBeforeCycle (I)I
  invokestatic review/Shape nothing ()V
  iload_0
  ifeq B
A:
  iinc 0 -1
  iload_0
  ifle R
B:
  iinc 0 1
  goto A
R:
  iload_0
  ireturn
.end
.method public static twoVoidCalls (I)I
  iload_0
  ifeq B
A:
  iinc 0 -1
  iload_0
  ifle R
B:
  invokestatic review/Shape nothing ()V
  invokestatic review/Shape nothing ()V
  goto A
R:
  iload_0
  ireturn
.end
.method public static boolParamCaller (ZI)I
  iload_1
  ifeq B
A:
  iinc 1 -1
  iload_1
  ifle R
B:
  invokestatic review/Shape nothing ()V
  goto A
R:
  iload_0
  iload_1
  iadd
  ireturn
.end
.method public static refAcrossBlocks (I)I
  iload_0
  ifeq B
A:
  invokestatic review/Shape r ()[I
  iload_0
  ifle R
  pop
  iinc 0 -1
B:
  iload_0
  ifgt A
  iload_0
  ireturn
R:
  pop
  iload_0
  ireturn
.end
.method public static reducibleVoid (I)I
L:
  iload_0
  ifle R
  invokestatic review/Shape nothing ()V
  iinc 0 -1
  goto L
R:
  iload_0
  ireturn
.end
