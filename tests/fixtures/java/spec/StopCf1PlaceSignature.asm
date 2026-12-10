// achates-fixture
// source: jvm-spec
// feature: StopCf1PlaceSignature
// compilers: assembler
// milestone: M6
// stop: spec.Bad CF1
// entry: spec.StopCf1PlaceSignature#f()I

; CF1 (docs/ir-spec.md 2.6): every CONSTANT_Utf8 entry holds exactly the standard modified UTF-8 of the string that ASM decodes from it.
; The stop class is spec.Bad, a raw class (docs/fixture-format.md 7.1): every byte is a class file by JVMS 4, except the one entry named below.
; Nothing in the run names spec.Bad (CF3: the index parses every analysed class), so the run must stop on it with no document.
; Place: a signature (JVMS 4.7.9, version 52). The class's Signature names the utf8 'Ljava/lang/Object;' with 'L' as c1 8c.
.class spec/StopCf1PlaceSignature 52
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
    sg utf8 bytes c18c6a6176612f6c616e672f4f626a6563743b
    an utf8 "Signature"
  access 0x0021
  this self
  super sup
  attributes {
    attribute an {
      ref sg
    }
  }
.endclass
