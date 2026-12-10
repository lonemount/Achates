// achates-fixture
// source: jvm-spec
// feature: StopCf2FieldTwiceLineSeparator
// compilers: assembler
// milestone: M6
// stop: spec.Bad CF2
// entry: spec.StopCf2FieldTwiceLineSeparator#f()I

; CF2 (docs/ir-spec.md 2.6): no class declares two fields with the same name and descriptor, or two methods with the same name and descriptor, whatever their flags (JVMS 4.5, 4.6).
; The stop class is spec.Bad, a raw class; nothing in the run names it (CF3).
; Two static fields I whose name holds U+2028: the name is a line break, and the stop's detail must stay one string.
.class spec/StopCf2FieldTwiceLineSeparator 52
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
    fx utf8 "a b"
    fi utf8 "I"
  access 0x0021
  this self
  super sup
  field 0x0009 fx fi
  field 0x0009 fx fi
  attributes {
  }
.endclass
