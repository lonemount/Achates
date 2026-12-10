// achates-fixture
// source: jvm-spec
// feature: StopCf2FieldTwiceFlags
// compilers: assembler
// milestone: M6
// stop: spec.StopCf2FieldTwiceFlags CF2
// entry: spec.StopCf2FieldTwiceFlags#f()I

; CF2 (docs/ir-spec.md 2.6): no class declares two fields with the same name and descriptor, or two methods with the same name and descriptor, whatever their flags (JVMS 4.5, 4.6).
; The stop class is the listing's own class (an ordinary .class block; the assembler keeps a member written twice).
; Two fields x:I whose flags differ: one static, one instance.
.class spec/StopCf2FieldTwiceFlags 52
.field public static x I
.field private x I
.method public static f ()I
  iconst_0
  ireturn
.end

