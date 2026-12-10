// achates-fixture
// source: jvm-spec
// feature: StopCf1CalledClass
// compilers: assembler
// milestone: M6
// stop: spec.Bad CF1
// entry: spec.StopCf1CalledClass#f()I

; CF1 (docs/ir-spec.md 2.6): every CONSTANT_Utf8 entry holds exactly the standard modified UTF-8 of the string that ASM decodes from it.
; The stop class is spec.Bad, a raw class (docs/fixture-format.md 7.1): every byte is a class file by JVMS 4, except the one entry named below.
; Placement (CF3): spec.Bad is a class that the entry calls: spec.StopCf1CalledClass#f()I is invokestatic spec/Bad.f()I; an unused entry of spec.Bad is c1 81.
.class spec/StopCf1CalledClass 52
.method public static f ()I
  invokestatic spec/Bad f ()I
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
