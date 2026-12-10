// achates-fixture
// source: jvm-spec
// feature: ReaderCf2SameNameDifferentDescriptor
// compilers: assembler
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor

; CF2 near miss: legal repeats of a name.
; Two static fields x with the descriptors I and J; a field f and methods f (an overload on (I)I, (II)I and (J)J): fields and methods are two tables, and a name may repeat with another descriptor (JVMS 4.5, 4.6).
; spec.Bad repeats the same shapes and nothing names it.
.class spec/ReaderCf2SameNameDifferentDescriptor 52
.field public static x I
.field public static x J
.field public static f I
.method public static f (I)I
  iload_0
  iconst_1
  iadd
  ireturn
.end
.method public static f (II)I
  iload_0
  iload_1
  iadd
  ireturn
.end
.method public static f (J)J
  lload_0
  lreturn
.end


.rawclass spec/Bad
  version 0 52
  pool
    n utf8 "spec/Bad"
    self class n
    o utf8 "java/lang/Object"
    sup class o
    fx utf8 "x"
    fi utf8 "I"
    fj utf8 "J"
    fn utf8 "f"
    code utf8 "Code"
    d1 utf8 "(I)I"
    d2 utf8 "(II)I"
    d3 utf8 "(J)J"
  access 0x0021
  this self
  super sup
  field 0x0009 fx fi
  field 0x0009 fx fj
  field 0x0009 fn fi
  method 0x0009 fn d1
    attribute code {
      u2 2
      u2 1
      u4 4
      bytes 1a0460ac
      u2 0
      attributes {
      }
    }
  method 0x0009 fn d2
    attribute code {
      u2 2
      u2 2
      u4 4
      bytes 1a1b60ac
      u2 0
      attributes {
      }
    }
  method 0x0009 fn d3
    attribute code {
      u2 2
      u2 2
      u4 2
      bytes 1ead
      u2 0
      attributes {
      }
    }
  attributes {
  }
.endclass
