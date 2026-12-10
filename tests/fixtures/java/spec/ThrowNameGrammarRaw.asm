// achates-fixture
// source: jvm-spec
// feature: ThrowNameGrammarRaw
// compilers: assembler
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: throwDollar(I)I
// method: throwUnderscore(I)I
// method: throwNested(I)I
// method: throwCond(I)I
// method: throwDigit(I)I
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lspec/1Err;, UNKNOWN_EXTERNAL:spec.1Err#<init>()V
// evidence: none
// method: throwHyphen(I)I
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lspec/Err-X;, UNKNOWN_EXTERNAL:spec.Err-X#<init>()V
// evidence: none
// method: throwPkgDigit(I)I
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lspec/9p/Err;, UNKNOWN_EXTERNAL:spec.9p.Err#<init>()V
// evidence: none
// method: throwHash(I)I
// verdict: REJECT
// reason: UNSUPPORTED_INSN:new, UNSUPPORTED_INSN:invokespecial
// evidence: none

; The class of a thrown exception is the only thing that the model keeps of it (docs/promise/same-behavior.md 2; docs/ir-spec.md L35),
; so a thrown class must be one whose name the value format can spell: a modeled exception class has a binary name of ASCII identifier
; segments `[A-Za-z_$][A-Za-z0-9_$]*` joined by single dots (docs/ir-spec.md 2.6; docs/value-format.md section 7). A name that the JVM
; and 2.2 allow but that grammar does not (a segment that starts with a digit, a `-`, a non-ASCII letter) names an analysed throwable
; class that can be written and is not modeled: its `new` is `UNSUPPORTED_TYPE:L<class>;` and its constructor call has no model,
; `UNKNOWN_EXTERNAL:<callee id>` (L35; the same two codes as an application exception whose constructor writes a field). Java
; source cannot start a name with a digit or hold a `-`, so these are assembled; `ThrowNameGrammar` has the non-ASCII names.
; REJECT: `spec/1Err`, `spec/Err-X`, `spec/9p/Err` (a digit-leading package segment). `spec/Err#` cannot be written at all (2.2 forbids
; `#`): a `new` of a class that cannot be written is `UNSUPPORTED_INSN:new`, and its constructor's id does not fit 2.2, which is
; `UNSUPPORTED_INSN:invokespecial` (section 7).
; ACCEPT, the names that the grammar does allow and that Java uses: `$` at the start (`spec/$Err_`), `_` at the start (`spec/_Err`),
; and the `$` of a nested class (`spec/Outer$Err`, with no class `Outer` in the listing; the name is all that the model sees).
.class spec/ThrowNameGrammarRaw 52
.method public static throwDollar (I)I
  new spec/$Err_
  dup
  invokespecial spec/$Err_ <init> ()V
  athrow
.end
.method public static throwUnderscore (I)I
  new spec/_Err
  dup
  invokespecial spec/_Err <init> ()V
  athrow
.end
.method public static throwNested (I)I
  new spec/Outer$Err
  dup
  invokespecial spec/Outer$Err <init> ()V
  athrow
.end
.method public static throwDigit (I)I
  new spec/1Err
  dup
  invokespecial spec/1Err <init> ()V
  athrow
.end
.method public static throwHyphen (I)I
  new spec/Err-X
  dup
  invokespecial spec/Err-X <init> ()V
  athrow
.end
.method public static throwPkgDigit (I)I
  new spec/9p/Err
  dup
  invokespecial spec/9p/Err <init> ()V
  athrow
.end
.method public static throwHash (I)I
  new spec/Err#
  dup
  invokespecial spec/Err# <init> ()V
  athrow
.end
.method public static throwCond (I)I
  iload_0
  ifge L1
  new spec/$Err_
  dup
  invokespecial spec/$Err_ <init> ()V
  athrow
L1:
  iload_0
  ireturn
.end
.class final spec/$Err_ 52
.super java/lang/RuntimeException
.method public <init> ()V
  aload_0
  invokespecial java/lang/RuntimeException <init> ()V
  return
.end
.class final spec/_Err 52
.super java/lang/RuntimeException
.method public <init> ()V
  aload_0
  invokespecial java/lang/RuntimeException <init> ()V
  return
.end
.class final spec/Outer$Err 52
.super java/lang/RuntimeException
.method public <init> ()V
  aload_0
  invokespecial java/lang/RuntimeException <init> ()V
  return
.end
.class final spec/1Err 52
.super java/lang/RuntimeException
.method public <init> ()V
  aload_0
  invokespecial java/lang/RuntimeException <init> ()V
  return
.end
.class final spec/Err-X 52
.super java/lang/RuntimeException
.method public <init> ()V
  aload_0
  invokespecial java/lang/RuntimeException <init> ()V
  return
.end
.class final spec/9p/Err 52
.super java/lang/RuntimeException
.method public <init> ()V
  aload_0
  invokespecial java/lang/RuntimeException <init> ()V
  return
.end
.class final spec/Err# 52
.super java/lang/RuntimeException
.method public <init> ()V
  aload_0
  invokespecial java/lang/RuntimeException <init> ()V
  return
.end
