// review probe of tests/fixtures/review/M5-T1d-d3: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M5-T1d-d3
// feature: Supers
// compilers: assembler
// milestone: M5
// verdict: REJECT
// reason: MUTABLE_STATIC
// evidence: static-read
// method: Supers#sub()I
// method: Supers#iface()I
// method: Supers#viaImpl()I
// method: Supers#ifaceWritten()I

; Probe of M5-T1d-d3, from step 0: fields that a superclass or an interface declares. Neither SR1 nor L38.1 searches
; supertypes. ifaceWritten() reads an interface's static final field that a static method of the interface writes (version 52):
; L38.2's class clauses come before its writer scan (CLINIT_SIDE_EFFECT); SR1 (b) does not look at the class clauses.
.class review/Supers 52
.method public static sub ()I
  getstatic review/SupersSub x I
  ireturn
.end
.method public static iface ()I
  getstatic review/SupersI T [I
  arraylength
  ireturn
.end
.method public static viaImpl ()I
  getstatic review/SupersImpl T [I
  arraylength
  ireturn
.end
.method public static ifaceWritten ()I
  getstatic review/SupersJ Y I
  ireturn
.end
.class review/SupersBase 52
.field public static x I
.class review/SupersSub 52
.super review/SupersBase
.class interface review/SupersI 52
.field public static final T [I
.method static <clinit> ()V
  iconst_1
  newarray int
  putstatic review/SupersI T [I
  return
.end
.class review/SupersImpl 52
.implements review/SupersI
.class interface review/SupersJ 52
.field public static final Y I
.method static <clinit> ()V
  iconst_1
  putstatic review/SupersJ Y I
  return
.end
.method public static set ()V
  iconst_2
  putstatic review/SupersJ Y I
  return
.end
