// source: jvm-spec
// feature: L17RawWitness
// compilers: assembler
// milestone: M6
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: Good#f

.class spec/L17RawWitness 52
.method public static f ()I
  iconst_1
  ireturn
.end

.rawclass spec/Good
  version 0 52
  pool
    n utf8 "spec/Good"
    self class n
    o utf8 "java/lang/Object"
    sup class o
    bad utf8 "ok"
    fn utf8 "f"
    fd utf8 "()I"
    code utf8 "Code"
  access 0x0021
  this self
  super sup
  method 0x0009 fn fd
    attribute code { u2 1 u2 0 u4 2 bytes 03ac u2 0 attributes { } }
  attributes {
  }
.endclass
