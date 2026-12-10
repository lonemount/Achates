// achates-fixture
// source: jvm-spec
// feature: VerifierChoiceField
// compilers: assembler
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: read49(Lspec/VcFld49;)I
// method: write49(Lspec/VcFld49;I)V
// method: read51(Lspec/VcFld51;)I
// method: write51(Lspec/VcFld51;I)V
// method: read50(Lspec/VcFld50;)I
// verdict: REJECT
// reason: VERIFIER_CHOICE
// evidence: none
// method: write50(Lspec/VcFld50;I)V
// verdict: REJECT
// reason: VERIFIER_CHOICE
// evidence: none
// method: readSub(Lspec/VcFldSub;)I
// verdict: REJECT
// reason: VERIFIER_CHOICE
// evidence: none
// method: writeSub(Lspec/VcFldSub;I)V
// verdict: REJECT
// reason: VERIFIER_CHOICE
// evidence: none

; PLAN 7: a `getfield` or `putfield`, where the lifter would link its owner, is refused at the instruction with `VERIFIER_CHOICE`
; when that link would verify a class of major version 50 (L32). The methods are in a class at 51 whose own link verifies nothing
; at 50.
; REJECT: the owner of `read50` and `write50` is `VcFld50`, a final class at 50 with one `int` field. The owner of `readSub` and
; `writeSub` is `VcFldSub`, a class at 51 whose superclass `VcFldBase50` is at 50 and declares the field: the field is found in
; the superclass (JVMS 5.4.3.2), and linking the owner takes the superclass. Each has the one reason, on the instruction.
; ACCEPT, the near-misses: the same reads and writes of a final class at 49 and at 51.
; docs/ir-spec.md L32: the owner's Link, the JVM's choice is `VERIFIER_CHOICE` at the instruction, in place of `UNSUPPORTED_INSN:getfield|putfield`.
.class spec/VerifierChoiceField 51
.method public static read50 (Lspec/VcFld50;)I
  aload_0
  getfield spec/VcFld50 x I
  ireturn
.end
.method public static write50 (Lspec/VcFld50;I)V
  aload_0
  iload_1
  putfield spec/VcFld50 x I
  return
.end
.method public static readSub (Lspec/VcFldSub;)I
  aload_0
  getfield spec/VcFldSub x I
  ireturn
.end
.method public static writeSub (Lspec/VcFldSub;I)V
  aload_0
  iload_1
  putfield spec/VcFldSub x I
  return
.end
.method public static read49 (Lspec/VcFld49;)I
  aload_0
  getfield spec/VcFld49 x I
  ireturn
.end
.method public static write49 (Lspec/VcFld49;I)V
  aload_0
  iload_1
  putfield spec/VcFld49 x I
  return
.end
.method public static read51 (Lspec/VcFld51;)I
  aload_0
  getfield spec/VcFld51 x I
  ireturn
.end
.method public static write51 (Lspec/VcFld51;I)V
  aload_0
  iload_1
  putfield spec/VcFld51 x I
  return
.end
.class final spec/VcFld50 50
.field public x I
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class final spec/VcFld49 49
.field public x I
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class final spec/VcFld51 51
.field public x I
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class spec/VcFldBase50 50
.field public x I
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class final spec/VcFldSub 51
.super spec/VcFldBase50
.method public <init> ()V
  aload_0
  invokespecial spec/VcFldBase50 <init> ()V
  return
.end
