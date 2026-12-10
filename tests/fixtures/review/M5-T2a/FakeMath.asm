; Probe P2 of review M5-T2a step 0 (docs/reviews/M5-T2a.md): E2's "its class is a platform class (where the class was read from,
; as docs/ir-spec.md 7.1 says)" with a class file named java/lang/Math on the program's class path. Not a judged fixture (no
; marker). A pass, as the lifter reads it today, with a word for the text.
;
; The class path holds a java/lang/Math whose abs(I)I returns 42, and review/UseMath.f(I)I calls Math.abs. The JVM never runs the
; file: the application loader asks its parent first, and no loader but the boot loader may define a class of java.* (JVMS 5.3,
; "prohibited package"). On the pinned JVM f(-5) returns 5, from the JDK's Math (tools/Probe2a.java --e2). Today's lifter agrees:
; java.lang.Math#abs(I)I has no record and the call is UNKNOWN_EXTERNAL, the platform callee's refusal (run.sh's extract line), so
; it reads the class as the JDK's, not as an analysed class of the class path. Under E2 the call links to the model of Math.abs,
; which is what the JVM runs. The text should say so in 2.6's words: a class file of the class path whose name is a class of the
; JDK is the JDK's class, since the JVM never loads it (2.6 says "where a class was read from decides it, never its name").
.class final java/lang/Math 52
.method public static abs (I)I
  bipush 42
  ireturn
.end

.class review/UseMath 52
.method public static f (I)I
  iload_0
  invokestatic java/lang/Math abs (I)I
  ireturn
.end
