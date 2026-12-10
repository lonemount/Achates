// achates-fixture
// source: jvm-spec
// feature: AllStaticField
// compilers: assembler
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// method: read(Lspec/AllStaticFieldT;)I
// method: AllStaticFieldT#<init>(I)V

; `getfield` and `putfield` whose owner declares all eleven Object names as static (docs/ir-spec.md L32). The owner `AllStaticFieldT` must
; be loaded and linked by Link(owner); the JVM links it, so it says linked, and the instruction is linked when the field `v` is found in
; `AllStaticFieldT` (own field, not static, a public instance field of an analysed class of the class set). ACCEPT, both:
; `read` is a `getfield` of the parameter's field, and `AllStaticFieldT#<init>(I)V` is a `putfield` of `this` in a constructor. Not linked
; would refuse them with `UNSUPPORTED_INSN:getfield` and `UNSUPPORTED_INSN:putfield`; the class gives no ground for it.
; The class `AllStaticFieldT` declares all eleven methods of `java.lang.Object` under their names and descriptors, every one `static`:
; getClass()Ljava/lang/Class;, hashCode()I, equals(Ljava/lang/Object;)Z, clone()Ljava/lang/Object;, toString()Ljava/lang/String;,
; notify()V, notifyAll()V, wait()V, wait(J)V, wait(JI)V and finalize()V. No compiler writes it (javac rejects a static method that hides
; an instance method), but JVMS 4.6 and 5.4.5 allow it: a static method overrides nothing, and the JVM loads, verifies and links the class.
; The class is at version 61, so the verifier is the type-checking one and docs/ir-spec.md's `VERIFIER_CHOICE` (major version 50) does not
; apply. Its name, its superclass `java/lang/Object` and its fields are plain (2.2), so it is an object class (2.6).
.class spec/AllStaticField 61
.method public static read (Lspec/AllStaticFieldT;)I
  aload_0
  getfield spec/AllStaticFieldT v I
  ireturn
.end
.class spec/AllStaticFieldT 61
.field public v I
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.method public <init> (I)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  aload_0
  iload_1
  putfield spec/AllStaticFieldT v I
  return
.end
.method public static getClass ()Ljava/lang/Class;
  aconst_null
  areturn
.end
.method public static hashCode ()I
  bipush 7
  ireturn
.end
.method public static equals (Ljava/lang/Object;)Z
  iconst_0
  ireturn
.end
.method public static clone ()Ljava/lang/Object;
  aconst_null
  areturn
.end
.method public static toString ()Ljava/lang/String;
  aconst_null
  areturn
.end
.method public static notify ()V
  return
.end
.method public static notifyAll ()V
  return
.end
.method public static wait ()V
  return
.end
.method public static wait (J)V
  return
.end
.method public static wait (JI)V
  return
.end
.method public static finalize ()V
  return
.end
