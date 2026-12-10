// achates-fixture
// source: jvm-spec
// feature: ReaderCf4At55
// compilers: assembler
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor

; CF4 near miss, version 55.0: the attributes of the row that begins here, with their payloads as their sections give them. The run does not stop. spec.Bad is not named by the run.
; NestHost on one class, NestMembers (no members) on another.
.class spec/ReaderCf4At55 52
.method public static f (I)I
  iload_0
  iconst_1
  iadd
  ireturn
.end


.rawclass spec/Bad
  version 0 55
  pool
    n utf8 "spec/Bad"
    self class n
    o utf8 "java/lang/Object"
    sup class o
    an_NestHost utf8 "NestHost"
  access 0x0021
  this self
  super sup
  attributes {
    attribute an_NestHost {
      ref sup
    }
  }
.endclass

.rawclass spec/Bad2
  version 0 55
  pool
    n utf8 "spec/Bad2"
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
