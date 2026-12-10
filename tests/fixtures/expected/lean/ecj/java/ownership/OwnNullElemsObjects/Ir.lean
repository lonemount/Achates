import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnNullElemsObjects#lenBoxes(I)I" [{ code := "NULL_ELEMENTS", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnNullElemsObjects#lenBoxesConst()I" [{ code := "NULL_ELEMENTS", detail := none }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "b9ef82c135dd81f8fd00f5b2840b399cf5a359e7cf4e69a91eee5badecfa0ce7"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
