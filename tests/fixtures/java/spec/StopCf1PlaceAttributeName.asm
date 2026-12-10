// achates-fixture
// source: jvm-spec
// feature: StopCf1PlaceAttributeName
// compilers: assembler
// milestone: M6
// stop: spec.Bad CF1
// entry: spec.StopCf1PlaceAttributeName#f()I

; CF1 (docs/ir-spec.md 2.6): every CONSTANT_Utf8 entry holds exactly the standard modified UTF-8 of the string that ASM decodes from it.
; The stop class is spec.Bad, a raw class (docs/fixture-format.md 7.1): every byte is a class file by JVMS 4, except the one entry named below.
; Nothing in the run names spec.Bad (CF3: the index parses every analysed class), so the run must stop on it with no document.
; Place: the name of an attribute that no table of JVMS 4.7 holds (so CF4 does not apply): 'Note' with 'N' as c1 8e. The class attribute has no payload.
.class spec/StopCf1PlaceAttributeName 52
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
    an utf8 bytes c18e6f7465
  access 0x0021
  this self
  super sup
  attributes {
    attribute an {
    }
  }
.endclass
