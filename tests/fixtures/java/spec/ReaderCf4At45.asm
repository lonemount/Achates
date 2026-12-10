// achates-fixture
// source: jvm-spec
// feature: ReaderCf4At45
// compilers: assembler
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor

; CF4 near miss, version 45.3: the attributes of the row that begins here, with their payloads as their sections give them. The run does not stop. spec.Bad is not named by the run.
; SourceFile, Deprecated, InnerClasses and Synthetic on the class, ConstantValue on a field, and Code with LineNumberTable and LocalVariableTable on a method; Exceptions on an abstract method of a second class.
.class spec/ReaderCf4At45 52
.method public static f (I)I
  iload_0
  iconst_1
  iadd
  ireturn
.end


.rawclass spec/Bad
  version 3 45
  pool
    n utf8 "spec/Bad"
    self class n
    o utf8 "java/lang/Object"
    sup class o
    an_SourceFile utf8 "SourceFile"
    sfn utf8 "Bad.java"
    an_Deprecated utf8 "Deprecated"
    an_InnerClasses utf8 "InnerClasses"
    an_Synthetic utf8 "Synthetic"
    fx utf8 "x"
    fi utf8 "I"
    an_ConstantValue utf8 "ConstantValue"
    cvi integer 7
    mn utf8 "g"
    md utf8 "()I"
    code utf8 "Code"
    an_LineNumberTable utf8 "LineNumberTable"
    an_LocalVariableTable utf8 "LocalVariableTable"
  access 0x0021
  this self
  super sup
  field 0x0019 fx fi
    attribute an_ConstantValue {
      ref cvi
    }
  method 0x0009 mn md
    attribute code {
      u2 1
      u2 0
      u4 2
      bytes 03ac
      u2 0
      attributes {
        attribute an_LineNumberTable {
          u2 1
          u2 0
          u2 1
        }
        attribute an_LocalVariableTable {
          u2 0
        }
      }
    }
  attributes {
    attribute an_SourceFile {
      ref sfn
    }
    attribute an_Deprecated {
    }
    attribute an_InnerClasses {
      u2 0
    }
    attribute an_Synthetic {
    }
  }
.endclass

.rawclass spec/Bad2
  version 3 45
  pool
    n utf8 "spec/Bad2"
    self class n
    o utf8 "java/lang/Object"
    sup class o
    mn utf8 "m"
    md utf8 "()V"
    an_Exceptions utf8 "Exceptions"
  access 0x0421
  this self
  super sup
  method 0x0401 mn md
    attribute an_Exceptions {
      u2 0
    }
  attributes {
  }
.endclass
