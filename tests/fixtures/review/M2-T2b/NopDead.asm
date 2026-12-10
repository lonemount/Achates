// achates-fixture
// source: promoted:review-M2-T2b
// feature: NopDead
// compilers: assembler
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: liveNopsOnly(I)I
// method: deadNop(I)I
// verdict: REJECT
// reason: UNSUPPORTED_INSN:nop
// evidence: none
// method: deadConstBeforeNop(I)I
// verdict: REJECT
// reason: UNSUPPORTED_INSN:iconst_1
// evidence: none
// method: liveNopDeadLater(I)I
// verdict: REJECT
// reason: UNSUPPORTED_INSN:iconst_1
// evidence: none
// method: deadNopAfterGoto(I)I
// verdict: REJECT
// reason: UNSUPPORTED_INSN:nop
// evidence: none
// method: nopBesideRefused(I)I
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor

; Reviewer fixture (M2-T2b): a nop and the refusals of section 7 (L21). Version 49, so the assembler keeps the dead code
; (docs/fixture-format.md section 7). liveNopsOnly: a method whose only "unsupported" instructions were nops is lifted.
; deadNop: `iload_0; ireturn; nop; iconst_1; ireturn`: the nop at 2 is the lowest-offset instruction that no path reaches
; (step 2), UNSUPPORTED_INSN:nop at 2. deadConstBeforeNop: the dead iconst_1 at 2 comes before the dead nop: the reason names
; it, at 2. liveNopDeadLater: a reachable nop at 0 gives no reason; the dead iconst_1 at 3 does. deadNopAfterGoto: `goto L;
; nop; L:`: the nop at 3 is dead. nopBesideRefused: nops beside an i2b; since M3-T1c i2b is translated (L28), so the method lifts (`return i2b(p0)`) and the nops
; give nothing; the checker accepts it and since M3-T4b the emitter models it (`Java.i2b p0`): the part is ACCEPT, diff+monitor (docs/reviews/M3-T4b.md derived it again).
.class review/NopDead 49
.method public static liveNopsOnly (I)I
  nop
  iload_0
  nop
  ireturn
.end
.method public static deadNop (I)I
  iload_0
  ireturn
  nop
  iconst_1
  ireturn
.end
.method public static deadConstBeforeNop (I)I
  iload_0
  ireturn
  iconst_1
  nop
  ireturn
.end
.method public static liveNopDeadLater (I)I
  nop
  iload_0
  ireturn
  iconst_1
  ireturn
.end
.method public static deadNopAfterGoto (I)I
  goto L
  nop
L:
  iload_0
  ireturn
.end
.method public static nopBesideRefused (I)I
  nop
  iload_0
  i2b
  nop
  ireturn
.end
