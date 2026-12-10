// achates-fixture
// source: jvm-spec
// feature: StopCf4PermittedSubclassesRecordComponent60
// compilers: assembler
// milestone: M6
// stop: spec.Bad CF4
// entry: spec.StopCf4PermittedSubclassesRecordComponent60#f()I

; CF4 (docs/ir-spec.md 2.6; JVMS 4.7 Table 4.7-B): no class file holds a predefined attribute below the version, major and minor, where the table first defines it.
; The stop class is spec.Bad, a raw class that nothing in the run names (CF3). It is a class file by JVMS 4 in every other byte; the attribute's payload has its section's structure.
; Version 60.0. Record is legal at 60.0 (a final class extending java/lang/Record, one component c:I). PermittedSubclasses (first at 61.0), in the component's attributes where it is otherwise ignored, has no entries.
.class spec/StopCf4PermittedSubclassesRecordComponent60 52
.method public static f ()I
  iconst_0
  ireturn
.end


.rawclass spec/Bad
  version 0 60
  pool
    n utf8 "spec/Bad"
    self class n
    o utf8 "java/lang/Record"
    sup class o
    cn utf8 "c"
    cd utf8 "I"
    an_PermittedSubclasses utf8 "PermittedSubclasses"
    an_Record utf8 "Record"
  access 0x0031
  this self
  super sup
  attributes {
    attribute an_Record {
      u2 1
      ref cn
      ref cd
      attributes {
        attribute an_PermittedSubclasses {
          u2 0
        }
      }
    }
  }
.endclass
