// achates-fixture
// source: jvm-spec
// feature: StopCf1PlaceClassName
// compilers: assembler
// milestone: M6
// stop: spec.Bad CF1
// entry: spec.StopCf1PlaceClassName#f()I

; CF1 (docs/ir-spec.md 2.6): every CONSTANT_Utf8 entry holds exactly the standard modified UTF-8 of the string that ASM decodes from it.
; The stop class is spec.Bad, a raw class (docs/fixture-format.md 7.1): every byte is a class file by JVMS 4, except the one entry named below.
; Nothing in the run names spec.Bad (CF3: the index parses every analysed class), so the run must stop on it with no document.
; Place: the class's own name. 's' of spec/Bad is c1 b3 (two bytes) in the entry that this_class names.
.class spec/StopCf1PlaceClassName 52
.method public static f ()I
  iconst_0
  ireturn
.end


.rawclass spec/Bad
  version 0 52
  pool
    n utf8 bytes c1b37065632f426164
    self class n
    o utf8 "java/lang/Object"
    sup class o
  access 0x0021
  this self
  super sup
  attributes {
  }
.endclass
