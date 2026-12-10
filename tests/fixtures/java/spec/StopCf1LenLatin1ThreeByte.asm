// achates-fixture
// source: jvm-spec
// feature: StopCf1LenLatin1ThreeByte
// compilers: assembler
// milestone: M6
// stop: spec.Bad CF1
// entry: spec.StopCf1LenLatin1ThreeByte#f()I

; CF1 (docs/ir-spec.md 2.6): every CONSTANT_Utf8 entry holds exactly the standard modified UTF-8 of the string that ASM decodes from it.
; The stop class is spec.Bad, a raw class (docs/fixture-format.md 7.1): every byte is a class file by JVMS 4, except the one entry named below.
; Nothing in the run names spec.Bad (CF3: the index parses every analysed class), so the run must stop on it with no document.
; Length: U+00E9 is two bytes (c3 a9); here it is the three bytes e0 83 a9.
.class spec/StopCf1LenLatin1ThreeByte 52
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
    bad utf8 bytes e083a9
  access 0x0021
  this self
  super sup
  attributes {
  }
.endclass
