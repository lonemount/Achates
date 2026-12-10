// review probe of tests/fixtures/review/M5-T1d-d3: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M5-T1d-d3
// feature: Writers
// compilers: assembler
// milestone: M5
// verdict: REJECT
// reason: MUTABLE_STATIC
// evidence: static-read
// method: viaOther()I
// method: viaInstance()I

; Step 2 probe of M5-T1d-d3 (the built check): whose methods (b) scans. viaOther() reads WD.X, a static final field that only a method
; of another class writes (WE.set names WD; the JVM refuses it): (b) scans D's own methods, so SR1 fails. viaInstance() reads WF.Y,
; which an instance method of WF writes: (b) takes any method of D not named <clinit>, static or not.
.class review/Writers 52
.method public static viaOther ()I
  getstatic review/WD X I
  ireturn
.end
.method public static viaInstance ()I
  getstatic review/WF Y I
  ireturn
.end
.class review/WD 52
.field static final X I
.method static <clinit> ()V
  iconst_1
  putstatic review/WD X I
  return
.end
.class review/WE 52
.method public static set ()V
  iconst_2
  putstatic review/WD X I
  return
.end
.class review/WF 52
.field static final Y I
.method static <clinit> ()V
  iconst_1
  putstatic review/WF Y I
  return
.end
.method public reset ()V
  iconst_2
  putstatic review/WF Y I
  return
.end
