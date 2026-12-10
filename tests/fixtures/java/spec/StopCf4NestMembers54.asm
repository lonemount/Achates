// achates-fixture
// source: jvm-spec
// feature: StopCf4NestMembers54
// compilers: assembler
// milestone: M6
// stop: spec.Bad CF4
// entry: spec.StopCf4NestMembers54#f()I

; CF4 (docs/ir-spec.md 2.6; JVMS 4.7 Table 4.7-B): no class file holds a predefined attribute below the version, major and minor, where the table first defines it.
; The stop class is spec.Bad, a raw class that nothing in the run names (CF3). It is a class file by JVMS 4 in every other byte; the attribute's payload has its section's structure.
; Version 54.0. NestMembers (first at 55.0) on the class, with no members.
.class spec/StopCf4NestMembers54 52
.method public static f ()I
  iconst_0
  ireturn
.end


.rawclass spec/Bad
  version 0 54
  pool
    n utf8 "spec/Bad"
    self class n
    o utf8 "java/lang/Object"
    sup class o
    an_NestMembers utf8 "NestMembers"
  access 0x0021
  this self
  super sup
  attributes {
    attribute an_NestMembers {
      u2 0
    }
  }
.endclass
