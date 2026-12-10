// review probe of tests/fixtures/review/M5-T1d-d3: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M5-T1d-d3
// feature: Final65
// compilers: assembler
// milestone: M5
// verdict: REJECT
// reason: MUTABLE_STATIC
// evidence: static-read
// method: Final65#f()I
// method: Final65#readThenWrite()I

; Probe of M5-T1d-d3, from step 0: the same at version 65, where the JVM restricts a final field's writes to <clinit>:
; set() throws IllegalAccessError and X never changes. SR1 (b) and L38.2's writer scan read the bytes alone. readThenWrite() reads X
; and holds a putstatic that always throws: SR2 refuses static-read, and static-write sees no change.
.class review/Final65 65
.field static final X I
.method static <clinit> ()V
  iconst_1
  putstatic review/Final65 X I
  return
.end
.method public static set ()V
  iconst_2
  putstatic review/Final65 X I
  return
.end
.method public static f ()I
  getstatic review/Final65 X I
  ireturn
.end
.method public static readThenWrite ()I
  getstatic review/Final65 X I
  iconst_3
  putstatic review/Final65 X I
  ireturn
.end
