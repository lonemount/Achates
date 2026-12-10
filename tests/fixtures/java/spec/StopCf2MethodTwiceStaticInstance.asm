// achates-fixture
// source: jvm-spec
// feature: StopCf2MethodTwiceStaticInstance
// compilers: assembler
// milestone: M6
// stop: spec.StopCf2MethodTwiceStaticInstance CF2
// entry: spec.StopCf2MethodTwiceStaticInstance#f()I

; CF2 (docs/ir-spec.md 2.6): no class declares two fields with the same name and descriptor, or two methods with the same name and descriptor, whatever their flags (JVMS 4.5, 4.6).
; The stop class is the listing's own class (an ordinary .class block; the assembler keeps a member written twice).
; Two methods f()I whose flags differ: one static, one instance, a body each.
.class spec/StopCf2MethodTwiceStaticInstance 52
.method public static f ()I
  iconst_0
  ireturn
.end
.method public f ()I
  iconst_1
  ireturn
.end

