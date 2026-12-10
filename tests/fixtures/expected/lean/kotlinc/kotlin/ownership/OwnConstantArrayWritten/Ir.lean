import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnConstantArrayWrittenKt#replaceRow(I)V" [{ code := "STATIC_ARRAY_WRITE", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnConstantArrayWrittenKt#viaLocal(II)V" [{ code := "STATIC_ARRAY_WRITE", detail := none }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnConstantArrayWrittenKt#write(II)V" [{ code := "STATIC_ARRAY_WRITE", detail := none }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnConstantArrayWrittenKt#writeCell(III)V" [{ code := "STATIC_ARRAY_WRITE", detail := none }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "7004e1cc49bd415dfad18a1e67ec2c5e33d8729b2791aac3fce3df344455b58f"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
