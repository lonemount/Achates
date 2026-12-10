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

def sha256 : _root_.String := "b008e7d075a56fa3c4396dd2608cde4c73454cae273d1d65e4afb8c80f1af5eb"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
