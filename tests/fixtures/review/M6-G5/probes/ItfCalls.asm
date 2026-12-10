; Reviewer probe for M6-G5 (no fixture marker: run.sh writes the header and judges it in a scratch root). Every call form that the
; listing's new `itf` operand (docs/fixture-format.md 7) makes expressible on a class owner, each beside its Methodref control:
; an analysed static method (L19 (a)), four E1 rows that JdkItfMethodref does not hold (7.2 E2 item 2), the Kotlin null tests (L29),
; an analysed constructor, `this(...)`, `super.m()` and a private method (L33, L34 (a)), `Object.<init>` and `Record.<init>` (L33),
; a platform exception's constructors and an analysed exception's super call (L35, L35 (b)). Resolution of an interface method on a
; class throws IncompatibleClassChangeError (JVMS 5.4.3.4), so each `itf` call has no model; tools/Jvm6g.java checks that on the JVM.
.class final spec/ItfCalls 52
.method public static id (I)I
  iload_0
  ireturn
.end
.method public static ownRef (I)I
  iload_0
  invokestatic spec/ItfCalls id (I)I
  ireturn
.end
.method public static ownItf (I)I
  iload_0
  invokestatic spec/ItfCalls id (I)I itf
  ireturn
.end
.method public static absJRef (J)J
  lload_0
  invokestatic java/lang/Math abs (J)J
  lreturn
.end
.method public static absJItf (J)J
  lload_0
  invokestatic java/lang/Math abs (J)J itf
  lreturn
.end
.method public static rotRef (JI)J
  lload_0
  iload_2
  invokestatic java/lang/Long rotateLeft (JI)J
  lreturn
.end
.method public static rotItf (JI)J
  lload_0
  iload_2
  invokestatic java/lang/Long rotateLeft (JI)J itf
  lreturn
.end
.method public static fillRef ([II)V
  aload_0
  iload_1
  invokestatic java/util/Arrays fill ([II)V
  return
.end
.method public static fillItf ([II)V
  aload_0
  iload_1
  invokestatic java/util/Arrays fill ([II)V itf
  return
.end
.method public static copyOfRef ([II)[I
  aload_0
  iload_1
  invokestatic java/util/Arrays copyOf ([II)[I
  areturn
.end
.method public static copyOfItf ([II)[I
  aload_0
  iload_1
  invokestatic java/util/Arrays copyOf ([II)[I itf
  areturn
.end
.method public static nnRef ([I)I
  aload_0
  invokestatic kotlin/jvm/internal/Intrinsics checkNotNull (Ljava/lang/Object;)V
  iconst_1
  ireturn
.end
.method public static nnItf ([I)I
  aload_0
  invokestatic kotlin/jvm/internal/Intrinsics checkNotNull (Ljava/lang/Object;)V itf
  iconst_1
  ireturn
.end
.method public static paramRef ([I)I
  aload_0
  ldc "a"
  invokestatic kotlin/jvm/internal/Intrinsics checkNotNullParameter (Ljava/lang/Object;Ljava/lang/String;)V
  iconst_1
  ireturn
.end
.method public static paramItf ([I)I
  aload_0
  ldc "a"
  invokestatic kotlin/jvm/internal/Intrinsics checkNotNullParameter (Ljava/lang/Object;Ljava/lang/String;)V itf
  iconst_1
  ireturn
.end
.method public static exprItf ([I)I
  aload_0
  ldc "f()"
  invokestatic kotlin/jvm/internal/Intrinsics checkNotNullExpressionValue (Ljava/lang/Object;Ljava/lang/String;)V itf
  iconst_1
  ireturn
.end
.method public static nn2Itf ([I)I
  aload_0
  ldc "m"
  invokestatic kotlin/jvm/internal/Intrinsics checkNotNull (Ljava/lang/Object;Ljava/lang/String;)V itf
  iconst_1
  ireturn
.end
.method public static newRef ()I
  new spec/ItfBox
  dup
  invokespecial spec/ItfBox <init> ()V
  pop
  iconst_1
  ireturn
.end
.method public static newItf ()I
  new spec/ItfBox
  dup
  invokespecial spec/ItfBox <init> ()V itf
  pop
  iconst_1
  ireturn
.end
.method public static privRef ()I
  new spec/ItfBox
  dup
  invokespecial spec/ItfBox <init> ()V
  invokevirtual spec/ItfBox callPrivRef ()I
  ireturn
.end
.method public static privItf ()I
  new spec/ItfBox
  dup
  invokespecial spec/ItfBox <init> ()V
  invokevirtual spec/ItfBox callPrivItf ()I
  ireturn
.end
.method public static thisRef ()I
  new spec/ItfTwo
  dup
  iconst_1
  invokespecial spec/ItfTwo <init> (I)V
  pop
  iconst_1
  ireturn
.end
.method public static thisItf ()I
  new spec/ItfTwo
  dup
  lconst_1
  invokespecial spec/ItfTwo <init> (J)V
  pop
  iconst_1
  ireturn
.end
.method public static superRef ()I
  new spec/ItfSub
  dup
  invokespecial spec/ItfSub <init> ()V
  invokevirtual spec/ItfSub viaRef ()I
  ireturn
.end
.method public static superItf ()I
  new spec/ItfSub
  dup
  invokespecial spec/ItfSub <init> ()V
  invokevirtual spec/ItfSub viaItf ()I
  ireturn
.end
.method public static objItf ()I
  new spec/ItfObj
  dup
  invokespecial spec/ItfObj <init> ()V
  pop
  iconst_1
  ireturn
.end
.method public static recItf ()I
  new spec/ItfRec
  dup
  invokespecial spec/ItfRec <init> ()V
  pop
  iconst_1
  ireturn
.end
.method public static throwRef ()V
  new java/lang/IllegalStateException
  dup
  invokespecial java/lang/IllegalStateException <init> ()V
  athrow
.end
.method public static throwItf ()V
  new java/lang/IllegalStateException
  dup
  invokespecial java/lang/IllegalStateException <init> ()V itf
  athrow
.end
.method public static throwMsgRef ()V
  new java/lang/IllegalStateException
  dup
  ldc "m"
  invokespecial java/lang/IllegalStateException <init> (Ljava/lang/String;)V
  athrow
.end
.method public static throwMsgItf ()V
  new java/lang/IllegalStateException
  dup
  ldc "m"
  invokespecial java/lang/IllegalStateException <init> (Ljava/lang/String;)V itf
  athrow
.end
.method public static throwOwnRef ()V
  new spec/ItfExnOk
  dup
  invokespecial spec/ItfExnOk <init> ()V
  athrow
.end
.method public static throwOwnItf ()V
  new spec/ItfExn
  dup
  invokespecial spec/ItfExn <init> ()V
  athrow
.end
.class final spec/ItfBox 52
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.method private priv ()I
  bipush 7
  ireturn
.end
.method public callPrivRef ()I
  aload_0
  invokespecial spec/ItfBox priv ()I
  ireturn
.end
.method public callPrivItf ()I
  aload_0
  invokespecial spec/ItfBox priv ()I itf
  ireturn
.end
.class final spec/ItfTwo 52
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.method public <init> (I)V
  aload_0
  invokespecial spec/ItfTwo <init> ()V
  return
.end
.method public <init> (J)V
  aload_0
  invokespecial spec/ItfTwo <init> ()V itf
  return
.end
.class spec/ItfBase 52
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.method public m ()I
  iconst_5
  ireturn
.end
.class final spec/ItfSub 52
.super spec/ItfBase
.method public <init> ()V
  aload_0
  invokespecial spec/ItfBase <init> ()V
  return
.end
.method public viaRef ()I
  aload_0
  invokespecial spec/ItfBase m ()I
  ireturn
.end
.method public viaItf ()I
  aload_0
  invokespecial spec/ItfBase m ()I itf
  ireturn
.end
.class final spec/ItfObj 52
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V itf
  return
.end
.class final spec/ItfRec 52
.super java/lang/Record
.method public <init> ()V
  aload_0
  invokespecial java/lang/Record <init> ()V itf
  return
.end
.class final spec/ItfExnOk 52
.super java/lang/RuntimeException
.method public <init> ()V
  aload_0
  invokespecial java/lang/RuntimeException <init> ()V
  return
.end
.class final spec/ItfExn 52
.super java/lang/RuntimeException
.method public <init> ()V
  aload_0
  invokespecial java/lang/RuntimeException <init> ()V itf
  return
.end
