// achates-fixture
// source: jvm-spec
// feature: StopCf4PermittedSubclasses60
// compilers: assembler
// milestone: M6
// stop: spec.Bad CF4
// entry: spec.StopCf4PermittedSubclasses60#f()I

; CF4 (docs/ir-spec.md 2.6; JVMS 4.7 Table 4.7-B): no class file holds a predefined attribute below the version, major and minor, where the table first defines it.
; The stop class is spec.Bad, a raw class that nothing in the run names (CF3). It is a class file by JVMS 4 in every other byte; the attribute's payload has its section's structure.
; Version 60.0. PermittedSubclasses (first at 61.0) on a non-final class, with no entries.
.class spec/StopCf4PermittedSubclasses60 52
.method public static f ()I
  iconst_0
  ireturn
.end


.rawclass spec/Bad
  version 0 60
  pool
    n utf8 "spec/Bad"
    self class n
    o utf8 "java/lang/Object"
    sup class o
    an_PermittedSubclasses utf8 "PermittedSubclasses"
  access 0x0021
  this self
  super sup
  attributes {
    attribute an_PermittedSubclasses {
      u2 0
    }
  }
.endclass
