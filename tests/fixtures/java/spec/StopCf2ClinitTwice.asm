// achates-fixture
// source: jvm-spec
// feature: StopCf2ClinitTwice
// compilers: assembler
// milestone: M6
// stop: spec.StopCf2ClinitTwice CF2
// entry: spec.StopCf2ClinitTwice#f()I

; CF2 (docs/ir-spec.md 2.6): no class declares two fields with the same name and descriptor, or two methods with the same name and descriptor, whatever their flags (JVMS 4.5, 4.6).
; The stop class is the listing's own class (an ordinary .class block; the assembler keeps a member written twice).
; Two class initializers <clinit>()V; the entry is the static method f()I.
.class spec/StopCf2ClinitTwice 52
.method public static f ()I
  iconst_0
  ireturn
.end
.method static <clinit> ()V
  return
.end
.method static <clinit> ()V
  return
.end

