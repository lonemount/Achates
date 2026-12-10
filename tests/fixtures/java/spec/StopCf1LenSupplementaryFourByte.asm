// achates-fixture
// source: jvm-spec
// feature: StopCf1LenSupplementaryFourByte
// compilers: assembler
// milestone: M6
// stop: spec.Bad CF1
// entry: spec.StopCf1LenSupplementaryFourByte#f()I

; CF1 (docs/ir-spec.md 2.6): every CONSTANT_Utf8 entry holds exactly the standard modified UTF-8 of the string that ASM decodes from it.
; The stop class is spec.Bad, a raw class (docs/fixture-format.md 7.1): every byte is a class file by JVMS 4, except the one entry named below.
; Nothing in the run names spec.Bad (CF3: the index parses every analysed class), so the run must stop on it with no document.
; Length: U+1F600 is six bytes (ed a0 bd ed b8 80); here it is the four-byte UTF-8 form f0 9f 98 80, followed by 'a' and 'b' so that no character is cut.
.class spec/StopCf1LenSupplementaryFourByte 52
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
    bad utf8 bytes f09f98806162
  access 0x0021
  this self
  super sup
  attributes {
  }
.endclass
