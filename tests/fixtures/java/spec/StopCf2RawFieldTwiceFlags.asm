// achates-fixture
// source: jvm-spec
// feature: StopCf2RawFieldTwiceFlags
// compilers: assembler
// milestone: M6
// stop: spec.Bad CF2
// entry: spec.StopCf2RawFieldTwiceFlags#f()I

; CF2 (docs/ir-spec.md 2.6): no class declares two fields with the same name and descriptor, or two methods with the same name and descriptor, whatever their flags (JVMS 4.5, 4.6).
; The stop class is spec.Bad, a raw class; nothing in the run names it (CF3).
; Two fields x:I whose flags differ: static public, private instance.
.class spec/StopCf2RawFieldTwiceFlags 52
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
    fx utf8 "x"
    fi utf8 "I"
  access 0x0021
  this self
  super sup
  field 0x0009 fx fi
  field 0x0002 fx fi
  attributes {
  }
.endclass
