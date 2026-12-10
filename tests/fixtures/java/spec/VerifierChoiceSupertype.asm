// achates-fixture
// source: jvm-spec
// feature: VerifierChoiceSupertype
// compilers: assembler
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: VcOkSuper49#f(I)I
// method: VcOkSuper51#f(I)I
// method: VcOkIfc49#f(I)I
// method: VcOkIfc51#f(I)I
// method: VcOkMid51#f(I)I
// method: VcOkGrand51#f(I)I
// method: viaSuper(I)I
// verdict: REJECT
// reason: VERIFIER_CHOICE
// evidence: none
// method: VcViaIfc#f(I)I
// verdict: REJECT
// reason: VERIFIER_CHOICE
// evidence: none
// method: VcViaMid#f(I)I
// verdict: REJECT
// reason: VERIFIER_CHOICE
// evidence: none
// method: VcViaSuperIfc#f(I)I
// verdict: REJECT
// reason: VERIFIER_CHOICE
// evidence: none
// method: VcViaGrand#f(I)I
// verdict: REJECT
// reason: VERIFIER_CHOICE
// evidence: none

; PLAN 7: the classes that linking a class verifies are the class itself and its superclasses and superinterfaces, direct or not,
; that linking takes from the class path (JVMS 5.4.1 prepares the superclass and the superinterfaces first; the classes the
; lifter refuses with `VERIFIER_CHOICE` are those whose linking would verify a class of major version 50). Each method here is
; `static f(I)I { return x; }`, in the subset, in a class at version 51 (type checking, no fail-over): the only thing that differs
; is the supertype above the class.
; REJECT, five shapes, each a class at 51 whose link takes a class at 50:
;   `VerifierChoiceSupertype`: its superclass `VcBase50` is at 50;
;   `VcViaIfc`: it implements `VcIfc50`, an interface at 50;
;   `VcViaMid`: it implements `VcMid`, an interface at 51 whose own superinterface `VcIfcDeep50` is at 50;
;   `VcViaSuperIfc`: its superclass `VcBaseIfc51` is at 51 and implements `VcIfcSuper50`, an interface at 50;
;   `VcViaGrand`: its superclass `VcBaseGrand51` is at 51 and extends `VcBaseGrand50`, a class at 50.
; ACCEPT, the near-misses with the supertype at 49 and at 51: a superclass, a superinterface, an interface above an interface, and
; a class two levels above (`VcOkGrand51` extends `VcOkBase51b` extends `VcOkBase51`). None takes a class at 50.
; The supertypes have no constructor and no method: only their linking is in question.
; docs/ir-spec.md L12, "Link(T)": V(T) holds T and its transitive superclasses and superinterfaces from the class path; any member at major 50
; makes the outcome the JVM's choice, decided first. The class row has no `at`.
.class spec/VerifierChoiceSupertype 51
.super spec/VcBase50
.method public static viaSuper (I)I
  iload_0
  ireturn
.end
.class spec/VcBase50 50
.class interface spec/VcIfc50 50
.class final spec/VcViaIfc 51
.implements spec/VcIfc50
.method public static f (I)I
  iload_0
  ireturn
.end
.class interface spec/VcIfcDeep50 50
.class interface spec/VcMid 51
.implements spec/VcIfcDeep50
.class final spec/VcViaMid 51
.implements spec/VcMid
.method public static f (I)I
  iload_0
  ireturn
.end
.class interface spec/VcIfcSuper50 50
.class spec/VcBaseIfc51 51
.implements spec/VcIfcSuper50
.class final spec/VcViaSuperIfc 51
.super spec/VcBaseIfc51
.method public static f (I)I
  iload_0
  ireturn
.end
.class spec/VcBaseGrand50 50
.class spec/VcBaseGrand51 51
.super spec/VcBaseGrand50
.class final spec/VcViaGrand 51
.super spec/VcBaseGrand51
.method public static f (I)I
  iload_0
  ireturn
.end
.class spec/VcOkBase49 49
.class final spec/VcOkSuper49 51
.super spec/VcOkBase49
.method public static f (I)I
  iload_0
  ireturn
.end
.class spec/VcOkBase51 51
.class final spec/VcOkSuper51 51
.super spec/VcOkBase51
.method public static f (I)I
  iload_0
  ireturn
.end
.class interface spec/VcOkIfcBase49 49
.class final spec/VcOkIfc49 51
.implements spec/VcOkIfcBase49
.method public static f (I)I
  iload_0
  ireturn
.end
.class interface spec/VcOkIfcBase51 51
.class final spec/VcOkIfc51 51
.implements spec/VcOkIfcBase51
.method public static f (I)I
  iload_0
  ireturn
.end
.class interface spec/VcOkIfcDeep51 51
.class interface spec/VcOkMidIfc51 51
.implements spec/VcOkIfcDeep51
.class final spec/VcOkMid51 51
.implements spec/VcOkMidIfc51
.method public static f (I)I
  iload_0
  ireturn
.end
.class spec/VcOkBase51b 51
.super spec/VcOkBase51
.class final spec/VcOkGrand51 51
.super spec/VcOkBase51b
.method public static f (I)I
  iload_0
  ireturn
.end
