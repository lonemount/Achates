// achates-fixture
// source: jvm-spec
// feature: StopCf4Record59
// compilers: assembler
// milestone: M6
// stop: spec.Bad CF4
// entry: spec.StopCf4Record59#f()I

; CF4 (docs/ir-spec.md 2.6; JVMS 4.7 Table 4.7-B): no class file holds a predefined attribute below the version, major and minor, where the table first defines it.
; The stop class is spec.Bad, a raw class that nothing in the run names (CF3). It is a class file by JVMS 4 in every other byte; the attribute's payload has its section's structure.
; Version 59.0. Record (first at 60.0) on a final class whose superclass is java/lang/Record, with no components.
.class spec/StopCf4Record59 52
.method public static f ()I
  iconst_0
  ireturn
.end


.rawclass spec/Bad
  version 0 59
  pool
    n utf8 "spec/Bad"
    self class n
    o utf8 "java/lang/Record"
    sup class o
    an_Record utf8 "Record"
  access 0x0031
  this self
  super sup
  attributes {
    attribute an_Record {
      u2 0
    }
  }
.endclass
