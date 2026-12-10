// achates-fixture
// source: jvm-spec
// feature: ReaderCf4At49
// compilers: assembler
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor

; CF4 near miss, version 49.0: the attributes of the row that begins here, with their payloads as their sections give them. The run does not stop. spec.Bad is not named by the run.
; Signature, EnclosingMethod, SourceDebugExtension and annotations on the class; a field with Signature; a method with LocalVariableTypeTable in its Code and both parameter-annotation attributes. A second class is an annotation interface with AnnotationDefault.
.class spec/ReaderCf4At49 52
.method public static f (I)I
  iload_0
  iconst_1
  iadd
  ireturn
.end


.rawclass spec/Bad
  version 0 49
  pool
    n utf8 "spec/Bad"
    self class n
    o utf8 "java/lang/Object"
    sup class o
    an_Signature utf8 "Signature"
    sg utf8 "Ljava/lang/Object;"
    an_EnclosingMethod utf8 "EnclosingMethod"
    an_SourceDebugExtension utf8 "SourceDebugExtension"
    an_RuntimeVisibleAnnotations utf8 "RuntimeVisibleAnnotations"
    at utf8 "Lspec/A;"
    an_RuntimeInvisibleAnnotations utf8 "RuntimeInvisibleAnnotations"
    fx utf8 "x"
    fi utf8 "I"
    mn utf8 "g"
    md utf8 "(I)I"
    code utf8 "Code"
    an_LocalVariableTypeTable utf8 "LocalVariableTypeTable"
    an_RuntimeVisibleParameterAnnotations utf8 "RuntimeVisibleParameterAnnotations"
    an_RuntimeInvisibleParameterAnnotations utf8 "RuntimeInvisibleParameterAnnotations"
  access 0x0021
  this self
  super sup
  field 0x0009 fx fi
    attribute an_Signature {
      ref sg
    }
  method 0x0009 mn md
    attribute code {
      u2 1
      u2 1
      u4 2
      bytes 1aac
      u2 0
      attributes {
        attribute an_LocalVariableTypeTable {
          u2 0
        }
      }
    }
    attribute an_RuntimeVisibleParameterAnnotations {
      u1 1
      u2 0
    }
    attribute an_RuntimeInvisibleParameterAnnotations {
      u1 1
      u2 0
    }
  attributes {
    attribute an_Signature {
      ref sg
    }
    attribute an_EnclosingMethod {
      ref self
      u2 0
    }
    attribute an_SourceDebugExtension {
      bytes 78
    }
    attribute an_RuntimeVisibleAnnotations {
      u2 1
      ref at
      u2 0
    }
    attribute an_RuntimeInvisibleAnnotations {
      u2 1
      ref at
      u2 0
    }
  }
.endclass

.rawclass spec/Bad2
  version 0 49
  pool
    n utf8 "spec/Bad2"
    self class n
    o utf8 "java/lang/Object"
    sup class o
    mn utf8 "g"
    md utf8 "()I"
    an_AnnotationDefault utf8 "AnnotationDefault"
    ia utf8 "java/lang/annotation/Annotation"
    iac class ia
    adi integer 0
  access 0x2601
  this self
  super sup
  interface iac
  method 0x0401 mn md
    attribute an_AnnotationDefault {
      u1 0x49
      ref adi
    }
  attributes {
  }
.endclass
