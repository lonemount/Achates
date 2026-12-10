// achates-fixture
// source: jvm-spec
// feature: AllStaticLink
// compilers: assembler
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// method: inc(I)I
// method: hashCode()I

; Link(C) of the method's own class (docs/ir-spec.md L12). Both methods are ordinary static methods of a class that declares all eleven
; names of Object's methods as static, `AllStaticLink` itself. L12 asks Link(AllStaticLink), whose outcome is a function of the class's
; name, the bytes and the pinned JDK (the verifier is not asked of a class at version 61 beyond the link): the JVM links the class (the
; static methods are no member that Link resolves, and the load runs no initializer), so Link says linked and the methods are lifted.
; ACCEPT, both: `inc` adds one to its argument. `hashCode()I` is an entry whose name is Object's and which is static: it returns 7, the
; method of this class and not Object's, since a static method is selected by its own name and descriptor.
; The class `AllStaticLink` declares all eleven methods of `java.lang.Object` under their names and descriptors, every one `static`:
; getClass()Ljava/lang/Class;, hashCode()I, equals(Ljava/lang/Object;)Z, clone()Ljava/lang/Object;, toString()Ljava/lang/String;,
; notify()V, notifyAll()V, wait()V, wait(J)V, wait(JI)V and finalize()V. No compiler writes it (javac rejects a static method that hides
; an instance method), but JVMS 4.6 and 5.4.5 allow it: a static method overrides nothing, and the JVM loads, verifies and links the class.
; The class is at version 61, so the verifier is the type-checking one and docs/ir-spec.md's `VERIFIER_CHOICE` (major version 50) does not
; apply. Its name, its superclass `java/lang/Object` and its fields are plain (2.2), so it is an object class (2.6).
.class spec/AllStaticLink 61
.method public static inc (I)I
  iload_0
  iconst_1
  iadd
  ireturn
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
