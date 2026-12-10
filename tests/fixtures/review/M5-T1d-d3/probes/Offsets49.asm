// review probe of tests/fixtures/review/M5-T1d-d3: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M5-T1d-d3
// feature: Offsets49
// compilers: assembler
// milestone: M5
// verdict: REJECT
// reason: MUTABLE_STATIC
// evidence: static-read
// method: wideRet()I
// method: deadWriter()I

; Step 2 probe of M5-T1d-d3 (the built check), version 49 (no frames: jsr, ret and dead code stay as written). wideRet() reads after a
; subroutine whose astore and ret take the wide form: the detail's offset is 14. deadWriter() reads a static final field whose
; only writer outside <clinit> is a putstatic after a return: SR1 (b) reads every instruction of D's methods, reachable or not.
.class review/Offsets49 49
.field static n I
.method public static wideRet ()I
  goto M
S:
  astore 300
  ret 300
M:
  jsr S
  getstatic review/Offsets49 n I
  ireturn
.end
.method public static deadWriter ()I
  getstatic review/Offsets49W z I
  ireturn
.end
.class review/Offsets49W 49
.field static final z I
.method static <clinit> ()V
  iconst_1
  putstatic review/Offsets49W z I
  return
.end
.method static dead ()V
  return
  iconst_2
  putstatic review/Offsets49W z I
  return
.end
