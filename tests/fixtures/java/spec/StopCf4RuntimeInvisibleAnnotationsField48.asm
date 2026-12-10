// achates-fixture
// source: jvm-spec
// feature: StopCf4RuntimeInvisibleAnnotationsField48
// compilers: assembler
// milestone: M6
// stop: spec.Bad CF4
// entry: spec.StopCf4RuntimeInvisibleAnnotationsField48#f()I

; CF4 (docs/ir-spec.md 2.6; JVMS 4.7 Table 4.7-B): no class file holds a predefined attribute below the version, major and minor, where the table first defines it.
; The stop class is spec.Bad, a raw class that nothing in the run names (CF3). It is a class file by JVMS 4 in every other byte; the attribute's payload has its section's structure.
; Version 48.0. RuntimeInvisibleAnnotations (first at 49.0) on a field, with one annotation without elements.
.class spec/StopCf4RuntimeInvisibleAnnotationsField48 52
.method public static f ()I
  iconst_0
  ireturn
.end


.rawclass spec/Bad
  version 0 48
  pool
    n utf8 "spec/Bad"
    self class n
    o utf8 "java/lang/Object"
    sup class o
    fx utf8 "x"
    fi utf8 "I"
    an_RuntimeInvisibleAnnotations utf8 "RuntimeInvisibleAnnotations"
    at utf8 "Lspec/A;"
  access 0x0021
  this self
  super sup
  field 0x0009 fx fi
    attribute an_RuntimeInvisibleAnnotations {
      u2 1
      ref at
      u2 0
    }
  attributes {
  }
.endclass
