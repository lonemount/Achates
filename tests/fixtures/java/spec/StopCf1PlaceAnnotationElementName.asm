// achates-fixture
// source: jvm-spec
// feature: StopCf1PlaceAnnotationElementName
// compilers: assembler
// milestone: M6
// stop: spec.Bad CF1
// entry: spec.StopCf1PlaceAnnotationElementName#f()I

; CF1 (docs/ir-spec.md 2.6): every CONSTANT_Utf8 entry holds exactly the standard modified UTF-8 of the string that ASM decodes from it.
; The stop class is spec.Bad, a raw class (docs/fixture-format.md 7.1): every byte is a class file by JVMS 4, except the one entry named below.
; Nothing in the run names spec.Bad (CF3: the index parses every analysed class), so the run must stop on it with no document.
; Place: an annotation's element (JVMS 4.7.16). The class's RuntimeVisibleAnnotations holds @spec.A(value = 1); 'v' of the element name is c1 b6.
.class spec/StopCf1PlaceAnnotationElementName 52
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
    an utf8 "RuntimeVisibleAnnotations"
    at utf8 "Lspec/A;"
    en utf8 bytes c1b6616c7565
    iv integer 1
  access 0x0021
  this self
  super sup
  attributes {
    attribute an {
      u2 1
      ref at
      u2 1
      ref en
      u1 0x49
      ref iv
    }
  }
.endclass
