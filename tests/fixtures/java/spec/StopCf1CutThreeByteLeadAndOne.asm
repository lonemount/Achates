// achates-fixture
// source: jvm-spec
// feature: StopCf1CutThreeByteLeadAndOne
// compilers: assembler
// milestone: M6
// stop: spec.Bad CF1
// entry: spec.StopCf1CutThreeByteLeadAndOne#f()I

; CF1 (docs/ir-spec.md 2.6): every CONSTANT_Utf8 entry holds exactly the standard modified UTF-8 of the string that ASM decodes from it.
; The stop class is spec.Bad, a raw class (docs/fixture-format.md 7.1): every byte is a class file by JVMS 4, except the one entry named below.
; Nothing in the run names spec.Bad (CF3: the index parses every analysed class), so the run must stop on it with no document.
; Cut: 'ab' and then e2 82, a three-byte form with its last byte missing.
; The last character's bytes, by ASM's decoding, run past the entry's end; the entry is not standard (2.6 CF1, the sentence on a cut character).
.class spec/StopCf1CutThreeByteLeadAndOne 52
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
    bad utf8 bytes 6162e282
    tail utf8 "tail"
  access 0x0021
  this self
  super sup
  attributes {
  }
.endclass
