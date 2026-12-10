; Probe F2 of review M5-T2a step 0 (docs/reviews/M5-T2a.md): E2 links a call by its callee alone, and says nothing of the
; arguments. Eight rows of E1 have a narrow parameter: fill([ZZ)V, fill([ZIIZ)V, fill([BB)V, fill([BIIB)V, fill([CC)V,
; fill([CIIC)V, fill([SS)V, fill([SIIS)V. Not a judged fixture (no marker).
;
; The verifier takes an int where a parameter is boolean, byte, char or short, and the JVMS narrows nothing on the way in
; (docs/ir-spec.md A1, L19 (d)). Each method below passes an out-of-range int to one of the eight rows and reads element 0 back:
; 2 into a boolean[], 300 into a byte[], -1 into a char[], 70000 into a short[]. The pinned JDK's fill stores with bastore,
; castore and sastore, so element 0 is 0 (2 & 1: false, not true), 44, 65535 and 4464, in the interpreter, in C1 and in C2
; (tools/Probe2a.java --e2; build/ runs of the step). E2 as written links all eight calls. L19's link (d) would refuse them (the IR
; cannot show the value in range), but E2 does not say that L19's (a) to (d) still apply. A model that takes the argument as a
; JBool by "not zero", or that keeps a byte value of 300, gives true and 300 where the JVM gives false and 44.
; Round 2 (decision "M5-T2a redesign"): E2 is now L19's link, (a) to (d), with the row in place of an analysed method. Each argument
; here is a const out of its type's range (docs/ir-spec.md 3.2.3, case 1), so (d) links none of these calls: F2 is answered.
.class review/NarrowFill 52
.method public static f_z ()I
  iconst_1
  newarray boolean
  astore_0
  aload_0
  iconst_2
  invokestatic java/util/Arrays fill ([ZZ)V
  aload_0
  iconst_0
  baload
  ireturn
.end
.method public static f_z4 ()I
  iconst_1
  newarray boolean
  astore_0
  aload_0
  iconst_0
  iconst_1
  iconst_2
  invokestatic java/util/Arrays fill ([ZIIZ)V
  aload_0
  iconst_0
  baload
  ireturn
.end
.method public static f_b ()I
  iconst_1
  newarray byte
  astore_0
  aload_0
  sipush 300
  invokestatic java/util/Arrays fill ([BB)V
  aload_0
  iconst_0
  baload
  ireturn
.end
.method public static f_c ()I
  iconst_1
  newarray char
  astore_0
  aload_0
  iconst_m1
  invokestatic java/util/Arrays fill ([CC)V
  aload_0
  iconst_0
  caload
  ireturn
.end
.method public static f_s ()I
  iconst_1
  newarray short
  astore_0
  aload_0
  ldc 70000
  invokestatic java/util/Arrays fill ([SS)V
  aload_0
  iconst_0
  saload
  ireturn
.end
