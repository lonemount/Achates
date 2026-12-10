// achates-fixture
// source: jvm-spec
// feature: ReaderCf4UnknownAttributeBelowAllRows
// compilers: assembler
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor

; CF4 near miss, version 45.2, below every row of the table: attributes whose names the table does not hold ('Acme', 'Codex', 'NestHosts') on the class and a field. They have no threshold, so the run does not stop.
; spec.Bad has no method, so it holds no Code.
.class spec/ReaderCf4UnknownAttributeBelowAllRows 52
.method public static f (I)I
  iload_0
  iconst_1
  iadd
  ireturn
.end


.rawclass spec/Bad
  version 2 45
  pool
    n utf8 "spec/Bad"
    self class n
    o utf8 "java/lang/Object"
    sup class o
    an utf8 "Acme"
    an2 utf8 "Codex"
    an3 utf8 "NestHosts"
    fx utf8 "x"
    fi utf8 "I"
  access 0x0021
  this self
  super sup
  field 0x0009 fx fi
    attribute an {
      bytes 00
    }
  attributes {
    attribute an {
      bytes 0102
    }
    attribute an2 {
    }
    attribute an3 {
      u2 0
    }
  }
.endclass
