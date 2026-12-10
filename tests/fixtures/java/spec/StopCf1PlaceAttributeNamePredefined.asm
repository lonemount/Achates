// achates-fixture
// source: jvm-spec
// feature: StopCf1PlaceAttributeNamePredefined
// compilers: assembler
// milestone: M6
// stop: spec.Bad CF1
// entry: spec.StopCf1PlaceAttributeNamePredefined#f()I

; CF1 (docs/ir-spec.md 2.6): every CONSTANT_Utf8 entry holds exactly the standard modified UTF-8 of the string that ASM decodes from it.
; The stop class is spec.Bad, a raw class (docs/fixture-format.md 7.1): every byte is a class file by JVMS 4, except the one entry named below.
; Nothing in the run names spec.Bad (CF3: the index parses every analysed class), so the run must stop on it with no document.
; Place: the name of a predefined attribute (JVMS 4.7.10): 'SourceFile' with 'S' as c1 93. The payload is a standard SourceFile (a reference to the utf8 'Bad.java').
.class spec/StopCf1PlaceAttributeNamePredefined 52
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
    an utf8 bytes c1936f7572636546696c65
    sf utf8 "Bad.java"
  access 0x0021
  this self
  super sup
  attributes {
    attribute an {
      ref sf
    }
  }
.endclass
