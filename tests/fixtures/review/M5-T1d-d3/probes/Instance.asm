// review probe of tests/fixtures/review/M5-T1d-d3: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M5-T1d-d3
// feature: Instance
// compilers: assembler
// milestone: M5
// verdict: REJECT
// reason: MUTABLE_STATIC
// evidence: static-read

; Probe of M5-T1d-d3, from step 0: a getstatic that names an instance field, plain and final. L38.2 gives
; MUTABLE_STATIC (the field is not static); the JVM throws IncompatibleClassChangeError. SR1 (a). No method part: the implicit entry
; takes both methods of the primary class (fixture-format 4).
.class review/Instance 52
.field x I
.field final y I
.method public static f ()I
  getstatic review/Instance x I
  ireturn
.end
.method public static g ()I
  getstatic review/Instance y I
  ireturn
.end
