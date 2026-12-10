// achates-fixture
// source: jvm-spec
// feature: StopCf1LenNulOneByte
// compilers: assembler
// milestone: M6
// stop: spec.Bad CF1
// entry: spec.StopCf1LenNulOneByte#f()I

; CF1 (docs/ir-spec.md 2.6): every CONSTANT_Utf8 entry holds exactly the standard modified UTF-8 of the string that ASM decodes from it.
; The stop class is spec.Bad, a raw class (docs/fixture-format.md 7.1): every byte is a class file by JVMS 4, except the one entry named below.
; Nothing in the run names spec.Bad (CF3: the index parses every analysed class), so the run must stop on it with no document.
; Length: U+0000 is two bytes (c0 80); here it is the one byte 00, between 'a' and 'b'.
.class spec/StopCf1LenNulOneByte 52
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
    bad utf8 bytes 610062
  access 0x0021
  this self
  super sup
  attributes {
  }
.endclass
