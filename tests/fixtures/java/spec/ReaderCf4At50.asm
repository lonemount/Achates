// achates-fixture
// source: jvm-spec
// feature: ReaderCf4At50
// compilers: assembler
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor

; CF4 near miss, version 50.0: the attributes of the row that begins here, with their payloads as their sections give them. The run does not stop. spec.Bad is not named by the run.
; StackMapTable, with no entries, inside the Code of a straight-line method.
.class spec/ReaderCf4At50 52
.method public static f (I)I
  iload_0
  iconst_1
  iadd
  ireturn
.end


.rawclass spec/Bad
  version 0 50
  pool
    n utf8 "spec/Bad"
    self class n
    o utf8 "java/lang/Object"
    sup class o
    mn utf8 "g"
    md utf8 "()I"
    code utf8 "Code"
    an_StackMapTable utf8 "StackMapTable"
  access 0x0021
  this self
  super sup
  method 0x0009 mn md
    attribute code {
      u2 1
      u2 0
      u4 2
      bytes 03ac
      u2 0
      attributes {
        attribute an_StackMapTable {
          u2 0
        }
      }
    }
  attributes {
  }
.endclass
