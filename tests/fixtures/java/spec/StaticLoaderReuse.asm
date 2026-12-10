// achates-fixture
// source: jvm-spec
// feature: StaticLoaderReuse
// compilers: assembler
// milestone: M5
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: rule:statics
// method: atA(I)I
// method: atB(I)I

; docs/ir-spec.md L38.4: each candidate class D is defined "in a fresh loader ... For any other name it delegates to the pinned
; platform or fails; it never defines a second class from the run's class path ... Never reuse the loader or the caller's thread."
; "Linking verifies all D's methods; a class-path type required by the verifier is unavailable here and linking fails", and "a
; type-inference merge can load both types (`OldMerge`, refused)". `LrA` and `LrB` are major 49, so the type-inference verifier
; runs. Each holds a closed-form table and a method `j` that joins, at one point, a value of the other's class and a `String`
; (`c ? other : "s"`), so verifying `j` loads the other class. In a fresh loader that class is not there, linking fails, and the
; reads of both tables are `CLINIT_SIDE_EFFECT`. Whichever of the two is extracted first is defined and fails to link; if the
; loader were kept for the second, the first would be found in it and the second would link, so one of the two reads would be
; accepted. The two directions make the case independent of the order in which the classes are taken. (No D can name another class
; in its initializer, so the second's need is in the verification of its other methods.)
.class spec/StaticLoaderReuse 52
.method public static atA (I)I
  getstatic spec/LrA T [I
  iload_0
  iaload
  ireturn
.end
.method public static atB (I)I
  getstatic spec/LrB T [I
  iload_0
  iaload
  ireturn
.end
.class final spec/LrA 49
.field static final T [I
.method static <clinit> ()V
  iconst_3
  newarray int
  dup
  iconst_0
  iconst_5
  iastore
  dup
  iconst_1
  bipush 6
  iastore
  dup
  iconst_2
  bipush 7
  iastore
  putstatic spec/LrA T [I
  return
.end
.method static j (Lspec/LrB;I)V
  iload_1
  ifeq L1
  aload_0
  goto L2
L1:
  ldc "s"
L2:
  pop
  return
.end
.class final spec/LrB 49
.field static final T [I
.method static <clinit> ()V
  iconst_3
  newarray int
  dup
  iconst_0
  iconst_5
  iastore
  dup
  iconst_1
  bipush 6
  iastore
  dup
  iconst_2
  bipush 7
  iastore
  putstatic spec/LrB T [I
  return
.end
.method static j (Lspec/LrA;I)V
  iload_1
  ifeq L1
  aload_0
  goto L2
L1:
  ldc "s"
L2:
  pop
  return
.end
