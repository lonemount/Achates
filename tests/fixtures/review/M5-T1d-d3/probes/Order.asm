// review probe of tests/fixtures/review/M5-T1d-d3: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M5-T1d-d3
// feature: Order
// compilers: assembler
// milestone: M5
// verdict: REJECT
// reason: MUTABLE_STATIC
// evidence: static-read
// method: Order#marked()I
// method: Order#extended()I
// method: Order#floaty()I
// method: Order#stringy()I

; Probe of M5-T1d-d3, from step 0: L38.2's order. Each field is static final and written outside <clinit>, so SR1 (b)
; holds; L38.2 decides the descriptor and the class clauses before the writer scan, so L38 gives FLOAT, UNSUPPORTED_TYPE or
; CLINIT_SIDE_EFFECT, not MUTABLE_STATIC (decision "M5-T1d-d3", item 5: the reason comparison decides the code).
.class review/Order 52
.method public static marked ()I
  getstatic review/OrderMarked X I
  ireturn
.end
.method public static extended ()I
  getstatic review/OrderExt X I
  ireturn
.end
.method public static floaty ()I
  getstatic review/OrderFloat F F
  f2i
  ireturn
.end
.method public static stringy ()I
  getstatic review/OrderStr S Ljava/lang/String;
  pop
  iconst_0
  ireturn
.end
.class interface review/OrderMarker 52
.class review/OrderMarked 52
.implements review/OrderMarker
.field static final X I
.method static <clinit> ()V
  iconst_1
  putstatic review/OrderMarked X I
  return
.end
.method public static set ()V
  iconst_2
  putstatic review/OrderMarked X I
  return
.end
.class review/OrderBase 52
.class review/OrderExt 52
.super review/OrderBase
.field static final X I
.method static <clinit> ()V
  iconst_1
  putstatic review/OrderExt X I
  return
.end
.method public static set ()V
  iconst_2
  putstatic review/OrderExt X I
  return
.end
.class review/OrderFloat 52
.field static final F F
.method static <clinit> ()V
  fconst_1
  putstatic review/OrderFloat F F
  return
.end
.method public static set ()V
  fconst_2
  putstatic review/OrderFloat F F
  return
.end
.class review/OrderStr 52
.field static final S Ljava/lang/String;
.method static <clinit> ()V
  ldc "a"
  putstatic review/OrderStr S Ljava/lang/String;
  return
.end
.method public static set ()V
  ldc "b"
  putstatic review/OrderStr S Ljava/lang/String;
  return
.end
