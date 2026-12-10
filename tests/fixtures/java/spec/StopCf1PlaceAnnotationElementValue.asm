// achates-fixture
// source: jvm-spec
// feature: StopCf1PlaceAnnotationElementValue
// compilers: assembler
// milestone: M6
// stop: spec.Bad CF1
// entry: spec.StopCf1PlaceAnnotationElementValue#f()I

; CF1 (docs/ir-spec.md 2.6): every CONSTANT_Utf8 entry holds exactly the standard modified UTF-8 of the string that ASM decodes from it.
; The stop class is spec.Bad, a raw class (docs/fixture-format.md 7.1): every byte is a class file by JVMS 4, except the one entry named below.
; Nothing in the run names spec.Bad (CF3: the index parses every analysed class), so the run must stop on it with no document.
; Place: an annotation's element value. The class's RuntimeVisibleAnnotations holds @spec.A(value = "x"), whose string constant is the utf8 'x' written c1 b8.
.class spec/StopCf1PlaceAnnotationElementValue 52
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
    en utf8 "value"
    sv utf8 bytes c1b8
  access 0x0021
  this self
  super sup
  attributes {
    attribute an {
      u2 1
      ref at
      u2 1
      ref en
      u1 0x73
      ref sv
    }
  }
.endclass
