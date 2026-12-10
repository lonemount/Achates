// achates-fixture
// source: jvm-spec
// feature: StopCf4NestHostCode54
// compilers: assembler
// milestone: M6
// stop: spec.Bad CF4
// entry: spec.StopCf4NestHostCode54#f()I

; CF4 (docs/ir-spec.md 2.6; JVMS 4.7 Table 4.7-B): no class file holds a predefined attribute below the version, major and minor, where the table first defines it.
; The stop class is spec.Bad, a raw class that nothing in the run names (CF3). It is a class file by JVMS 4 in every other byte; the attribute's payload has its section's structure.
; Version 54.0. NestHost (first at 55.0) inside a Code attribute, a location where the attribute is otherwise ignored.
.class spec/StopCf4NestHostCode54 52
.method public static f ()I
  iconst_0
  ireturn
.end


.rawclass spec/Bad
  version 0 54
  pool
    n utf8 "spec/Bad"
    self class n
    o utf8 "java/lang/Object"
    sup class o
    mn utf8 "g"
    md utf8 "()I"
    code utf8 "Code"
    an_NestHost utf8 "NestHost"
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
        attribute an_NestHost {
          ref sup
        }
      }
    }
  attributes {
  }
.endclass
