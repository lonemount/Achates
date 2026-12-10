// source: jvm-spec
// feature: L19RawTwice
// compilers: assembler
// milestone: M6
// stop: spec.L19RawTwice CF1
// entry: spec.L19RawTwice#f()I

.class spec/L19RawTwice 52
.method public static f ()I
  iconst_1
  ireturn
.end

.rawclass spec/L19RawTwice
  version 0 52
  pool
    n utf8 "spec/L19RawTwice"
    self class n
    o utf8 "java/lang/Object"
    sup class o
    bad utf8 bytes c181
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
