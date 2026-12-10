// achates-fixture
// source: jvm-spec
// feature: ReaderCf4At53
// compilers: assembler
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor

; CF4 near miss, version 53.0: the attributes of the row that begins here, with their payloads as their sections give them. The run does not stop. spec.Bad is not named by the run.
; ModulePackages (package_count 0) and ModuleMainClass (the class itself) on a class; Module is not written (JVMS 4.7.25 names a CONSTANT_Module, which only a module descriptor holds).
.class spec/ReaderCf4At53 52
.method public static f (I)I
  iload_0
  iconst_1
  iadd
  ireturn
.end


.rawclass spec/Bad
  version 0 53
  pool
    n utf8 "spec/Bad"
    self class n
    o utf8 "java/lang/Object"
    sup class o
    an_ModulePackages utf8 "ModulePackages"
    an_ModuleMainClass utf8 "ModuleMainClass"
  access 0x0021
  this self
  super sup
  attributes {
    attribute an_ModulePackages {
      u2 0
    }
    attribute an_ModuleMainClass {
      ref self
    }
  }
.endclass
