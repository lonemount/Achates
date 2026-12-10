// achates-fixture
// source: jvm-spec
// feature: StopCf2MethodTwiceAbstract
// compilers: assembler
// milestone: M6
// stop: spec.StopCf2MethodTwiceAbstract CF2
// entry: spec.StopCf2MethodTwiceAbstract#f()I

; CF2 (docs/ir-spec.md 2.6): no class declares two fields with the same name and descriptor, or two methods with the same name and descriptor, whatever their flags (JVMS 4.5, 4.6).
; The stop class is the listing's own class (an ordinary .class block; the assembler keeps a member written twice).
; Two methods f()I in an abstract class: one with a body, one abstract.
.class abstract spec/StopCf2MethodTwiceAbstract 52
.method public f ()I
  iconst_0
  ireturn
.end
.method public abstract f ()I
.end

