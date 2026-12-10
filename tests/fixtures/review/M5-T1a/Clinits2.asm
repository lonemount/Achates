; Probes of review M5-T1a step 0, round 2 (docs/reviews/M5-T1a.md, "Step 0, round 2"): D3 as redesigned reads "every method of D
; named <clinit>, whatever its descriptor, its flags and the class-file version"; "a method of the name without code is outside";
; never `wide`. Not a judged fixture (no marker).
;
; Below version 51 HotSpot runs the <clinit>()V and never a <clinit>(I)V (round 1, F2). Each class here has a static <clinit>()V
; in the form that sets T = {7}, and something more:
;   AllClinit     a <clinit>(I)V that calls System.nanoTime. The JVM never runs it, so the constant is {7} in every run, but the
;                 rule reads it: outside (invokestatic). Coverage only, by the text's choice (decision "M5-T1a, the redesign", 2).
;   NoCodeClinit  an abstract <clinit>(I)V with no code: outside ("a method of the name without code"). The JVM rejects the
;                 class (ClassFormatError, "Absent Code attribute in method that is not native or abstract": below 51 HotSpot makes
;                 every method named <clinit> static, whatever its descriptor), so the rule costs nothing here.
;   ClinitIWrites a <clinit>(I)V in the form that writes T = {99}. It is named <clinit>, so D2's scan for writes outside the
;                 initializer does not read it, and D3 admits it. The JVM never runs it (no instruction can name a method <clinit>,
;                 JVMS 4.4.2, and core reflection and method handles do not find it), so T is {7}: in, extracted {7}, as the JVM
;                 reads.
;   WideLocal     (version 52) a <clinit>()V that stores a 1 in local 300 (`istore 300`, which the assembler writes as `wide`)
;                 before a constant-count allocation: outside (`wide`, step 0's N5). Coverage only.
.class review/AllClinit 49
.field public static final T [I
.method static <clinit> ()V
  iconst_1
  newarray int
  dup
  iconst_0
  bipush 7
  iastore
  putstatic review/AllClinit T [I
  return
.end
.method static <clinit> (I)V
  invokestatic java/lang/System nanoTime ()J
  pop2
  return
.end
.method public static f ()I
  getstatic review/AllClinit T [I
  iconst_0
  iaload
  ireturn
.end

.class review/NoCodeClinit 49
.field public static final T [I
.method static <clinit> ()V
  iconst_1
  newarray int
  dup
  iconst_0
  bipush 7
  iastore
  putstatic review/NoCodeClinit T [I
  return
.end
.method public abstract <clinit> (I)V
.end
.method public static f ()I
  getstatic review/NoCodeClinit T [I
  iconst_0
  iaload
  ireturn
.end

.class review/ClinitIWrites 49
.field public static final T [I
.method static <clinit> ()V
  iconst_1
  newarray int
  dup
  iconst_0
  bipush 7
  iastore
  putstatic review/ClinitIWrites T [I
  return
.end
.method static <clinit> (I)V
  iconst_1
  newarray int
  dup
  iconst_0
  bipush 99
  iastore
  putstatic review/ClinitIWrites T [I
  return
.end
.method public static f ()I
  getstatic review/ClinitIWrites T [I
  iconst_0
  iaload
  ireturn
.end

.class review/WideLocal 52
.field public static final T [I
.method static <clinit> ()V
  iconst_1
  istore 300
  iconst_1
  newarray int
  putstatic review/WideLocal T [I
  return
.end
.method public static f ()I
  getstatic review/WideLocal T [I
  arraylength
  ireturn
.end
