// achates-fixture
// source: promoted:review-M4-T16c
// feature: LeafRecordSuper
// compilers: assembler
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:type-classes
// method: useQ(Lreview/Q;)I
// method: Q#<init>(I)V
// method: useR(Lreview/R;)I
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lreview/R;
// evidence: none
// method: R#<init>(I)V
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lreview/R;
// evidence: none

; Reviewer fixture (M4-T16c, round 1): a class of kind `class` whose super is java/lang/Record, which no Java compiler
; writes (a record is final) and which the pinned HotSpot loads and runs (tools/Facts16.java). docs/ownership.md section 3
; makes it open: a leaf class needs `super` java.lang.Object, a final class needs kind `final`. Section 10's first row,
; which says what waits, lists "classes with a superclass other than Object and Record", "a non-final class that an
; analysed class extends", abstract classes and interfaces, and not this shape: the finding of the review (the verdict is
; the sound one; the row should name it). `Q` is the same class with super java/lang/Object: a leaf class, so useQ is
; accepted with `closed_world`. Q's constructor with no parameters is the harness's default builder (9.1), not judged.
.class review/LeafRecordSuper 61
.method public static useR (Lreview/R;)I
  aload 0
  getfield review/R v I
  ireturn
.end
.method public static useQ (Lreview/Q;)I
  aload 0
  getfield review/Q v I
  ireturn
.end
.class review/R 61
.super java/lang/Record
.field public v I
.method public <init> (I)V
  aload 0
  invokespecial java/lang/Record <init> ()V
  aload 0
  iload 1
  putfield review/R v I
  return
.end
.method public final equals (Ljava/lang/Object;)Z
  iconst_0
  ireturn
.end
.method public final hashCode ()I
  iconst_0
  ireturn
.end
.method public final toString ()Ljava/lang/String;
  ldc "R"
  areturn
.end
.class review/Q 61
.field public v I
.method public <init> ()V
  aload 0
  invokespecial java/lang/Object <init> ()V
  return
.end
.method public <init> (I)V
  aload 0
  invokespecial java/lang/Object <init> ()V
  aload 0
  iload 1
  putfield review/Q v I
  return
.end
