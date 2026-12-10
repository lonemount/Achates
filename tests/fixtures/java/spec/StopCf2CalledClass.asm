// achates-fixture
// source: jvm-spec
// feature: StopCf2CalledClass
// compilers: assembler
// milestone: M6
// stop: spec.Bad CF2
// entry: spec.StopCf2CalledClass#f()I

; CF2 (docs/ir-spec.md 2.6): no class declares two fields with the same name and descriptor, or two methods with the same name and descriptor, whatever their flags (JVMS 4.5, 4.6).
; Placement (CF3): spec.Bad is a class that the entry calls: spec.StopCf2CalledClass#f()I is invokestatic spec/Bad.f()I; spec.Bad declares the static field x:I twice.
.class spec/StopCf2CalledClass 52
.method public static f ()I
  invokestatic spec/Bad f ()I
  ireturn
.end


.rawclass spec/Bad
  version 0 52
  pool
    n utf8 "spec/Bad"
    self class n
    o utf8 "java/lang/Object"
    sup class o
    fn utf8 "f"
    fd utf8 "()I"
    code utf8 "Code"
    fx utf8 "x"
    fi utf8 "I"
  access 0x0021
  this self
  super sup
  field 0x0009 fx fi
  field 0x0009 fx fi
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
  }
.endclass
