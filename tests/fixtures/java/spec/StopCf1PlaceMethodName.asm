// achates-fixture
// source: jvm-spec
// feature: StopCf1PlaceMethodName
// compilers: assembler
// milestone: M6
// stop: spec.Bad CF1
// entry: spec.StopCf1PlaceMethodName#f()I

; CF1 (docs/ir-spec.md 2.6): every CONSTANT_Utf8 entry holds exactly the standard modified UTF-8 of the string that ASM decodes from it.
; The stop class is spec.Bad, a raw class (docs/fixture-format.md 7.1): every byte is a class file by JVMS 4, except the one entry named below.
; Nothing in the run names spec.Bad (CF3: the index parses every analysed class), so the run must stop on it with no document.
; Place: a method's name. 'g' is c1 a7 (two bytes) in the name of static method g()I, which has a body.
.class spec/StopCf1PlaceMethodName 52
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
    mx utf8 bytes c1a7
    md utf8 "()I"
    code utf8 "Code"
  access 0x0021
  this self
  super sup
  method 0x0009 mx md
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
