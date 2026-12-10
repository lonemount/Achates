// achates-fixture
// source: jvm-spec
// feature: StopCf2RawMethodTwiceAbstract
// compilers: assembler
// milestone: M6
// stop: spec.Bad CF2
// entry: spec.Bad#f()I

; CF2 (docs/ir-spec.md 2.6): no class declares two fields with the same name and descriptor, or two methods with the same name and descriptor, whatever their flags (JVMS 4.5, 4.6).
; The stop class is spec.Bad, a raw class; nothing in the run names it (CF3).
; Placement (CF3): the entry's class. Two methods f()I of an abstract class: one with a body, one abstract.
.class spec/StopCf2RawMethodTwiceAbstract 52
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
    fn utf8 "f"
    fd utf8 "()I"
    code utf8 "Code"
  access 0x0421
  this self
  super sup
  method 0x0001 fn fd
    attribute code {
      u2 1
      u2 1
      u4 2
      bytes 03ac
      u2 0
      attributes {
      }
    }
  method 0x0401 fn fd
  attributes {
  }
.endclass
