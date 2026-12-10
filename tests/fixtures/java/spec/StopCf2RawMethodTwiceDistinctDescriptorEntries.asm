// achates-fixture
// source: jvm-spec
// feature: StopCf2RawMethodTwiceDistinctDescriptorEntries
// compilers: assembler
// milestone: M6
// stop: spec.Bad CF2
// entry: spec.StopCf2RawMethodTwiceDistinctDescriptorEntries#f()I

; CF2 (docs/ir-spec.md 2.6): no class declares two fields with the same name and descriptor, or two methods with the same name and descriptor, whatever their flags (JVMS 4.5, 4.6).
; The stop class is spec.Bad, a raw class; nothing in the run names it (CF3).
; Two static methods g()V whose descriptors are two different utf8 entries of the same string.
.class spec/StopCf2RawMethodTwiceDistinctDescriptorEntries 52
.method public static f ()I
  iconst_0
  ireturn
.end


.rawclass spec/Bad
  version 0 52
  pool
    n utf8 "spec/Bad"
    self class n
    o utf8 "java/lang/Object"
    sup class o
    mn utf8 "g"
    md utf8 "()V"
    md2 utf8 "()V"
    code utf8 "Code"
  access 0x0021
  this self
  super sup
  method 0x0009 mn md
    attribute code {
      u2 0
      u2 0
      u4 1
      bytes b1
      u2 0
      attributes {
      }
    }
  method 0x0009 mn md2
    attribute code {
      u2 0
      u2 0
      u4 1
      bytes b1
      u2 0
      attributes {
      }
    }
  attributes {
  }
.endclass
