; Note N4 of review M5-T2a, the text's round 1 (docs/reviews/M5-T2a.md). Not a judged fixture (no marker); run.sh --deep runs it.
;
; docs/ir-spec.md 2.6's new word: "For a java.* class, the source is the JDK image even when a class file with that name is on the
; application class path. The pinned application loader delegates to its parents, and ClassLoader.defineClass prohibits such a
; definition by an application loader." The reason holds for more than java.*: the application loader sends a class of any package
; of a named module of the boot layer to that module's loader, and never searches the class path for it. Four classes that the image
; does not have, in java.lang, jdk.internal.misc (java.base), sun.misc (jdk.unsupported) and javax.crypto (java.base), each with a
; static bar(I)I, and a caller of each. On the pinned JVM, `java -cp` gives NoClassDefFoundError for all four; a fresh URLClassLoader
; whose parent is the platform loader gives SecurityException for java.lang.Foo and runs the other three (7, 8, 9). Today's lifter
; stops on java.lang.Foo (the link check's SecurityException) and lifts the other three and their callers, which the checker
; accepts. Such an execution under the application loader breaks standing condition 1 ("the JVM runs the bytes that Achates read"),
; so the claim says nothing about it: vacuous, not wrong. Older than the diff; a word for a later text.
.class final java/lang/Foo 52
.method public static bar (I)I
  iload_0
  iconst_1
  iadd
  ireturn
.end

.class final jdk/internal/misc/Foo 52
.method public static bar (I)I
  iload_0
  iconst_2
  iadd
  ireturn
.end

.class final sun/misc/Foo 52
.method public static bar (I)I
  iload_0
  iconst_3
  iadd
  ireturn
.end

.class final javax/crypto/Foo 52
.method public static bar (I)I
  iload_0
  iconst_4
  iadd
  ireturn
.end

.class review/UseFoo 52
.method public static fj (I)I
  iload_0
  invokestatic java/lang/Foo bar (I)I
  ireturn
.end
.method public static fk (I)I
  iload_0
  invokestatic jdk/internal/misc/Foo bar (I)I
  ireturn
.end
.method public static fs (I)I
  iload_0
  invokestatic sun/misc/Foo bar (I)I
  ireturn
.end
.method public static fx (I)I
  iload_0
  invokestatic javax/crypto/Foo bar (I)I
  ireturn
.end
