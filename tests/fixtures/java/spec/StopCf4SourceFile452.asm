// achates-fixture
// source: jvm-spec
// feature: StopCf4SourceFile452
// compilers: assembler
// milestone: M6
// stop: spec.Bad CF4
// entry: spec.StopCf4SourceFile452#f()I

; CF4 (docs/ir-spec.md 2.6; JVMS 4.7 Table 4.7-B): no class file holds a predefined attribute below the version, major and minor, where the table first defines it.
; The stop class is spec.Bad, a raw class that nothing in the run names (CF3). It is a class file by JVMS 4 in every other byte; the attribute's payload has its section's structure.
; Version 45.2. SourceFile (first at 45.3) on the class, pointing at the utf8 'Bad.java'.
.class spec/StopCf4SourceFile452 52
.method public static f ()I
  iconst_0
  ireturn
.end


.rawclass spec/Bad
  version 2 45
  pool
    n utf8 "spec/Bad"
    self class n
    o utf8 "java/lang/Object"
    sup class o
    an_SourceFile utf8 "SourceFile"
    sfn utf8 "Bad.java"
  access 0x0021
  this self
  super sup
  attributes {
    attribute an_SourceFile {
      ref sfn
    }
  }
.endclass
