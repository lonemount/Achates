// achates-fixture
// source: jvm-spec
// feature: StopCf2MethodTwiceLineSeparator
// compilers: assembler
// milestone: M6
// stop: spec.Bad CF2
// entry: spec.Bad#f()I

; CF2 (docs/ir-spec.md 2.6): no class declares two fields with the same name and descriptor, or two methods with the same name and descriptor, whatever their flags (JVMS 4.5, 4.6).
; The stop class is spec.Bad, a raw class; nothing in the run names it (CF3).
; Two static methods ()V whose name holds U+2028; the entry is spec.StopCf2MethodTwiceLineSeparator#f()I.
.class spec/StopCf2MethodTwiceLineSeparator 52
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
    mn utf8 "a b"
    md utf8 "()V"
    code utf8 "Code"
    fn utf8 "f"
    fd utf8 "()I"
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
  method 0x0009 fn fd
    attribute code {
      u2 1
      u2 0
      u4 2
      bytes 03ac
      u2 0
      attributes {
      }
    }
  attributes {
  }
.endclass
