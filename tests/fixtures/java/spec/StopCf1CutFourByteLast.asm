// achates-fixture
// source: jvm-spec
// feature: StopCf1CutFourByteLast
// compilers: assembler
// milestone: M6
// stop: spec.Bad CF1
// entry: spec.StopCf1CutFourByteLast#f()I

; CF1 (docs/ir-spec.md 2.6): every CONSTANT_Utf8 entry holds exactly the standard modified UTF-8 of the string that ASM decodes from it.
; The stop class is spec.Bad, a raw class (docs/fixture-format.md 7.1): every byte is a class file by JVMS 4, except the one entry named below.
; Nothing in the run names spec.Bad (CF3: the index parses every analysed class), so the run must stop on it with no document.
; Cut: 'ab' and then the four-byte UTF-8 form f0 9f 98 80 of U+1F600 as the last character.
; The last character's bytes, by ASM's decoding, run past the entry's end; the entry is not standard (2.6 CF1, the sentence on a cut character).
; The entry is the last of the pool, so the decoding runs into the access flags.
.class spec/StopCf1CutFourByteLast 52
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
    bad utf8 bytes 6162f09f9880
  access 0x0021
  this self
  super sup
  attributes {
  }
.endclass
