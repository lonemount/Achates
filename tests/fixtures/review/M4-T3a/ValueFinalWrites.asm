// achates-fixture
// source: promoted:review-M4-T3a
// feature: ValueFinalWrites
// compilers: assembler
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:field-nonnull, rule:type-classes
// method: chainOk(Lreview/Wrap;I)I
// method: Pt#<init>(I)V
// method: Pt#<init>(ILreview/Wrap;B)V
// method: Seg#<init>(Lreview/Pt;Lreview/Pt;)V
// method: Pt#<init>(ILreview/Wrap;)V
// verdict: REJECT
// reason: NULLABLE_FIELD
// evidence: none
// method: Pt#<init>(ILreview/Wrap;S)V
// verdict: REJECT
// reason: NULLABLE_FIELD
// evidence: none
// method: Pt#<init>(ILreview/Wrap;C)V
// verdict: REJECT
// reason: NULLABLE_FIELD
// evidence: none
// method: Seg#<init>(Lreview/Pt;Lreview/Seg;)V
// verdict: REJECT
// reason: NULLABLE_FIELD
// evidence: none
// method: chainLeak(Lreview/Wrap;I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:review.Pt#<init>(ILreview/Wrap;)V
// evidence: none
// method: freshShared(Lreview/Wrap;I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:review.Pt#<init>(ILreview/Wrap;S)V
// evidence: none
// method: loopWrite(Lreview/Wrap;I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:review.Pt#<init>(ILreview/Wrap;C)V
// evidence: none
// method: otherSeg(Lreview/Hold;Lreview/Seg;Lreview/Pt;)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:review.Seg#<init>(Lreview/Pt;Lreview/Seg;)V
// evidence: none

; Reviewer fixture (M4-T3a, round 2): the shapes of rules 4 and 5 of docs/ownership.md section 4, "The receiver of a value
; class", that no compiler writes and the verifier accepts (every class here loads under -Xverify:all; tools/Facts2.java runs
; the static methods on the assembled classes and run.sh checks the values). `Pt` (final x, y) and `Seg` (final a, b of
; type Pt) are value classes; `Wrap` and `Hold` owned holders.
;   Pt.<init>(ILreview/Wrap;)V    this(v, w, 0); this.y = 5        rule 5: this(...) is a leave (its callee stores the receiver
;                                 into w.pt), and a final field is written after it; the JVM's w.pt.y is 5 (fact 10 of the note),
;                                 a model that copies at the leak says 0; chainLeak shows it from a static method
;   Pt.<init>(ILreview/Wrap;S)V   Pt t = new Pt(0); w.pt = t; t.x = v; this.x = 0
;                                 rule 4: a final field of the object the constructor has just made, written after the object is
;                                 shared (L32 links it: the method is a constructor of Pt); freshShared returns v on the JVM, 0 in
;                                 a model that copies at w.pt = t
;   Pt.<init>(ILreview/Wrap;C)V   this.x = v; do { this.y = i; w.pt = this; i++ } while (i < 2)
;                                 rule 5 in a loop: the leave at the bottom of the body makes L true at the head, and the store at
;                                 the top is refused in the fixpoint's last pass
;   Seg.<init>(Lreview/Pt;Lreview/Seg;)V   o.a = a; this.a = a; this.b = a
;                                 rule 4 for the *copy* store (the slot has a value-class type): a field of another instance of
;                                 the class; otherSeg returns p.x on the JVM (h.s and s are one object) and s.a.x in a model
;                                 that copies s into h.s and never writes a value-class parameter back
; The accepts beside them: Pt(int) and Pt(int, Wrap, byte) (a leave after the field), Seg(Pt, Pt), and chainOk, which calls
; the second and reads w.pt.x back (v on both sides). The verdicts are the reviewer's reading of the text.
.class final review/ValueFinalWrites 61
.method public static chainLeak (Lreview/Wrap;I)I
  new review/Pt
  dup
  iload 1
  aload 0
  invokespecial review/Pt <init> (ILreview/Wrap;)V
  pop
  aload 0
  getfield review/Wrap pt Lreview/Pt;
  getfield review/Pt y I
  ireturn
.end
.method public static chainOk (Lreview/Wrap;I)I
  new review/Pt
  dup
  iload 1
  aload 0
  iconst_0
  invokespecial review/Pt <init> (ILreview/Wrap;B)V
  pop
  aload 0
  getfield review/Wrap pt Lreview/Pt;
  getfield review/Pt x I
  ireturn
.end
.method public static freshShared (Lreview/Wrap;I)I
  new review/Pt
  dup
  iload 1
  aload 0
  iconst_0
  invokespecial review/Pt <init> (ILreview/Wrap;S)V
  pop
  aload 0
  getfield review/Wrap pt Lreview/Pt;
  getfield review/Pt x I
  ireturn
.end
.method public static loopWrite (Lreview/Wrap;I)I
  new review/Pt
  dup
  iload 1
  aload 0
  iconst_0
  invokespecial review/Pt <init> (ILreview/Wrap;C)V
  pop
  aload 0
  getfield review/Wrap pt Lreview/Pt;
  getfield review/Pt y I
  ireturn
.end
.method public static otherSeg (Lreview/Hold;Lreview/Seg;Lreview/Pt;)I
  aload 0
  aload 1
  putfield review/Hold s Lreview/Seg;
  new review/Seg
  dup
  aload 2
  aload 1
  invokespecial review/Seg <init> (Lreview/Pt;Lreview/Seg;)V
  pop
  aload 0
  getfield review/Hold s Lreview/Seg;
  getfield review/Seg a Lreview/Pt;
  getfield review/Pt x I
  ireturn
.end
.class final review/Pt 61
.field final x I
.field final y I
.method public <init> (I)V
  aload 0
  invokespecial java/lang/Object <init> ()V
  aload 0
  iload 1
  putfield review/Pt x I
  return
.end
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
.method public <init> (ILreview/Wrap;)V
  aload 0
  iload 1
  aload 2
  iconst_0
  invokespecial review/Pt <init> (ILreview/Wrap;B)V
  aload 0
  iconst_5
  putfield review/Pt y I
  return
.end
.method public <init> (ILreview/Wrap;S)V
  aload 0
  invokespecial java/lang/Object <init> ()V
  new review/Pt
  dup
  iconst_0
  invokespecial review/Pt <init> (I)V
  astore 4
  aload 2
  aload 4
  putfield review/Wrap pt Lreview/Pt;
  aload 4
  iload 1
  putfield review/Pt x I
  aload 0
  iconst_0
  putfield review/Pt x I
  return
.end
.method public <init> (ILreview/Wrap;C)V
  aload 0
  invokespecial java/lang/Object <init> ()V
  aload 0
  iload 1
  putfield review/Pt x I
  iconst_0
  istore 4
L:
  aload 0
  iload 4
  putfield review/Pt y I
  aload 2
  aload 0
  putfield review/Wrap pt Lreview/Pt;
  iinc 4 1
  iload 4
  iconst_2
  if_icmplt L
  return
.end
.method public static gen (I)Lreview/Pt;
  new review/Pt
  dup
  iload 0
  invokespecial review/Pt <init> (I)V
  areturn
.end
.class final review/Seg 61
.field final a Lreview/Pt;
.field final b Lreview/Pt;
.method public <init> (Lreview/Pt;Lreview/Pt;)V
  aload 0
  invokespecial java/lang/Object <init> ()V
  aload 0
  aload 1
  putfield review/Seg a Lreview/Pt;
  aload 0
  aload 2
  putfield review/Seg b Lreview/Pt;
  return
.end
.method public <init> (Lreview/Pt;Lreview/Seg;)V
  aload 0
  invokespecial java/lang/Object <init> ()V
  aload 2
  aload 1
  putfield review/Seg a Lreview/Pt;
  aload 0
  aload 1
  putfield review/Seg a Lreview/Pt;
  aload 0
  aload 1
  putfield review/Seg b Lreview/Pt;
  return
.end
.method public static gen (I)Lreview/Seg;
  new review/Seg
  dup
  iload 0
  invokestatic review/Pt gen (I)Lreview/Pt;
  iload 0
  iconst_1
  iadd
  invokestatic review/Pt gen (I)Lreview/Pt;
  invokespecial review/Seg <init> (Lreview/Pt;Lreview/Pt;)V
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
.class final review/Hold 61
.field s Lreview/Seg;
.field n I
.method public <init> ()V
  aload 0
  invokespecial java/lang/Object <init> ()V
  return
.end
