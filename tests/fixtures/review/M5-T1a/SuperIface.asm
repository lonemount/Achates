; Probe P4 of review M5-T1a step 0 (docs/reviews/M5-T1a.md): initializing a class initializes the superinterfaces that declare
; a non-abstract, non-static method (JVMS 5.5, step 7). Not a judged fixture (no marker). A pass: D2 refuses it.
;
; SiD implements SiI, has superclass java/lang/Object, and its <clinit> is in the form ({5}). SiI declares a default method g()
; and a <clinit> that runs program code: here it sets the system property review.m5t1a.SiI, so that the run can see it ran; it
; could as well loop forever, throw, or write what another class reads. D2 refuses SiD: a superinterface declares a <clinit>.
; On the pinned JVM (run.sh) Class.forName(SiD, initialize) sets the property, though SiD's own <clinit> calls nothing: without
; D2's clause, D4's extraction would run SiI's code. The clause speaks of platform superinterfaces too: the JDK has five public
; interfaces with a <clinit> and a default method (java.util.zip.Checksum among them; their code cannot reach D's fields, so
; refusing them costs coverage only).
; Round 2 (the redesign): unchanged, D2 refuses. P4 holds.
; Round 3 (the second redesign): D2 refuses SiD because it declares a superinterface, whatever SiI holds; D4 D alone refuses it
; too (the loader has no SiI: NoClassDefFoundError), and SiI's <clinit> does not run. P4 holds.
.class interface review/SiI 52
.field public static final MARK [I
.method static <clinit> ()V
  ldc "review.m5t1a.SiI"
  ldc "ran"
  invokestatic java/lang/System setProperty (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  pop
  iconst_0
  newarray int
  putstatic review/SiI MARK [I
  return
.end
.method public g ()I
  iconst_0
  ireturn
.end

.class review/SiD 52
.implements review/SiI
.field public static final T [I
.method static <clinit> ()V
  iconst_1
  newarray int
  dup
  iconst_0
  iconst_5
  iastore
  putstatic review/SiD T [I
  return
.end
.method public static f ()I
  getstatic review/SiD T [I
  iconst_0
  iaload
  ireturn
.end
