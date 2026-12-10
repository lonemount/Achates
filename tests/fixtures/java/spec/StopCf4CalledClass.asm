// achates-fixture
// source: jvm-spec
// feature: StopCf4CalledClass
// compilers: assembler
// milestone: M6
// stop: spec.Bad CF4
// entry: spec.StopCf4CalledClass#f()I

; CF4 (docs/ir-spec.md 2.6; JVMS 4.7 Table 4.7-B): no class file holds a predefined attribute below the version, major and minor, where the table first defines it.
; Placement (CF3): spec.Bad is a class that the entry calls: spec.StopCf4CalledClass#f()I is invokestatic spec/Bad.f()I. Version 48.0, with Signature (first at 49.0) on the class.
.class spec/StopCf4CalledClass 52
.method public static f ()I
  invokestatic spec/Bad f ()I
  ireturn
.end


.rawclass spec/Bad
  version 0 48
  pool
    n utf8 "spec/Bad"
    self class n
    o utf8 "java/lang/Object"
    sup class o
    sg utf8 "Ljava/lang/Object;"
    an utf8 "Signature"
    fn utf8 "f"
    fd utf8 "()I"
    code utf8 "Code"
  access 0x0021
  this self
  super sup
  method 0x0009 fn fd
    attribute code {
      u2 1
      u2 0
      u4 2
      bytes 03ac
      u2 0
      attributes {
      }
    }
  attributes {
    attribute an {
      ref sg
    }
  }
.endclass
