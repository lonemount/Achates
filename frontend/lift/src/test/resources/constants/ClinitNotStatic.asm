; Probe F2 of review M5-T1a step 0 (docs/reviews/M5-T1a.md): which method is "its <clinit>"? Below class-file version 51 the
; JVM runs a method named <clinit> with descriptor ()V as the class initializer whatever its flags (JVMS 2.9.2: the ACC_STATIC
; requirement is for version 51.0 and above; HotSpot 21 sets the flags to ACC_STATIC below 51, and runs the method even when it
; says ACC_ABSTRACT, tools/Probe5.java's generated ClockInit3). Not a judged fixture (no marker).
;
; D3 reads "D has no <clinit>, or its <clinit>: ...", and does not say how the initializer is found. Read as "the static method
; <clinit>()V" (how a class file reader usually finds it), ClockInit has no <clinit>, so D2 to D5 hold (an array field of type
; [J, superclass java/lang/Object, no superinterface), and D4 extracts T: a value that the clock wrote. ClockInit2 has a
; <clinit>(I)V that is in the form and that the JVM never runs (below 51 it is of no consequence; at 51 and above it is a
; ClassFormatError), before a private final synchronized <clinit>()V that the JVM runs: read as "the first method named <clinit>"
; or "the static one", the form admits it. On the pinned JVM (run.sh) both classes initialize, and T[0] differs between two fresh
; loaders: the constant depends on JVM state (the clock), and `extract` twice differs.
; At version 51 and above the same method without ACC_STATIC is a ClassFormatError (measured at 51 and 52), so no class there has
; this question. Read as JVMS 2.9.2 says (by name and descriptor, flags ignored below 51), the form refuses both classes: their
; <clinit>()V calls System.nanoTime.
; What would hold it: say in D3 that the initializer is the method named <clinit> with descriptor ()V, whatever its flags below
; version 51; or apply D3 to every method named <clinit>.
; Round 2 (the redesign): D3 reads every method named <clinit>: ClockInit, ClockInit2 and ClockInit3 are outside (invokestatic). F2 handled.
.class review/ClockInit 49
.field public static final T [J
.method public <clinit> ()V
  iconst_1
  newarray long
  dup
  iconst_0
  invokestatic java/lang/System nanoTime ()J
  lastore
  putstatic review/ClockInit T [J
  return
.end
.method public static f ()J
  getstatic review/ClockInit T [J
  iconst_0
  laload
  lreturn
.end

.class review/ClockInit2 49
.field public static final T [J
.method static <clinit> (I)V
  return
.end
.method private final synchronized <clinit> ()V
  iconst_1
  newarray long
  dup
  iconst_0
  invokestatic java/lang/System nanoTime ()J
  lastore
  putstatic review/ClockInit2 T [J
  return
.end
.method public static f ()J
  getstatic review/ClockInit2 T [J
  iconst_0
  laload
  lreturn
.end
