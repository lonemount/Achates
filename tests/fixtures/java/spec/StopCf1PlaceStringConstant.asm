// achates-fixture
// source: jvm-spec
// feature: StopCf1PlaceStringConstant
// compilers: assembler
// milestone: M6
// stop: spec.Bad CF1
// entry: spec.StopCf1PlaceStringConstant#f()I

; CF1 (docs/ir-spec.md 2.6): every CONSTANT_Utf8 entry holds exactly the standard modified UTF-8 of the string that ASM decodes from it.
; The stop class is spec.Bad, a raw class (docs/fixture-format.md 7.1): every byte is a class file by JVMS 4, except the one entry named below.
; Nothing in the run names spec.Bad (CF3: the index parses every analysed class), so the run must stop on it with no document.
; Place: a string constant. The CONSTANT_String of static method g()Ljava/lang/String; (loaded by its ldc) names a utf8 'hi' whose 'h' is c1 a8.
.class spec/StopCf1PlaceStringConstant 52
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
    sv utf8 bytes c1a869
    st string sv
    mn utf8 "g"
    md utf8 "()Ljava/lang/String;"
    code utf8 "Code"
  access 0x0021
  this self
  super sup
  method 0x0009 mn md
    attribute code {
      u2 1
      u2 0
      u4 3
      bytes 1206b0
      u2 0
      attributes {
      }
    }
  attributes {
  }
.endclass
