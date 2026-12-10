import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupEnum#first()Lspec/Dir;" [{ code := "UNSUPPORTED_TYPE", detail := (some "Lspec/Dir;") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupEnum#second()Lspec/Dir;" [{ code := "UNSUPPORTED_TYPE", detail := (some "Lspec/Dir;") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "0222345c69349440139025b508b8e188f7148dc882a6f08e26c8c35110d85273"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
