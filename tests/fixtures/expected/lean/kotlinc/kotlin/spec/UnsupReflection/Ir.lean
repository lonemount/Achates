import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupReflectionKt#byName(Ljava/lang/String;)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/String;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Class#forName(Ljava/lang/String;)Ljava/lang/Class;") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupReflectionKt#classNameOf([I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Object#getClass()Ljava/lang/Class;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Class#getName()Ljava/lang/String;") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupReflectionKt#literalName(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Class#forName(Ljava/lang/String;)Ljava/lang/Class;") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "025d42e693108b050b3fb941f2c7cc3c7ee285ec949755aabd05b2657e72a20e"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
