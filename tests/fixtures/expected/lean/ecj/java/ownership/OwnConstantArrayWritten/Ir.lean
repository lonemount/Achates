import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnConstantArrayWritten#replaceRow(I)V" [{ code := "STATIC_ARRAY_WRITE", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnConstantArrayWritten#viaLocal(II)V" [{ code := "STATIC_ARRAY_WRITE", detail := none }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnConstantArrayWritten#write(II)V" [{ code := "STATIC_ARRAY_WRITE", detail := none }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnConstantArrayWritten#writeCell(III)V" [{ code := "STATIC_ARRAY_WRITE", detail := none }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "ca7d0eea7d05ab8a408a6d3e89322175c2da19fe2f6665deff32a0a7f2a6784c"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
