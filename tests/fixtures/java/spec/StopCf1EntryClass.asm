// achates-fixture
// source: jvm-spec
// feature: StopCf1EntryClass
// compilers: assembler
// milestone: M6
// stop: spec.Bad CF1
// entry: spec.Bad#f()I

; CF1 (docs/ir-spec.md 2.6): every CONSTANT_Utf8 entry holds exactly the standard modified UTF-8 of the string that ASM decodes from it.
; The stop class is spec.Bad, a raw class (docs/fixture-format.md 7.1): every byte is a class file by JVMS 4, except the one entry named below.
; Placement (CF3): spec.Bad is the entry's class: the entry is spec.Bad#f()I, a static method with a body, and an unused entry is c1 81.
.class spec/StopCf1EntryClass 52
.method public static f ()I
  iconst_0
  ireturn
.end


.rawclass spec/Bad
  version 0 52
  pool
    n utf8 "spec/Bad"
    self class n
    o utf8 "java/lang/Object"
    sup class o
    bad utf8 bytes c181
    fn utf8 "f"
    fd utf8 "()I"
    code utf8 "Code"
  access 0x0021
  this self
  super sup
  method 0x0009 fn fd
    attribute code {
      u2 1
      u2 0
      u4 2
      bytes 03ac
      u2 0
      attributes {
      }
    }
  attributes {
  }
.endclass
