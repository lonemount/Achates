; Probes of review M5-T1a step 0, round 2 (docs/reviews/M5-T1a.md, "Step 0, round 2"): D2's new clause "Only the initializer
; writes F": "No method of D whose name is not <clinit> has a putstatic with F's name and descriptor, whatever class the instruction
; names", and "No other class can write F at any version (JVMS 6.5, putstatic)". Not a judged fixture (no marker).
;
; Each class sets T = {1} by a <clinit> in the form, and has a static reset() that tries to replace T with {99}. run.sh prints what
; the JVM does for f(), reset(), f() in one fresh loader.
;   InitWrite (52)   reset() runs `new InitWrite`, whose <init> does putstatic T. The scan reads <init> (its name is not <clinit>):
;                    outside. JVM: 1, then 99.
;   SubWrite (52)    reset() does `putstatic review/SubWriteE T [I`, a subclass's name; it resolves to SubWrite.T. The scan reads
;                    the name and descriptor whatever the class: outside. JVM: 1, then 99.
;   UnsafeWrite (52) and UnsafeWrite65 (65): reset() writes T through sun.misc.Unsafe (staticFieldBase, staticFieldOffset,
;                    putObject), with no putstatic. The scan finds nothing, so D2 holds and the form admits the class. JVM: 1, then
;                    99, at 52 and at 65: ACC_FINAL does not stop it at any version, and any class could do the same.
;                    A note, not a finding: a lifted reset() is refused (a call of code with no model), so only code outside the
;                    activation can run it, before the entry, and then part 1 of extracted_constants fails (the run is outside A),
;                    as for step 0's N1. But the text's reading of the clause, "PLAN 7's 'never written anywhere in the closed world',
;                    read from D's bytes", and "No other class can write F at any version" are too strong: D's bytes, and any
;                    other class's, write F here.
; tools/Probe5.java adds the generated MhWrite52 and MhWrite53 (an `ldc` of a CONSTANT_MethodHandle REF_putStatic of T, invoked in
; reset()): the JVM refuses that road at every version (IllegalAccessError, "unexpected set of a final field"), so the scan needs
; no clause for it.
.class review/InitWrite 52
.field public static final T [I
.method static <clinit> ()V
  iconst_1
  newarray int
  dup
  iconst_0
  iconst_1
  iastore
  putstatic review/InitWrite T [I
  return
.end
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  iconst_1
  newarray int
  dup
  iconst_0
  bipush 99
  iastore
  putstatic review/InitWrite T [I
  return
.end
.method public static reset ()V
  new review/InitWrite
  dup
  invokespecial review/InitWrite <init> ()V
  pop
  return
.end
.method public static f ()I
  getstatic review/InitWrite T [I
  iconst_0
  iaload
  ireturn
.end

.class review/SubWrite 52
.field public static final T [I
.method static <clinit> ()V
  iconst_1
  newarray int
  dup
  iconst_0
  iconst_1
  iastore
  putstatic review/SubWrite T [I
  return
.end
.method public static reset ()V
  iconst_1
  newarray int
  dup
  iconst_0
  bipush 99
  iastore
  putstatic review/SubWriteE T [I
  return
.end
.method public static f ()I
  getstatic review/SubWrite T [I
  iconst_0
  iaload
  ireturn
.end

.class review/SubWriteE 52
.super review/SubWrite

.class review/UnsafeWrite 52
.field public static final T [I
.method static <clinit> ()V
  iconst_1
  newarray int
  dup
  iconst_0
  iconst_1
  iastore
  putstatic review/UnsafeWrite T [I
  return
.end
.method public static reset ()V
  ldc class sun/misc/Unsafe
  ldc "theUnsafe"
  invokevirtual java/lang/Class getDeclaredField (Ljava/lang/String;)Ljava/lang/reflect/Field;
  astore_0
  aload_0
  iconst_1
  invokevirtual java/lang/reflect/Field setAccessible (Z)V
  aload_0
  aconst_null
  invokevirtual java/lang/reflect/Field get (Ljava/lang/Object;)Ljava/lang/Object;
  checkcast sun/misc/Unsafe
  astore_1
  ldc class review/UnsafeWrite
  ldc "T"
  invokevirtual java/lang/Class getDeclaredField (Ljava/lang/String;)Ljava/lang/reflect/Field;
  astore_2
  aload_1
  aload_1
  aload_2
  invokevirtual sun/misc/Unsafe staticFieldBase (Ljava/lang/reflect/Field;)Ljava/lang/Object;
  aload_1
  aload_2
  invokevirtual sun/misc/Unsafe staticFieldOffset (Ljava/lang/reflect/Field;)J
  iconst_1
  newarray int
  dup
  iconst_0
  bipush 99
  iastore
  invokevirtual sun/misc/Unsafe putObject (Ljava/lang/Object;JLjava/lang/Object;)V
  return
.end
.method public static f ()I
  getstatic review/UnsafeWrite T [I
  iconst_0
  iaload
  ireturn
.end

.class review/UnsafeWrite65 65
.field public static final T [I
.method static <clinit> ()V
  iconst_1
  newarray int
  dup
  iconst_0
  iconst_1
  iastore
  putstatic review/UnsafeWrite65 T [I
  return
.end
.method public static reset ()V
  ldc class sun/misc/Unsafe
  ldc "theUnsafe"
  invokevirtual java/lang/Class getDeclaredField (Ljava/lang/String;)Ljava/lang/reflect/Field;
  astore_0
  aload_0
  iconst_1
  invokevirtual java/lang/reflect/Field setAccessible (Z)V
  aload_0
  aconst_null
  invokevirtual java/lang/reflect/Field get (Ljava/lang/Object;)Ljava/lang/Object;
  checkcast sun/misc/Unsafe
  astore_1
  ldc class review/UnsafeWrite65
  ldc "T"
  invokevirtual java/lang/Class getDeclaredField (Ljava/lang/String;)Ljava/lang/reflect/Field;
  astore_2
  aload_1
  aload_1
  aload_2
  invokevirtual sun/misc/Unsafe staticFieldBase (Ljava/lang/reflect/Field;)Ljava/lang/Object;
  aload_1
  aload_2
  invokevirtual sun/misc/Unsafe staticFieldOffset (Ljava/lang/reflect/Field;)J
  iconst_1
  newarray int
  dup
  iconst_0
  bipush 99
  iastore
  invokevirtual sun/misc/Unsafe putObject (Ljava/lang/Object;JLjava/lang/Object;)V
  return
.end
.method public static f ()I
  getstatic review/UnsafeWrite65 T [I
  iconst_0
  iaload
  ireturn
.end
