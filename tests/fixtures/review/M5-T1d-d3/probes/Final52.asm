// review probe of tests/fixtures/review/M5-T1d-d3: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M5-T1d-d3
// feature: Final52
// compilers: assembler
// milestone: M5
// verdict: REJECT
// reason: MUTABLE_STATIC
// evidence: static-read
// method: Final52#f()I
// method: Final52#g()I
// method: Final52#h()I
// method: Final52#set()V

; Probe of M5-T1d-d3, from step 0: static final fields that a method of their class other than <clinit> writes, at
; version 52 (HotSpot lets such a method write the field), directly, through a subclass's name (resolution finds Final52's field),
; and through another class's name (it writes that class's own field: Final52's is never written). SR1 (b) and L38.2's writer scan.
.class review/Final52 52
.field static final X I
.field static final Y I
.field static final Z I
.method static <clinit> ()V
  iconst_1
  putstatic review/Final52 X I
  iconst_1
  putstatic review/Final52 Y I
  iconst_1
  putstatic review/Final52 Z I
  return
.end
.method public static set ()V
  iconst_2
  putstatic review/Final52 X I
  return
.end
.method public static setY ()V
  iconst_2
  putstatic review/Final52Sub Y I
  return
.end
.method public static setZ ()V
  iconst_2
  putstatic review/Other52 Z I
  return
.end
.method public static f ()I
  getstatic review/Final52 X I
  ireturn
.end
.method public static g ()I
  getstatic review/Final52 Y I
  ireturn
.end
.method public static h ()I
  getstatic review/Final52 Z I
  ireturn
.end
.class review/Final52Sub 52
.super review/Final52
.class review/Other52 52
.field static Z I
