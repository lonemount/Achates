// review probe of tests/fixtures/review/M5-T1d-d3: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M5-T1d-d3
// feature: Desc2
// compilers: assembler
// milestone: M5
// verdict: REJECT
// reason: MUTABLE_STATIC
// evidence: static-read
// method: Desc2#fi()I
// method: Desc2#fj()J

; Probe of M5-T1d-d3, from step 0: two fields of one name with two descriptors (legal, CF2). X:I is static final and
; written only in <clinit>; X:J is not final and setJ() writes it. SR1 and L38.2 match by name and descriptor.
.class review/Desc2 52
.field static final X I
.field static X J
.method static <clinit> ()V
  iconst_1
  putstatic review/Desc2 X I
  return
.end
.method public static setJ ()V
  lconst_1
  putstatic review/Desc2 X J
  return
.end
.method public static fi ()I
  getstatic review/Desc2 X I
  ireturn
.end
.method public static fj ()J
  getstatic review/Desc2 X J
  lreturn
.end
