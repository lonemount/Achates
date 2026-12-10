// achates-fixture
// source: jvm-spec
// feature: ReaderCf1StandardEntries47
// compilers: assembler
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor

; CF1 near miss, version 47: every unused entry of spec.Bad is the standard modified UTF-8 of its string.
; c0 80 (U+0000), c2 80 (U+0080), df bf (U+07FF), e0 a0 80 (U+0800), ef bf bf (U+FFFF); a supplementary character as two three-byte surrogates;
; an unpaired high and an unpaired low surrogate; a low then a high. Standard, so the run does not stop. spec.Bad is not named by the run.
.class spec/ReaderCf1StandardEntries47 52
.method public static f (I)I
  iload_0
  iconst_1
  iadd
  ireturn
.end


.rawclass spec/Bad
  version 0 47
  pool
    n utf8 "spec/Bad"
    self class n
    o utf8 "java/lang/Object"
    sup class o
    e0 utf8 bytes c080
    e1 utf8 bytes e0a080
    e2 utf8 bytes c280
    e3 utf8 bytes dfbf
    e4 utf8 bytes efbfbf
    e5 utf8 bytes eda0bdedb880
    e6 utf8 bytes eda080
    e7 utf8 bytes edb080
    e8 utf8 bytes edb880eda0bd
  access 0x0021
  this self
  super sup
  attributes {
  }
.endclass
