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

def sha256 : _root_.String := "381df10064a889f9d173353e6618de93c3830f4cdc1f02a6426003b6c50c39ce"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
