// review probe of tests/fixtures/review/M5-T1d-d3: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M5-T1d-d3
// feature: Platform
// compilers: assembler
// milestone: M5
// verdict: REJECT
// reason: MUTABLE_STATIC
// evidence: static-read
// method: Platform#f()I

; Probe of M5-T1d-d3, from step 0: a class of the build output that is not analysed. A review listing may use any
; package; a java.* class is a platform class wherever its file is (docs/ir-spec.md 2.6), so L38.1 does not link the read. SR1
; says "a class of the fixture's build output".
.class review/Platform 52
.method public static f ()I
  getstatic java/lang/AchatesD3Probe x I
  ireturn
.end
.class java/lang/AchatesD3Probe 52
.field public static x I
