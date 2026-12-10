// achates-fixture
// source: jvm-spec
// feature: ReaderCf4At60
// compilers: assembler
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor

; CF4 near miss, version 60.0: the attributes of the row that begins here, with their payloads as their sections give them. The run does not stop. spec.Bad is not named by the run.
; Record on a final class extending java/lang/Record, with one component c:I that has no attributes.
.class spec/ReaderCf4At60 52
.method public static f (I)I
  iload_0
  iconst_1
  iadd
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
    an_Record utf8 "Record"
  access 0x0031
  this self
  super sup
  attributes {
    attribute an_Record {
      u2 1
      ref cn
      ref cd
      u2 0
    }
  }
.endclass
