// achates-fixture
// source: jvm-spec
// feature: AllStaticNew
// compilers: assembler
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// method: make(I)I

; `new` of a class that declares all eleven Object names as static (docs/ir-spec.md L31). `AllStaticNewT` is an object class of kind
; `class`, public, in the caller's package. L31 needs Link(AllStaticNewT) to say linked, and the JVM links it: ACCEPT. Not linked would
; refuse `make` with `UNSUPPORTED_INSN:new`; the class's own bytes give no ground for that.
; `make` allocates the object through the constructor `<init>(I)V`, keeps it in a local and returns its argument; the constructor is a
; callee of the run and is lifted (L33), and its `putfield` of `this` is linked (L32, Link(AllStaticNewT) again, the same memo key).
; The class `AllStaticNewT` declares all eleven methods of `java.lang.Object` under their names and descriptors, every one `static`:
; getClass()Ljava/lang/Class;, hashCode()I, equals(Ljava/lang/Object;)Z, clone()Ljava/lang/Object;, toString()Ljava/lang/String;,
; notify()V, notifyAll()V, wait()V, wait(J)V, wait(JI)V and finalize()V. No compiler writes it (javac rejects a static method that hides
; an instance method), but JVMS 4.6 and 5.4.5 allow it: a static method overrides nothing, and the JVM loads, verifies and links the class.
; The class is at version 61, so the verifier is the type-checking one and docs/ir-spec.md's `VERIFIER_CHOICE` (major version 50) does not
; apply. Its name, its superclass `java/lang/Object` and its fields are plain (2.2), so it is an object class (2.6).
.class spec/AllStaticNew 61
.method public static make (I)I
  new spec/AllStaticNewT
  dup
  iload_0
  invokespecial spec/AllStaticNewT <init> (I)V
  astore_1
  iload_0
  ireturn
.end
.class spec/AllStaticNewT 61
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
  putfield spec/AllStaticNewT v I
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
