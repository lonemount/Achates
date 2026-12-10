// achates-fixture
// source: jvm-spec
// feature: VerifierChoiceNotLinked
// compilers: assembler
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: named(Lspec/VcNamed50;)I
// method: take(Lspec/VcIfc50b;)I
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lspec/VcIfc50b;
// evidence: none
// method: callsInto(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:spec.VcCallee50#sum(II)I
// evidence: none

; PLAN 7: only a class that linking verifies is in question. These are three methods of a class at 51 that meet a class at 50
; without verifying it; none gets `VERIFIER_CHOICE`.
; ACCEPT, `named`: the parameter's class `VcNamed50` (a final class at 50) is named by the descriptor and nothing else. Linking
; the method's class loads no class for a descriptor, so `VcNamed50` is not verified; the method returns a constant.
; REJECT, `take`: the class's other method `up` passes a `VcImpl51` where `take` wants a `VcIfc50b`, an interface at 50. The
; verifier checks that the one is assignable to the other (JVMS 4.10.1.2): it loads the interface, finds an interface, and
; takes the check as passed without loading or verifying anything (JVMS 4.10.1.2: an interface type is treated as `Object`).
; So linking the class does not verify `VcIfc50b`, and the reason of `take` is the checker's, for a parameter that is an
; interface (docs/ownership.md section 3: an interface is no type of M4), not `VERIFIER_CHOICE`. `up` is not judged.
; REJECT, `callsInto`: it calls `VcCallee50.sum`, a method of a class at 50. That method is refused (its class row, in
; VerifierChoiceClass), so the caller has no model for the call (docs/ir-spec.md 7.1): `UNKNOWN_EXTERNAL` with the callee's id, and
; no `VERIFIER_CHOICE`: the call links no class of the caller's, and the refusal of the callee is the callee's reason.
; docs/ir-spec.md L12, "Link(T)": a class the verifier only loads for assignability is outside V(T); loading does not verify it (JVMS 5.4.1).
.class spec/VerifierChoiceNotLinked 51
.method public static named (Lspec/VcNamed50;)I
  iconst_0
  ireturn
.end
.method public static take (Lspec/VcIfc50b;)I
  iconst_0
  ireturn
.end
.method public static up (Lspec/VcImpl51;)I
  aload_0
  invokestatic spec/VerifierChoiceNotLinked take (Lspec/VcIfc50b;)I
  ireturn
.end
.method public static callsInto (I)I
  iload_0
  iload_0
  invokestatic spec/VcCallee50 sum (II)I
  ireturn
.end
.class final spec/VcNamed50 50
.field public x I
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class interface spec/VcIfc50b 50
.class final spec/VcImpl51 51
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class spec/VcCallee50 50
.method public static sum (II)I
  iload_0
  iload_1
  iadd
  ireturn
.end
