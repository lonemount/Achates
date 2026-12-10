// source: jvm-spec
// feature: M02RawDotModuleInfo
// compilers: assembler
// milestone: M6
// stop: spec.Bad CF1
// entry: spec.M02RawDotModuleInfo#f()I

.class spec/M02RawDotModuleInfo 52
.method public static f ()I
  iconst_1
  ireturn
.end

.rawclass spec/Bad
  version 0 52
  pool
    n utf8 "spec/Bad"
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

.class spec/x.module-info 52
.method public static g ()I
  iconst_1
  ireturn
.end
