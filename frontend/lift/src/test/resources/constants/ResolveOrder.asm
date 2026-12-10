; Probe P1 of review M5-T1a step 0 (docs/reviews/M5-T1a.md): field resolution looks in superinterfaces before the superclass
; (JVMS 5.4.3.2). Not a judged fixture (no marker). A pass: the form, read as written, refuses it.
;
; RoE extends RoD and implements RoI. RoD (a class, superclass java/lang/Object, <clinit> in the form) declares T:[I = {1}; RoI
; (an interface) declares T:[I = {2}. f() reads `getstatic RoE.T:[I`. D1 resolves F by JVMS 5.4.3.2: RoE declares no T, its
; direct superinterface RoI does, so F is RoI.T, and RoI is an interface: D2 refuses (D is not a class). On the pinned JVM
; (run.sh) f() returns 2: the interface's value, and RoD is not initialized. A resolution that looks in the superclass first would
; take RoD.T, which D2 to D5 admit, and extract {1}: the model would return 1. This pins D1's order for M5-T1d's lifter.
; Round 2 (the redesign): unchanged, D2 refuses (an interface). P1 holds.
.class interface review/RoI 52
.field public static final T [I
.method static <clinit> ()V
  iconst_1
  newarray int
  dup
  iconst_0
  iconst_2
  iastore
  putstatic review/RoI T [I
  return
.end

.class review/RoD 52
.field public static final T [I
.method static <clinit> ()V
  iconst_1
  newarray int
  dup
  iconst_0
  iconst_1
  iastore
  putstatic review/RoD T [I
  return
.end

.class review/RoE 52
.super review/RoD
.implements review/RoI
.method public static f ()I
  getstatic review/RoE T [I
  iconst_0
  iaload
  ireturn
.end
