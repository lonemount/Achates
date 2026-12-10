// achates-fixture
// source: jvm-spec
// feature: VerifierChoiceClass
// compilers: assembler
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: VcClass49#sum(II)I
// method: VcClass49#clamp(I)I
// method: VcClass51#sum(II)I
// method: VcClass51#clamp(I)I
// method: VcObj49#<init>()V
// method: VcObj51#<init>()V
// method: sum(II)I
// verdict: REJECT
// reason: VERIFIER_CHOICE
// evidence: none
// method: clamp(I)I
// verdict: REJECT
// reason: VERIFIER_CHOICE
// evidence: none
// method: VcObj50#<init>()V
// verdict: REJECT
// reason: VERIFIER_CHOICE
// evidence: none

; PLAN 7, "A class whose verification the JVMS leaves to the JVM" (plan change 4): the lifter verifies no class of major version 50.
; For a class file of version 50 the JVMS lets a JVM verify again by type inference when type checking fails (JVMS 4.10.1), so
; whether the class links is the JVM's choice and no function of its bytes. A method is refused with `VERIFIER_CHOICE` when
; linking its class would verify a class of major version 50: the first row of the paragraph, a reason with no instruction.
; REJECT: the primary class, `VerifierChoiceClass`, is at 50, and so are its methods `sum` (straight-line) and `clamp` (a branch,
; so the assembler writes a stack map frame, JVMS 4.7.4); `VcObj50#<init>` is the constructor of a `final` class at 50 with no
; other member. Every method of the class is refused, the constructor too, whatever its body: all are in the subset otherwise.
; ACCEPT, the near-misses: the same classes at 49 (verified by type inference, no frames, JVMS 4.10.2) and at 51 (verified by type
; checking). Neither is a class whose verification is the JVM's choice.
; docs/ir-spec.md, the text this header is derived from: step 1's class row (L12, V(C)) gives `VERIFIER_CHOICE` with no `at`, whether or not
; another row refuses the method; V(C) is the class and its class-path supertypes, so a class at 50 is its own V(C).
.class spec/VerifierChoiceClass 50
.method public static sum (II)I
  iload_0
  iload_1
  iadd
  ireturn
.end
.method public static clamp (I)I
  iload_0
  iflt Lneg
  iload_0
  ireturn
Lneg:
  iconst_0
  ireturn
.end
.class spec/VcClass49 49
.method public static sum (II)I
  iload_0
  iload_1
  iadd
  ireturn
.end
.method public static clamp (I)I
  iload_0
  iflt Lneg
  iload_0
  ireturn
Lneg:
  iconst_0
  ireturn
.end
.class spec/VcClass51 51
.method public static sum (II)I
  iload_0
  iload_1
  iadd
  ireturn
.end
.method public static clamp (I)I
  iload_0
  iflt Lneg
  iload_0
  ireturn
Lneg:
  iconst_0
  ireturn
.end
.class final spec/VcObj50 50
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class final spec/VcObj49 49
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class final spec/VcObj51 51
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
