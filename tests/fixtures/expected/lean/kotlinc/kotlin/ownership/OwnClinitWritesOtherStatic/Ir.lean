import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnClinitWritesOtherStaticKt#read(I)I" [{ code := "CLINIT_SIDE_EFFECT", detail := none }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "d6477c6e6439fbfd2cced1212e53a850668c8fdafc8b5daee88385b25b7f1346"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
