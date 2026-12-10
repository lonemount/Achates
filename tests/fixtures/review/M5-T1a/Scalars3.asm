; Probes of review M5-T1a step 0, round 3 (docs/reviews/M5-T1a.md, "Step 0, round 3"): D5's "a value of a primitive type (Z to
; J) is a scalar constant" (round 2's R2-N3, decision "M5-T1a, the second redesign"), read by D4 itself (D alone,
; findStaticGetter). Not a judged fixture (no marker). With tools/Probe5.java's generated ScalarCV (a ConstantValue of 7 for a J,
; no initializer) and NarrowConst (the narrow values, now also read by findStaticGetter D alone).
;   ScalarNone  T:I with no <clinit> and no ConstantValue: "D has no initializer" is in the form, and the value is the field's
;               default, 0. A scalar has no null to refuse (D5's null rule is for a value of reference type). JVM: f() = 0. A pass.
;   ScalarChar  T:C = -1 by putstatic (iconst_m1): the JVM keeps the low 16 bits; D4 reads 65535, as f() does. A pass.
;   ScalarBool  T:Z = 2 by putstatic (iconst_2): the JVM keeps the low bit; D4 reads false, f() returns 0. A pass.
.class review/ScalarNone 65
.field public static final T I
.method public static f ()I
  getstatic review/ScalarNone T I
  ireturn
.end

.class review/ScalarChar 65
.field public static final T C
.method static <clinit> ()V
  iconst_m1
  putstatic review/ScalarChar T C
  return
.end
.method public static f ()I
  getstatic review/ScalarChar T C
  ireturn
.end

.class review/ScalarBool 65
.field public static final T Z
.method static <clinit> ()V
  iconst_2
  putstatic review/ScalarBool T Z
  return
.end
.method public static f ()I
  getstatic review/ScalarBool T Z
  ireturn
.end
