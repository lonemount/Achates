import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.CallMessage#jdk()V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.System#lineSeparator()Ljava/lang/String;") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.CallMessage#k()V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "review.CallMessage#msg()Ljava/lang/String;") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.CallMessage#msg()Ljava/lang/String;" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/String;") }, { code := "UNSUPPORTED_INSN", detail := (some "ldc") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "134a34ddc6d01d088cbdee6cdae0eea746b0d89126163e3d34c5182a35919161"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
