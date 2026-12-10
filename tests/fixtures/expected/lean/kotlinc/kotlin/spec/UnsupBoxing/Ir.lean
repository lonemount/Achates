import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupBoxingKt#box(I)Ljava/lang/Integer;" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/Integer;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#valueOf(I)Ljava/lang/Integer;") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupBoxingKt#unbox(Ljava/lang/Integer;)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/Integer;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#intValue()I") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "22251651c7edf56ddf2683fd07bfa03bca3e45c16dbccea3abf462bee49b30ba"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
