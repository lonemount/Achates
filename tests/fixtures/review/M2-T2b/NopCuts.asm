// achates-fixture
// source: promoted:review-M2-T2b
// feature: NopCuts
// compilers: assembler
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: g(I)I
// method: h(J)J
// method: operandsAcrossNops(II)I
// method: headerIsBlock0Nop(I)I
// bound: #0 in -5..60
// method: nopBlock0BeforeHeader(I)I
// bound: #0 in -5..60
// method: nopGotoSelfLoop(I)I
// bound: #0 in 0..2147483647
// method: switchArmsStartWithNops(I)I
// method: nopsThenSwitchPadding(I)I
// method: callThenNopThenPop(I)I
// method: longCallThenNopThenPop2(J)J
// method: flushAfterNop(II)I
// method: nopAfterReturnTargeted(I)I
// method: nopOnlyBlockFallsThrough(I)I
// method: lcmpAcrossNops(JJ)I
// method: nopHeadsCountedLoop(I)I
// bound: #0 in -5..60
// method: dupAcrossNop(I)I
// method: boolParamNopHeader(ZI)I
// bound: #1 in -5..60

; Reviewer fixture (M2-T2b): `nop` in the block form (docs/ir-spec.md L21, L14 to L19, 13.1). The lifter translates a `nop`
; as no statement and no entry; the cut, the offsets and the lines are those of any instruction. Each method is judged against
; the second reading (Relift2 with L21), Spec2's rules, the JVM, and the document of the same class with its nops taken out
; (tools/Nop.java strip: the same bodies, locals and lines).
; operandsAcrossNops: nops between the operands of if_icmp and iadd, after the iadd and before the return: the pending
;   expression crosses them. headerIsBlock0Nop: block 0 is the loop header and starts with two nops (offset 0).
; nopBlock0BeforeHeader: block 0 is a nop alone (trivial, falls into H at offset 1) and the back edge `ifgt A` targets it:
;   threading sends it to H; a second back edge targets H itself. nopGotoSelfLoop: a block that is `nop; goto` to itself
;   (a cycle of one trivial block: the arm stops there, 13.1) reached for p0 < 0, where the method never ends on the JVM or in
;   the model; the bound is the whole range of the inputs where it ends (0..2147483647: every one of them returns p0), since
;   a timeout is never a pass (D13) and the lint needs two values (9.2). The set's own JVM check skips diverging inputs.
; switchArmsStartWithNops: a nop before the selector's load and one between the selector and the tableswitch; the arm of keys
;   0 and 2 starts with a nop, the arm of 1 with two; the arm of 3 is `nop; goto D`, trivial, so key 3 is left out (the default
;   covers it). nopsThenSwitchPadding: three nops before the selector move the tableswitch's padding.
; callThenNopThenPop: `invokestatic; nop; pop` keeps the result in a temporary and the pop drops `load t` (L19, L21), then
;   `invokestatic; pop; nop` is the statement `call`. longCallThenNopThenPop2: the same with a long result and pop2.
; flushAfterNop: a block that ends in a nop and falls into a join with a value on the stack: the flush `s1 := 7` is written
;   after the nop (its line, when there is one, would be the nop's). nopAfterReturnTargeted: a nop after a return that a jump
;   targets starts a block. nopOnlyBlockFallsThrough: a block of two nops that goes on into the next block, reached by a jump
;   and by fall-through: trivial, threaded away. lcmpAcrossNops: nops between the long operands, after lcmp and before ifle.
; nopHeadsCountedLoop: the loop header is a nop that `if_icmplt` targets, before the iinc (the builder's layout of kotlinc's
;   `while (true) {`). dupAcrossNop: dup, nop, imul, nop, dup, nop, pop. boolParamNopHeader: a Z parameter gives an entry
;   block (L7), so block 1 starts at offset 0 with a nop that the back edge targets: two blocks at offset 0.
.class review/NopCuts 52
.method public static g (I)I
  iload_0
  iconst_2
  imul
  ireturn
.end
.method public static h (J)J
  lload_0
  lconst_1
  ladd
  lreturn
.end
.method public static operandsAcrossNops (II)I
  iload_0
  nop
  iload_1
  nop
  if_icmpge E
  iload_0
  nop
  iload_1
  nop
  iadd
  nop
  ireturn
E:
  nop
  iload_1
  nop
  iload_0
  isub
  ireturn
.end
.method public static headerIsBlock0Nop (I)I
L:
  nop
  nop
  iinc 0 -1
  iload_0
  ifgt L
  iload_0
  ireturn
.end
.method public static nopBlock0BeforeHeader (I)I
A:
  nop
H:
  iinc 0 -1
  iload_0
  ifgt A
  iload_0
  ifeq H
  iload_0
  ireturn
.end
.method public static nopGotoSelfLoop (I)I
  iload_0
  iflt X
  iload_0
  ireturn
X:
  nop
  goto X
.end
.method public static switchArmsStartWithNops (I)I
  nop
  iload_0
  nop
  tableswitch 0: A B A C default: D
A:
  nop
  iconst_1
  ireturn
B:
  nop
  nop
  iconst_2
  ireturn
C:
  nop
  goto D
D:
  nop
  iload_0
  ireturn
.end
.method public static nopsThenSwitchPadding (I)I
  nop
  nop
  nop
  iload_0
  tableswitch 1: A B default: D
A:
  bipush 10
  ireturn
B:
  bipush 20
  ireturn
D:
  iload_0
  ireturn
.end
.method public static callThenNopThenPop (I)I
  iload_0
  invokestatic review/NopCuts g (I)I
  nop
  pop
  iload_0
  invokestatic review/NopCuts g (I)I
  pop
  nop
  iload_0
  ireturn
.end
.method public static longCallThenNopThenPop2 (J)J
  lload_0
  invokestatic review/NopCuts h (J)J
  nop
  pop2
  lload_0
  invokestatic review/NopCuts h (J)J
  pop2
  lload_0
  lreturn
.end
.method public static flushAfterNop (II)I
  iload_1
  iload_0
  ifeq J
  iconst_5
  nop
  goto K
J:
  bipush 7
  nop
K:
  iadd
  ireturn
.end
.method public static nopAfterReturnTargeted (I)I
  iload_0
  ifeq T
  iconst_1
  ireturn
T:
  nop
  iconst_2
  ireturn
.end
.method public static nopOnlyBlockFallsThrough (I)I
  iload_0
  ifle M
  iload_0
  ifeq N
  iinc 0 1
N:
  nop
  nop
M:
  iload_0
  ireturn
.end
.method public static lcmpAcrossNops (JJ)I
  lload_0
  nop
  lload_2
  nop
  lcmp
  nop
  ifle E
  iconst_1
  ireturn
E:
  iconst_0
  ireturn
.end
.method public static nopHeadsCountedLoop (I)I
  iconst_0
  istore_1
L:
  nop
  iinc 1 1
  iload_1
  iload_0
  if_icmplt L
  iload_1
  ireturn
.end
.method public static dupAcrossNop (I)I
  iload_0
  dup
  nop
  imul
  nop
  dup
  nop
  pop
  ireturn
.end
.method public static boolParamNopHeader (ZI)I
L:
  nop
  iinc 1 -1
  iload_1
  ifgt L
  iload_0
  ireturn
.end
