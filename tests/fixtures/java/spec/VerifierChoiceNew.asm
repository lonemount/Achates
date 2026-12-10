// achates-fixture
// source: jvm-spec
// feature: VerifierChoiceNew
// compilers: assembler
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: allocCtor49(I)I
// method: allocCtor51(I)I
// method: allocPop(I)I
// verdict: REJECT
// reason: VERIFIER_CHOICE
// evidence: none
// method: allocSub(I)I
// verdict: REJECT
// reason: VERIFIER_CHOICE
// evidence: none
// method: allocCtor(I)I
// verdict: REJECT
// reason: VERIFIER_CHOICE, UNKNOWN_EXTERNAL:spec.VcNew50#<init>()V
// evidence: none

; PLAN 7: a `new`, where the lifter would link its class, is refused at the instruction with `VERIFIER_CHOICE` when that link would
; verify a class of major version 50 (L31). The methods are in a class at 51 whose own link verifies nothing at 50, so the
; reason is on the `new`, not on the method.
; REJECT: `allocPop` allocates a `VcNew50`, a final class at 50, and drops it (the verifier lets an uninitialized object be
; popped, JVMS 4.10.1.9 `pop`): the one reason is on the `new`. `allocSub` allocates `VcNewSub51`, a class at 51 whose superclass
; `VcNewBase50` is at 50: linking the class takes the superclass. `allocCtor` is the same allocation as javac writes it, with the
; constructor called: the `new` is refused, and the call of `VcNew50.<init>` has a callee that the class row of the paragraph
; refused (every method of a class at 50), so it has no model for the call: `UNKNOWN_EXTERNAL` with the callee's id (7.1).
; ACCEPT, the near-misses: the same allocation and constructor call of classes at 49 and at 51.
; docs/ir-spec.md L31: the JVM's choice is `VERIFIER_CHOICE` at the `new`; 7.1 refuses the caller of a refused callee (`UNKNOWN_EXTERNAL`).
.class spec/VerifierChoiceNew 51
.method public static allocPop (I)I
  new spec/VcNew50
  pop
  iload_0
  ireturn
.end
.method public static allocSub (I)I
  new spec/VcNewSub51
  pop
  iload_0
  ireturn
.end
.method public static allocCtor (I)I
  new spec/VcNew50
  dup
  invokespecial spec/VcNew50 <init> ()V
  pop
  iload_0
  ireturn
.end
.method public static allocCtor49 (I)I
  new spec/VcNew49
  dup
  invokespecial spec/VcNew49 <init> ()V
  pop
  iload_0
  ireturn
.end
.method public static allocCtor51 (I)I
  new spec/VcNew51
  dup
  invokespecial spec/VcNew51 <init> ()V
  pop
  iload_0
  ireturn
.end
.class final spec/VcNew50 50
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class final spec/VcNew49 49
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class final spec/VcNew51 51
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class spec/VcNewBase50 50
.class final spec/VcNewSub51 51
.super spec/VcNewBase50
