// achates-fixture
// source: jvm-spec
// feature: ReaderCf4At52
// compilers: assembler
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor

; CF4 near miss, version 52.0: the attributes of the row that begins here, with their payloads as their sections give them. The run does not stop. spec.Bad is not named by the run.
; Type annotations on the class, a field, a method and inside a Code; MethodParameters with one parameter.
.class spec/ReaderCf4At52 52
.method public static f (I)I
  iload_0
  iconst_1
  iadd
  ireturn
.end


.rawclass spec/Bad
  version 0 52
  pool
    n utf8 "spec/Bad"
    self class n
    o utf8 "java/lang/Object"
    sup class o
    an_RuntimeVisibleTypeAnnotations utf8 "RuntimeVisibleTypeAnnotations"
    fx utf8 "x"
    fi utf8 "I"
    an_RuntimeInvisibleTypeAnnotations utf8 "RuntimeInvisibleTypeAnnotations"
    mn utf8 "g"
    md utf8 "(I)I"
    code utf8 "Code"
    an_MethodParameters utf8 "MethodParameters"
  access 0x0021
  this self
  super sup
  field 0x0009 fx fi
    attribute an_RuntimeInvisibleTypeAnnotations {
      u2 0
    }
  method 0x0009 mn md
    attribute code {
      u2 1
      u2 1
      u4 2
      bytes 1aac
      u2 0
      attributes {
        attribute an_RuntimeVisibleTypeAnnotations {
          u2 0
        }
      }
    }
    attribute an_RuntimeInvisibleTypeAnnotations {
      u2 0
    }
    attribute an_MethodParameters {
      u1 1
      u2 0
      u2 0
    }
  attributes {
    attribute an_RuntimeVisibleTypeAnnotations {
      u2 0
    }
  }
.endclass
