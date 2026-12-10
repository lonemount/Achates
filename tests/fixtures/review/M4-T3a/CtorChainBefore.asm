// achates-fixture
// source: promoted:review-M4-T3a
// feature: CtorChainBefore
// compilers: assembler
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:field-nonnull, rule:fresh-allocations
// method: boxBefore(I)I
// bound: #0 in 0..4
// method: ptBefore(Lreview/Wrap;I)I
// method: Box#<init>(I)V
// bound: #0 in 0..4
// method: Box#<init>(J)V
// bound: #0 in 0..4
// method: Pt#<init>(ILreview/Wrap;B)V
// method: Pt#<init>(JLreview/Wrap;)V

; Reviewer fixture (M4-T3a, round 2; question 1 of the request, and section 9 for M4-T4b). The verifier lets a constructor
; write a field of its own class through `this` *before* it calls another constructor of the class (JVMS 4.10.1.9,
; putfield on uninitializedThis; docs/ir-spec.md L32 lifts it "like any other"), and the callee of `this(...)` then runs on
; an object that is no longer all zeros. docs/ownership.md section 2 says it right: the receiver of `this(...)` hands over
; "the object so far", and the callee starts from the tree it was handed. Section 9, which the emitter reads, says the
; opposite in one bullet: "a constructor starts from a default-initialised object", and "the call replaces that root's tree
; with the constructor's result". An emitter that follows section 9's words loses the write: here Box(long) sets x = 7 and
; then calls Box(int), which writes only w; the JVM's object has x = 7, and a constructor that starts from the default has
; x = 0. Pt(long, Wrap) does the same in a value class whose callee leaks the receiver: the JVM's w.pt.y and q.y are 9.
; The text's checker accepts all four constructors (the store before this(...) is a store into the receiver with L false;
; nothing is written after the chain), and the pins and the JVM comparison hold the accepts to section 2's reading.
; No compiler of the pinned versions writes a statement before this(...) (JDK 21; JEP 447 is later).
.class final review/CtorChainBefore 61
.method public static boxBefore (I)I
  new review/Box
  dup
  iload 0
  i2l
  invokespecial review/Box <init> (J)V
  astore 1
  aload 1
  getfield review/Box x I
  aload 1
  getfield review/Box w [I
  arraylength
  iadd
  ireturn
.end
.method public static ptBefore (Lreview/Wrap;I)I
  new review/Pt
  dup
  iload 1
  i2l
  aload 0
  invokespecial review/Pt <init> (JLreview/Wrap;)V
  astore 2
  aload 0
  getfield review/Wrap pt Lreview/Pt;
  getfield review/Pt y I
  aload 2
  getfield review/Pt y I
  iadd
  ireturn
.end
.class final review/Box 61
.field x I
.field w [I
.method public <init> (I)V
  aload 0
  invokespecial java/lang/Object <init> ()V
  aload 0
  iload 1
  newarray int
  putfield review/Box w [I
  return
.end
.method public <init> (J)V
  aload 0
  bipush 7
  putfield review/Box x I
  aload 0
  lload 1
  l2i
  invokespecial review/Box <init> (I)V
  return
.end
.class final review/Pt 61
.field final x I
.field final y I
.method public <init> (ILreview/Wrap;B)V
  aload 0
  invokespecial java/lang/Object <init> ()V
  aload 0
  iload 1
  putfield review/Pt x I
  aload 2
  aload 0
  putfield review/Wrap pt Lreview/Pt;
  return
.end
.method public <init> (JLreview/Wrap;)V
  aload 0
  bipush 9
  putfield review/Pt y I
  aload 0
  lload 1
  l2i
  aload 3
  iconst_0
  invokespecial review/Pt <init> (ILreview/Wrap;B)V
  return
.end
.method public static gen (I)Lreview/Pt;
  new review/Pt
  dup
  iload 0
  new review/Wrap
  dup
  invokespecial review/Wrap <init> ()V
  iconst_0
  invokespecial review/Pt <init> (ILreview/Wrap;B)V
  areturn
.end
.class final review/Wrap 61
.field pt Lreview/Pt;
.field n I
.method public <init> ()V
  aload 0
  invokespecial java/lang/Object <init> ()V
  return
.end
