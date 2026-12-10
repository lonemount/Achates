// achates-fixture
// source: jvm-spec
// feature: ReaderCf4At61
// compilers: assembler
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor

; CF4 near miss, version 61.0: the attributes of the row that begins here, with their payloads as their sections give them. The run does not stop. spec.Bad is not named by the run.
; PermittedSubclasses with no entries, on a non-final class.
.class spec/ReaderCf4At61 52
.method public static f (I)I
  iload_0
  iconst_1
  iadd
  ireturn
.end


.rawclass spec/Bad
  version 0 61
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
