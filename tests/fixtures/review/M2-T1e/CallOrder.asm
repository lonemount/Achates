// achates-fixture
// source: promoted:review-M2-T1e
// feature: CallOrder
// compilers: assembler
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: g(I)I
// method: two(II)I
// method: lg(J)J
// method: isPos(I)Z
// method: mix(JI)J
// method: spin(I)I
// bound: #0 in 0..1000
// method: dup2Long(J)J
// method: wideSlots(I)I
// method: switchArms(II)I
// method: divThenSpin(II)I
// bound: #0 in 0..1000
// method: storeAcross(I)I
// method: swapResult(I)I
// method: dupX1Result(I)I
// method: resultDivisor(II)I
// method: boolArith(I)I
// method: pop2TwoResults(I)I
// method: iincBetween(I)I
// method: mixed(JI)J
// method: callInCall(I)I
// method: deepArg(I)I
// method: shallowArg(I)I
// method: twoDeepArgs(II)I
// method: zChain(I)Z
// method: flushResult(I)I

; Reviewer fixture (M2-T1e): the order of effects around a static call (docs/ir-spec.md L19, L13, L3, section 5 rule 5) in
; shapes that no compiler writes and the builder's random programs do not generate. dup2Long: a `dup2` of a long call
; result (one temporary, read twice). wideSlots: `wide` slots 300 and 301 around a call. switchArms: a value held under the
; selector (`s0`) and a call in each arm. divThenSpin: a pending division under the arguments of a call whose callee may not
; end (`spin`: it counts p0 down to 0, so a negative p0 wraps through 2^32 steps; the bounds keep p0 at 0 or above since
; M2-T2c): the check comes before the call, the division's value is read after it. storeAcross: a pending `load p0`
; under a call result that is then stored to p0 (L3 stores the entry, after the call). swapResult, dupX1Result: stack
; instructions over a call result. resultDivisor: a call result as a divisor, checked after the call. boolArith: a `Z`
; result read as an int. pop2TwoResults: `pop2` after a call that returns an int is L2's pop2 (both calls keep their
; temporaries). iincBetween: an argument pushed before an `iinc` of its local (L3 stores it before the increment, the call
; reads the temporary). mixed: a long and an int argument. callInCall: a call as the argument of a call (each a statement,
; in the JVM's order). deepArg: an argument of depth 64 is stored first (L13; the call counts one level); shallowArg: depth
; 63 is not; twoDeepArgs: both stored, the left one first. zChain: a `Z` method returning a `Z` call (toBool over the
; temporary). flushResult: a call result held across a branch goes through `s0`.
.class review/CallOrder 52
.method public static g (I)I
  iload_0
  iconst_1
  iadd
  ireturn
.end
.method public static two (II)I
  iload_0
  iload_1
  isub
  ireturn
.end
.method public static lg (J)J
  lload_0
  ldc 3L
  lmul
  lreturn
.end
.method public static isPos (I)Z
  iload_0
  ifle F
  iconst_1
  ireturn
F:
  iconst_0
  ireturn
.end
.method public static mix (JI)J
  lload_0
  iload_2
  i2l
  lsub
  lreturn
.end
.method public static spin (I)I
L:
  iload_0
  ifeq E
  iinc 0 -1
  goto L
E:
  iload_0
  ireturn
.end
.method public static dup2Long (J)J
  lload_0
  invokestatic review/CallOrder lg (J)J
  dup2
  ladd
  lreturn
.end
.method public static wideSlots (I)I
  iload_0
  istore 300
  iload 300
  invokestatic review/CallOrder g (I)I
  istore 301
  iload 301
  iload 300
  iadd
  ireturn
.end
.method public static switchArms (II)I
  iload_0
  iload_1
  tableswitch 0: A B default: D
A:
  invokestatic review/CallOrder g (I)I
  ireturn
B:
  iload_1
  invokestatic review/CallOrder g (I)I
  iadd
  ireturn
D:
  pop
  iload_1
  ireturn
.end
.method public static divThenSpin (II)I
  iload_0
  iload_1
  idiv
  iload_0
  invokestatic review/CallOrder spin (I)I
  iadd
  ireturn
.end
.method public static storeAcross (I)I
  iload_0
  iload_0
  invokestatic review/CallOrder g (I)I
  istore_0
  iload_0
  isub
  ireturn
.end
.method public static swapResult (I)I
  iload_0
  iload_0
  invokestatic review/CallOrder g (I)I
  swap
  isub
  ireturn
.end
.method public static dupX1Result (I)I
  iload_0
  iload_0
  invokestatic review/CallOrder g (I)I
  dup_x1
  iadd
  iadd
  ireturn
.end
.method public static resultDivisor (II)I
  iload_0
  iload_1
  invokestatic review/CallOrder g (I)I
  idiv
  ireturn
.end
.method public static boolArith (I)I
  iload_0
  invokestatic review/CallOrder isPos (I)Z
  iload_0
  iadd
  ireturn
.end
.method public static pop2TwoResults (I)I
  iload_0
  invokestatic review/CallOrder g (I)I
  iload_0
  invokestatic review/CallOrder g (I)I
  pop2
  iload_0
  ireturn
.end
.method public static iincBetween (I)I
  iload_0
  iinc 0 1
  invokestatic review/CallOrder g (I)I
  iload_0
  iadd
  ireturn
.end
.method public static mixed (JI)J
  lload_0
  iload_2
  invokestatic review/CallOrder mix (JI)J
  lload_0
  ladd
  lreturn
.end
.method public static callInCall (I)I
  iload_0
  invokestatic review/CallOrder g (I)I
  iload_0
  invokestatic review/CallOrder g (I)I
  invokestatic review/CallOrder g (I)I
  iadd
  ireturn
.end
.method public static deepArg (I)I
  iload_0
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  invokestatic review/CallOrder g (I)I
  ireturn
.end
.method public static shallowArg (I)I
  iload_0
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  invokestatic review/CallOrder g (I)I
  ireturn
.end
.method public static twoDeepArgs (II)I
  iload_0
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  iload_1
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  ineg
  invokestatic review/CallOrder two (II)I
  ireturn
.end
.method public static zChain (I)Z
  iload_0
  invokestatic review/CallOrder isPos (I)Z
  ireturn
.end
.method public static flushResult (I)I
  iload_0
  invokestatic review/CallOrder g (I)I
  iload_0
  ifle L
  iconst_1
  iadd
L:
  ireturn
.end
