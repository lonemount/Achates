// achates-fixture
// source: jvm-spec
// feature: StopCf2FieldTwice
// compilers: assembler
// milestone: M6
// stop: spec.StopCf2FieldTwice CF2
// entry: spec.StopCf2FieldTwice#f()I

; CF2 (docs/ir-spec.md 2.6): no class declares two fields with the same name and descriptor, or two methods with the same name and descriptor, whatever their flags (JVMS 4.5, 4.6).
; The stop class is the listing's own class (an ordinary .class block; the assembler keeps a member written twice).
; Two static fields x:I with the same flags.
.class spec/StopCf2FieldTwice 52
.field public static x I
.field public static x I
.method public static f ()I
  iconst_0
  ireturn
.end

