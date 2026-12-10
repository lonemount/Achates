// achates-fixture
// source: promoted:review-M3-T1a
// feature: MergeStack
// compilers: assembler
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: nullsJoin(Z)I
// bound: #0 in 0..1
// method: sameAtJoin(Z[[I[[I)I
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: sameLoopStack(I[[I[[I)I
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: lenAtJoin(Z[[I[[J)I
// verdict: REJECT
// evidence: none
// reason: UNSUPPORTED_INSN:arraylength
// method: loopStack(I[[I[[J)I
// verdict: REJECT
// evidence: none
// reason: UNSUPPORTED_INSN:iload, UNSUPPORTED_INSN:pop, UNSUPPORTED_INSN:arraylength
// method: storeMerged(Z[[I[[J[[[I)V
// verdict: REJECT
// evidence: none
// reason: UNSUPPORTED_INSN:aastore
// method: mergedOrNull(ZZ[[I[[J)I
// verdict: REJECT
// evidence: none
// reason: UNSUPPORTED_INSN:astore, UNSUPPORTED_INSN:aload
// method: rowOfMerged(Z[[[I[[[J)I
// verdict: REJECT
// evidence: none
// reason: UNSUPPORTED_INSN:iconst_0
// method: mergedDropped(Z[[I[[J)I
// verdict: REJECT
// evidence: none
// reason: UNSUPPORTED_INSN:pop

; Reviewer fixture (M3-T1a, round 2: L12's merge of arrays of arrays on the stack, in the shapes javac never writes).
; The merged value is consumed by the join block's first instruction, which is the one the stack-entry row names:
; `arraylength` (lenAtJoin), `pop` (mergedDropped: dropping it is still a block entered with another reference),
; `iconst_0` (rowOfMerged: a row of the merge is not read), `aastore` (storeMerged: the merge is the value stored into a
; `[[[I`, L24 would refuse it too), and `iload`, `pop`, `arraylength` for a loop whose header is entered with `[[I` and
; whose back edge brings `[[J` (loopStack: one reason per block entered with the merge). mergedOrNull stores `[[I`, `[[J`
; and `null` into one slot: the `astore` of the null (two array types) and the `aload` (the merge) are refused. What is
; NOT refused: two `null`s joining on the stack (nullsJoin: a null entry, `arraylength` of it is a `[I` temporary whose
; check throws), and one array type through the same joins (sameAtJoin, sameLoopStack: the stack variable `s0:[[I`). The checker
; rejects those two (M3-T4b review, docs/ownership.md `merge-paths`): `s0` is `Ref((P(1))) ⊔ Ref((P(2)))`, two paths, at the
; `arraylength` that uses it: AMBIGUOUS_PATH.
.class review/MergeStack 52
.method public static nullsJoin (Z)I
  iload 0
  ifeq L1
  aconst_null
  goto L2
L1:
  aconst_null
L2:
  arraylength
  ireturn
.end
.method public static sameAtJoin (Z[[I[[I)I
  iload 0
  ifeq L1
  aload 1
  goto L2
L1:
  aload 2
L2:
  arraylength
  ireturn
.end
.method public static sameLoopStack (I[[I[[I)I
  aload 1
L0:
  iload 0
  ifle L3
  pop
  iinc 0 -1
  aload 2
  goto L0
L3:
  arraylength
  ireturn
.end
.method public static lenAtJoin (Z[[I[[J)I
  iload 0
  ifeq L1
  aload 1
  goto L2
L1:
  aload 2
L2:
  arraylength
  ireturn
.end
.method public static loopStack (I[[I[[J)I
  aload 1
L0:
  iload 0
  ifle L3
  pop
  iinc 0 -1
  aload 2
  goto L0
L3:
  arraylength
  ireturn
.end
.method public static storeMerged (Z[[I[[J[[[I)V
  aload 3
  iconst_0
  iload 0
  ifeq L1
  aload 1
  goto L2
L1:
  aload 2
L2:
  aastore
  return
.end
.method public static mergedOrNull (ZZ[[I[[J)I
  iload 0
  ifeq L1
  iload 1
  ifeq L0
  aload 2
  astore 4
  goto L2
L0:
  aload 3
  astore 4
  goto L2
L1:
  aconst_null
  astore 4
L2:
  aload 4
  ifnull L3
  iconst_1
  ireturn
L3:
  iconst_0
  ireturn
.end
.method public static rowOfMerged (Z[[[I[[[J)I
  iload 0
  ifeq L1
  aload 1
  goto L2
L1:
  aload 2
L2:
  iconst_0
  aaload
  arraylength
  ireturn
.end
.method public static mergedDropped (Z[[I[[J)I
  iload 0
  ifeq L1
  aload 1
  goto L2
L1:
  aload 2
L2:
  pop
  iconst_3
  ireturn
.end
