// achates-fixture
// source: jvm-spec
// feature: StopCf4AnnotationDefault48
// compilers: assembler
// milestone: M6
// stop: spec.Bad CF4
// entry: spec.StopCf4AnnotationDefault48#f()I

; CF4 (docs/ir-spec.md 2.6; JVMS 4.7 Table 4.7-B): no class file holds a predefined attribute below the version, major and minor, where the table first defines it.
; The stop class is spec.Bad, a raw class that nothing in the run names (CF3). It is a class file by JVMS 4 in every other byte; the attribute's payload has its section's structure.
; Version 48.0. AnnotationDefault (first at 49.0) on an element of an annotation interface (flags 0x2601, implementing java/lang/annotation/Annotation); the default is the int 0.
.class spec/StopCf4AnnotationDefault48 52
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
    mn utf8 "g"
    md utf8 "()I"
    an_AnnotationDefault utf8 "AnnotationDefault"
    ia utf8 "java/lang/annotation/Annotation"
    iac class ia
    adi integer 0
  access 0x2601
  this self
  super sup
  interface iac
  method 0x0401 mn md
    attribute an_AnnotationDefault {
      u1 0x49
      ref adi
    }
  attributes {
  }
.endclass
